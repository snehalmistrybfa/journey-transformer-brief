-- buckets: none
SELECT 'order_map' src, campaign_marketing_vehicle v, MIN(dt) first_d, MAX(dt) last_d, ROUND(COUNT(*),-2) n FROM `wmt-rev-cdi-prod.campaign_raw.crm_order_campaign_map_v1` GROUP BY 1,2
UNION ALL SELECT 'visit_slim', mv, MIN(dt), MAX(dt), ROUND(COUNT(*),-2) FROM `wmt-rev-cdi-prod.persona_labeling_campaign.crm_visit_cmpgn_map_session_slim_copy_v1` GROUP BY 1,2
UNION ALL SELECT 'unsub_daily', channel, MIN(activity_date), MAX(activity_date), ROUND(COUNT(*),-2) FROM `wmt-rev-cdi-prod.campaign_raw.crm_unsubscribes_daily_v1` GROUP BY 1,2
UNION ALL SELECT 'pspc', CAST(time_period AS STRING), NULL, NULL, ROUND(COUNT(*),-2) FROM `wmt-rev-cdi-prod.persona_labeling_scratch.cce_h04_u02_pspc_v1` GROUP BY 1,2
UNION ALL SELECT 'clk_acc', PLTF_ID, MIN(EVENT_DT), MAX(EVENT_DT), COUNT(*) FROM `wmt-rev-cdi-prod.cdi_anallytics_ms.acc_page_clickstream` GROUP BY 1,2
UNION ALL SELECT 'clk_cpc', PLTF_ID, MIN(EVENT_DT), MAX(EVENT_DT), COUNT(*) FROM `wmt-rev-cdi-prod.cdi_anallytics_ms.cpc_clickstream` GROUP BY 1,2
ORDER BY 1,2
