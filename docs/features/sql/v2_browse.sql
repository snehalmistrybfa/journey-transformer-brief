-- buckets: 0-9
SELECT cut_id, hierarchy_level, hierarchy_node_id = 'all' AS node_all, MIN(event_date) first_d, MAX(event_date) last_d,
  ROUND(COUNT(DISTINCT customer_id),-2) customers, ROUND(COUNT(*),-2) row_count, COUNTIF(sessions_email IS NOT NULL) email_nonnull, COUNTIF(add_to_cart_count > 0) atc_pos_rows
FROM `wmt-rev-cdi-prod.campaign_features_level_1.daily_customer_browsing_v4`
WHERE customer_bucket BETWEEN 0 AND 9 GROUP BY 1,2,3 HAVING COUNT(DISTINCT customer_id) >= 50
