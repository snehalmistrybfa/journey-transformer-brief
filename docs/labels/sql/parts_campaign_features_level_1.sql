-- buckets: none
WITH p AS (
  SELECT table_schema, table_name, partition_id, total_rows, total_logical_bytes
  FROM `wmt-rev-cdi-prod.campaign_features_level_1.INFORMATION_SCHEMA.PARTITIONS`
  WHERE table_schema IN ('campaign_raw','campaign_features_level_1','campaign_labels')
    AND table_name IN ('purchase_lines_health_free_v1','purchase_lines_with_health_v1','purchase_lines_older_with_health_v1',
      'store_order_lines_with_health_v1','online_order_lines_with_health_v1','online_fulfilment_lines_with_health_v1',
      'crm_activity_daily_v1','crm_activity_slim_v1','crm_engagement_daily_v1','crm_unsubscribes_daily_v1','crm_sends_v1',
      'customer_track_snapshot_v1','campaign_send_history_v3','campaign_sends_v5','customer_day_rows_v2',
      'daily_customer_category_activity_v1','daily_customer_trips_v1','daily_customer_activity_with_health_v1',
      'daily_customer_browsing_v4','daily_customer_order_days_v3','daily_customer_push_optin_v1',
      'customer_day_outcomes_v3','customer_day_stage_outcomes_v3','campaign_outcomes_v3','crm_order_campaign_map_v1')
)
SELECT table_schema, table_name, COUNT(*) AS n_parts,
  MIN(IF(partition_id NOT IN ('__NULL__','__UNPARTITIONED__'), partition_id, NULL)) AS first_part,
  MAX(IF(partition_id NOT IN ('__NULL__','__UNPARTITIONED__'), partition_id, NULL)) AS last_part,
  ROUND(SUM(total_logical_bytes)/1e9,1) AS total_gb,
  ROUND(SUM(total_rows)/1e6,1) AS rows_m,
  ROUND(SUM(total_logical_bytes)/1e9/NULLIF(COUNT(*),0),2) AS gb_per_part
FROM p GROUP BY 1,2 ORDER BY 1,2
