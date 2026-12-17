-- buckets: none
-- Step: item_day_demand -> campaign_features_level_1.item_day_demand_v1
--
-- One row per item per day: how much attention it got and how often it sold.
-- There is no customer in this table, so no bucket rule applies. That is also why it is
-- safe: it cannot leak one customer's behaviour into another customer's features.
--
-- Source: annie.GENAI_CSD_ITEM_WITH_ORDERS. 8,051,827,797 rows, 2.77 TB, partitioned by
-- event_dt, last written 2026-12-16. Column names checked against the
-- live table on 2026-12-16 (77 columns).
--
-- The source splits every measure three ways: a total, a 1P part (sold by Walmart) and a
-- 3P part (sold by a marketplace seller). We keep the total and the 3P share, because the
-- share is what tells a model whether an item is a marketplace item.
--
-- Checked on 2026-12-01 (job 32317c02-1310-4642-a58a-8f993eac2cc7): agg_lvl is always
-- 'ITEM' and time_period is always 'Report'. There is no roll-up row, so summing the
-- three consumer surfaces is right and double counts nothing. An earlier draft of this
-- file filtered agg_lvl = 'TOTAL', which matches no rows and would have built an empty
-- table without any error. b2b_ind is 1 exactly on the two B2B tenants.
-- Measured cost with these columns: about 6.5 GB a day, not the 0.7 GB a bare COUNT(*)
-- suggests.
--
-- Params: @from, @to (DATE, the chunk of event_dt to build).

SELECT
  event_dt,
  catlg_item_id,

  -- attention
  SUM(page_views)      AS page_views,
  SUM(page_views_oos)  AS page_views_out_of_stock,
  SUM(visits)          AS visits,
  SUM(click_visits)    AS visits_with_click,
  SUM(item_clicks)     AS item_clicks,
  SUM(bounces)         AS bounces,

  -- intent
  SUM(a2c_visits)      AS visits_with_add_to_cart,
  SUM(a2c_clicks)      AS add_to_cart_clicks,
  SUM(a2c_qty)         AS add_to_cart_quantity,

  -- sales
  SUM(orders)          AS orders,
  SUM(order_visits)    AS order_visits,
  SUM(orders_net_cncl) AS orders_net_of_cancellations,
  SUM(qty_plcd)        AS quantity_placed,
  SUM(qty_net_cncl)    AS quantity_net_of_cancellations,

  -- is this a marketplace item? NULL when the day has no visits at all, never 0.
  SAFE_DIVIDE(SUM(visits_3p), NULLIF(SUM(visits), 0))   AS third_party_visit_share,
  SAFE_DIVIDE(SUM(orders_3p), NULLIF(SUM(orders), 0))   AS third_party_order_share,

  -- how well attention turned into carts and orders. NULL, not 0, when nobody looked.
  SAFE_DIVIDE(SUM(a2c_visits), NULLIF(SUM(visits), 0))  AS add_to_cart_rate,
  SAFE_DIVIDE(SUM(order_visits), NULLIF(SUM(visits), 0)) AS order_rate,
  SAFE_DIVIDE(SUM(page_views_oos), NULLIF(SUM(page_views), 0)) AS out_of_stock_share,

  COUNT(DISTINCT tenant_ste_cd) AS surfaces_seen_on
FROM `wmt-ecommerce-operations.annie.GENAI_CSD_ITEM_WITH_ORDERS`
WHERE event_dt BETWEEN @from AND @to
  AND agg_lvl = 'ITEM'            -- the only level there is; 'TOTAL' matches nothing
  AND b2b_ind = 0                 -- consumer traffic only
  AND tenant_ste_cd IN ('US_GLASS_CORESITE', 'US_GLASS_IOS', 'US_GLASS_ANDROID')
GROUP BY event_dt, catlg_item_id
