-- buckets: 0-9,20-119
-- Step: event_stream -> campaign_training.journey_event_stream_v1
--
-- One row per customer per event, in time order. This is what the model reads.
--
-- An event is one of:
--   purchase  a day the customer bought something
--   browse    a day the customer browsed and did not buy
--   (campaign events join in later, once the send spine is settled)
--
-- Every feature group carries an availability flag, because a group can be missing for
-- three different reasons and the model must be able to tell them apart:
--   ok              we have it
--   no_data         the source has nothing for this customer and day
--   short_history   the source starts later than this day
--   not_applicable  the group cannot apply here
-- A missing group is NULL with a flag. It is never zero.
--
-- Known start dates, so short_history is honest:
--   browsing     2023-03-15 (the session view has nothing earlier)
--   T52          2024-05-03 (the first snapshot)
--   purchases    earlier than both
--
-- Cannot be checked by dry run until browse_daily and t52_asof have built their tables.
--
-- Params: @from, @to (DATE, the chunk of event_date to build).

WITH purchases AS (
  SELECT
    o.customer_id,
    MOD(ABS(FARM_FINGERPRINT(CAST(o.customer_id AS STRING))), 1000) AS bucket,
    o.d AS event_date,
    o.orders, o.online_orders, o.store_orders,
    o.order_lines, o.online_lines, o.store_lines,
    o.spend, o.online_spend, o.store_spend
  FROM `wmt-rev-cdi-prod.campaign_features_level_1.daily_customer_order_days_v3` AS o
  WHERE o.d BETWEEN @from AND @to
),

browse AS (
  SELECT
    b.customer_id, b.customer_bucket AS bucket, b.event_date,
    b.sessions, b.page_views, b.item_clicks, b.add_to_cart_count,
    b.cart_removals, b.out_of_stock_views, b.search_page_views, b.deals_page_views,
    b.checkout_attempts, b.sessions_cart_abandoned, b.app_session_share
  FROM `wmt-rev-cdi-prod.campaign_features_level_1.daily_customer_browse_v6` AS b
  WHERE b.event_date BETWEEN @from AND @to
),

-- every customer-day that has either kind of event
spine AS (
  SELECT customer_id, bucket, event_date FROM purchases
  UNION DISTINCT
  SELECT customer_id, bucket, event_date FROM browse
)

SELECT
  s.event_date,
  s.customer_id,
  s.bucket AS customer_bucket,

  -- what kind of event this is
  CASE WHEN p.customer_id IS NOT NULL THEN 'purchase' ELSE 'browse' END AS event_kind,

  -- purchase group
  p.orders, p.online_orders, p.store_orders,
  p.order_lines, p.online_lines, p.store_lines,
  p.spend, p.online_spend, p.store_spend,
  IF(p.customer_id IS NOT NULL, 'ok', 'no_data') AS purchase_coverage,

  -- browse group
  b.sessions            AS browse_sessions,
  b.page_views          AS browse_page_views,
  b.item_clicks         AS browse_item_clicks,
  b.add_to_cart_count   AS browse_add_to_cart,
  b.cart_removals       AS browse_cart_removals,
  b.out_of_stock_views  AS browse_out_of_stock_views,
  b.search_page_views   AS browse_search_page_views,
  b.deals_page_views    AS browse_deals_page_views,
  b.checkout_attempts   AS browse_checkout_attempts,
  b.sessions_cart_abandoned AS browse_sessions_cart_abandoned,
  b.app_session_share,
  CASE
    WHEN b.customer_id IS NOT NULL            THEN 'ok'
    WHEN s.event_date < DATE '2023-03-15'     THEN 'short_history'
    ELSE 'no_data'
  END AS browse_coverage,

  -- T52 group: the as-of state, with the age of the evidence
  t.snapshot_end_dt     AS t52_snapshot_end_dt,
  t.snapshot_age_days   AS t52_snapshot_age_days,
  t.store_purchase_subseg,
  t.online_purchase_subseg,
  t.omni_purchase_subseg,
  t.store_purchase_active_wk_cnt,
  t.online_purchase_active_wk_cnt,
  t.omni_purchase_active_wk_cnt,
  t.store_purchase_subseg_PRIVATE_LABEL,
  t.online_purchase_subseg_PRIVATE_LABEL,
  t.online_purchase_subseg_EXPRESS_DELIVERY,
  t.online_purchase_subseg_EBT,
  t.store_purchase_subseg_FOOD,
  t.online_purchase_subseg_FOOD,
  t.walmart_plus_state,
  t.omni_purchase_preferred_zip_code,
  CASE
    WHEN t.customer_id IS NOT NULL          THEN 'ok'
    WHEN s.event_date < DATE '2024-05-03'   THEN 'short_history'
    ELSE 'no_data'
  END AS t52_coverage
FROM spine AS s
LEFT JOIN purchases AS p USING (customer_id, event_date)
LEFT JOIN browse    AS b USING (customer_id, event_date)
-- as-of: the T52 row carried on this date, built by step t52_asof
LEFT JOIN `wmt-rev-cdi-prod.campaign_features_level_2.t52_asof_v1` AS t
       ON t.customer_id = s.customer_id
      AND t.anchor_date = s.event_date
WHERE s.bucket BETWEEN 0 AND 9
   OR s.bucket BETWEEN 20 AND 119
