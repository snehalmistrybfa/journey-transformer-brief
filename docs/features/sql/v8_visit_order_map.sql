-- buckets: 0-9
WITH m AS (SELECT pcid, cust_uniq_id FROM `wmt-rev-cdi-prod.persona_labeling_campaign.cce_idmap_precut_c0831_v1` WHERE bucket BETWEEN 0 AND 9),
v AS (SELECT mv, pg_cust_acct_id, visit_id FROM `wmt-rev-cdi-prod.persona_labeling_campaign.crm_visit_cmpgn_map_session_slim_copy_v1` WHERE dt = '2026-03-03'),
sm AS (SELECT pcid AS campaign_send_log_id, cust_uniq_id AS customer_id FROM `wmt-rev-cdi-prod.persona_labeling_campaign.cce_idmap_precut_c0831_v1` WHERE bucket BETWEEN 0 AND 9),
om AS (SELECT sales_order_number, customer_account_map_id FROM `wmt-rev-cdi-prod.campaign_raw.crm_order_campaign_map_v1` WHERE dt BETWEEN '2026-03-01' AND '2026-03-07'),
ol AS (SELECT DISTINCT group_order_number FROM `wmt-rev-cdi-prod.campaign_raw.online_order_lines_with_health_v1` WHERE customer_bucket BETWEEN 0 AND 9 AND visit_date BETWEEN '2026-02-25' AND '2026-03-07')
SELECT 'visit_mv' k, mv v, ROUND(COUNT(*),-2) n, ROUND(COUNT(DISTINCT pg_cust_acct_id),-2) ids, ROUND(COUNT(DISTINCT m.cust_uniq_id),-2) mapped_customers_0_9 FROM v LEFT JOIN m ON v.pg_cust_acct_id = m.pcid GROUP BY 1,2
UNION ALL SELECT 'order_map_sendlog', 'all', ROUND(COUNT(*),-2), ROUND(COUNT(DISTINCT om.customer_account_map_id),-2), ROUND(COUNT(DISTINCT sm.customer_id),-2) FROM om LEFT JOIN sm ON om.customer_account_map_id = sm.campaign_send_log_id GROUP BY 1,2
UNION ALL SELECT 'order_map_order', 'all', ROUND(COUNT(*),-2), ROUND(COUNT(DISTINCT om.sales_order_number),-2), ROUND(COUNT(DISTINCT ol.group_order_number),-2) FROM om LEFT JOIN ol ON om.sales_order_number = ol.group_order_number GROUP BY 1,2
