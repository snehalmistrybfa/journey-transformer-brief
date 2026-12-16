-- buckets: none
SELECT 'item_dim.source_channel' f, source_channel v, COUNT(*) n, CAST(MIN(built_date) AS STRING) a, CAST(MAX(built_date) AS STRING) b FROM `wmt-rev-cdi-prod.campaign_raw.item_dimension_with_health_v2` GROUP BY 1,2
UNION ALL SELECT 'item_dim.brand_type_filled', brand_type_filled, COUNT(*), NULL, NULL FROM `wmt-rev-cdi-prod.campaign_raw.item_dimension_with_health_v2` GROUP BY 1,2
UNION ALL SELECT 'weekly_price.channel', channel, COUNT(*), CAST(MIN(week_start) AS STRING), CAST(MAX(week_start) AS STRING) FROM `wmt-rev-cdi-prod.campaign_features_level_2.item_weekly_price_v1` GROUP BY 1,2
UNION ALL SELECT 'weekly_price.known_lag', CAST(DATE_DIFF(known_at, week_start, DAY) AS STRING), COUNT(*), NULL, NULL FROM `wmt-rev-cdi-prod.campaign_features_level_2.item_weekly_price_v1` GROUP BY 1,2
UNION ALL SELECT 'dept_cat_v2.campaign_type', campaign_type || '|' || map_version, COUNT(DISTINCT campaign_id), CAST(MIN(campaign_start) AS STRING), CAST(MAX(campaign_start) AS STRING) FROM `wmt-rev-cdi-prod.campaign_features_level_1.campaign_department_category_v2` GROUP BY 1,2
UNION ALL SELECT 'text_labels_v3.campaign_type', campaign_type, COUNT(DISTINCT campaign_id), NULL, NULL FROM `wmt-rev-cdi-prod.campaign_features_level_1.campaign_text_labels_v3` GROUP BY 1,2
UNION ALL SELECT 'hier_v1.level', hierarchy_level || '|' || taxonomy_version, COUNT(*), NULL, NULL FROM `wmt-rev-cdi-prod.campaign_features_level_1.category_hierarchy_v1` GROUP BY 1,2
UNION ALL SELECT 'pspc.time_period', CAST(time_period AS STRING), COUNT(*), NULL, NULL FROM `wmt-rev-cdi-prod.persona_labeling_scratch.cce_h04_u02_pspc_v1` GROUP BY 1,2
ORDER BY 1, 3 DESC
