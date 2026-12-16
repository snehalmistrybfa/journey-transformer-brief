-- buckets: 0-9
WITH q AS (
-- Stage move within 30 and 91 days, one row per sampled anchor day (customer_day_rows_v2), with the stay_inactive fix.
-- Params: DATE '2026-03-01', DATE '2026-03-31', DATE '2026-11-29' (last usable activity day, net of lag), DATE '2024-06-01' (DATE '2024-06-01').
-- Start window [d-w, d-1], end window [d+1, d+w], prior year [d-365, d-1].
-- Level = 0 with no trips; else 1 + cutoffs passed (>=), per measure; the stage level is the LEAST of trips and spend levels.
-- Class: end trips 0 -> 'stay_inactive' if start level 0, else 'go_inactive'; otherwise grow / stay / decline.
-- NULL when d+w > DATE '2026-11-29', d-365 < DATE '2024-06-01', or no trips in the prior year.
WITH anchors AS (
  SELECT customer_id, customer_bucket, anchor_date, anchor_id, anchor_type, inverse_probability_weight
  FROM `wmt-rev-cdi-prod.campaign_features_level_1.customer_day_rows_v2`
  WHERE customer_bucket BETWEEN 0 AND 9 AND anchor_date BETWEEN DATE '2026-03-01' AND DATE '2026-03-31'
),
trips AS (
  SELECT customer_id, event_date, trip_count_including_health AS trips
  FROM `wmt-rev-cdi-prod.campaign_features_level_1.daily_customer_trips_v1`
  WHERE customer_bucket BETWEEN 0 AND 9
    AND event_date BETWEEN DATE_SUB(DATE '2026-03-01', INTERVAL 365 DAY) AND LEAST(DATE_ADD(DATE '2026-03-31', INTERVAL 91 DAY), DATE '2026-11-29')
),
spend AS (
  SELECT customer_id, event_date, SUM(spend) AS spend   -- 'all' rows come split by is_health_line; add both
  FROM `wmt-rev-cdi-prod.campaign_features_level_1.daily_customer_category_activity_v1`
  WHERE customer_bucket BETWEEN 0 AND 9 AND hierarchy_level = 'all'
    AND event_date BETWEEN DATE_SUB(DATE '2026-03-01', INTERVAL 91 DAY) AND LEAST(DATE_ADD(DATE '2026-03-31', INTERVAL 91 DAY), DATE '2026-11-29')
  GROUP BY customer_id, event_date
),
days AS (
  SELECT COALESCE(t.customer_id, s.customer_id) AS customer_id, COALESCE(t.event_date, s.event_date) AS event_date,
         IFNULL(t.trips, 0) AS trips, IFNULL(s.spend, 0) AS spend
  FROM trips t FULL JOIN spend s USING (customer_id, event_date)
),
sums AS (
  SELECT a.customer_id, a.anchor_date,
    SUM(IF(DATE_DIFF(a.anchor_date, d.event_date, DAY) BETWEEN 1 AND 365, d.trips, 0)) AS prior_trips,
    SUM(IF(DATE_DIFF(a.anchor_date, d.event_date, DAY) BETWEEN 1 AND 30, d.trips, 0)) AS s_trips_30,
    SUM(IF(DATE_DIFF(a.anchor_date, d.event_date, DAY) BETWEEN 1 AND 30, d.spend, 0)) AS s_spend_30,
    SUM(IF(DATE_DIFF(d.event_date, a.anchor_date, DAY) BETWEEN 1 AND 30, d.trips, 0)) AS e_trips_30,
    SUM(IF(DATE_DIFF(d.event_date, a.anchor_date, DAY) BETWEEN 1 AND 30, d.spend, 0)) AS e_spend_30,
    SUM(IF(DATE_DIFF(a.anchor_date, d.event_date, DAY) BETWEEN 1 AND 91, d.trips, 0)) AS s_trips_91,
    SUM(IF(DATE_DIFF(a.anchor_date, d.event_date, DAY) BETWEEN 1 AND 91, d.spend, 0)) AS s_spend_91,
    SUM(IF(DATE_DIFF(d.event_date, a.anchor_date, DAY) BETWEEN 1 AND 91, d.trips, 0)) AS e_trips_91,
    SUM(IF(DATE_DIFF(d.event_date, a.anchor_date, DAY) BETWEEN 1 AND 91, d.spend, 0)) AS e_spend_91
  FROM anchors a LEFT JOIN days d
    ON d.customer_id = a.customer_id
   AND d.event_date BETWEEN DATE_SUB(a.anchor_date, INTERVAL 365 DAY) AND DATE_ADD(a.anchor_date, INTERVAL 91 DAY)
  GROUP BY a.customer_id, a.anchor_date
),
cut AS (
  SELECT
    MAX(IF(`window` = 'd30' AND measure = 'trips', percentile_40_cutoff, NULL)) AS t30_40,
    MAX(IF(`window` = 'd30' AND measure = 'trips', percentile_70_cutoff, NULL)) AS t30_70,
    MAX(IF(`window` = 'd30' AND measure = 'trips', percentile_90_cutoff, NULL)) AS t30_90,
    MAX(IF(`window` = 'd30' AND measure = 'spend', percentile_40_cutoff, NULL)) AS m30_40,
    MAX(IF(`window` = 'd30' AND measure = 'spend', percentile_70_cutoff, NULL)) AS m30_70,
    MAX(IF(`window` = 'd30' AND measure = 'spend', percentile_90_cutoff, NULL)) AS m30_90,
    MAX(IF(`window` = 'd91' AND measure = 'trips', percentile_40_cutoff, NULL)) AS t91_40,
    MAX(IF(`window` = 'd91' AND measure = 'trips', percentile_70_cutoff, NULL)) AS t91_70,
    MAX(IF(`window` = 'd91' AND measure = 'trips', percentile_90_cutoff, NULL)) AS t91_90,
    MAX(IF(`window` = 'd91' AND measure = 'spend', percentile_40_cutoff, NULL)) AS m91_40,
    MAX(IF(`window` = 'd91' AND measure = 'spend', percentile_70_cutoff, NULL)) AS m91_70,
    MAX(IF(`window` = 'd91' AND measure = 'spend', percentile_90_cutoff, NULL)) AS m91_90
  FROM `wmt-rev-cdi-prod.campaign_features_level_1.customer_level_cutoffs_v2`
),
lv AS (
  SELECT s.customer_id, s.anchor_date, s.prior_trips, s.e_trips_30, s.e_trips_91,
    IF(s_trips_30 = 0, 0, LEAST((1 + IF(s_trips_30 >= c.t30_40,1,0) + IF(s_trips_30 >= c.t30_70,1,0) + IF(s_trips_30 >= c.t30_90,1,0)),
                                   (1 + IF(s_spend_30 >= c.m30_40,1,0) + IF(s_spend_30 >= c.m30_70,1,0) + IF(s_spend_30 >= c.m30_90,1,0)))) AS start_30,
    IF(s_trips_91 = 0, 0, LEAST((1 + IF(s_trips_91 >= c.t91_40,1,0) + IF(s_trips_91 >= c.t91_70,1,0) + IF(s_trips_91 >= c.t91_90,1,0)),
                                   (1 + IF(s_spend_91 >= c.m91_40,1,0) + IF(s_spend_91 >= c.m91_70,1,0) + IF(s_spend_91 >= c.m91_90,1,0)))) AS start_91,
    IF(e_trips_30 = 0, 0, LEAST((1 + IF(e_trips_30 >= c.t30_40,1,0) + IF(e_trips_30 >= c.t30_70,1,0) + IF(e_trips_30 >= c.t30_90,1,0)),
                                   (1 + IF(e_spend_30 >= c.m30_40,1,0) + IF(e_spend_30 >= c.m30_70,1,0) + IF(e_spend_30 >= c.m30_90,1,0)))) AS end_30,
    IF(e_trips_91 = 0, 0, LEAST((1 + IF(e_trips_91 >= c.t91_40,1,0) + IF(e_trips_91 >= c.t91_70,1,0) + IF(e_trips_91 >= c.t91_90,1,0)),
                                   (1 + IF(e_spend_91 >= c.m91_40,1,0) + IF(e_spend_91 >= c.m91_70,1,0) + IF(e_spend_91 >= c.m91_90,1,0)))) AS end_91
  FROM sums s CROSS JOIN cut c
)
SELECT a.customer_id, a.customer_bucket, a.anchor_date, a.anchor_id, a.anchor_type, a.inverse_probability_weight,
  l.start_30 AS label_level_start_within_30d, l.start_91 AS label_level_start_within_91d,
  CASE WHEN DATE_ADD(a.anchor_date, INTERVAL 30 DAY) > DATE '2026-11-29'
         OR DATE_SUB(a.anchor_date, INTERVAL 365 DAY) < DATE '2024-06-01' OR l.prior_trips = 0 THEN NULL
       WHEN l.e_trips_30 = 0 THEN IF(l.start_30 = 0, 'stay_inactive', 'go_inactive')
       WHEN l.end_30 > l.start_30 THEN 'grow' WHEN l.end_30 = l.start_30 THEN 'stay' ELSE 'decline' END AS label_stage_move_within_30d,
  CASE WHEN DATE_ADD(a.anchor_date, INTERVAL 91 DAY) > DATE '2026-11-29'
         OR DATE_SUB(a.anchor_date, INTERVAL 365 DAY) < DATE '2024-06-01' OR l.prior_trips = 0 THEN NULL
       WHEN l.e_trips_91 = 0 THEN IF(l.start_91 = 0, 'stay_inactive', 'go_inactive')
       WHEN l.end_91 > l.start_91 THEN 'grow' WHEN l.end_91 = l.start_91 THEN 'stay' ELSE 'decline' END AS label_stage_move_within_91d
FROM anchors a JOIN lv l USING (customer_id, anchor_date)
)
SELECT IFNULL(label_stage_move_within_30d,'NULL') c30, IFNULL(label_stage_move_within_91d,'NULL') c91, ROUND(COUNT(*),-2) n, COUNT(DISTINCT customer_id) >= 50 ok FROM q GROUP BY 1,2 ORDER BY 1,2
