-- buckets: 0-9
WITH c AS (SELECT DISTINCT customer_id FROM `wmt-rev-cdi-prod.campaign_features_level_1.daily_customer_trips_v1`
           WHERE customer_bucket BETWEEN 0 AND 9 AND event_date BETWEEN '2026-01-01' AND '2026-01-31')
SELECT channel, LEAST(response_days, 8) AS resp_days_capped,
  ROUND(COUNT(*), -2) AS sends_r,
  ROUND(AVG(CAST(opened AS INT64)),4) AS open_rate, ROUND(AVG(CAST(machine_opened AS INT64)),4) AS mopen_rate,
  ROUND(AVG(CAST(clicked AS INT64)),4) AS click_rate, ROUND(AVG(CAST(unsubscribed AS INT64)),5) AS unsub_rate
FROM `wmt-rev-cdi-prod.campaign_raw.crm_sends_v1` s JOIN c USING (customer_id)
WHERE s.send_date BETWEEN '2026-02-01' AND '2026-02-28'
GROUP BY 1,2 HAVING COUNT(DISTINCT s.customer_id) >= 50 ORDER BY 1,2
