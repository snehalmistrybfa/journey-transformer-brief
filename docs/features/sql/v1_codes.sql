-- buckets: 0-9
WITH ool AS (SELECT customer_id, visit_date, platform_type, app_type, marketing_vehicle, fulfillment_method, CAST(fulfillment_type_id AS STRING) AS fti, channel, brand_type FROM `wmt-rev-cdi-prod.campaign_raw.online_order_lines_with_health_v1` WHERE customer_bucket BETWEEN 0 AND 9),
sol AS (SELECT customer_id, visit_date, channel, fulfillment_method, brand_type FROM `wmt-rev-cdi-prod.campaign_raw.store_order_lines_with_health_v1` WHERE customer_bucket BETWEEN 0 AND 9),
fl AS (SELECT customer_id, visit_date, walmart_plus_status, platform_type_bucketed, fulfillment_level_1, fulfillment_level_2 FROM `wmt-rev-cdi-prod.campaign_raw.online_fulfilment_lines_with_health_v1` WHERE customer_bucket BETWEEN 0 AND 9),
pl AS (SELECT customer_id, visit_date, channel, fulfillment_method, line_source FROM `wmt-rev-cdi-prod.campaign_raw.purchase_lines_with_health_v1` WHERE customer_bucket BETWEEN 0 AND 9),
u AS (
  SELECT 'ool.platform_type' f, platform_type v, customer_id, visit_date FROM ool UNION ALL
  SELECT 'ool.app_type', app_type, customer_id, visit_date FROM ool UNION ALL
  SELECT 'ool.marketing_vehicle', marketing_vehicle, customer_id, visit_date FROM ool UNION ALL
  SELECT 'ool.fulfillment_method', fulfillment_method, customer_id, visit_date FROM ool UNION ALL
  SELECT 'ool.fulfillment_type_id', fti, customer_id, visit_date FROM ool UNION ALL
  SELECT 'ool.channel', channel, customer_id, visit_date FROM ool UNION ALL
  SELECT 'ool.brand_type', brand_type, customer_id, visit_date FROM ool UNION ALL
  SELECT 'sol.channel', channel, customer_id, visit_date FROM sol UNION ALL
  SELECT 'sol.fulfillment_method', fulfillment_method, customer_id, visit_date FROM sol UNION ALL
  SELECT 'sol.brand_type', brand_type, customer_id, visit_date FROM sol UNION ALL
  SELECT 'fl.walmart_plus_status', walmart_plus_status, customer_id, visit_date FROM fl UNION ALL
  SELECT 'fl.platform_type_bucketed', platform_type_bucketed, customer_id, visit_date FROM fl UNION ALL
  SELECT 'fl.fulfillment_level_1', fulfillment_level_1, customer_id, visit_date FROM fl UNION ALL
  SELECT 'fl.fulfillment_level_2', fulfillment_level_2, customer_id, visit_date FROM fl UNION ALL
  SELECT 'pl.channel', channel, customer_id, visit_date FROM pl UNION ALL
  SELECT 'pl.fulfillment_method', fulfillment_method, customer_id, visit_date FROM pl UNION ALL
  SELECT 'pl.line_source', line_source, customer_id, visit_date FROM pl)
SELECT f, v, ROUND(COUNT(*),-2) AS line_rows, ROUND(COUNT(DISTINCT customer_id),-2) AS customers, MIN(visit_date) AS first_d, MAX(visit_date) AS last_d
FROM u GROUP BY f, v HAVING COUNT(DISTINCT customer_id) >= 50 ORDER BY f, line_rows DESC
