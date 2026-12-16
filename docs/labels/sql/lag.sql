-- buckets: 0-9
WITH c AS (SELECT DISTINCT customer_id FROM `wmt-rev-cdi-prod.campaign_features_level_1.daily_customer_trips_v1`
           WHERE customer_bucket BETWEEN 0 AND 9 AND event_date BETWEEN '2026-01-01' AND '2026-01-31'),
s AS (SELECT s.send_date, s.channel, s.campaign_send_log_id, s.message_id, s.customer_id
      FROM `wmt-rev-cdi-prod.campaign_raw.crm_sends_v1` s JOIN c USING (customer_id)
      WHERE s.send_date = '2026-02-03'),
a AS (SELECT activity_date, channel, campaign_send_log_id, message_id, customer_id,
             open_rows - COALESCE(machine_open_row_count,0) AS human_opens, machine_open_row_count, click_rows, unsubscribe_rows
      FROM `wmt-rev-cdi-prod.campaign_raw.crm_activity_daily_v1`
      WHERE activity_date BETWEEN '2026-02-03' AND '2026-02-10')
SELECT s.channel, DATE_DIFF(a.activity_date, s.send_date, DAY) AS lag_days,
  ROUND(COUNTIF(a.human_opens > 0), -2) AS human_open_r, ROUND(COUNTIF(a.machine_open_row_count > 0), -2) AS machine_open_r,
  ROUND(COUNTIF(a.click_rows > 0), -2) AS click_r, ROUND(COUNTIF(a.unsubscribe_rows > 0), -2) AS unsub_r,
  ROUND(COUNT(DISTINCT s.campaign_send_log_id), -2) AS sends_r
FROM s JOIN a ON a.campaign_send_log_id = s.campaign_send_log_id AND a.message_id = s.message_id AND a.channel = s.channel
GROUP BY 1,2 HAVING COUNT(DISTINCT s.customer_id) >= 50 ORDER BY 1,2
