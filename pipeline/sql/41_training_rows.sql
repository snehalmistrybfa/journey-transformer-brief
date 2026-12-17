-- buckets: 0-9,20-119
-- Step: training_rows -> campaign_training.journey_training_rows_v1
--
-- The events joined to every label, with the split written into the row.
-- This is the table the model reads. Nothing downstream needs to join anything.
--
-- The split comes from the customer bucket and nowhere else. The model never chooses a
-- split, and no code may re-derive one: it reads this column. Buckets 10-19 and 160-179
-- are never read here or anywhere.
--
--   train       0-4, 20-99
--   early_stop  5-6
--   tune        7-8
--   calibrate   9
--   (100-119 is the item pool and 120-159 the journey pool; neither is training data)
--
-- A label is NULL when its window reaches past the last day of usable data. NULL means
-- "we cannot know yet", and a NULL label must be dropped from that head's loss, never
-- read as a no. label_horizon_ok_* says which heads are usable on each row.
--
-- Cannot be checked by dry run until the event stream and the label tables exist.
--
-- Params: @from, @to (anchor range), @data_end (last day of usable data).

WITH events AS (
  SELECT event_date AS anchor_date, customer_id, customer_bucket, event_kind,
         purchase_coverage, browse_coverage, t52_coverage, t52_snapshot_age_days
  FROM `wmt-rev-cdi-prod.campaign_training.journey_event_stream_v1`
  WHERE event_date BETWEEN @from AND @to
)

SELECT
  e.anchor_date,
  e.customer_id,
  e.customer_bucket,
  e.event_kind,

  CASE
    WHEN e.customer_bucket BETWEEN  0 AND   4 THEN 'train'
    WHEN e.customer_bucket BETWEEN 20 AND  99 THEN 'train'
    WHEN e.customer_bucket BETWEEN  5 AND   6 THEN 'early_stop'
    WHEN e.customer_bucket BETWEEN  7 AND   8 THEN 'tune'
    WHEN e.customer_bucket =  9               THEN 'calibrate'
  END AS split,

  e.purchase_coverage,
  e.browse_coverage,
  e.t52_coverage,
  e.t52_snapshot_age_days,

  -- labels. Each is NULL when its window has not closed yet.
  atc.added_to_cart_1d,
  atc.added_to_cart_7d,
  atc.added_to_cart_14d,
  atc.added_to_cart_30d,
  np.bought_within_14d,
  np.bought_within_30d,
  np.days_to_next_purchase,
  sp.spend_30d,
  sp.spend_91d,
  sm.stage_move_30d,
  sm.stage_move_91d,
  wp.walmart_plus_signup_30d,
  wp.walmart_plus_signup_91d,

  -- which heads may be trained on this row
  DATE_ADD(e.anchor_date, INTERVAL  7 DAY) <= @data_end AS label_horizon_ok_7d,
  DATE_ADD(e.anchor_date, INTERVAL 14 DAY) <= @data_end AS label_horizon_ok_14d,
  DATE_ADD(e.anchor_date, INTERVAL 30 DAY) <= @data_end AS label_horizon_ok_30d,
  DATE_ADD(e.anchor_date, INTERVAL 91 DAY) <= @data_end AS label_horizon_ok_91d
FROM events AS e
LEFT JOIN `wmt-rev-cdi-prod.campaign_labels.customer_day_add_to_cart_outcomes_v1` AS atc
       ON atc.customer_id = e.customer_id AND atc.anchor_date = e.anchor_date
LEFT JOIN `wmt-rev-cdi-prod.campaign_labels.customer_day_outcomes_v4` AS np
       ON np.customer_id = e.customer_id AND np.anchor_date = e.anchor_date
LEFT JOIN `wmt-rev-cdi-prod.campaign_labels.customer_day_spend_outcomes_v3` AS sp
       ON sp.customer_id = e.customer_id AND sp.anchor_date = e.anchor_date
LEFT JOIN `wmt-rev-cdi-prod.campaign_labels.customer_day_stage_outcomes_v4` AS sm
       ON sm.customer_id = e.customer_id AND sm.anchor_date = e.anchor_date
LEFT JOIN `wmt-rev-cdi-prod.campaign_labels.customer_day_walmart_plus_signup_outcomes_v3` AS wp
       ON wp.customer_id = e.customer_id AND wp.anchor_date = e.anchor_date
WHERE e.customer_bucket BETWEEN 0 AND 9
   OR e.customer_bucket BETWEEN 20 AND 119
