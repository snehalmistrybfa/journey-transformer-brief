-- buckets: 0-9
SELECT 'purchase_lines_health_free_v1', MIN(visit_date), MAX(visit_date) FROM `wmt-rev-cdi-prod.campaign_raw.purchase_lines_health_free_v1` WHERE customer_bucket BETWEEN 0 AND 9 AND month >= '2024-06-01'
