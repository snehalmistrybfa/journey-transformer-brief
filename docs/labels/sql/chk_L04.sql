-- buckets: 0-9
WITH q AS (
-- Walmart+ paid sign-up PROXY within 30 and 91 days, per sampled anchor day. label_source = 'proxy'.
-- Source: online_fulfilment_lines_with_health_v1.walmart_plus_status per online order ('PAID', 'TRIAL', NULL = not member).
-- Eligible at d: at least one online order in [d-90, d-1] and none of them 'PAID' (status known and not paid).
-- Label 1 = an online order with status 'PAID' in [d+1, d+N]; 0 = closed window without one. NULL if not eligible or open.
-- Params: DATE '2026-03-01', DATE '2026-03-31', DATE '2026-11-29', DATE '2025-09-01' (DATE '2025-09-01').
WITH anchors AS (
  SELECT customer_id, customer_bucket, anchor_date, anchor_id
  FROM `wmt-rev-cdi-prod.campaign_features_level_1.customer_day_rows_v2`
  WHERE customer_bucket BETWEEN 0 AND 9 AND anchor_date BETWEEN DATE '2026-03-01' AND DATE '2026-03-31'
),
orders AS (
  SELECT customer_id, visit_date, MAX(IF(walmart_plus_status = 'PAID', 1, 0)) AS paid
  FROM `wmt-rev-cdi-prod.campaign_raw.online_fulfilment_lines_with_health_v1`
  WHERE customer_bucket BETWEEN 0 AND 9
    AND visit_date BETWEEN GREATEST(DATE_SUB(DATE '2026-03-01', INTERVAL 90 DAY), DATE '2025-09-01')
                       AND LEAST(DATE_ADD(DATE '2026-03-31', INTERVAL 91 DAY), DATE '2026-11-29')
  GROUP BY 1, 2
),
j AS (
  SELECT a.customer_id, a.anchor_date,
    COUNTIF(o.visit_date < a.anchor_date) AS prior_order_days,
    MAX(IF(o.visit_date < a.anchor_date, o.paid, 0)) AS prior_paid,
    MAX(IF(o.visit_date > a.anchor_date AND DATE_DIFF(o.visit_date, a.anchor_date, DAY) <= 30, o.paid, 0)) AS paid_30,
    MAX(IF(o.visit_date > a.anchor_date, o.paid, 0)) AS paid_91
  FROM anchors a LEFT JOIN orders o
    ON o.customer_id = a.customer_id
   AND o.visit_date BETWEEN DATE_SUB(a.anchor_date, INTERVAL 90 DAY) AND DATE_ADD(a.anchor_date, INTERVAL 91 DAY)
  GROUP BY 1, 2
)
SELECT a.customer_id, a.customer_bucket, a.anchor_date, a.anchor_id, 'proxy' AS label_source,
  (j.prior_order_days > 0 AND j.prior_paid = 0 AND DATE_SUB(a.anchor_date, INTERVAL 90 DAY) >= DATE '2025-09-01') AS walmart_plus_proxy_eligible,
  IF(j.prior_order_days > 0 AND j.prior_paid = 0 AND DATE_SUB(a.anchor_date, INTERVAL 90 DAY) >= DATE '2025-09-01'
     AND DATE_ADD(a.anchor_date, INTERVAL 30 DAY) <= DATE '2026-11-29', j.paid_30, NULL) AS label_walmart_plus_paid_signup_within_30d,
  IF(j.prior_order_days > 0 AND j.prior_paid = 0 AND DATE_SUB(a.anchor_date, INTERVAL 90 DAY) >= DATE '2025-09-01'
     AND DATE_ADD(a.anchor_date, INTERVAL 91 DAY) <= DATE '2026-11-29', j.paid_91, NULL) AS label_walmart_plus_paid_signup_within_91d
FROM anchors a JOIN j USING (customer_id, anchor_date)
)
SELECT walmart_plus_proxy_eligible e, label_walmart_plus_paid_signup_within_30d l30, label_walmart_plus_paid_signup_within_91d l91, ROUND(COUNT(*),-2) n FROM q GROUP BY 1,2,3 HAVING COUNT(DISTINCT customer_id)>=50 ORDER BY 1,2,3
