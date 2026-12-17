-- buckets: 0-9,20-119
-- Step: browse_windows -> campaign_features_level_2.browse_windows_v1
--
-- Browsing rolled up over the 7, 28, 91 and 365 days BEFORE each anchor day.
--
-- THE WINDOW ENDS THE DAY BEFORE THE ANCHOR. Not on the anchor. A window that includes
-- the anchor day lets the model see the day it is predicting, and the leak is invisible
-- in the numbers: the model just gets suspiciously good.
--
-- Reads daily_customer_browse_v6, which has NO ROW for a day without browsing. So a
-- SUM over the window is a sum over the days we saw, and a customer with no rows at all
-- gets no row here. Downstream that is "nothing seen", not "browsed zero pages".
-- browse_days_in_window says how many days actually contributed.
--
-- Cannot be checked by dry run until browse_daily has built its table.
--
-- Params: @from, @to (DATE, the chunk of anchor_date to build).

WITH anchors AS (
  SELECT anchor_date
  FROM `wmt-rev-cdi-prod.campaign_features_level_1.sampling_days_v3`
  WHERE anchor_date BETWEEN @from AND @to
),

daily AS (
  SELECT customer_id, customer_bucket, event_date,
         sessions, sessions_app, page_views, item_impressions, item_clicks,
         item_page_views, search_page_views, deals_page_views, category_page_views,
         add_to_cart_count, cart_removals, checkout_attempts,
         sessions_with_add_to_cart, sessions_cart_abandoned,
         out_of_stock_views, orders_placed, order_amount
  FROM `wmt-rev-cdi-prod.campaign_features_level_1.daily_customer_browse_v6`
  WHERE event_date BETWEEN DATE_SUB(@from, INTERVAL 365 DAY) AND DATE_SUB(@to, INTERVAL 1 DAY)
),

joined AS (
  SELECT a.anchor_date, d.customer_id, d.customer_bucket, d.event_date,
         DATE_DIFF(a.anchor_date, d.event_date, DAY) AS days_before,
         d.sessions, d.sessions_app, d.page_views, d.item_impressions, d.item_clicks,
         d.item_page_views, d.search_page_views, d.deals_page_views, d.category_page_views,
         d.add_to_cart_count, d.cart_removals, d.checkout_attempts,
         d.sessions_with_add_to_cart, d.sessions_cart_abandoned,
         d.out_of_stock_views, d.orders_placed, d.order_amount
  FROM anchors AS a
  JOIN daily AS d
    -- strictly before the anchor: 1 day before at the newest
    ON d.event_date BETWEEN DATE_SUB(a.anchor_date, INTERVAL 365 DAY)
                        AND DATE_SUB(a.anchor_date, INTERVAL 1 DAY)
)

SELECT
  anchor_date,
  customer_id,
  customer_bucket,

  COUNT(DISTINCT event_date)                                   AS browse_days_365d,
  COUNT(DISTINCT IF(days_before <=  91, event_date, NULL))     AS browse_days_91d,
  COUNT(DISTINCT IF(days_before <=  28, event_date, NULL))     AS browse_days_28d,
  COUNT(DISTINCT IF(days_before <=   7, event_date, NULL))     AS browse_days_7d,

  SUM(sessions)                                                AS sessions_365d,
  SUM(IF(days_before <= 91, sessions, 0))                      AS sessions_91d,
  SUM(IF(days_before <= 28, sessions, 0))                      AS sessions_28d,
  SUM(IF(days_before <=  7, sessions, 0))                      AS sessions_7d,

  SUM(add_to_cart_count)                                       AS add_to_cart_365d,
  SUM(IF(days_before <= 91, add_to_cart_count, 0))             AS add_to_cart_91d,
  SUM(IF(days_before <= 28, add_to_cart_count, 0))             AS add_to_cart_28d,
  SUM(IF(days_before <=  7, add_to_cart_count, 0))             AS add_to_cart_7d,

  SUM(item_clicks)                                             AS item_clicks_365d,
  SUM(IF(days_before <= 28, item_clicks, 0))                   AS item_clicks_28d,
  SUM(item_impressions)                                        AS item_impressions_365d,
  SUM(IF(days_before <= 28, item_impressions, 0))              AS item_impressions_28d,
  SUM(search_page_views)                                       AS search_page_views_365d,
  SUM(IF(days_before <= 28, search_page_views, 0))             AS search_page_views_28d,
  SUM(deals_page_views)                                        AS deals_page_views_365d,
  SUM(IF(days_before <= 28, deals_page_views, 0))              AS deals_page_views_28d,
  SUM(out_of_stock_views)                                      AS out_of_stock_views_365d,
  SUM(IF(days_before <= 28, out_of_stock_views, 0))            AS out_of_stock_views_28d,
  SUM(cart_removals)                                           AS cart_removals_365d,
  SUM(sessions_cart_abandoned)                                 AS sessions_cart_abandoned_365d,
  SUM(IF(days_before <= 28, sessions_cart_abandoned, 0))       AS sessions_cart_abandoned_28d,
  SUM(checkout_attempts)                                       AS checkout_attempts_365d,
  SUM(orders_placed)                                           AS browse_orders_365d,
  SUM(order_amount)                                            AS browse_order_amount_365d,

  -- how recently, and on which surface. Both matter more than the totals.
  MIN(days_before)                                             AS days_since_last_browse,
  SAFE_DIVIDE(SUM(sessions_app), NULLIF(SUM(sessions), 0))     AS app_session_share_365d,

  -- did looking turn into adding? NULL, not 0, when they clicked nothing.
  SAFE_DIVIDE(SUM(add_to_cart_count), NULLIF(SUM(item_clicks), 0)) AS add_to_cart_per_click_365d,
  SAFE_DIVIDE(SUM(item_clicks), NULLIF(SUM(item_impressions), 0))  AS item_click_rate_365d
FROM joined
WHERE customer_bucket BETWEEN 0 AND 9
   OR customer_bucket BETWEEN 20 AND 119
GROUP BY anchor_date, customer_id, customer_bucket
