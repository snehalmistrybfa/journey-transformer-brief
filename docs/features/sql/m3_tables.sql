-- buckets: none
SELECT table_schema, table_name, table_type, DATE(creation_time) AS created
FROM `wmt-rev-cdi-prod`.`region-us`.INFORMATION_SCHEMA.TABLES
WHERE REGEXP_CONTAINS(table_name, r'(price_state|deal_share|geo_keys|item_attr|popularity|svd|camp_labels|llm_labels|weekly_price|price_position|repeat_buy|spend_history|same_period|own_item|item_profile_item|scores|cds_ext|pspc|hier_canon|item_omni|dim_item|track_snap|push_optin|customer_day_rows|level_cutoffs|spend_levels|browse|order_cmpgn|order_campaign|visit_cmpgn|line_summary|clickstream|session_stats)')
  AND table_schema IN ('campaign_raw','campaign_features_level_1','campaign_features_level_2','campaign_labels','campaign_training','persona_labeling_campaign','persona_labeling_scratch','cdi_anallytics_ms','spark_hive_access_scratch')
ORDER BY 2,1
