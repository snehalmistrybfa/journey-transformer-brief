-- buckets: 0-9
SELECT anchor_type, anchor_year, MIN(anchor_date) AS first_d, MAX(anchor_date) AS last_d,
  ROUND(COUNT(*), -2) AS rows_r, ROUND(COUNT(DISTINCT customer_id), -2) AS cust_r,
  ROUND(COUNT(*)/COUNT(DISTINCT customer_id), 2) AS per_cust,
  ROUND(AVG(inverse_probability_weight), 2) AS avg_ipw,
  ROUND(AVG(walmart_plus_is_eligible), 3) AS wplus_elig
FROM `wmt-rev-cdi-prod.campaign_features_level_1.customer_day_rows_v2`
WHERE customer_bucket BETWEEN 0 AND 9
GROUP BY 1,2 HAVING COUNT(DISTINCT customer_id) >= 50 ORDER BY 1,2
