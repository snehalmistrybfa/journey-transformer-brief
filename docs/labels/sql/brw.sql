-- buckets: 0-9
SELECT cut_id, hierarchy_level, MIN(event_date) a, MAX(event_date) b, ROUND(COUNT(*),-2) n, ROUND(SUM(add_to_cart_count),-2) atc, ROUND(COUNTIF(add_to_cart_count>0),-2) atc_rows
FROM `wmt-rev-cdi-prod.campaign_features_level_1.daily_customer_browsing_v4` WHERE customer_bucket BETWEEN 0 AND 9 GROUP BY 1,2 ORDER BY 1,2
