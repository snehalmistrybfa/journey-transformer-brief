-- buckets: 0-9,20-119
-- Step: browse_daily -> campaign_features_level_1.daily_customer_browse_v6
--
-- One row per customer per day on which they browsed. Reads our own copy, never the
-- view. Counts only: this source carries no item ids and no search terms.
--
-- Cannot be dry-run until step browse_sessions has built campaign_raw.browse_sessions_v1.
-- run.py reports that as "waiting for upstream", not as a failure.
--
-- A day with no browsing has NO ROW here. That is on purpose. Downstream, "no row" means
-- "we saw nothing", which is not the same as "they browsed zero pages", and the
-- difference matters most for website-only customers we often cannot identify at all.
--
-- Params: @from, @to (DATE, the chunk of session_start_dt to build).

WITH src AS (
  SELECT
    customer_bucket AS bucket,
    customer_id,
    session_start_dt,
    surface,
    is_app,
    session_seconds,
    page_views,
    item_impressions,
    item_clicks,
    add_to_cart_count,
    cart_removals,
    out_of_stock_views,
    search_page_views,
    item_page_views,
    cart_page_views,
    deals_page_views,
    category_page_views,
    slot_booking_page_views,
    checkout_attempts,
    orders_placed,
    order_amount,
    had_add_to_cart,
    reached_checkout
  FROM `wmt-rev-cdi-prod.campaign_raw.browse_sessions_v1`
  WHERE session_start_dt BETWEEN @from AND @to
)

SELECT
  session_start_dt AS event_date,
  customer_id,
  bucket AS customer_bucket,

  -- how much browsing
  COUNT(*)                     AS sessions,
  COUNTIF(is_app)              AS sessions_app,
  COUNTIF(NOT is_app)          AS sessions_website,
  SUM(session_seconds)         AS seconds_on_site,
  SUM(page_views)              AS page_views,

  -- what they looked at
  SUM(item_impressions)        AS item_impressions,
  SUM(item_clicks)             AS item_clicks,
  SUM(item_page_views)         AS item_page_views,
  SUM(search_page_views)       AS search_page_views,
  SUM(deals_page_views)        AS deals_page_views,
  SUM(category_page_views)     AS category_page_views,
  SUM(slot_booking_page_views) AS slot_booking_page_views,

  -- intent, and intent that fell away
  SUM(add_to_cart_count)       AS add_to_cart_count,
  SUM(cart_removals)           AS cart_removals,
  SUM(cart_page_views)         AS cart_page_views,
  SUM(checkout_attempts)       AS checkout_attempts,
  COUNTIF(had_add_to_cart)     AS sessions_with_add_to_cart,
  COUNTIF(reached_checkout)    AS sessions_reaching_checkout,

  -- what they could not buy
  SUM(out_of_stock_views)      AS out_of_stock_views,

  -- what came of it, on the same day
  SUM(orders_placed)           AS orders_placed,
  SUM(order_amount)            AS order_amount,

  -- a cart that was filled and never checked out, on this day
  COUNTIF(had_add_to_cart AND NOT reached_checkout) AS sessions_cart_abandoned,

  -- which surface this customer uses. The model needs this: a customer we only see on
  -- the website is mostly invisible to us, and that must not read as "does not browse".
  SAFE_DIVIDE(COUNTIF(is_app), COUNT(*)) AS app_session_share,

  -- rates, NULL rather than 0 when the denominator is empty
  SAFE_DIVIDE(SUM(item_clicks), NULLIF(SUM(item_impressions), 0)) AS item_click_rate,
  SAFE_DIVIDE(SUM(add_to_cart_count), NULLIF(SUM(item_clicks), 0)) AS add_to_cart_per_click,
  SAFE_DIVIDE(SUM(out_of_stock_views), NULLIF(SUM(item_page_views), 0)) AS out_of_stock_share
FROM src
WHERE bucket BETWEEN 0 AND 9
   OR bucket BETWEEN 20 AND 119
GROUP BY event_date, customer_id, customer_bucket
