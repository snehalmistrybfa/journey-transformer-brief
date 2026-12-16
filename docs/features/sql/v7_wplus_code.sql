-- buckets: 0-9
WITH s AS (SELECT customer_id, customer_walmart_plus_membership_code AS code FROM `wmt-rev-cdi-prod.campaign_raw.customer_track_snapshot_v1`
  WHERE snapshot_end_dt = '2026-01-30' AND MOD(ABS(FARM_FINGERPRINT(CAST(customer_id AS STRING))),1000) BETWEEN 0 AND 9),
o AS (SELECT customer_id, LOGICAL_OR(walmart_plus_status='PAID') any_paid, LOGICAL_OR(walmart_plus_status='TRIAL') any_trial, COUNT(DISTINCT group_order_number) orders
  FROM `wmt-rev-cdi-prod.campaign_raw.online_fulfilment_lines_with_health_v1` WHERE customer_bucket BETWEEN 0 AND 9 AND visit_date BETWEEN '2025-11-01' AND '2026-01-30' GROUP BY 1)
SELECT s.code, ROUND(COUNT(*),-2) customers, ROUND(COUNTIF(o.customer_id IS NOT NULL),-2) with_online_order,
  ROUND(SAFE_DIVIDE(COUNTIF(o.any_paid), COUNTIF(o.customer_id IS NOT NULL)),3) share_paid_orders, ROUND(SAFE_DIVIDE(COUNTIF(o.any_trial), COUNTIF(o.customer_id IS NOT NULL)),3) share_trial_orders
FROM s LEFT JOIN o USING (customer_id) GROUP BY 1 HAVING COUNT(*) >= 50 ORDER BY 1
