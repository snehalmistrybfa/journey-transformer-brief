-- buckets: 0-9,20-119,120-159
-- Step: browse_windows -> campaign_features_level_2.browse_windows_v1
--
-- Browsing rolled up over the 7, 28, 91 and 365 days BEFORE each anchor day, for every
-- anchor day in the chunk at once.
--
-- HOW THIS READS THE DATA ONCE. The obvious way is to join each anchor day to every day
-- in its 365-day lookback and group. That copies a customer's Tuesday once for every
-- anchor day that can see it: with 26 anchor days per customer, every daily row is read
-- and shuffled about 26 times before being added up. The query is correct and the cost
-- is nonsense.
--
-- Instead, the anchor days are put into the same stream as the browsing days, and the
-- totals come from a window frame over that stream:
--
--     SUM(x) OVER (PARTITION BY customer_id ORDER BY UNIX_DATE(d)
--                  RANGE BETWEEN 364 PRECEDING AND 1 PRECEDING)
--
-- At an anchor row, that frame covers exactly the 365 days before the anchor. Each daily
-- row is read once, the sort happens once, and all four window lengths reuse it because
-- they share the same PARTITION BY and ORDER BY.
--
-- THE FRAME IS THE AS-OF RULE. `1 PRECEDING` as the upper bound means the window stops
-- the day before the anchor. The anchor day's own browsing cannot enter the total, even
-- when a browse row and an anchor row fall on the same day, because a RANGE frame ending
-- at 1 PRECEDING excludes every row sharing the current date. The rule is enforced by
-- the frame rather than by a join condition somebody has to get right.
--
-- Missing is not zero. A customer with no browsing in the window gets 0 for a count and
-- NULL for every rate, with browse_days_365d = 0 saying why. A customer the browsing
-- data never covered is a different thing again, and coverage_flag says so.
--
-- Params: @from, @to (DATE, the chunk of anchor_date to build), @as_of, @pool_size.

WITH spine AS (
  SELECT customer_id, customer_bucket, anchor_date, split_role, sample_weight
  FROM `wmt-rev-cdi-prod.campaign_training.anchor_spine_v1`
  WHERE anchor_date BETWEEN @from AND @to
    AND pool_size = @pool_size
    AND (customer_bucket BETWEEN 0 AND 9
      OR customer_bucket BETWEEN 20 AND 119
      OR customer_bucket BETWEEN 120 AND 159)
),

-- Only the customers in this chunk's spine, and only the days their windows can reach.
-- Reading the full daily table and filtering later would read years of other people.
daily AS (
  SELECT
    d.customer_id, d.customer_bucket, d.event_date,
    d.sessions, d.sessions_app, d.page_views, d.item_impressions, d.item_clicks,
    d.item_page_views, d.search_page_views, d.deals_page_views, d.category_page_views,
    d.add_to_cart_count, d.cart_removals, d.checkout_attempts,
    d.sessions_with_add_to_cart, d.sessions_cart_abandoned,
    d.out_of_stock_views, d.orders_placed, d.order_amount
  FROM `wmt-rev-cdi-prod.campaign_features_level_1.daily_customer_browse_v6` AS d
  WHERE d.event_date BETWEEN DATE_SUB(@from, INTERVAL 365 DAY)
                         AND DATE_SUB(@to, INTERVAL 1 DAY)
    AND (d.customer_bucket BETWEEN 0 AND 9
      OR d.customer_bucket BETWEEN 20 AND 119
      OR d.customer_bucket BETWEEN 120 AND 159)
),

-- One stream per customer: their browsing days, and the days we are asked about.
stream AS (
  SELECT
    customer_id, customer_bucket, event_date AS d, FALSE AS is_anchor,
    CAST(NULL AS STRING) AS split_role, CAST(NULL AS FLOAT64) AS sample_weight,
    sessions, sessions_app, page_views, item_impressions, item_clicks,
    item_page_views, search_page_views, deals_page_views, category_page_views,
    add_to_cart_count, cart_removals, checkout_attempts,
    sessions_with_add_to_cart, sessions_cart_abandoned,
    out_of_stock_views, orders_placed, order_amount
  FROM daily

  UNION ALL

  SELECT
    customer_id, customer_bucket, anchor_date AS d, TRUE AS is_anchor,
    split_role, sample_weight,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
  FROM spine
),

rolled AS (
  SELECT
    customer_id, customer_bucket, d, is_anchor, split_role, sample_weight,

    -- a day the customer browsed contributes a 1; an anchor row contributes nothing
    SUM(IF(is_anchor, 0, 1)) OVER w365 AS browse_days_365d,
    SUM(IF(is_anchor, 0, 1)) OVER w91  AS browse_days_91d,
    SUM(IF(is_anchor, 0, 1)) OVER w28  AS browse_days_28d,
    SUM(IF(is_anchor, 0, 1)) OVER w7   AS browse_days_7d,

    SUM(sessions)     OVER w365 AS sessions_365d,
    SUM(sessions)     OVER w91  AS sessions_91d,
    SUM(sessions)     OVER w28  AS sessions_28d,
    SUM(sessions)     OVER w7   AS sessions_7d,
    SUM(sessions_app) OVER w365 AS sessions_app_365d,

    SUM(page_views)       OVER w365 AS page_views_365d,
    SUM(page_views)       OVER w28  AS page_views_28d,
    SUM(item_impressions) OVER w365 AS item_impressions_365d,
    SUM(item_impressions) OVER w28  AS item_impressions_28d,
    SUM(item_clicks)      OVER w365 AS item_clicks_365d,
    SUM(item_clicks)      OVER w28  AS item_clicks_28d,
    SUM(item_page_views)  OVER w365 AS item_page_views_365d,

    SUM(add_to_cart_count) OVER w365 AS add_to_cart_365d,
    SUM(add_to_cart_count) OVER w91  AS add_to_cart_91d,
    SUM(add_to_cart_count) OVER w28  AS add_to_cart_28d,
    SUM(add_to_cart_count) OVER w7   AS add_to_cart_7d,

    SUM(search_page_views)        OVER w365 AS search_page_views_365d,
    SUM(search_page_views)        OVER w28  AS search_page_views_28d,
    SUM(deals_page_views)         OVER w365 AS deals_page_views_365d,
    SUM(deals_page_views)         OVER w28  AS deals_page_views_28d,
    SUM(category_page_views)      OVER w365 AS category_page_views_365d,
    SUM(out_of_stock_views)       OVER w365 AS out_of_stock_views_365d,
    SUM(out_of_stock_views)       OVER w28  AS out_of_stock_views_28d,
    SUM(cart_removals)            OVER w365 AS cart_removals_365d,
    SUM(checkout_attempts)        OVER w365 AS checkout_attempts_365d,
    SUM(sessions_with_add_to_cart) OVER w365 AS sessions_with_add_to_cart_365d,
    SUM(sessions_cart_abandoned)  OVER w365 AS sessions_cart_abandoned_365d,
    SUM(sessions_cart_abandoned)  OVER w28  AS sessions_cart_abandoned_28d,
    SUM(orders_placed)            OVER w365 AS browse_orders_365d,
    SUM(order_amount)             OVER w365 AS browse_order_amount_365d,

    -- the most recent browsing day inside the window. MAX skips the NULLs, so anchor
    -- rows do not count as browsing days.
    MAX(IF(is_anchor, NULL, UNIX_DATE(d))) OVER w365 AS last_browse_unix_date
  FROM stream
  WINDOW
    w365 AS (PARTITION BY customer_id ORDER BY UNIX_DATE(d)
             RANGE BETWEEN 364 PRECEDING AND 1 PRECEDING),
    w91  AS (PARTITION BY customer_id ORDER BY UNIX_DATE(d)
             RANGE BETWEEN  90 PRECEDING AND 1 PRECEDING),
    w28  AS (PARTITION BY customer_id ORDER BY UNIX_DATE(d)
             RANGE BETWEEN  27 PRECEDING AND 1 PRECEDING),
    w7   AS (PARTITION BY customer_id ORDER BY UNIX_DATE(d)
             RANGE BETWEEN   6 PRECEDING AND 1 PRECEDING)
)

SELECT
  d AS anchor_date,
  customer_id,
  customer_bucket,
  split_role,
  sample_weight,

  COALESCE(browse_days_365d, 0) AS browse_days_365d,
  COALESCE(browse_days_91d, 0)  AS browse_days_91d,
  COALESCE(browse_days_28d, 0)  AS browse_days_28d,
  COALESCE(browse_days_7d, 0)   AS browse_days_7d,

  COALESCE(sessions_365d, 0) AS sessions_365d,
  COALESCE(sessions_91d, 0)  AS sessions_91d,
  COALESCE(sessions_28d, 0)  AS sessions_28d,
  COALESCE(sessions_7d, 0)   AS sessions_7d,

  COALESCE(page_views_365d, 0)       AS page_views_365d,
  COALESCE(page_views_28d, 0)        AS page_views_28d,
  COALESCE(item_impressions_365d, 0) AS item_impressions_365d,
  COALESCE(item_impressions_28d, 0)  AS item_impressions_28d,
  COALESCE(item_clicks_365d, 0)      AS item_clicks_365d,
  COALESCE(item_clicks_28d, 0)       AS item_clicks_28d,
  COALESCE(item_page_views_365d, 0)  AS item_page_views_365d,

  COALESCE(add_to_cart_365d, 0) AS add_to_cart_365d,
  COALESCE(add_to_cart_91d, 0)  AS add_to_cart_91d,
  COALESCE(add_to_cart_28d, 0)  AS add_to_cart_28d,
  COALESCE(add_to_cart_7d, 0)   AS add_to_cart_7d,

  COALESCE(search_page_views_365d, 0)         AS search_page_views_365d,
  COALESCE(search_page_views_28d, 0)          AS search_page_views_28d,
  COALESCE(deals_page_views_365d, 0)          AS deals_page_views_365d,
  COALESCE(deals_page_views_28d, 0)           AS deals_page_views_28d,
  COALESCE(category_page_views_365d, 0)       AS category_page_views_365d,
  COALESCE(out_of_stock_views_365d, 0)        AS out_of_stock_views_365d,
  COALESCE(out_of_stock_views_28d, 0)         AS out_of_stock_views_28d,
  COALESCE(cart_removals_365d, 0)             AS cart_removals_365d,
  COALESCE(checkout_attempts_365d, 0)         AS checkout_attempts_365d,
  COALESCE(sessions_with_add_to_cart_365d, 0) AS sessions_with_add_to_cart_365d,
  COALESCE(sessions_cart_abandoned_365d, 0)   AS sessions_cart_abandoned_365d,
  COALESCE(sessions_cart_abandoned_28d, 0)    AS sessions_cart_abandoned_28d,
  COALESCE(browse_orders_365d, 0)             AS browse_orders_365d,
  COALESCE(browse_order_amount_365d, 0)       AS browse_order_amount_365d,

  -- how long since they last browsed. NULL when they never did inside the window:
  -- that is "we saw no browsing", which is not the same as "they browsed 365 days ago".
  IF(last_browse_unix_date IS NULL, NULL,
     UNIX_DATE(d) - last_browse_unix_date) AS days_since_last_browse,

  -- rates are NULL when their denominator is zero, never 0
  SAFE_DIVIDE(sessions_app_365d, NULLIF(sessions_365d, 0))   AS app_session_share_365d,
  SAFE_DIVIDE(add_to_cart_365d, NULLIF(item_clicks_365d, 0)) AS add_to_cart_per_click_365d,
  SAFE_DIVIDE(item_clicks_365d, NULLIF(item_impressions_365d, 0)) AS item_click_rate_365d,

  -- which kind of missing this row is
  CASE WHEN COALESCE(browse_days_365d, 0) > 0 THEN 'ok'
       WHEN d < DATE '2023-03-15' THEN 'no_data'
       ELSE 'short_history' END AS coverage_flag
FROM rolled
WHERE is_anchor
