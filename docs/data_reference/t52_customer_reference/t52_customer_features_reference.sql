-- buckets: 0-9,20-119
-- t52_customer_features_reference.sql
-- Reference only (written 2026-12-16). Shows which T52 columns feed each shopping block and how a tier is read.
--
-- What you get: one row per customer per snapshot date. No GROUP BY, no roll-up.
-- Source: `wmt-mnm-core-intel.cds_core.t52_snapshots_cust_uniq_id` (one row per customer per snapshot_end_dt).
-- Every number here describes the 364 days that END on snapshot_end_dt. Nothing after that date is used.
--
-- HOW TO JOIN THIS TO A CUSTOMER SEQUENCE MODEL (the as-of rule)
--   For an anchor date A (the day you predict from), use the LATEST snapshot with snapshot_end_dt strictly before A.
--   Do not join to one fixed snapshot for every anchor: that lets later data leak into earlier anchors.
--   Snapshot dates in the table: 2024-05-03, 2024-08-02, 2024-11-01, 2025-01-31, 2025-05-02, 2025-07-25
--   2025-08-01, 2025-10-31, 2026-01-30, 2026-05-01, 2026-07-24, 2026-07-31.
--   Pick the date per anchor in your own code, then change snapshot_dates in the first block below.
--
-- WHAT A TIER IS
--   Tier = first digit of the subseg text. It is how many calendar weeks (Saturday start) in the 364-day window
--   had at least one purchase: 0 = none, 1 = 1-11 weeks, 2 = 12-23, 3 = 24-47, 4 = 48 or more.
--   See tier_rule.sql for the exact rule. The weeks column (active_wk_cnt) is also returned so you can use it directly.
--   A tier of NULL means the customer had no row for that block. The ladder treats that the same as tier 0.
--
-- WHO IS IN THE TABLE
--   Everyone with any store, online, browse or Walmart+ record that year, inactive customers included.
--   A customer is NOT in the snapshot if they had no activity of any kind in the window.
--
-- ZIPS
--   Each preferred zip is the zip with the most distinct orders in the 364 days (ties go to the lowest zip).
--   Online uses the billing zip. Store uses the customer zip on the store record. Omni pools both order types.
--   Blank zips are not removed before ranking, so a blank can win. About 38 percent of customers have no omni zip.
--   zip5 = the first of omni, store, online that is a clean 5-digit zip. zip_source says which one was used.
--
-- BUCKETS
--   bucket is our own customer hash (0-999), not a T52 column. Only buckets 0-9 and 20-119 are read here.
--   Use the same two ranges in every query that reads T52.
--
-- BLOCKS: store, store FOOD, store PRIVATE_LABEL, online, online FOOD, online PRIVATE_LABEL, online OPD
--   online SCHEDULED_DELIVERY, online EXPRESS_DELIVERY, online SCHEDULED_PICKUP (extra), omni, omni EBT
--   browse_app, and Walmart+ paid membership.
-- Private label is a real T52 block: *_subseg_PRIVATE_LABEL, *_status_PRIVATE_LABEL, *_active_wk_cnt_PRIVATE_LABEL
--   exist for store, online and omni.
WITH params AS (
  -- Change this list to the snapshot date(s) you want. One date gives one row per customer.
  SELECT [DATE '2025-08-01'] AS snapshot_dates
)
SELECT
    snapshot_end_dt,
    cust_uniq_id,
    bucket,
    omni_purchase_preferred_zip_code,
    store_purchase_preferred_zip_code,
    online_purchase_preferred_zip_code,
    CASE WHEN REGEXP_CONTAINS(omni_purchase_preferred_zip_code, r'^[0-9]{5}$') THEN omni_purchase_preferred_zip_code
         WHEN REGEXP_CONTAINS(store_purchase_preferred_zip_code, r'^[0-9]{5}$') THEN store_purchase_preferred_zip_code
         WHEN REGEXP_CONTAINS(online_purchase_preferred_zip_code, r'^[0-9]{5}$') THEN online_purchase_preferred_zip_code END AS zip5,
    CASE WHEN REGEXP_CONTAINS(omni_purchase_preferred_zip_code, r'^[0-9]{5}$') THEN 'omni'
         WHEN REGEXP_CONTAINS(store_purchase_preferred_zip_code, r'^[0-9]{5}$') THEN 'store'
         WHEN REGEXP_CONTAINS(online_purchase_preferred_zip_code, r'^[0-9]{5}$') THEN 'online' END AS zip_source,
    -- store, all items
    store_purchase_subseg,
    store_purchase_status,
    store_purchase_active_wk_cnt,
    SAFE_CAST(SUBSTR(store_purchase_subseg, 1, 1) AS INT64) AS store_tier,
    -- store, food
    store_purchase_subseg_FOOD,
    store_purchase_status_FOOD,
    store_purchase_active_wk_cnt_FOOD,
    SAFE_CAST(SUBSTR(store_purchase_subseg_FOOD, 1, 1) AS INT64) AS store_FOOD_tier,
    -- store, private label (store brands)
    store_purchase_subseg_PRIVATE_LABEL,
    store_purchase_status_PRIVATE_LABEL,
    store_purchase_active_wk_cnt_PRIVATE_LABEL,
    SAFE_CAST(SUBSTR(store_purchase_subseg_PRIVATE_LABEL, 1, 1) AS INT64) AS store_PRIVATE_LABEL_tier,
    -- online, all items
    online_purchase_subseg,
    online_purchase_status,
    online_purchase_active_wk_cnt,
    SAFE_CAST(SUBSTR(online_purchase_subseg, 1, 1) AS INT64) AS online_tier,
    -- online, food
    online_purchase_subseg_FOOD,
    online_purchase_status_FOOD,
    online_purchase_active_wk_cnt_FOOD,
    SAFE_CAST(SUBSTR(online_purchase_subseg_FOOD, 1, 1) AS INT64) AS online_FOOD_tier,
    -- online, private label (store brands)
    online_purchase_subseg_PRIVATE_LABEL,
    online_purchase_status_PRIVATE_LABEL,
    online_purchase_active_wk_cnt_PRIVATE_LABEL,
    SAFE_CAST(SUBSTR(online_purchase_subseg_PRIVATE_LABEL, 1, 1) AS INT64) AS online_PRIVATE_LABEL_tier,
    -- online, pickup and delivery (OPD)
    online_purchase_subseg_OPD,
    online_purchase_status_OPD,
    online_purchase_active_wk_cnt_OPD,
    SAFE_CAST(SUBSTR(online_purchase_subseg_OPD, 1, 1) AS INT64) AS online_OPD_tier,
    -- online, scheduled delivery
    online_purchase_subseg_SCHEDULED_DELIVERY,
    online_purchase_status_SCHEDULED_DELIVERY,
    online_purchase_active_wk_cnt_SCHEDULED_DELIVERY,
    SAFE_CAST(SUBSTR(online_purchase_subseg_SCHEDULED_DELIVERY, 1, 1) AS INT64) AS online_SCHEDULED_DELIVERY_tier,
    -- online, express delivery
    online_purchase_subseg_EXPRESS_DELIVERY,
    online_purchase_status_EXPRESS_DELIVERY,
    online_purchase_active_wk_cnt_EXPRESS_DELIVERY,
    SAFE_CAST(SUBSTR(online_purchase_subseg_EXPRESS_DELIVERY, 1, 1) AS INT64) AS online_EXPRESS_DELIVERY_tier,
    -- online, scheduled pickup (extra: used for one pop_share column)
    online_purchase_subseg_SCHEDULED_PICKUP,
    online_purchase_status_SCHEDULED_PICKUP,
    online_purchase_active_wk_cnt_SCHEDULED_PICKUP,
    SAFE_CAST(SUBSTR(online_purchase_subseg_SCHEDULED_PICKUP, 1, 1) AS INT64) AS online_SCHEDULED_PICKUP_tier,
    -- store and online pooled
    omni_purchase_subseg,
    omni_purchase_status,
    omni_purchase_active_wk_cnt,
    SAFE_CAST(SUBSTR(omni_purchase_subseg, 1, 1) AS INT64) AS omni_tier,
    -- store and online pooled, paid with EBT (food benefits)
    omni_purchase_subseg_EBT,
    omni_purchase_status_EBT,
    omni_purchase_active_wk_cnt_EBT,
    SAFE_CAST(SUBSTR(omni_purchase_subseg_EBT, 1, 1) AS INT64) AS omni_EBT_tier,
    -- app browsing weeks (not purchases)
    browse_app_subseg,
    browse_app_status,
    browse_app_active_wk_cnt,
    SAFE_CAST(SUBSTR(browse_app_subseg, 1, 1) AS INT64) AS browse_app_tier,
    -- Walmart+ membership: status text only, no tier and no active weeks
    membership_wplus_paid_status,
    membership_wplus_status,
    IF(membership_wplus_paid_status LIKE '1.%', 1, 0) AS membership_wplus_paid_is_active
FROM (
  SELECT
    snapshot_end_dt,
    cust_uniq_id,
    omni_purchase_preferred_zip_code,
    store_purchase_preferred_zip_code,
    online_purchase_preferred_zip_code,
    store_purchase_subseg,
    store_purchase_status,
    store_purchase_active_wk_cnt,
    store_purchase_subseg_FOOD,
    store_purchase_status_FOOD,
    store_purchase_active_wk_cnt_FOOD,
    store_purchase_subseg_PRIVATE_LABEL,
    store_purchase_status_PRIVATE_LABEL,
    store_purchase_active_wk_cnt_PRIVATE_LABEL,
    online_purchase_subseg,
    online_purchase_status,
    online_purchase_active_wk_cnt,
    online_purchase_subseg_FOOD,
    online_purchase_status_FOOD,
    online_purchase_active_wk_cnt_FOOD,
    online_purchase_subseg_PRIVATE_LABEL,
    online_purchase_status_PRIVATE_LABEL,
    online_purchase_active_wk_cnt_PRIVATE_LABEL,
    online_purchase_subseg_OPD,
    online_purchase_status_OPD,
    online_purchase_active_wk_cnt_OPD,
    online_purchase_subseg_SCHEDULED_DELIVERY,
    online_purchase_status_SCHEDULED_DELIVERY,
    online_purchase_active_wk_cnt_SCHEDULED_DELIVERY,
    online_purchase_subseg_EXPRESS_DELIVERY,
    online_purchase_status_EXPRESS_DELIVERY,
    online_purchase_active_wk_cnt_EXPRESS_DELIVERY,
    online_purchase_subseg_SCHEDULED_PICKUP,
    online_purchase_status_SCHEDULED_PICKUP,
    online_purchase_active_wk_cnt_SCHEDULED_PICKUP,
    omni_purchase_subseg,
    omni_purchase_status,
    omni_purchase_active_wk_cnt,
    omni_purchase_subseg_EBT,
    omni_purchase_status_EBT,
    omni_purchase_active_wk_cnt_EBT,
    browse_app_subseg,
    browse_app_status,
    browse_app_active_wk_cnt,
    membership_wplus_paid_status,
    membership_wplus_status,
    MOD(ABS(FARM_FINGERPRINT(CAST(cust_uniq_id AS STRING))), 1000) AS bucket
  FROM `wmt-mnm-core-intel.cds_core.t52_snapshots_cust_uniq_id`
  WHERE snapshot_end_dt IN UNNEST((SELECT snapshot_dates FROM params))
)
WHERE (bucket BETWEEN 0 AND 9 OR bucket BETWEEN 20 AND 119)
