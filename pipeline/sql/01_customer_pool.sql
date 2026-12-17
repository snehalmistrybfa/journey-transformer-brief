-- buckets: 0-9,20-119,120-159
-- Step: customer_pool -> campaign_features_level_1.customer_pool_v1
--
-- One row per customer, saying which pools they are in and what they are worth.
--
-- THE POOLS ARE NESTED. Every customer in the 5M pool is in the 10M pool, and every
-- customer in the 10M pool is in the 20M pool. That is not a convention we promise to
-- keep by hand: it falls out of how the pick works.
--
--   u       = a number between 0 and 1, fixed for a customer forever, from a hash of
--             their id. The same customer gets the same u on every rebuild.
--   in pool = u < rate(stratum, pool size)
--
-- Because rate(stratum, 5M) <= rate(stratum, 10M) <= rate(stratum, 20M) for every
-- stratum, widening the pool can only ever let more customers in. Nobody is dropped, so
-- features already built for the 5M pool stay valid when you grow to 10M. That is the
-- whole point of doing it this way: growing the pool is adding rows, never rebuilding.
--
-- WHY A HASH AND NOT RAND(): RAND() gives a different pool every run, so no table could
-- ever be rebuilt to match an older one. The hash makes the pool a function of the
-- customer id alone, so the same script on the same day gives the same pool, on any
-- machine, forever.
--
-- Rates come from the YAML, not from here, so the pool size is a setting and not a code
-- change. The defaults implement the owner's rule from SAMPLING_DESIGN_v2: oversample
-- the strata that moved, capped at three times, and leave the common strata alone.
--
-- Params: @as_of (DATE), and the per-stratum rates @rate_* for each pool size.

WITH strata AS (
  SELECT
    customer_id, customer_bucket, stratum, tenure_band, send_band, channel_band,
    level_h1, level_h2, trips_before_as_of, coverage_flag
  FROM `wmt-rev-cdi-prod.campaign_features_level_1.customer_strata_v1`
  WHERE as_of_date = @as_of
    AND (customer_bucket BETWEEN 0 AND 9
      OR customer_bucket BETWEEN 20 AND 119
      OR customer_bucket BETWEEN 120 AND 159)
),

-- The split a customer belongs to, read from the bucket and never chosen here.
-- Buckets 10-19 and 160-179 are not in the WHERE above, so they cannot appear at all.
roled AS (
  SELECT
    s.*,
    CASE
      WHEN customer_bucket BETWEEN 0 AND 4   THEN 'train'
      WHEN customer_bucket BETWEEN 20 AND 99 THEN 'train'
      WHEN customer_bucket BETWEEN 5 AND 6   THEN 'early_stop'
      WHEN customer_bucket BETWEEN 7 AND 8   THEN 'tune'
      WHEN customer_bucket = 9               THEN 'calibrate'
      WHEN customer_bucket BETWEEN 100 AND 119 THEN 'item_pool'
      WHEN customer_bucket BETWEEN 120 AND 159 THEN 'journey_pool'
    END AS split_role,
    -- the fixed draw. The prefix makes this pool's draw independent of any other
    -- sample built from the same ids, so two samples never accidentally agree.
    MOD(ABS(FARM_FINGERPRINT(CONCAT('customer_pool_v1:', CAST(customer_id AS STRING)))),
        1000000) / 1000000.0 AS u
  FROM strata AS s
),

-- the rate per stratum for each pool size, from the YAML
rated AS (
  SELECT
    r.*,
    CASE stratum
      WHEN 'no_trip_known'    THEN @rate_5m_no_trip_known
      WHEN 'started_2nd_half' THEN @rate_5m_started_2nd_half
      WHEN 'stopped_2nd_half' THEN @rate_5m_stopped_2nd_half
      WHEN 'went_up'          THEN @rate_5m_went_up
      WHEN 'went_down'        THEN @rate_5m_went_down
      WHEN 'same_level'       THEN @rate_5m_same_level
      WHEN 'new_or_unknown'   THEN @rate_5m_new_or_unknown
    END AS rate_5m,
    CASE stratum
      WHEN 'no_trip_known'    THEN @rate_10m_no_trip_known
      WHEN 'started_2nd_half' THEN @rate_10m_started_2nd_half
      WHEN 'stopped_2nd_half' THEN @rate_10m_stopped_2nd_half
      WHEN 'went_up'          THEN @rate_10m_went_up
      WHEN 'went_down'        THEN @rate_10m_went_down
      WHEN 'same_level'       THEN @rate_10m_same_level
      WHEN 'new_or_unknown'   THEN @rate_10m_new_or_unknown
    END AS rate_10m,
    CASE stratum
      WHEN 'no_trip_known'    THEN @rate_20m_no_trip_known
      WHEN 'started_2nd_half' THEN @rate_20m_started_2nd_half
      WHEN 'stopped_2nd_half' THEN @rate_20m_stopped_2nd_half
      WHEN 'went_up'          THEN @rate_20m_went_up
      WHEN 'went_down'        THEN @rate_20m_went_down
      WHEN 'same_level'       THEN @rate_20m_same_level
      WHEN 'new_or_unknown'   THEN @rate_20m_new_or_unknown
    END AS rate_20m
  FROM roled AS r
)

SELECT
  customer_id,
  customer_bucket,
  @as_of AS as_of_date,
  split_role,
  stratum,
  tenure_band,
  send_band,
  channel_band,
  coverage_flag,
  ROUND(u, 6) AS u,

  -- Which pools this customer is in. Eval customers (early_stop, tune, calibrate) are
  -- kept in full and are in every pool: the hold-out is not sampled, because a hold-out
  -- that is itself a sample cannot tell you the true rate.
  split_role NOT IN ('train', 'item_pool', 'journey_pool') OR u < rate_5m  AS in_pool_5m,
  split_role NOT IN ('train', 'item_pool', 'journey_pool') OR u < rate_10m AS in_pool_10m,
  split_role NOT IN ('train', 'item_pool', 'journey_pool') OR u < rate_20m AS in_pool_20m,

  -- What each sampled customer stands for. A customer picked at a rate of 1 in 5 speaks
  -- for 5 customers, so totals must be weighted by this or they are five times too
  -- small. An eval customer speaks only for themselves, so their weight is 1.
  CASE WHEN split_role NOT IN ('train', 'item_pool', 'journey_pool') THEN 1.0
       ELSE ROUND(SAFE_DIVIDE(1.0, rate_5m), 4) END  AS weight_5m,
  CASE WHEN split_role NOT IN ('train', 'item_pool', 'journey_pool') THEN 1.0
       ELSE ROUND(SAFE_DIVIDE(1.0, rate_10m), 4) END AS weight_10m,
  CASE WHEN split_role NOT IN ('train', 'item_pool', 'journey_pool') THEN 1.0
       ELSE ROUND(SAFE_DIVIDE(1.0, rate_20m), 4) END AS weight_20m,

  ROUND(rate_5m, 6)  AS rate_5m,
  ROUND(rate_10m, 6) AS rate_10m,
  ROUND(rate_20m, 6) AS rate_20m
FROM rated
WHERE split_role IS NOT NULL
  -- in the 20M pool or in the hold-out: everyone else is not needed and not stored
  AND (split_role NOT IN ('train', 'item_pool', 'journey_pool') OR u < rate_20m)
