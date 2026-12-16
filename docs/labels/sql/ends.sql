-- buckets: 0-9
SELECT 'purchase_lines_with_health_v1' t, MIN(visit_date) a, MAX(visit_date) b FROM `wmt-rev-cdi-prod.campaign_raw.purchase_lines_with_health_v1` WHERE customer_bucket BETWEEN 0 AND 9 AND month >= '2024-06-01'
UNION ALL SELECT 'purchase_lines_health_free_v1', MIN(visit_date), MAX(visit_date) FROM `wmt-rev-cdi-prod.campaign_raw.purchase_lines_health_free_v1` WHERE customer_bucket BETWEEN 0 AND 9 AND month >= '2024-06-01'
UNION ALL SELECT 'campaign_sends_v5', MIN(send_date), MAX(send_date) FROM `wmt-rev-cdi-prod.campaign_features_level_1.campaign_sends_v5` WHERE customer_bucket BETWEEN 0 AND 9
UNION ALL SELECT 'daily_customer_activity_with_health_v1', MIN(visit_date), MAX(visit_date) FROM `wmt-rev-cdi-prod.campaign_features_level_1.daily_customer_activity_with_health_v1` WHERE customer_bucket BETWEEN 0 AND 9
UNION ALL SELECT 'category_activity_all', MIN(event_date), MAX(event_date) FROM `wmt-rev-cdi-prod.campaign_features_level_1.daily_customer_category_activity_v1` WHERE customer_bucket BETWEEN 0 AND 9 AND hierarchy_level='all'
