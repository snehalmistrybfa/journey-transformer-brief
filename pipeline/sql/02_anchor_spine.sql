-- buckets: 0-9,20-119,120-159
-- Step: anchor_spine -> campaign_training.anchor_spine_v1
--
-- The time axis. One row per pool customer per anchor day, and nothing else.
--
-- This is the table every feature and every label joins to. They all share the same two
-- key columns, customer_id and anchor_date, so any feature table can be joined to any
-- label table without anyone working out what a row means first.
--
-- Why have it at all, rather than letting each feature pick its own dates:
--
--   - One place decides which days exist. If the calendar changes, it changes once.
--   - A customer with no activity still gets a row, so "we looked and saw nothing" is
--     a row with coverage flags, not a missing row that silently drops the customer.
--   - Every label window end is computed here, once, from the anchor. A label whose
--     window runs past the last day of data is marked here as not knowable, so no
--     downstream step has to remember the rule.
--
-- THE AS-OF RULE LIVES IN THIS TABLE. feature_cutoff_date is the last day a feature for
-- this anchor may read: the day BEFORE the anchor. Downstream steps take the cutoff from
-- here instead of each writing `DATE_SUB(anchor, INTERVAL 1 DAY)` and one of them getting
-- it wrong. A feature that reads the anchor day itself is reading the answer.
--
-- Params: @from, @to (DATE, the chunk of anchor_date to build), @as_of (the pool's
--         as-of date), @pool_size (5m, 10m or 20m), @data_end (last day of real data).

WITH anchors AS (
  SELECT anchor_date, anchor_year, anchor_type, anchor_name, dow,
         is_weekend, is_payday, is_snap_day, is_holiday_window, is_q4_ramp, is_dec_rush,
         sampling_prob
  FROM `wmt-rev-cdi-prod.persona_labeling_campaign.cce_anchor_calendar_v3`
  WHERE anchor_date BETWEEN @from AND @to
),

pool AS (
  SELECT
    customer_id, customer_bucket, split_role, stratum,
    tenure_band, send_band, channel_band,
    -- the pool size is a setting, so one table serves 5M, 10M and 20M runs
    CASE @pool_size WHEN '5m'  THEN in_pool_5m
                    WHEN '10m' THEN in_pool_10m
                    ELSE in_pool_20m END AS in_pool,
    CASE @pool_size WHEN '5m'  THEN weight_5m
                    WHEN '10m' THEN weight_10m
                    ELSE weight_20m END AS sample_weight
  FROM `wmt-rev-cdi-prod.campaign_features_level_1.customer_pool_v1`
  WHERE as_of_date = @as_of
    AND (customer_bucket BETWEEN 0 AND 9
      OR customer_bucket BETWEEN 20 AND 119
      OR customer_bucket BETWEEN 120 AND 159)
)

SELECT
  p.customer_id,
  a.anchor_date,
  p.customer_bucket,
  p.split_role,
  p.stratum,
  p.tenure_band,
  p.send_band,
  p.channel_band,
  p.sample_weight,
  @pool_size AS pool_size,

  -- the as-of rule, written once
  DATE_SUB(a.anchor_date, INTERVAL 1 DAY) AS feature_cutoff_date,

  a.anchor_year, a.anchor_type, a.anchor_name, a.dow,
  a.is_weekend, a.is_payday, a.is_snap_day, a.is_holiday_window,
  a.is_q4_ramp, a.is_dec_rush, a.sampling_prob,

  -- Where each label window ends, and whether we can know its answer yet. A window that
  -- reaches past the last day of data has no answer: the label is NULL and the row is
  -- dropped from that head's loss. It is never a no.
  DATE_ADD(a.anchor_date, INTERVAL 7 DAY)  AS label_end_7d,
  DATE_ADD(a.anchor_date, INTERVAL 14 DAY) AS label_end_14d,
  DATE_ADD(a.anchor_date, INTERVAL 30 DAY) AS label_end_30d,
  DATE_ADD(a.anchor_date, INTERVAL 91 DAY) AS label_end_91d,
  DATE_ADD(a.anchor_date, INTERVAL 7 DAY)  <= @data_end AS label_7d_is_knowable,
  DATE_ADD(a.anchor_date, INTERVAL 14 DAY) <= @data_end AS label_14d_is_knowable,
  DATE_ADD(a.anchor_date, INTERVAL 30 DAY) <= @data_end AS label_30d_is_knowable,
  DATE_ADD(a.anchor_date, INTERVAL 91 DAY) <= @data_end AS label_91d_is_knowable
FROM pool AS p
CROSS JOIN anchors AS a
WHERE p.in_pool
