-- buckets: 0-9
SELECT 'category_activity_all', MIN(event_date), MAX(event_date) FROM `wmt-rev-cdi-prod.campaign_features_level_1.daily_customer_category_activity_v1` WHERE customer_bucket BETWEEN 0 AND 9 AND hierarchy_level='all'
