-- buckets: 0-9
SELECT 'pl' t, is_return, is_health_line, SIGN(amount) sgn, SIGN(quantity) qsgn, ROUND(COUNT(*),-2) n_rows, ROUND(COUNT(DISTINCT customer_id),-2) customers, COUNTIF(visit_timestamp IS NULL) null_ts
FROM `wmt-rev-cdi-prod.campaign_raw.purchase_lines_with_health_v1` WHERE customer_bucket BETWEEN 0 AND 9 AND visit_date BETWEEN '2026-03-01' AND '2026-03-31'
GROUP BY 1,2,3,4,5 HAVING COUNT(DISTINCT customer_id) >= 50
UNION ALL SELECT 'cutoffs', NULL, NULL, NULL, NULL, COUNT(*), NULL, NULL FROM `wmt-rev-cdi-prod.campaign_features_level_1.customer_level_cutoffs_v2`
ORDER BY 1,2,3,4
