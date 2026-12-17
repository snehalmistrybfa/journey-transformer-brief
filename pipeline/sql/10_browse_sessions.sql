-- buckets: 0-9,20-119
-- Step: browse_sessions -> campaign_raw.browse_sessions_v1
--
-- One row per browsing session, bots removed, tied to our customer key.
-- This is the ONLY step that reads the browsing view. Everything else reads this copy,
-- because the view sits on an external table: a dry run reports 0 bytes, filters do not
-- cut the cost, and only naming few columns does.
--
-- Every column name below was checked against the live view on 2026-12-16 (128 columns).
--
-- Traps handled here, each one measured, see docs/data_reference/BROWSING_VERIFIED_20261216.md:
--   * bstc_dup_ind is NOT a flag. It is a STRING of dates. It is not filtered on.
--   * checkout_ind is a STRING holding '0'/'1', while a2c_ind and purchase_ind are INT64.
--   * a2c_cnt and atc_cnt are the same column twice; so are bot_excl_ind/bot_session,
--     sps_bot_ind/sps_bot_session and sessn_plcd_order_cnt/placed_order_cnt.
--   * The four exclusion flags drop 30.3% of website sessions and 0% of app sessions.
--   * PHOTOS and B2B tenants are excluded: photo orders skip the cart, so their counts
--     do not mean what they mean elsewhere.
--
-- Params: @from, @to (DATE, the chunk of session_start_dt to build).

WITH sessions AS (
  SELECT
    s.session_start_dt,
    s.tenant_ste_cd,
    s.cust_id,
    s.sessn_start_ts,
    s.sessn_end_ts,
    s.sessn_tot_time,
    s.device_type,
    s.experience_device_type,
    s.first_mrkt_chnl_vhcl,
    s.last_mrkt_chnl_vhcl,
    s.traffic_source_lvl1,
    s.pageview_cnt,
    s.item_imp_tot_cnt,
    s.item_imp_uniq_cnt,
    s.item_click_cnt,
    s.a2c_cnt,
    s.a2c_1p_cnt,
    s.a2c_3p_cnt,
    s.a2c_rmovl_cnt,
    s.oos_cnt,
    s.search_pv_cnt,
    s.browse_pv_cnt,
    s.item_pv_cnt,
    s.cart_pv_cnt,
    s.deals_pv_cnt,
    s.category_pv_cnt,
    s.homepage_pv_cnt,
    s.account_pv_cnt,
    s.myitems_pv_cnt,
    s.bookslot_pv_cnt,
    s.checkout_attempt_cnt,
    s.place_order_buttontap_cnt,
    s.sessn_plcd_order_cnt,
    s.sessn_plcd_order_tot_amt,
    s.sessn_plcd_order_tot_qty,
    s.a2c_ind,
    s.purchase_ind,
    s.checkout_ind,
    s.app_downloads
  FROM `wmt-ecommerce-operations.annie.genai_ecomm_session_daily_summary_v_vw` AS s
  WHERE s.session_start_dt BETWEEN @from AND @to
    -- the view's base table needs this filter too, not only the date
    AND s.tenant_ste_cd IN ('US_GLASS_CORESITE', 'US_GLASS_IOS', 'US_GLASS_ANDROID')
    -- the real bot and internal-traffic filter: all four are INT64 and never NULL
    AND s.bot_excl_ind      = 0
    AND s.sps_bot_ind       = 0
    AND s.internal_sess_ind = 0
    AND s.exclude_session   = 0
),

-- Tie a session to our customer and name every output column.
-- The guard refuses SELECT *, so the join and the renaming happen together.
-- A session with no cust_id, or whose map is in conflict, is dropped here: it still
-- counted in the totals above, but it must never land on a customer's timeline.
keyed AS (
  SELECT
    MOD(ABS(FARM_FINGERPRINT(CAST(m.cust_uniq_id AS STRING))), 1000) AS bucket,
    m.cust_uniq_id        AS customer_id,
    s.session_start_dt,
    s.tenant_ste_cd,
    s.sessn_start_ts      AS session_start_ts,
    s.sessn_end_ts        AS session_end_ts,
    s.sessn_tot_time      AS session_seconds,
    s.device_type,
    s.experience_device_type,
    s.first_mrkt_chnl_vhcl AS first_marketing_channel,
    s.last_mrkt_chnl_vhcl  AS last_marketing_channel,
    s.traffic_source_lvl1  AS traffic_source,
    s.pageview_cnt         AS page_views,
    s.item_imp_tot_cnt     AS item_impressions,
    s.item_imp_uniq_cnt    AS item_impressions_unique,
    s.item_click_cnt       AS item_clicks,
    s.a2c_cnt              AS add_to_cart_count,
    s.a2c_1p_cnt           AS add_to_cart_count_1p,
    s.a2c_3p_cnt           AS add_to_cart_count_3p,
    s.a2c_rmovl_cnt        AS cart_removals,
    s.oos_cnt              AS out_of_stock_views,
    s.search_pv_cnt        AS search_page_views,
    s.browse_pv_cnt        AS browse_page_views,
    s.item_pv_cnt          AS item_page_views,
    s.cart_pv_cnt          AS cart_page_views,
    s.deals_pv_cnt         AS deals_page_views,
    s.category_pv_cnt      AS category_page_views,
    s.homepage_pv_cnt      AS homepage_views,
    s.account_pv_cnt       AS account_page_views,
    s.myitems_pv_cnt       AS my_items_page_views,
    s.bookslot_pv_cnt      AS slot_booking_page_views,
    s.checkout_attempt_cnt AS checkout_attempts,
    s.place_order_buttontap_cnt AS place_order_taps,
    s.sessn_plcd_order_cnt      AS orders_placed,
    s.sessn_plcd_order_tot_amt  AS order_amount,
    s.sessn_plcd_order_tot_qty  AS order_quantity,
    s.a2c_ind      = 1   AS had_add_to_cart,
    s.purchase_ind = 1   AS had_purchase,
    s.checkout_ind = '1' AS reached_checkout,   -- STRING, hence the quotes
    s.app_downloads
  FROM sessions AS s
  JOIN `wmt-rev-cdi-prod.persona_labeling_scratch.idmap_pcid_all_v1` AS m
    ON m.pg_cust_id = s.cust_id
   AND m.map_conflict = FALSE
)

SELECT
  session_start_dt,
  customer_id,
  bucket AS customer_bucket,
  tenant_ste_cd,
  -- which surface, in words, so no one has to remember the codes
  CASE tenant_ste_cd
    WHEN 'US_GLASS_CORESITE' THEN 'website'
    WHEN 'US_GLASS_IOS'      THEN 'ios_app'
    WHEN 'US_GLASS_ANDROID'  THEN 'android_app'
  END AS surface,
  tenant_ste_cd IN ('US_GLASS_IOS', 'US_GLASS_ANDROID') AS is_app,
  session_start_ts, session_end_ts, session_seconds,
  device_type, experience_device_type,
  first_marketing_channel, last_marketing_channel, traffic_source,
  page_views, item_impressions, item_impressions_unique, item_clicks,
  add_to_cart_count, add_to_cart_count_1p, add_to_cart_count_3p, cart_removals,
  out_of_stock_views,
  search_page_views, browse_page_views, item_page_views, cart_page_views,
  deals_page_views, category_page_views, homepage_views, account_page_views,
  my_items_page_views, slot_booking_page_views,
  checkout_attempts, place_order_taps,
  orders_placed, order_amount, order_quantity,
  had_add_to_cart, had_purchase, reached_checkout, app_downloads
FROM keyed
WHERE bucket BETWEEN 0 AND 9
   OR bucket BETWEEN 20 AND 119
