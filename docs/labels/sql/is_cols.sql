-- buckets: none
SELECT table_schema, table_name, STRING_AGG(CONCAT(column_name,':',data_type), ', ' ORDER BY ordinal_position) AS cols
FROM `wmt-rev-cdi-prod.region-us.INFORMATION_SCHEMA.COLUMNS`
WHERE table_schema IN ('campaign_raw','campaign_features_level_1','campaign_labels')
  AND REGEXP_CONTAINS(table_name, r'^(purchase_lines|crm_|customer_track_snapshot|online_fulfilment|online_order_lines|store_order_lines|campaign_send|daily_customer|campaign_sends|customer_day|customer_level_cutoffs|campaign_outcomes|customer_geo)')
GROUP BY 1,2 ORDER BY 1,2
