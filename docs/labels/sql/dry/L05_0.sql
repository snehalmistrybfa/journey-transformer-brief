-- buckets: 0-9
-- Campaign outcome per send (every send, not the capped sample): any order, gross spend, net spend within 14 and 30 days.
-- Position = (customer_id, send_date, channel, message_id). Window [send_date+1, send_date+N]; the send day is excluded.
-- Params: DATE '2026-03-01', DATE '2026-03-01' (send dates), DATE '2026-11-29' (last built activity day), DATE '2026-08-31' (DATE '2026-08-31').
-- Order day rule (campaign_outcomes v2/v6): an 'all' row with trips > 0 AND spend > 0.
WITH sends AS (
  SELECT customer_id, customer_bucket, send_date, channel, message_id, SUM(send_rows) AS send_rows
  FROM `wmt-rev-cdi-prod.campaign_raw.campaign_send_history_v3`
  WHERE cut_date = DATE '2026-08-31' AND customer_bucket BETWEEN 0 AND 9 AND send_date BETWEEN DATE '2026-03-01' AND DATE '2026-03-01'
  GROUP BY 1, 2, 3, 4, 5
),
days AS (
  SELECT customer_id, event_date, MAX(IF(trips > 0 AND spend > 0, 1, 0)) AS order_day, SUM(spend) AS spend,
         SUM(spend + IFNULL(return_amount, 0)) AS net_spend
  FROM `wmt-rev-cdi-prod.campaign_features_level_1.daily_customer_category_activity_v1`
  WHERE customer_bucket BETWEEN 0 AND 9 AND hierarchy_level = 'all'
    AND event_date BETWEEN DATE_ADD(DATE '2026-03-01', INTERVAL 1 DAY) AND LEAST(DATE_ADD(DATE '2026-03-01', INTERVAL 30 DAY), DATE '2026-11-29')
  GROUP BY 1, 2
),
cust_days AS (SELECT DISTINCT customer_id, send_date FROM sends),
per_day AS (   -- one join per customer and send day; all sends of that day share the outcome (no credit split)
  SELECT c.customer_id, c.send_date,
    MAX(IF(DATE_DIFF(d.event_date, c.send_date, DAY) <= 14, d.order_day, 0)) AS o14, MAX(d.order_day) AS o30,
    SUM(IF(DATE_DIFF(d.event_date, c.send_date, DAY) <= 14, d.spend, 0)) AS s14, SUM(d.spend) AS s30,
    SUM(IF(DATE_DIFF(d.event_date, c.send_date, DAY) <= 14, d.net_spend, 0)) AS n14, SUM(d.net_spend) AS n30
  FROM cust_days c JOIN days d
    ON d.customer_id = c.customer_id
   AND d.event_date BETWEEN DATE_ADD(c.send_date, INTERVAL 1 DAY) AND DATE_ADD(c.send_date, INTERVAL 30 DAY)
  GROUP BY 1, 2
)
SELECT s.customer_id, s.customer_bucket, s.send_date AS anchor_date, 'send' AS anchor_type, s.channel, s.message_id,
  IF(DATE_ADD(s.send_date, INTERVAL 14 DAY) <= DATE '2026-11-29', IFNULL(p.o14, 0), NULL) AS label_any_order_within_14d,
  IF(DATE_ADD(s.send_date, INTERVAL 30 DAY) <= DATE '2026-11-29', IFNULL(p.o30, 0), NULL) AS label_any_order_within_30d,
  IF(DATE_ADD(s.send_date, INTERVAL 14 DAY) <= DATE '2026-11-29', ROUND(IFNULL(p.s14, 0), 2), NULL) AS label_overall_spend_within_14d,
  IF(DATE_ADD(s.send_date, INTERVAL 30 DAY) <= DATE '2026-11-29', ROUND(IFNULL(p.s30, 0), 2), NULL) AS label_overall_spend_within_30d,
  IF(DATE_ADD(s.send_date, INTERVAL 14 DAY) <= DATE '2026-11-29', ROUND(IFNULL(p.n14, 0), 2), NULL) AS label_overall_net_spend_within_14d,
  IF(DATE_ADD(s.send_date, INTERVAL 30 DAY) <= DATE '2026-11-29', ROUND(IFNULL(p.n30, 0), 2), NULL) AS label_overall_net_spend_within_30d
FROM sends s LEFT JOIN per_day p USING (customer_id, send_date)
