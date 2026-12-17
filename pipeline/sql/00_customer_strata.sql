-- buckets: 0-9,20-119,120-159
-- Step: customer_strata -> campaign_features_level_1.customer_strata_v1
--
-- One row per customer: which stratum they belong to, worked out from facts known
-- BEFORE the pool's as-of date. Nothing here may look at what happened afterwards.
--
-- The strata are the seven pre-year movement groups measured in
-- docs/experiments/SAMPLING_DESIGN_v2.md. They are what the pool is stratified on, so
-- a rare kind of customer can be oversampled on purpose and weighted back afterwards.
--
-- Levels are trip counts cut at the 40th, 70th and 90th percentile among customers who
-- were active in that half-year. Level 0 means no trip at all. The halves are the two
-- six-month periods before the as-of date, so "went up" means they shopped more in the
-- second half than the first.
--
-- WHY THE HALVES, AND NOT THE OUTCOME: the group a customer is in must never depend on
-- what they did after the as-of date. If it did, the sample would be picked on the
-- answer, and every rate measured on it would be wrong. Picking on the two halves BEFORE
-- the as-of date means a customer who later became active is sampled at exactly the same
-- rate as a look-alike who did not. Those look-alikes are the comparison group, and they
-- come for free.
--
-- Params: @as_of (DATE, the day the pool is built as of; nothing after it is read),
--         @pre_start (DATE, the start of the first half).

WITH trips AS (
  SELECT customer_id, customer_bucket, event_date, trip_count_including_health AS t
  FROM `wmt-rev-cdi-prod.campaign_features_level_1.daily_customer_trips_v1`
  WHERE event_date >= @pre_start
    AND event_date <  @as_of                       -- strictly before: the as-of rule
    AND (customer_bucket BETWEEN 0 AND 9
      OR customer_bucket BETWEEN 20 AND 119
      OR customer_bucket BETWEEN 120 AND 159)
),

-- trips in each half of the year before the as-of date
halves AS (
  SELECT
    customer_id,
    ANY_VALUE(customer_bucket) AS customer_bucket,
    SUM(IF(event_date <  DATE_ADD(@pre_start, INTERVAL 182 DAY), t, 0)) AS trips_h1,
    SUM(IF(event_date >= DATE_ADD(@pre_start, INTERVAL 182 DAY), t, 0)) AS trips_h2,
    SUM(t)                                                              AS trips_pre,
    MIN(event_date)                                                     AS first_trip_date,
    MAX(event_date)                                                     AS last_trip_date
  FROM trips
  GROUP BY customer_id
),

-- the percentile cuts, measured only among customers active in that half
cuts AS (
  SELECT
    APPROX_QUANTILES(IF(trips_h1 > 0, trips_h1, NULL), 100) AS q1,
    APPROX_QUANTILES(IF(trips_h2 > 0, trips_h2, NULL), 100) AS q2
  FROM halves
),

levels AS (
  SELECT
    h.customer_id,
    h.customer_bucket,
    h.trips_h1,
    h.trips_h2,
    h.trips_pre,
    h.first_trip_date,
    h.last_trip_date,
    CASE WHEN h.trips_h1 = 0 THEN 0
         WHEN h.trips_h1 > c.q1[OFFSET(90)] THEN 4
         WHEN h.trips_h1 > c.q1[OFFSET(70)] THEN 3
         WHEN h.trips_h1 > c.q1[OFFSET(40)] THEN 2
         ELSE 1 END AS level_h1,
    CASE WHEN h.trips_h2 = 0 THEN 0
         WHEN h.trips_h2 > c.q2[OFFSET(90)] THEN 4
         WHEN h.trips_h2 > c.q2[OFFSET(70)] THEN 3
         WHEN h.trips_h2 > c.q2[OFFSET(40)] THEN 2
         ELSE 1 END AS level_h2
  FROM halves AS h
  CROSS JOIN cuts AS c
),

-- was this customer known to us at all before the as-of date? A customer who first
-- appears afterwards is a cold start, not an inactive customer, and the two must not be
-- mixed: about half of the apparent "never shopped" group is really new ids.
known AS (
  SELECT
    customer_id,
    MIN(snapshot_end_dt) AS first_snapshot_date,
    MAX(IF(snapshot_end_dt < @as_of, COALESCE(store_order_count, 0), NULL))
      AS store_orders_at_as_of,
    MAX(IF(snapshot_end_dt < @as_of, COALESCE(trailing_52_week_online_order_count, 0), NULL))
      AS online_orders_at_as_of,
    MAX(IF(snapshot_end_dt < @as_of, customer_walmart_plus_membership_code, NULL))
      AS walmart_plus_code_at_as_of
  FROM (
    SELECT
      customer_id, snapshot_end_dt, store_order_count,
      trailing_52_week_online_order_count, customer_walmart_plus_membership_code,
      MOD(ABS(FARM_FINGERPRINT(CAST(customer_id AS STRING))), 1000) AS bucket
    FROM `wmt-rev-cdi-prod.campaign_raw.customer_track_snapshot_v1`
    WHERE snapshot_end_dt < @as_of
  )
  WHERE bucket BETWEEN 0 AND 9
     OR bucket BETWEEN 20 AND 119
     OR bucket BETWEEN 120 AND 159
  GROUP BY customer_id
),

sends AS (
  SELECT customer_id, SUM(send_rows) AS sends_before_as_of
  FROM `wmt-rev-cdi-prod.campaign_raw.campaign_send_history_v3`
  WHERE send_date < @as_of
    AND (customer_bucket BETWEEN 0 AND 9
      OR customer_bucket BETWEEN 20 AND 119
      OR customer_bucket BETWEEN 120 AND 159)
  GROUP BY customer_id
),

-- every customer we knew about before the as-of date, from any of the three sources
ids AS (
  SELECT customer_id FROM levels
  UNION DISTINCT SELECT customer_id FROM known
  UNION DISTINCT SELECT customer_id FROM sends
)

SELECT
  i.customer_id,
  COALESCE(l.customer_bucket,
           MOD(ABS(FARM_FINGERPRINT(CAST(i.customer_id AS STRING))), 1000)) AS customer_bucket,
  @as_of AS as_of_date,

  -- the stratum. One of seven, and every customer gets exactly one.
  CASE
    WHEN l.customer_id IS NULL AND k.first_snapshot_date IS NULL THEN 'new_or_unknown'
    WHEN COALESCE(l.level_h1, 0) = 0 AND COALESCE(l.level_h2, 0) = 0 THEN 'no_trip_known'
    WHEN COALESCE(l.level_h1, 0) = 0 THEN 'started_2nd_half'
    WHEN COALESCE(l.level_h2, 0) = 0 THEN 'stopped_2nd_half'
    WHEN l.level_h2 > l.level_h1 THEN 'went_up'
    WHEN l.level_h2 < l.level_h1 THEN 'went_down'
    ELSE 'same_level'
  END AS stratum,

  -- the facts the stratum is built from, kept so a stratum can be checked and so the
  -- balance cells in the sampling design can be rebuilt without reading this again
  COALESCE(l.level_h1, 0)  AS level_h1,
  COALESCE(l.level_h2, 0)  AS level_h2,
  COALESCE(l.trips_h1, 0)  AS trips_h1,
  COALESCE(l.trips_h2, 0)  AS trips_h2,
  COALESCE(l.trips_pre, 0) AS trips_before_as_of,
  l.first_trip_date,
  l.last_trip_date,
  k.first_snapshot_date,
  k.store_orders_at_as_of,
  k.online_orders_at_as_of,
  k.walmart_plus_code_at_as_of,
  COALESCE(s.sends_before_as_of, 0) AS sends_before_as_of,

  -- the balance cell: customers in the same cell are each other's comparison group
  CASE WHEN k.first_snapshot_date IS NULL THEN 'no_history'
       WHEN k.first_snapshot_date < DATE_SUB(@as_of, INTERVAL 365 DAY) THEN 'known_over_a_year'
       ELSE 'known_under_a_year' END AS tenure_band,
  CASE WHEN COALESCE(s.sends_before_as_of, 0) = 0 THEN 'none'
       WHEN s.sends_before_as_of <= 25 THEN 'low'
       WHEN s.sends_before_as_of <= 100 THEN 'medium'
       ELSE 'high' END AS send_band,
  CASE WHEN k.first_snapshot_date IS NULL THEN 'not_in_snapshot'
       WHEN COALESCE(k.store_orders_at_as_of, 0) > 0
        AND COALESCE(k.online_orders_at_as_of, 0) > 0 THEN 'both'
       WHEN COALESCE(k.store_orders_at_as_of, 0) > 0 THEN 'store_only'
       WHEN COALESCE(k.online_orders_at_as_of, 0) > 0 THEN 'online_only'
       ELSE 'no_orders' END AS channel_band,

  -- how complete the evidence is. Missing is never zero.
  CASE WHEN l.customer_id IS NOT NULL THEN 'ok'
       WHEN k.first_snapshot_date IS NOT NULL THEN 'no_trip_data'
       ELSE 'send_only' END AS coverage_flag
FROM ids AS i
LEFT JOIN levels AS l ON l.customer_id = i.customer_id
LEFT JOIN known  AS k ON k.customer_id = i.customer_id
LEFT JOIN sends  AS s ON s.customer_id = i.customer_id
