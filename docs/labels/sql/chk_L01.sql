-- buckets: 0-9
WITH q AS (
-- Next-purchase labels. One row per purchase session (a position in the sequence).
-- Params: DATE '2026-03-01', DATE '2026-03-07' (DATE, session start dates to label), DATE '2026-11-29' (DATE, last usable purchase day,
--   already net of the 1-day order lag). The bucket range is a run setting; 0-9 shown here.
-- Session = lines of one customer whose visit times are no more than 6 hours apart (gap > 360 minutes starts a new one).
-- Windows: [d+1, d+N], d = session start date. Later sessions on the same day are not in the window labels,
--   but they are the next basket. Label of window N is NULL until d+N <= DATE '2026-11-29'.
-- Next basket = the next session if it starts within 30 days; NULL when there is none yet (right-censored, not empty).
WITH lines AS (
  SELECT customer_id, customer_bucket, visit_date, visit_timestamp, fulfillment_method, item_number, quantity, amount,
         merchandise_hierarchy_department_id AS dept_id, merchandise_hierarchy_category_id AS cat_id,
         merchandise_hierarchy_subcategory_id AS subcat_id
  FROM `wmt-rev-cdi-prod.campaign_raw.purchase_lines_with_health_v1`
  WHERE customer_bucket BETWEEN 0 AND 9
    AND visit_date BETWEEN DATE_SUB(DATE '2026-03-01', INTERVAL 1 DAY) AND LEAST(DATE_ADD(DATE '2026-03-07', INTERVAL 30 DAY), DATE '2026-11-29')
    AND NOT is_return
),
marked AS (
  SELECT customer_id, customer_bucket, visit_date, visit_timestamp, fulfillment_method, item_number, quantity, amount, dept_id, cat_id, subcat_id, IF(DATETIME_DIFF(visit_timestamp, LAG(visit_timestamp) OVER w, MINUTE) <= 360, 0, 1) AS starts_session
  FROM lines WINDOW w AS (PARTITION BY customer_id ORDER BY visit_timestamp)
),
numbered AS (
  SELECT customer_id, customer_bucket, visit_date, visit_timestamp, fulfillment_method, item_number, quantity, amount, dept_id, cat_id, subcat_id, SUM(starts_session) OVER (PARTITION BY customer_id ORDER BY visit_timestamp
                                      ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS session_seq
  FROM marked
),
sessions AS (
  SELECT customer_id, ANY_VALUE(customer_bucket) AS customer_bucket, session_seq,
         MIN(visit_timestamp) AS session_start, DATE(MIN(visit_timestamp)) AS session_date,
         ARRAY_AGG(DISTINCT item_number IGNORE NULLS) AS items,
         ARRAY_AGG(DISTINCT fulfillment_method IGNORE NULLS) AS fulfillment_methods,
         ROUND(SUM(amount), 2) AS spend
  FROM numbered GROUP BY customer_id, session_seq
),
anchors AS (
  SELECT s.customer_id, s.customer_bucket, s.session_seq, s.session_start, s.session_date, s.items,
         s.fulfillment_methods, s.spend, LEAD(session_start) OVER w AS next_start, LEAD(items) OVER w AS next_items,
         LEAD(fulfillment_methods) OVER w AS next_methods, LEAD(spend) OVER w AS next_spend
  FROM sessions s WINDOW w AS (PARTITION BY customer_id ORDER BY session_start)
),
future AS (  -- what was bought in [d+1, d+30], kept per day so both windows come from one join
  SELECT a.customer_id, a.session_start, l.visit_date, l.item_number, l.quantity, l.amount, l.subcat_id, l.cat_id
  FROM anchors a JOIN lines l
    ON l.customer_id = a.customer_id
   AND l.visit_date BETWEEN DATE_ADD(a.session_date, INTERVAL 1 DAY) AND DATE_ADD(a.session_date, INTERVAL 30 DAY)
  WHERE a.session_date BETWEEN DATE '2026-03-01' AND DATE '2026-03-07'
),
win AS (
  SELECT customer_id, session_start,
    ARRAY_AGG(DISTINCT IF(visit_date <= DATE_ADD(DATE(session_start), INTERVAL 14 DAY), item_number, NULL) IGNORE NULLS) AS items_14d,
    ARRAY_AGG(DISTINCT item_number IGNORE NULLS) AS items_30d,
    ARRAY_AGG(DISTINCT IF(visit_date <= DATE_ADD(DATE(session_start), INTERVAL 14 DAY), subcat_id, NULL) IGNORE NULLS) AS subcats_14d,
    ARRAY_AGG(DISTINCT subcat_id IGNORE NULLS) AS subcats_30d,
    ARRAY_AGG(DISTINCT IF(visit_date <= DATE_ADD(DATE(session_start), INTERVAL 14 DAY), cat_id, NULL) IGNORE NULLS) AS cats_14d,
    ARRAY_AGG(DISTINCT cat_id IGNORE NULLS) AS cats_30d,
    SUM(IF(visit_date <= DATE_ADD(DATE(session_start), INTERVAL 14 DAY), quantity, 0)) AS units_14d,
    SUM(quantity) AS units_30d,
    SUM(IF(visit_date <= DATE_ADD(DATE(session_start), INTERVAL 14 DAY), amount, 0)) AS spend_14d,
    SUM(amount) AS spend_30d
  FROM future GROUP BY customer_id, session_start
)
SELECT
  a.customer_id, a.customer_bucket, a.session_start, a.session_date AS anchor_date, 'session' AS anchor_type,
  DATE_ADD(a.session_date, INTERVAL 14 DAY) <= DATE '2026-11-29' AS closed_14d,
  DATE_ADD(a.session_date, INTERVAL 30 DAY) <= DATE '2026-11-29' AS closed_30d,
  IF(a.next_start <= DATETIME_ADD(a.session_start, INTERVAL 30 DAY), a.next_items, NULL) AS label_next_basket_items,
  IF(a.next_start <= DATETIME_ADD(a.session_start, INTERVAL 30 DAY), a.next_methods, NULL) AS label_next_basket_fulfillment,
  IF(a.next_start <= DATETIME_ADD(a.session_start, INTERVAL 30 DAY), a.next_spend, NULL) AS label_next_basket_spend,
  DATETIME_DIFF(a.next_start, a.session_start, HOUR) AS label_hours_to_next_session,
  IF(DATE_ADD(a.session_date, INTERVAL 14 DAY) <= DATE '2026-11-29', IFNULL(w.items_14d, []), NULL) AS label_items_within_14d,
  IF(DATE_ADD(a.session_date, INTERVAL 30 DAY) <= DATE '2026-11-29', IFNULL(w.items_30d, []), NULL) AS label_items_within_30d,
  IF(DATE_ADD(a.session_date, INTERVAL 14 DAY) <= DATE '2026-11-29', IFNULL(w.subcats_14d, []), NULL) AS label_subcategories_within_14d,
  IF(DATE_ADD(a.session_date, INTERVAL 30 DAY) <= DATE '2026-11-29', IFNULL(w.subcats_30d, []), NULL) AS label_subcategories_within_30d,
  IF(DATE_ADD(a.session_date, INTERVAL 14 DAY) <= DATE '2026-11-29', IFNULL(w.cats_14d, []), NULL) AS label_categories_within_14d,
  IF(DATE_ADD(a.session_date, INTERVAL 30 DAY) <= DATE '2026-11-29', IFNULL(w.cats_30d, []), NULL) AS label_categories_within_30d,
  IF(DATE_ADD(a.session_date, INTERVAL 14 DAY) <= DATE '2026-11-29', IFNULL(w.units_14d, 0), NULL) AS label_units_within_14d,
  IF(DATE_ADD(a.session_date, INTERVAL 30 DAY) <= DATE '2026-11-29', IFNULL(w.units_30d, 0), NULL) AS label_units_within_30d,
  IF(DATE_ADD(a.session_date, INTERVAL 14 DAY) <= DATE '2026-11-29', ROUND(IFNULL(w.spend_14d, 0), 2), NULL) AS label_spend_within_14d,
  IF(DATE_ADD(a.session_date, INTERVAL 30 DAY) <= DATE '2026-11-29', ROUND(IFNULL(w.spend_30d, 0), 2), NULL) AS label_spend_within_30d
FROM anchors a LEFT JOIN win w USING (customer_id, session_start)
WHERE a.session_date BETWEEN DATE '2026-03-01' AND DATE '2026-03-07'
)
SELECT ROUND(COUNT(*),-2) sessions, ROUND(COUNT(DISTINCT customer_id),-2) cust, ROUND(AVG(IF(label_next_basket_items IS NULL,1,0)),4) next_null, ROUND(AVG(ARRAY_LENGTH(label_items_within_30d)),1) items30, ROUND(AVG(ARRAY_LENGTH(label_next_basket_items)),1) nb_items, ROUND(AVG(IF(ARRAY_LENGTH(label_items_within_14d)=0,1,0)),4) empty14, APPROX_QUANTILES(label_hours_to_next_session, 4) h_q FROM q
