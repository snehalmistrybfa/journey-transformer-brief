-- buckets: none
SELECT table_schema, table_name, column_name, data_type
FROM `wmt-rev-cdi-prod.region-us.INFORMATION_SCHEMA.COLUMNS`
WHERE (table_schema = 'campaign_raw' AND table_name IN ('crm_engagement_daily_v1', 'purchase_lines_with_health_v1'))
   OR (table_schema = 'campaign_features_level_1' AND table_name IN ('daily_customer_category_activity_v1'))
