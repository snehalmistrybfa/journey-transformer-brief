-- buckets: 0-9
SELECT 'purchase_lines_with_health_v1' t, MIN(visit_date) a, MAX(visit_date) b FROM `wmt-rev-cdi-prod.campaign_raw.purchase_lines_with_health_v1` WHERE customer_bucket BETWEEN 0 AND 9 AND month >= '2024-06-01'
