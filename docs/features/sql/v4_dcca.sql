-- buckets: 0-9
SELECT hierarchy_level, MIN(event_date) first_d, MAX(event_date) last_d, ROUND(COUNT(DISTINCT customer_id),-2) customers, ROUND(COUNT(DISTINCT hierarchy_node_id),0) nodes,
  COUNTIF(deal_spend > 0) deal_rows, COUNTIF(return_amount < 0) neg_return_rows, COUNTIF(return_amount > 0) pos_return_rows
FROM `wmt-rev-cdi-prod.campaign_features_level_1.daily_customer_category_activity_v1`
WHERE customer_bucket BETWEEN 0 AND 9 GROUP BY 1
