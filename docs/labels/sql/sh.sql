-- buckets: 0-9
SELECT cut_date, channel, MIN(send_date) a, MAX(send_date) b, ROUND(COUNT(*)/1e6,1) AS rows_m, COUNT(DISTINCT send_date) AS days
FROM `wmt-rev-cdi-prod.campaign_raw.campaign_send_history_v3`
WHERE customer_bucket BETWEEN 0 AND 9 GROUP BY 1,2 ORDER BY 1,2
