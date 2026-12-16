-- buckets: 0-9
-- Open, click and unsubscribe per send, within 2 and 7 days. Source window 2025-12-01 to 2026-05-15 only.
-- Position = one crm_sends_v1 row (send_date, channel, message_id, campaign_send_log_id). Bridge to activity:
--   same channel + message_id + campaign_send_log_id. Human open = open_rows minus machine_open_row_count > 0.
-- Window: lag 0 .. N days (send day INCLUDED; about 70 in 100 human email opens happen on the send day, measured).
--   Set 0 = 1 to follow the "send day excluded" rule instead. Closed when send_date + N <= DATE '2026-05-15'.
-- Params: DATE '2026-03-01', DATE '2026-03-01', DATE '2026-05-15' (DATE '2026-05-15' today), 0 (INT64, default 0).
-- crm tables carry no bucket; the roster below limits the run to the chosen buckets.
WITH roster AS (
  SELECT DISTINCT customer_id, customer_bucket
  FROM `wmt-rev-cdi-prod.campaign_features_level_1.customer_day_rows_v2`
  WHERE customer_bucket BETWEEN 0 AND 9
),
sends AS (
  SELECT s.customer_id, r.customer_bucket, s.send_date, s.channel, s.message_id, s.campaign_send_log_id
  FROM `wmt-rev-cdi-prod.campaign_raw.crm_sends_v1` s JOIN roster r USING (customer_id)
  WHERE s.send_date BETWEEN DATE '2026-03-01' AND DATE '2026-03-01'
),
act AS (
  SELECT activity_date, channel, message_id, campaign_send_log_id,
    SUM(open_rows - IFNULL(machine_open_row_count, 0)) AS human_opens, SUM(click_rows) AS clicks,
    SUM(unsubscribe_rows) AS unsubs
  FROM `wmt-rev-cdi-prod.campaign_raw.crm_activity_daily_v1`
  WHERE activity_date BETWEEN DATE '2026-03-01' AND LEAST(DATE_ADD(DATE '2026-03-01', INTERVAL 7 DAY), DATE '2026-05-15')
  GROUP BY 1, 2, 3, 4
),
j AS (
  SELECT s.campaign_send_log_id, s.message_id, s.channel,
    MAX(IF(DATE_DIFF(a.activity_date, s.send_date, DAY) <= 2 AND a.human_opens > 0, 1, 0)) AS open2,
    MAX(IF(a.human_opens > 0, 1, 0)) AS open7,
    MAX(IF(DATE_DIFF(a.activity_date, s.send_date, DAY) <= 2 AND a.clicks > 0, 1, 0)) AS click2,
    MAX(IF(a.clicks > 0, 1, 0)) AS click7,
    MAX(IF(DATE_DIFF(a.activity_date, s.send_date, DAY) <= 2 AND a.unsubs > 0, 1, 0)) AS unsub2,
    MAX(IF(a.unsubs > 0, 1, 0)) AS unsub7
  FROM sends s JOIN act a
    ON a.campaign_send_log_id = s.campaign_send_log_id AND a.message_id = s.message_id AND a.channel = s.channel
   AND DATE_DIFF(a.activity_date, s.send_date, DAY) BETWEEN 0 AND 7
  GROUP BY 1, 2, 3
)
SELECT s.customer_id, s.customer_bucket, s.send_date AS anchor_date, 'send' AS anchor_type, s.channel, s.message_id,
  s.campaign_send_log_id,
  IF(DATE_ADD(s.send_date, INTERVAL 2 DAY) <= DATE '2026-05-15', IFNULL(j.open2, 0), NULL) AS label_campaign_open_within_2d,
  IF(DATE_ADD(s.send_date, INTERVAL 7 DAY) <= DATE '2026-05-15', IFNULL(j.open7, 0), NULL) AS label_campaign_open_within_7d,
  IF(DATE_ADD(s.send_date, INTERVAL 2 DAY) <= DATE '2026-05-15', IFNULL(j.click2, 0), NULL) AS label_campaign_click_within_2d,
  IF(DATE_ADD(s.send_date, INTERVAL 7 DAY) <= DATE '2026-05-15', IFNULL(j.click7, 0), NULL) AS label_campaign_click_within_7d,
  IF(DATE_ADD(s.send_date, INTERVAL 2 DAY) <= DATE '2026-05-15', IFNULL(j.unsub2, 0), NULL) AS label_campaign_unsubscribe_within_2d,
  IF(DATE_ADD(s.send_date, INTERVAL 7 DAY) <= DATE '2026-05-15', IFNULL(j.unsub7, 0), NULL) AS label_campaign_unsubscribe_within_7d
FROM sends s LEFT JOIN j USING (campaign_send_log_id, message_id, channel)
