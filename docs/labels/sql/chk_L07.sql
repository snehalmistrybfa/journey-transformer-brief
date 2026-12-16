-- buckets: 0-9
WITH q AS (
-- Open and click per customer, channel and send day (no single-send link), within 2 and 7 days. Source 2025-08-03 to 2026-10-31.
-- Position = (customer_id, channel, d) with send_messages > 0 on d. Label = any open_messages (clicks: click_messages) > 0
--   on days d + 0 .. d + N. This covers 15 months instead of 5.5; use it for the open/click heads, and L06 as the check.
-- Params: DATE '2026-03-01', DATE '2026-03-01', DATE '2026-10-31' (DATE '2026-10-31' today), 0 (INT64, default 0).
WITH roster AS (
  SELECT DISTINCT customer_id, customer_bucket
  FROM `wmt-rev-cdi-prod.campaign_features_level_1.customer_day_rows_v2`
  WHERE customer_bucket BETWEEN 0 AND 9
),
e AS (
  SELECT g.customer_id, r.customer_bucket, g.d, g.channel, g.send_messages, g.open_messages, g.click_messages
  FROM `wmt-rev-cdi-prod.campaign_raw.crm_engagement_daily_v1` g JOIN roster r USING (customer_id)
  WHERE g.d BETWEEN DATE '2026-03-01' AND LEAST(DATE_ADD(DATE '2026-03-01', INTERVAL 7 DAY), DATE '2026-10-31')
),
anchors AS (SELECT customer_id, customer_bucket, d AS anchor_date, channel, send_messages FROM e
            WHERE send_messages > 0 AND d BETWEEN DATE '2026-03-01' AND DATE '2026-03-01'),
j AS (
  SELECT a.customer_id, a.anchor_date, a.channel,
    MAX(IF(DATE_DIFF(e.d, a.anchor_date, DAY) <= 2 AND e.open_messages > 0, 1, 0)) AS open2, MAX(IF(e.open_messages > 0, 1, 0)) AS open7,
    MAX(IF(DATE_DIFF(e.d, a.anchor_date, DAY) <= 2 AND e.click_messages > 0, 1, 0)) AS click2, MAX(IF(e.click_messages > 0, 1, 0)) AS click7
  FROM anchors a JOIN e ON e.customer_id = a.customer_id AND e.channel = a.channel
   AND DATE_DIFF(e.d, a.anchor_date, DAY) BETWEEN 0 AND 7
  GROUP BY 1, 2, 3
)
SELECT a.customer_id, a.customer_bucket, a.anchor_date, 'send_day' AS anchor_type, a.channel, a.send_messages,
  IF(DATE_ADD(a.anchor_date, INTERVAL 2 DAY) <= DATE '2026-10-31', IFNULL(j.open2, 0), NULL) AS label_campaign_open_within_2d,
  IF(DATE_ADD(a.anchor_date, INTERVAL 7 DAY) <= DATE '2026-10-31', IFNULL(j.open7, 0), NULL) AS label_campaign_open_within_7d,
  IF(DATE_ADD(a.anchor_date, INTERVAL 2 DAY) <= DATE '2026-10-31', IFNULL(j.click2, 0), NULL) AS label_campaign_click_within_2d,
  IF(DATE_ADD(a.anchor_date, INTERVAL 7 DAY) <= DATE '2026-10-31', IFNULL(j.click7, 0), NULL) AS label_campaign_click_within_7d
FROM anchors a LEFT JOIN j USING (customer_id, anchor_date, channel)
)
SELECT channel, ROUND(COUNT(*),-2) n, ROUND(AVG(label_campaign_open_within_2d),4) o2, ROUND(AVG(label_campaign_open_within_7d),4) o7, ROUND(AVG(label_campaign_click_within_2d),4) c2, ROUND(AVG(label_campaign_click_within_7d),4) c7 FROM q GROUP BY 1 HAVING COUNT(DISTINCT customer_id)>=50
