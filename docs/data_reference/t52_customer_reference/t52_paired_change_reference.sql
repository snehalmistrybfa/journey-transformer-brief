-- buckets: 0-9,20-119
-- t52_paired_change_reference.sql
-- Reference only (written 2026-12-16). One row per customer from the pre/post paired T52 table.
--
-- Source: `wmt-mnm-core-intel.cds_core.t52_snapshots_cust_uniq_id_pre_post_paired`
-- Each row holds two snapshots of the same customer, 364 days apart:
--   pre side  = columns with no prefix (here renamed pre_*): the 364 days ENDING on snapshot_end_dt
--   post side = columns starting post_: the 364 days ENDING on post_snapshot_end_dt = snapshot_end_dt + 364 days
--   *_change  = the label comparing the two sides (UPGRADE, DOWNGRADE, MAINTAIN, CHURN, ACTIVATE, or '0. INACTIVE')
--
-- WARNING 1: THE POST SIDE LOOKS ONE YEAR PAST THE SNAPSHOT
--   post_* and *_change use purchases up to snapshot_end_dt + 364 days. That is FUTURE data for any anchor date A
--   earlier than snapshot_end_dt + 364. Use post_* and *_change only as a TARGET or label, never as an input
--   unless A is on or after post_snapshot_end_dt. The pre_* columns are safe at A after snapshot_end_dt.
--   For model inputs prefer t52_lastyear_transitions_reference.sql, which only looks backward.
--
-- WARNING 2: 2025-07-25 HAS AN EMPTY POST SIDE
--   The table has 7 start dates: 2024-05-03, 2024-08-02, 2024-11-01, 2025-01-31, 2025-05-02, 2025-07-25, 2025-08-01.
--   For 2025-07-25 the post side is empty (0 of 2.78 million sampled rows are active on the post side)
--   so every customer reads as CHURN. Never use that date. The other six are fine.
--   Post dates for the six good ones: 2025-05-02, 2025-08-01, 2025-10-31, 2026-01-30, 2026-05-01, 2026-07-31.
--
-- WARNING 3: ALL PARTITIONS WERE WRITTEN ON 2026-08-04. There is no live refresh.
--
-- WHO IS IN THE TABLE: a full join of the two dates. Customers present on only one side are kept.
--   A missing side gets tier 0 / status '0. INACTIVE' and zero counts. That is how a lost customer becomes CHURN.
--
-- CHANGE LABEL RULE (same as t52_lastyear_transitions_reference.sql; a missing or inactive side counts as tier 0)
--   ACTIVATE: pre 0, post 1-4.   CHURN: pre 1-4, post 0.   MAINTAIN: pre = post, both 1-4.
--   UPGRADE: post tier above pre tier, both 1-4.   DOWNGRADE: post tier below pre tier, both 1-4.
--   '0. INACTIVE': both 0.
--   The status change columns use the same rule on the two-value status (0. INACTIVE / 1. ACTIVE).
--
-- *_tier_pre and *_tier_post are the first digit of the subseg text (see tier_rule.sql). NULL means no value.
-- Zips: pre_zip5 and post_zip5 use the order omni, store, online (clean 5-digit zips only).
-- Bucket is our own customer hash, 0 to 999. Only buckets 0-9 and 20-119 are read.
-- Blocks: the same thirteen purchase and browse blocks as t52_customer_features_reference.sql, plus Walmart+ paid status.
WITH params AS (
  -- Change this date. It is the pre-side snapshot_end_dt (one of the six good start dates above).
  SELECT [DATE '2025-08-01'] AS snapshot_dates
)
SELECT
    snapshot_end_dt,
    post_snapshot_end_dt,
    cust_uniq_id,
    bucket,
    omni_purchase_preferred_zip_code AS pre_omni_purchase_preferred_zip_code,
    store_purchase_preferred_zip_code AS pre_store_purchase_preferred_zip_code,
    online_purchase_preferred_zip_code AS pre_online_purchase_preferred_zip_code,
    post_omni_purchase_preferred_zip_code,
    post_store_purchase_preferred_zip_code,
    post_online_purchase_preferred_zip_code,
    CASE WHEN REGEXP_CONTAINS(omni_purchase_preferred_zip_code, r'^[0-9]{5}$') THEN omni_purchase_preferred_zip_code
         WHEN REGEXP_CONTAINS(store_purchase_preferred_zip_code, r'^[0-9]{5}$') THEN store_purchase_preferred_zip_code
         WHEN REGEXP_CONTAINS(online_purchase_preferred_zip_code, r'^[0-9]{5}$') THEN online_purchase_preferred_zip_code END AS pre_zip5,
    CASE WHEN REGEXP_CONTAINS(omni_purchase_preferred_zip_code, r'^[0-9]{5}$') THEN 'omni'
         WHEN REGEXP_CONTAINS(store_purchase_preferred_zip_code, r'^[0-9]{5}$') THEN 'store'
         WHEN REGEXP_CONTAINS(online_purchase_preferred_zip_code, r'^[0-9]{5}$') THEN 'online' END AS pre_zip_source,
    CASE WHEN REGEXP_CONTAINS(post_omni_purchase_preferred_zip_code, r'^[0-9]{5}$') THEN post_omni_purchase_preferred_zip_code
         WHEN REGEXP_CONTAINS(post_store_purchase_preferred_zip_code, r'^[0-9]{5}$') THEN post_store_purchase_preferred_zip_code
         WHEN REGEXP_CONTAINS(post_online_purchase_preferred_zip_code, r'^[0-9]{5}$') THEN post_online_purchase_preferred_zip_code END AS post_zip5,
    CASE WHEN REGEXP_CONTAINS(post_omni_purchase_preferred_zip_code, r'^[0-9]{5}$') THEN 'omni'
         WHEN REGEXP_CONTAINS(post_store_purchase_preferred_zip_code, r'^[0-9]{5}$') THEN 'store'
         WHEN REGEXP_CONTAINS(post_online_purchase_preferred_zip_code, r'^[0-9]{5}$') THEN 'online' END AS post_zip_source,
    -- store, all items
    store_purchase_subseg AS pre_store_purchase_subseg,
    post_store_purchase_subseg,
    store_purchase_subseg_change,
    SAFE_CAST(SUBSTR(store_purchase_subseg, 1, 1) AS INT64) AS store_tier_pre,
    SAFE_CAST(SUBSTR(post_store_purchase_subseg, 1, 1) AS INT64) AS store_tier_post,
    store_purchase_status AS pre_store_purchase_status,
    post_store_purchase_status,
    store_purchase_status_change,
    store_purchase_active_wk_cnt AS pre_store_purchase_active_wk_cnt,
    post_store_purchase_active_wk_cnt,
    -- store, food
    store_purchase_subseg_FOOD AS pre_store_purchase_subseg_FOOD,
    post_store_purchase_subseg_FOOD,
    store_purchase_subseg_FOOD_change,
    SAFE_CAST(SUBSTR(store_purchase_subseg_FOOD, 1, 1) AS INT64) AS store_FOOD_tier_pre,
    SAFE_CAST(SUBSTR(post_store_purchase_subseg_FOOD, 1, 1) AS INT64) AS store_FOOD_tier_post,
    store_purchase_status_FOOD AS pre_store_purchase_status_FOOD,
    post_store_purchase_status_FOOD,
    store_purchase_status_FOOD_change,
    store_purchase_active_wk_cnt_FOOD AS pre_store_purchase_active_wk_cnt_FOOD,
    post_store_purchase_active_wk_cnt_FOOD,
    -- store, private label (store brands)
    store_purchase_subseg_PRIVATE_LABEL AS pre_store_purchase_subseg_PRIVATE_LABEL,
    post_store_purchase_subseg_PRIVATE_LABEL,
    store_purchase_subseg_PRIVATE_LABEL_change,
    SAFE_CAST(SUBSTR(store_purchase_subseg_PRIVATE_LABEL, 1, 1) AS INT64) AS store_PRIVATE_LABEL_tier_pre,
    SAFE_CAST(SUBSTR(post_store_purchase_subseg_PRIVATE_LABEL, 1, 1) AS INT64) AS store_PRIVATE_LABEL_tier_post,
    store_purchase_status_PRIVATE_LABEL AS pre_store_purchase_status_PRIVATE_LABEL,
    post_store_purchase_status_PRIVATE_LABEL,
    store_purchase_status_PRIVATE_LABEL_change,
    store_purchase_active_wk_cnt_PRIVATE_LABEL AS pre_store_purchase_active_wk_cnt_PRIVATE_LABEL,
    post_store_purchase_active_wk_cnt_PRIVATE_LABEL,
    -- online, all items
    online_purchase_subseg AS pre_online_purchase_subseg,
    post_online_purchase_subseg,
    online_purchase_subseg_change,
    SAFE_CAST(SUBSTR(online_purchase_subseg, 1, 1) AS INT64) AS online_tier_pre,
    SAFE_CAST(SUBSTR(post_online_purchase_subseg, 1, 1) AS INT64) AS online_tier_post,
    online_purchase_status AS pre_online_purchase_status,
    post_online_purchase_status,
    online_purchase_status_change,
    online_purchase_active_wk_cnt AS pre_online_purchase_active_wk_cnt,
    post_online_purchase_active_wk_cnt,
    -- online, food
    online_purchase_subseg_FOOD AS pre_online_purchase_subseg_FOOD,
    post_online_purchase_subseg_FOOD,
    online_purchase_subseg_FOOD_change,
    SAFE_CAST(SUBSTR(online_purchase_subseg_FOOD, 1, 1) AS INT64) AS online_FOOD_tier_pre,
    SAFE_CAST(SUBSTR(post_online_purchase_subseg_FOOD, 1, 1) AS INT64) AS online_FOOD_tier_post,
    online_purchase_status_FOOD AS pre_online_purchase_status_FOOD,
    post_online_purchase_status_FOOD,
    online_purchase_status_FOOD_change,
    online_purchase_active_wk_cnt_FOOD AS pre_online_purchase_active_wk_cnt_FOOD,
    post_online_purchase_active_wk_cnt_FOOD,
    -- online, private label (store brands)
    online_purchase_subseg_PRIVATE_LABEL AS pre_online_purchase_subseg_PRIVATE_LABEL,
    post_online_purchase_subseg_PRIVATE_LABEL,
    online_purchase_subseg_PRIVATE_LABEL_change,
    SAFE_CAST(SUBSTR(online_purchase_subseg_PRIVATE_LABEL, 1, 1) AS INT64) AS online_PRIVATE_LABEL_tier_pre,
    SAFE_CAST(SUBSTR(post_online_purchase_subseg_PRIVATE_LABEL, 1, 1) AS INT64) AS online_PRIVATE_LABEL_tier_post,
    online_purchase_status_PRIVATE_LABEL AS pre_online_purchase_status_PRIVATE_LABEL,
    post_online_purchase_status_PRIVATE_LABEL,
    online_purchase_status_PRIVATE_LABEL_change,
    online_purchase_active_wk_cnt_PRIVATE_LABEL AS pre_online_purchase_active_wk_cnt_PRIVATE_LABEL,
    post_online_purchase_active_wk_cnt_PRIVATE_LABEL,
    -- online, pickup and delivery (OPD)
    online_purchase_subseg_OPD AS pre_online_purchase_subseg_OPD,
    post_online_purchase_subseg_OPD,
    online_purchase_subseg_OPD_change,
    SAFE_CAST(SUBSTR(online_purchase_subseg_OPD, 1, 1) AS INT64) AS online_OPD_tier_pre,
    SAFE_CAST(SUBSTR(post_online_purchase_subseg_OPD, 1, 1) AS INT64) AS online_OPD_tier_post,
    online_purchase_status_OPD AS pre_online_purchase_status_OPD,
    post_online_purchase_status_OPD,
    online_purchase_status_OPD_change,
    online_purchase_active_wk_cnt_OPD AS pre_online_purchase_active_wk_cnt_OPD,
    post_online_purchase_active_wk_cnt_OPD,
    -- online, scheduled delivery
    online_purchase_subseg_SCHEDULED_DELIVERY AS pre_online_purchase_subseg_SCHEDULED_DELIVERY,
    post_online_purchase_subseg_SCHEDULED_DELIVERY,
    online_purchase_subseg_SCHEDULED_DELIVERY_change,
    SAFE_CAST(SUBSTR(online_purchase_subseg_SCHEDULED_DELIVERY, 1, 1) AS INT64) AS online_SCHEDULED_DELIVERY_tier_pre,
    SAFE_CAST(SUBSTR(post_online_purchase_subseg_SCHEDULED_DELIVERY, 1, 1) AS INT64) AS online_SCHEDULED_DELIVERY_tier_post,
    online_purchase_status_SCHEDULED_DELIVERY AS pre_online_purchase_status_SCHEDULED_DELIVERY,
    post_online_purchase_status_SCHEDULED_DELIVERY,
    online_purchase_status_SCHEDULED_DELIVERY_change,
    online_purchase_active_wk_cnt_SCHEDULED_DELIVERY AS pre_online_purchase_active_wk_cnt_SCHEDULED_DELIVERY,
    post_online_purchase_active_wk_cnt_SCHEDULED_DELIVERY,
    -- online, express delivery
    online_purchase_subseg_EXPRESS_DELIVERY AS pre_online_purchase_subseg_EXPRESS_DELIVERY,
    post_online_purchase_subseg_EXPRESS_DELIVERY,
    online_purchase_subseg_EXPRESS_DELIVERY_change,
    SAFE_CAST(SUBSTR(online_purchase_subseg_EXPRESS_DELIVERY, 1, 1) AS INT64) AS online_EXPRESS_DELIVERY_tier_pre,
    SAFE_CAST(SUBSTR(post_online_purchase_subseg_EXPRESS_DELIVERY, 1, 1) AS INT64) AS online_EXPRESS_DELIVERY_tier_post,
    online_purchase_status_EXPRESS_DELIVERY AS pre_online_purchase_status_EXPRESS_DELIVERY,
    post_online_purchase_status_EXPRESS_DELIVERY,
    online_purchase_status_EXPRESS_DELIVERY_change,
    online_purchase_active_wk_cnt_EXPRESS_DELIVERY AS pre_online_purchase_active_wk_cnt_EXPRESS_DELIVERY,
    post_online_purchase_active_wk_cnt_EXPRESS_DELIVERY,
    -- online, scheduled pickup (extra: used for one pop_share column)
    online_purchase_subseg_SCHEDULED_PICKUP AS pre_online_purchase_subseg_SCHEDULED_PICKUP,
    post_online_purchase_subseg_SCHEDULED_PICKUP,
    online_purchase_subseg_SCHEDULED_PICKUP_change,
    SAFE_CAST(SUBSTR(online_purchase_subseg_SCHEDULED_PICKUP, 1, 1) AS INT64) AS online_SCHEDULED_PICKUP_tier_pre,
    SAFE_CAST(SUBSTR(post_online_purchase_subseg_SCHEDULED_PICKUP, 1, 1) AS INT64) AS online_SCHEDULED_PICKUP_tier_post,
    online_purchase_status_SCHEDULED_PICKUP AS pre_online_purchase_status_SCHEDULED_PICKUP,
    post_online_purchase_status_SCHEDULED_PICKUP,
    online_purchase_status_SCHEDULED_PICKUP_change,
    online_purchase_active_wk_cnt_SCHEDULED_PICKUP AS pre_online_purchase_active_wk_cnt_SCHEDULED_PICKUP,
    post_online_purchase_active_wk_cnt_SCHEDULED_PICKUP,
    -- store and online pooled
    omni_purchase_subseg AS pre_omni_purchase_subseg,
    post_omni_purchase_subseg,
    omni_purchase_subseg_change,
    SAFE_CAST(SUBSTR(omni_purchase_subseg, 1, 1) AS INT64) AS omni_tier_pre,
    SAFE_CAST(SUBSTR(post_omni_purchase_subseg, 1, 1) AS INT64) AS omni_tier_post,
    omni_purchase_status AS pre_omni_purchase_status,
    post_omni_purchase_status,
    omni_purchase_status_change,
    omni_purchase_active_wk_cnt AS pre_omni_purchase_active_wk_cnt,
    post_omni_purchase_active_wk_cnt,
    -- store and online pooled, paid with EBT (food benefits)
    omni_purchase_subseg_EBT AS pre_omni_purchase_subseg_EBT,
    post_omni_purchase_subseg_EBT,
    omni_purchase_subseg_EBT_change,
    SAFE_CAST(SUBSTR(omni_purchase_subseg_EBT, 1, 1) AS INT64) AS omni_EBT_tier_pre,
    SAFE_CAST(SUBSTR(post_omni_purchase_subseg_EBT, 1, 1) AS INT64) AS omni_EBT_tier_post,
    omni_purchase_status_EBT AS pre_omni_purchase_status_EBT,
    post_omni_purchase_status_EBT,
    omni_purchase_status_EBT_change,
    omni_purchase_active_wk_cnt_EBT AS pre_omni_purchase_active_wk_cnt_EBT,
    post_omni_purchase_active_wk_cnt_EBT,
    -- app browsing weeks (not purchases)
    browse_app_subseg AS pre_browse_app_subseg,
    post_browse_app_subseg,
    browse_app_subseg_change,
    SAFE_CAST(SUBSTR(browse_app_subseg, 1, 1) AS INT64) AS browse_app_tier_pre,
    SAFE_CAST(SUBSTR(post_browse_app_subseg, 1, 1) AS INT64) AS browse_app_tier_post,
    browse_app_status AS pre_browse_app_status,
    post_browse_app_status,
    browse_app_status_change,
    browse_app_active_wk_cnt AS pre_browse_app_active_wk_cnt,
    post_browse_app_active_wk_cnt,
    -- Walmart+ paid membership: status text only
    membership_wplus_paid_status AS pre_membership_wplus_paid_status,
    post_membership_wplus_paid_status,
    membership_wplus_paid_status_change
FROM (
  SELECT
    snapshot_end_dt,
    post_snapshot_end_dt,
    cust_uniq_id,
    omni_purchase_preferred_zip_code,
    store_purchase_preferred_zip_code,
    online_purchase_preferred_zip_code,
    post_omni_purchase_preferred_zip_code,
    post_store_purchase_preferred_zip_code,
    post_online_purchase_preferred_zip_code,
    store_purchase_subseg,
    store_purchase_status,
    store_purchase_active_wk_cnt,
    post_store_purchase_subseg,
    post_store_purchase_status,
    post_store_purchase_active_wk_cnt,
    store_purchase_subseg_change,
    store_purchase_status_change,
    store_purchase_subseg_FOOD,
    store_purchase_status_FOOD,
    store_purchase_active_wk_cnt_FOOD,
    post_store_purchase_subseg_FOOD,
    post_store_purchase_status_FOOD,
    post_store_purchase_active_wk_cnt_FOOD,
    store_purchase_subseg_FOOD_change,
    store_purchase_status_FOOD_change,
    store_purchase_subseg_PRIVATE_LABEL,
    store_purchase_status_PRIVATE_LABEL,
    store_purchase_active_wk_cnt_PRIVATE_LABEL,
    post_store_purchase_subseg_PRIVATE_LABEL,
    post_store_purchase_status_PRIVATE_LABEL,
    post_store_purchase_active_wk_cnt_PRIVATE_LABEL,
    store_purchase_subseg_PRIVATE_LABEL_change,
    store_purchase_status_PRIVATE_LABEL_change,
    online_purchase_subseg,
    online_purchase_status,
    online_purchase_active_wk_cnt,
    post_online_purchase_subseg,
    post_online_purchase_status,
    post_online_purchase_active_wk_cnt,
    online_purchase_subseg_change,
    online_purchase_status_change,
    online_purchase_subseg_FOOD,
    online_purchase_status_FOOD,
    online_purchase_active_wk_cnt_FOOD,
    post_online_purchase_subseg_FOOD,
    post_online_purchase_status_FOOD,
    post_online_purchase_active_wk_cnt_FOOD,
    online_purchase_subseg_FOOD_change,
    online_purchase_status_FOOD_change,
    online_purchase_subseg_PRIVATE_LABEL,
    online_purchase_status_PRIVATE_LABEL,
    online_purchase_active_wk_cnt_PRIVATE_LABEL,
    post_online_purchase_subseg_PRIVATE_LABEL,
    post_online_purchase_status_PRIVATE_LABEL,
    post_online_purchase_active_wk_cnt_PRIVATE_LABEL,
    online_purchase_subseg_PRIVATE_LABEL_change,
    online_purchase_status_PRIVATE_LABEL_change,
    online_purchase_subseg_OPD,
    online_purchase_status_OPD,
    online_purchase_active_wk_cnt_OPD,
    post_online_purchase_subseg_OPD,
    post_online_purchase_status_OPD,
    post_online_purchase_active_wk_cnt_OPD,
    online_purchase_subseg_OPD_change,
    online_purchase_status_OPD_change,
    online_purchase_subseg_SCHEDULED_DELIVERY,
    online_purchase_status_SCHEDULED_DELIVERY,
    online_purchase_active_wk_cnt_SCHEDULED_DELIVERY,
    post_online_purchase_subseg_SCHEDULED_DELIVERY,
    post_online_purchase_status_SCHEDULED_DELIVERY,
    post_online_purchase_active_wk_cnt_SCHEDULED_DELIVERY,
    online_purchase_subseg_SCHEDULED_DELIVERY_change,
    online_purchase_status_SCHEDULED_DELIVERY_change,
    online_purchase_subseg_EXPRESS_DELIVERY,
    online_purchase_status_EXPRESS_DELIVERY,
    online_purchase_active_wk_cnt_EXPRESS_DELIVERY,
    post_online_purchase_subseg_EXPRESS_DELIVERY,
    post_online_purchase_status_EXPRESS_DELIVERY,
    post_online_purchase_active_wk_cnt_EXPRESS_DELIVERY,
    online_purchase_subseg_EXPRESS_DELIVERY_change,
    online_purchase_status_EXPRESS_DELIVERY_change,
    online_purchase_subseg_SCHEDULED_PICKUP,
    online_purchase_status_SCHEDULED_PICKUP,
    online_purchase_active_wk_cnt_SCHEDULED_PICKUP,
    post_online_purchase_subseg_SCHEDULED_PICKUP,
    post_online_purchase_status_SCHEDULED_PICKUP,
    post_online_purchase_active_wk_cnt_SCHEDULED_PICKUP,
    online_purchase_subseg_SCHEDULED_PICKUP_change,
    online_purchase_status_SCHEDULED_PICKUP_change,
    omni_purchase_subseg,
    omni_purchase_status,
    omni_purchase_active_wk_cnt,
    post_omni_purchase_subseg,
    post_omni_purchase_status,
    post_omni_purchase_active_wk_cnt,
    omni_purchase_subseg_change,
    omni_purchase_status_change,
    omni_purchase_subseg_EBT,
    omni_purchase_status_EBT,
    omni_purchase_active_wk_cnt_EBT,
    post_omni_purchase_subseg_EBT,
    post_omni_purchase_status_EBT,
    post_omni_purchase_active_wk_cnt_EBT,
    omni_purchase_subseg_EBT_change,
    omni_purchase_status_EBT_change,
    browse_app_subseg,
    browse_app_status,
    browse_app_active_wk_cnt,
    post_browse_app_subseg,
    post_browse_app_status,
    post_browse_app_active_wk_cnt,
    browse_app_subseg_change,
    browse_app_status_change,
    membership_wplus_paid_status,
    post_membership_wplus_paid_status,
    membership_wplus_paid_status_change,
    MOD(ABS(FARM_FINGERPRINT(CAST(cust_uniq_id AS STRING))), 1000) AS bucket
  FROM `wmt-mnm-core-intel.cds_core.t52_snapshots_cust_uniq_id_pre_post_paired`
  WHERE snapshot_end_dt IN UNNEST((SELECT snapshot_dates FROM params))
)
WHERE (bucket BETWEEN 0 AND 9 OR bucket BETWEEN 20 AND 119)
