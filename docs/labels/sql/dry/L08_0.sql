-- buckets: 0-9
-- Optional add-to-cart head (off by default). daily_customer_browsing_v4 has ONLY hierarchy_level = 'site' rows (measured),
-- so the label is a site-level count, not per category. Position = any position day d; window [d+1, d+7].
-- Two cut copies exist (c0531 to 2026-05-31, c0831 to 2026-08-31); read one cut only ('c0831' = 'c0831').
-- Params: DATE '2026-03-01', DATE '2026-03-01', DATE '2026-08-31' (DATE '2026-08-31'), 'c0831'.
-- Anchors here are the sampled days; the loader can join the same daily facts to session positions.
WITH anchors AS (
  SELECT customer_id, customer_bucket, anchor_date, anchor_id
  FROM `wmt-rev-cdi-prod.campaign_features_level_1.customer_day_rows_v2`
  WHERE customer_bucket BETWEEN 0 AND 9 AND anchor_date BETWEEN DATE '2026-03-01' AND DATE '2026-03-01'
),
b AS (
  SELECT customer_id, event_date, SUM(add_to_cart_count) AS atc
  FROM `wmt-rev-cdi-prod.campaign_features_level_1.daily_customer_browsing_v4`
  WHERE cut_id = 'c0831' AND customer_bucket BETWEEN 0 AND 9 AND hierarchy_level = 'site'
    AND event_date BETWEEN DATE_ADD(DATE '2026-03-01', INTERVAL 1 DAY) AND LEAST(DATE_ADD(DATE '2026-03-01', INTERVAL 7 DAY), DATE '2026-08-31')
  GROUP BY 1, 2
)
SELECT a.customer_id, a.customer_bucket, a.anchor_date, a.anchor_id,
  IF(DATE_ADD(a.anchor_date, INTERVAL 7 DAY) <= DATE '2026-08-31' AND a.anchor_date >= DATE '2025-07-31',
     IFNULL(SUM(b.atc), 0), NULL) AS label_site_add_to_cart_count_within_7d
FROM anchors a LEFT JOIN b ON b.customer_id = a.customer_id
  AND b.event_date BETWEEN DATE_ADD(a.anchor_date, INTERVAL 1 DAY) AND DATE_ADD(a.anchor_date, INTERVAL 7 DAY)
GROUP BY 1, 2, 3, 4
