-- buckets: 0-9
-- Joint per-stratum label yield for every task. Aggregates only, buckets 0-9 (1 in 100 customers).
-- Strata use pre-year facts only (2024-06-01..2025-05-31). Labels are counted over the window 2025-06-01..2026-05-31.
-- Stratum = pre-year level x pre-year movement x send band x Walmart+ code (2025-05-02) x channel x tenure (new-id flag).
WITH trips AS (
  SELECT customer_id, event_date, trip_count_including_health AS t
  FROM `wmt-rev-cdi-prod.campaign_features_level_1.daily_customer_trips_v1`
  WHERE customer_bucket BETWEEN 0 AND 9 AND event_date BETWEEN '2024-06-01' AND '2026-06-14' AND trip_count_including_health > 0
),
per AS (
  SELECT customer_id,
    SUM(IF(event_date < '2024-12-01', t, 0)) AS h1,
    SUM(IF(event_date BETWEEN '2024-12-01' AND '2025-05-31', t, 0)) AS h2,
    SUM(IF(event_date < '2025-06-01', t, 0)) AS pre,
    SUM(IF(event_date BETWEEN '2025-06-01' AND '2026-05-31', t, 0)) AS win
  FROM trips GROUP BY 1
),
cut AS (
  SELECT APPROX_QUANTILES(IF(h1 > 0, h1, NULL), 100) qh1, APPROX_QUANTILES(IF(h2 > 0, h2, NULL), 100) qh2,
         APPROX_QUANTILES(IF(pre > 0, pre, NULL), 100) qpre
  FROM per
),
plev AS (
  SELECT customer_id, pre, win,
    CASE WHEN h1 = 0 THEN 0 WHEN h1 > qh1[OFFSET(90)] THEN 4 WHEN h1 > qh1[OFFSET(70)] THEN 3 WHEN h1 > qh1[OFFSET(40)] THEN 2 ELSE 1 END AS l_h1,
    CASE WHEN h2 = 0 THEN 0 WHEN h2 > qh2[OFFSET(90)] THEN 4 WHEN h2 > qh2[OFFSET(70)] THEN 3 WHEN h2 > qh2[OFFSET(40)] THEN 2 ELSE 1 END AS l_h2,
    CASE WHEN pre = 0 THEN 0 WHEN pre > qpre[OFFSET(90)] THEN 4 WHEN pre > qpre[OFFSET(70)] THEN 3 WHEN pre > qpre[OFFSET(40)] THEN 2 ELSE 1 END AS l_pre
  FROM per CROSS JOIN cut
),
-- 30-day proxy: month-to-month level moves (12 per customer); 91-day proxy: quarter-to-quarter (4 per customer)
mt AS (
  SELECT customer_id, DATE_DIFF(DATE_TRUNC(event_date, MONTH), DATE '2025-06-01', MONTH) AS m, SUM(t) AS t
  FROM trips WHERE event_date BETWEEN '2025-05-01' AND '2026-05-31' GROUP BY 1, 2
),
mcut AS (SELECT m, APPROX_QUANTILES(t, 100) q FROM mt GROUP BY m),
ml AS (
  SELECT mt.customer_id, mt.m,
    CASE WHEN mt.t > c.q[OFFSET(90)] THEN 4 WHEN mt.t > c.q[OFFSET(70)] THEN 3 WHEN mt.t > c.q[OFFSET(40)] THEN 2 ELSE 1 END AS lvl
  FROM mt JOIN mcut c USING (m)
),
qt AS (
  SELECT customer_id, DIV(DATE_DIFF(DATE_TRUNC(event_date, MONTH), DATE '2025-06-01', MONTH) + 3, 3) - 1 AS qq, SUM(t) AS t
  FROM trips WHERE event_date BETWEEN '2025-03-01' AND '2026-05-31' GROUP BY 1, 2
),
qcut AS (SELECT qq, APPROX_QUANTILES(t, 100) q FROM qt GROUP BY qq),
ql AS (
  SELECT qt.customer_id, qt.qq AS m,
    CASE WHEN qt.t > c.q[OFFSET(90)] THEN 4 WHEN qt.t > c.q[OFFSET(70)] THEN 3 WHEN qt.t > c.q[OFFSET(40)] THEN 2 ELSE 1 END AS lvl
  FROM qt JOIN qcut c USING (qq)
),
snap AS (
  SELECT customer_id,
    MAX(IF(snapshot_end_dt = '2024-05-03', 1, 0)) AS in_2024,
    MAX(IF(snapshot_end_dt = '2025-05-02', 1, 0)) AS in_pre,
    MAX(IF(snapshot_end_dt = '2025-05-02', COALESCE(store_order_count, 0), NULL)) AS so_pre,
    MAX(IF(snapshot_end_dt = '2025-05-02', COALESCE(trailing_52_week_online_order_count, 0), NULL)) AS oo_pre,
    MAX(IF(snapshot_end_dt = '2025-05-02', customer_walmart_plus_membership_code, NULL)) AS wp_pre,
    MAX(IF(snapshot_end_dt = '2026-05-01', customer_walmart_plus_membership_code, NULL)) AS wp_win
  FROM (SELECT customer_id, snapshot_end_dt, store_order_count, trailing_52_week_online_order_count, customer_walmart_plus_membership_code,
          MOD(ABS(FARM_FINGERPRINT(CAST(customer_id AS STRING))), 1000) AS bucket
        FROM `wmt-rev-cdi-prod.campaign_raw.customer_track_snapshot_v1`
        WHERE snapshot_end_dt IN ('2024-05-03', '2025-05-02', '2026-05-01'))
  WHERE bucket BETWEEN 0 AND 9
  GROUP BY 1
),
sendday AS (
  SELECT customer_id, send_date AS d, SUM(send_rows) AS n
  FROM `wmt-rev-cdi-prod.campaign_raw.campaign_send_history_v3`
  WHERE customer_bucket BETWEEN 0 AND 9 AND cut_date = '2026-05-31' AND send_date <= '2026-05-31'
  GROUP BY 1, 2
),
sends AS (
  SELECT customer_id,
    SUM(IF(d < '2025-06-01', n, 0)) AS s_pre,
    SUM(IF(d >= '2025-06-01', n, 0)) AS s_win,
    COUNTIF(d >= '2025-06-01') AS sd_win
  FROM sendday GROUP BY 1
),
-- campaign response proxy: a send day in the window followed by a trip in days 1..14
ev AS (
  SELECT customer_id, d, 1 AS is_send, 0 AS is_trip FROM sendday WHERE d >= '2025-06-01'
  UNION ALL
  SELECT customer_id, event_date AS d, 0, 1 FROM trips WHERE event_date >= '2025-06-02'
),
nxt AS (
  SELECT customer_id, d, is_send,
    MIN(IF(is_trip = 1, d, NULL)) OVER (PARTITION BY customer_id ORDER BY UNIX_DATE(d) RANGE BETWEEN 1 FOLLOWING AND 14 FOLLOWING) AS next_trip
  FROM ev
),
resp AS (
  SELECT customer_id, COUNTIF(is_send = 1 AND next_trip IS NOT NULL) AS resp_days
  FROM nxt GROUP BY 1
),
ids_base AS (
  SELECT customer_id FROM per UNION DISTINCT SELECT customer_id FROM snap UNION DISTINCT SELECT customer_id FROM sends
),
grid AS (SELECT customer_id, m FROM ids_base CROSS JOIN UNNEST(GENERATE_ARRAY(0, 11)) AS m),
gridq AS (SELECT customer_id, m FROM ids_base CROSS JOIN UNNEST(GENERATE_ARRAY(0, 3)) AS m),
tr30 AS (
  SELECT g.customer_id,
    COUNTIF(COALESCE(a.lvl, 0) = 0 AND COALESCE(b.lvl, 0) = 0) AS m_stay_inactive,
    COUNTIF(COALESCE(a.lvl, 0) > 0 AND COALESCE(b.lvl, 0) = 0) AS m_go_inactive,
    COUNTIF(COALESCE(b.lvl, 0) > COALESCE(a.lvl, 0)) AS m_grow,
    COUNTIF(COALESCE(a.lvl, 0) > 0 AND COALESCE(b.lvl, 0) > 0 AND b.lvl < a.lvl) AS m_decline,
    COUNTIF(COALESCE(a.lvl, 0) > 0 AND a.lvl = b.lvl) AS m_stay
  FROM grid g
  LEFT JOIN ml a ON a.customer_id = g.customer_id AND a.m = g.m - 1
  LEFT JOIN ml b ON b.customer_id = g.customer_id AND b.m = g.m
  GROUP BY 1
),
tr91 AS (
  SELECT g.customer_id,
    COUNTIF(COALESCE(a.lvl, 0) = 0 AND COALESCE(b.lvl, 0) = 0) AS q_stay_inactive,
    COUNTIF(COALESCE(a.lvl, 0) > 0 AND COALESCE(b.lvl, 0) = 0) AS q_go_inactive,
    COUNTIF(COALESCE(b.lvl, 0) > COALESCE(a.lvl, 0)) AS q_grow,
    COUNTIF(COALESCE(a.lvl, 0) > 0 AND COALESCE(b.lvl, 0) > 0 AND b.lvl < a.lvl) AS q_decline,
    COUNTIF(COALESCE(a.lvl, 0) > 0 AND a.lvl = b.lvl) AS q_stay
  FROM gridq g
  LEFT JOIN ql a ON a.customer_id = g.customer_id AND a.m = g.m - 1
  LEFT JOIN ql b ON b.customer_id = g.customer_id AND b.m = g.m
  GROUP BY 1
),
eng AS (
  SELECT e.customer_id,
    COUNT(DISTINCT IF(e.send_messages > 0, e.d, NULL)) AS eng_send_days,
    COUNT(DISTINCT IF(e.channel = 'eml' AND e.send_messages > 0, e.d, NULL)) AS eml_send_days,
    COUNT(DISTINCT IF(e.channel = 'eml' AND e.open_messages > 0, e.d, NULL)) AS eml_open_days,
    COUNT(DISTINCT IF(e.channel = 'eml' AND e.click_messages > 0, e.d, NULL)) AS eml_click_days,
    COUNT(DISTINCT IF(e.channel = 'push' AND e.open_messages > 0, e.d, NULL)) AS push_open_days
  FROM `wmt-rev-cdi-prod.campaign_raw.crm_engagement_daily_v1` e
  JOIN ids_base USING (customer_id)
  WHERE e.d BETWEEN '2026-03-01' AND '2026-05-15'  -- 76 days only: the table has no bucket column and a full year reads 512 GB
  GROUP BY 1
),
lines AS (
  SELECT customer_id, item_number, merchandise_hierarchy_subcategory_id AS sc, visit_date
  FROM `wmt-rev-cdi-prod.campaign_raw.purchase_lines_with_health_v1`
  WHERE customer_bucket BETWEEN 0 AND 9 AND month BETWEEN '2024-06-01' AND '2026-05-01'
    AND NOT is_return AND item_number IS NOT NULL
),
itm AS (
  SELECT customer_id, item_number, MIN(visit_date) AS first_d,
    COUNT(DISTINCT IF(visit_date >= '2025-06-01', visit_date, NULL)) AS win_days
  FROM lines GROUP BY 1, 2
),
itm_c AS (
  SELECT customer_id,
    COUNTIF(win_days > 0) AS items_win,
    COUNTIF(first_d >= '2025-06-01') AS new_items_win,
    SUM(IF(first_d < '2025-06-01', win_days, 0)) AS repeat_item_days_win,
    SUM(win_days) AS item_days_win
  FROM itm GROUP BY 1
),
sub AS (
  SELECT customer_id, sc, MIN(visit_date) AS first_d FROM lines WHERE sc IS NOT NULL GROUP BY 1, 2
),
sub_c AS (SELECT customer_id, COUNTIF(first_d >= '2025-06-01') AS new_subcats_win FROM sub GROUP BY 1),
spend AS (
  SELECT customer_id, SUM(amount) AS spend_win
  FROM `wmt-rev-cdi-prod.campaign_raw.purchase_lines_with_health_v1`
  WHERE customer_bucket BETWEEN 0 AND 9 AND month BETWEEN '2025-06-01' AND '2026-05-01'
  GROUP BY 1
),
cust AS (
  SELECT
    COALESCE(p.l_pre, 0) AS pre_level,
    CASE WHEN COALESCE(p.l_h1, 0) = 0 AND COALESCE(p.l_h2, 0) = 0 THEN '0_none'
         WHEN p.l_h1 = 0 THEN '1_started' WHEN p.l_h2 = 0 THEN '2_stopped'
         WHEN p.l_h2 > p.l_h1 THEN '3_up' WHEN p.l_h2 < p.l_h1 THEN '4_down' ELSE '5_same' END AS pre_move,
    CASE WHEN s.in_2024 = 1 THEN '1_known' WHEN COALESCE(p.pre, 0) > 0 OR s.in_pre = 1 OR COALESCE(se.s_pre, 0) > 0 THEN '2_new_pre'
         ELSE '3_new_in_window' END AS tenure,
    CASE WHEN COALESCE(se.s_pre, 0) = 0 THEN '0_none' WHEN se.s_pre <= 25 THEN '1_low' WHEN se.s_pre <= 100 THEN '2_med' ELSE '3_high' END AS send_pre,
    CAST(COALESCE(s.wp_pre, 0) AS STRING) AS wp_pre,
    CASE WHEN s.in_pre IS NULL OR s.in_pre = 0 THEN '9_none'
         WHEN s.so_pre > 0 AND s.oo_pre > 0 THEN '3_both' WHEN s.so_pre > 0 THEN '1_store'
         WHEN s.oo_pre > 0 THEN '2_online' ELSE '0_no_orders' END AS channel_pre,
    IF(COALESCE(s.wp_pre, 0) NOT IN (1, 2, 3) AND s.wp_win = 3, 1, 0) AS wp_trial_start,
    IF(COALESCE(s.wp_pre, 0) NOT IN (1, 2) AND s.wp_win IN (1, 2), 1, 0) AS wp_paid_start,
    IF(s.wp_pre IN (1, 2) AND COALESCE(s.wp_win, 0) NOT IN (1, 2), 1, 0) AS wp_leave,
    IF(s.wp_pre = 4 AND s.wp_win IN (1, 2), 1, 0) AS wp_rejoin,
    IF(COALESCE(s.wp_pre, 0) NOT IN (1, 2), 1, 0) AS wp_eligible,
    COALESCE(tr30.m_stay_inactive, 12) AS m_stay_inactive, COALESCE(tr30.m_go_inactive, 0) AS m_go_inactive,
    COALESCE(tr30.m_grow, 0) AS m_grow, COALESCE(tr30.m_decline, 0) AS m_decline, COALESCE(tr30.m_stay, 0) AS m_stay,
    COALESCE(tr91.q_stay_inactive, 4) AS q_stay_inactive, COALESCE(tr91.q_go_inactive, 0) AS q_go_inactive,
    COALESCE(tr91.q_grow, 0) AS q_grow, COALESCE(tr91.q_decline, 0) AS q_decline, COALESCE(tr91.q_stay, 0) AS q_stay,
    COALESCE(se.sd_win, 0) AS send_days, COALESCE(r.resp_days, 0) AS resp_days,
    COALESCE(e.eml_send_days, 0) AS eml_send_days, COALESCE(e.eml_open_days, 0) AS eml_open_days,
    COALESCE(e.eml_click_days, 0) AS eml_click_days, COALESCE(e.push_open_days, 0) AS push_open_days,
    COALESCE(ic.items_win, 0) AS items_win, COALESCE(ic.new_items_win, 0) AS new_items_win,
    COALESCE(ic.repeat_item_days_win, 0) AS repeat_item_days_win, COALESCE(ic.item_days_win, 0) AS item_days_win,
    COALESCE(sc.new_subcats_win, 0) AS new_subcats_win,
    COALESCE(p.win, 0) AS trips_win, COALESCE(sp.spend_win, 0) AS spend_win
  FROM ids_base i
  LEFT JOIN plev p USING (customer_id) LEFT JOIN snap s USING (customer_id) LEFT JOIN sends se USING (customer_id)
  LEFT JOIN tr30 USING (customer_id) LEFT JOIN tr91 USING (customer_id) LEFT JOIN resp r USING (customer_id)
  LEFT JOIN eng e USING (customer_id) LEFT JOIN itm_c ic USING (customer_id) LEFT JOIN sub_c sc USING (customer_id)
  LEFT JOIN spend sp USING (customer_id)
)
SELECT pre_level, pre_move, tenure, send_pre, wp_pre, channel_pre,
  COUNT(*) AS n,
  SUM(wp_trial_start) AS wp_trial_start, SUM(wp_paid_start) AS wp_paid_start, SUM(wp_leave) AS wp_leave,
  SUM(wp_rejoin) AS wp_rejoin, SUM(wp_eligible) AS wp_eligible,
  SUM(m_stay_inactive) AS m_stay_inactive, SUM(m_go_inactive) AS m_go_inactive, SUM(m_grow) AS m_grow,
  SUM(m_decline) AS m_decline, SUM(m_stay) AS m_stay,
  SUM(q_stay_inactive) AS q_stay_inactive, SUM(q_go_inactive) AS q_go_inactive, SUM(q_grow) AS q_grow,
  SUM(q_decline) AS q_decline, SUM(q_stay) AS q_stay,
  SUM(send_days) AS send_days, SUM(resp_days) AS resp_days, COUNTIF(resp_days > 0) AS n_any_resp,
  SUM(eml_send_days) AS eml_send_days, SUM(eml_open_days) AS eml_open_days, SUM(eml_click_days) AS eml_click_days,
  COUNTIF(eml_click_days > 0) AS n_any_click, SUM(push_open_days) AS push_open_days,
  SUM(items_win) AS items_win, SUM(new_items_win) AS new_items_win, COUNTIF(new_items_win > 0) AS n_any_new_item,
  SUM(repeat_item_days_win) AS repeat_item_days_win, SUM(item_days_win) AS item_days_win,
  SUM(new_subcats_win) AS new_subcats_win, COUNTIF(new_subcats_win > 0) AS n_any_new_subcat,
  SUM(trips_win) AS trips_win, COUNTIF(trips_win > 0) AS n_active_win,
  SUM(spend_win) AS spend_win, SUM(spend_win * spend_win) AS spend_sq_win
FROM cust
GROUP BY 1, 2, 3, 4, 5, 6
