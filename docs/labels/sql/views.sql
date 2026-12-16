-- buckets: none
SELECT table_schema, table_name, table_type FROM `wmt-rev-cdi-prod.campaign_raw.INFORMATION_SCHEMA.TABLES` WHERE table_name IN ('purchase_lines_with_health_v1','purchase_lines_health_free_v1')
UNION ALL SELECT table_schema, table_name, table_type FROM `wmt-rev-cdi-prod.campaign_features_level_1.INFORMATION_SCHEMA.TABLES` WHERE table_name IN ('customer_day_rows_v2','campaign_sends_v5','daily_customer_category_activity_v1','daily_customer_trips_v1','daily_customer_activity_with_health_v1','daily_customer_browsing_v4')
