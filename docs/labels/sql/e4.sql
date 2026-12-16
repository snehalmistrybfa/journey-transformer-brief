-- buckets: 0-9
SELECT 'daily_customer_activity_with_health_v1', MIN(visit_date), MAX(visit_date) FROM `wmt-rev-cdi-prod.campaign_features_level_1.daily_customer_activity_with_health_v1` WHERE customer_bucket BETWEEN 0 AND 9
