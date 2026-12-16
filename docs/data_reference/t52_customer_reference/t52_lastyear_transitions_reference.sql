-- buckets: 0-9,20-119
-- t52_lastyear_transitions_reference.sql
-- Reference only (written 2026-12-16). One row per customer: tier a year ago, tier now, and the move between them.
--
-- Source: `wmt-mnm-core-intel.cds_core.t52_snapshots_cust_uniq_id` read twice, at S-364 (a year before) and at S, joined on cust_uniq_id.
-- Only data up to S is used: the S snapshot looks back 364 days from S, and the S-364 snapshot looks back from S-364.
-- Nothing after S is read, so these columns are safe as inputs at any anchor date A where S is the latest
-- snapshot strictly before A (the as-of rule).
--
-- WHICH S VALUES WORK (S-364 must exist in the table)
--   Works: 2025-05-02, 2025-08-01, 2025-10-31, 2026-01-30, 2026-05-01, 2026-07-31.
--   Does not work: any S up to 2025-01-31 (table starts 2024-05-03, no earlier snapshot).
--   Do not use 2025-07-25 as S (no snapshot exists 364 days before it, 2024-07-26 is missing).
--   Do not use 2026-07-24 as S either: its year-earlier partner is 2025-07-25, a date we never use because its
--   paired end side is empty (reads as 100 percent churn).
--
-- THE TRANSITION RULE (tier now = tier at S, tier before = tier at S-364; a missing tier counts as 0)
--   INACTIVE   before = 0 and now = 0     (no purchase in either year)
--   ACTIVATE   before = 0 and now >= 1    (started buying)
--   CHURN      before >= 1 and now = 0    (stopped buying)
--   UPGRADE    both >= 1 and now > before
--   DOWNGRADE  both >= 1 and now < before
--   MAINTAIN   both >= 1 and now = before
-- This is the same rule as the *_change columns of the paired table, with one label change:
-- the paired table writes '0. INACTIVE' for the both-zero case. Here it is INACTIVE.
-- A customer with no row at all in one of the two snapshots counts as tier 0 on that side, so a customer who left the
-- table shows as CHURN and a brand-new customer shows as ACTIVATE.
--
-- ZIPS: zip5_prev / zip_source_prev come from S-364 (where the customer lived at the start of the year);
-- zip5_cur / zip_source_cur from S. Fallback order omni, then store, then online, clean 5-digit zips only.
-- Customers with no purchase in the year before a snapshot have no zip on that side.
-- Walmart+ membership has no tier, so it has no transition here. Use membership_wplus_paid_status as a plain flag.
--
-- Tier columns: first digit of *_subseg (0 inactive, 1 casual 1-11 weeks, 2 monthly 12-23, 3 bi-weekly 24-47, 4 weekly 48+).
-- Bucket is our own customer hash, 0 to 999. Only buckets 0-9 and 20-119 are read, on both reads.
WITH params AS (
  -- Change this date. It is S, the later snapshot. The earlier one is S minus 364 days.
  SELECT DATE '2025-08-01' AS s_date
),
prev AS (
  SELECT
    cust_uniq_id,
    bucket,
    CASE WHEN REGEXP_CONTAINS(omni_purchase_preferred_zip_code, r'^[0-9]{5}$') THEN omni_purchase_preferred_zip_code
         WHEN REGEXP_CONTAINS(store_purchase_preferred_zip_code, r'^[0-9]{5}$') THEN store_purchase_preferred_zip_code
         WHEN REGEXP_CONTAINS(online_purchase_preferred_zip_code, r'^[0-9]{5}$') THEN online_purchase_preferred_zip_code END AS zip5,
    CASE WHEN REGEXP_CONTAINS(omni_purchase_preferred_zip_code, r'^[0-9]{5}$') THEN 'omni'
         WHEN REGEXP_CONTAINS(store_purchase_preferred_zip_code, r'^[0-9]{5}$') THEN 'store'
         WHEN REGEXP_CONTAINS(online_purchase_preferred_zip_code, r'^[0-9]{5}$') THEN 'online' END AS zip_source,
    IFNULL(SAFE_CAST(SUBSTR(store_purchase_subseg, 1, 1) AS INT64), 0) AS store_tier,
    IFNULL(SAFE_CAST(SUBSTR(store_purchase_subseg_FOOD, 1, 1) AS INT64), 0) AS store_FOOD_tier,
    IFNULL(SAFE_CAST(SUBSTR(store_purchase_subseg_PRIVATE_LABEL, 1, 1) AS INT64), 0) AS store_PRIVATE_LABEL_tier,
    IFNULL(SAFE_CAST(SUBSTR(online_purchase_subseg, 1, 1) AS INT64), 0) AS online_tier,
    IFNULL(SAFE_CAST(SUBSTR(online_purchase_subseg_FOOD, 1, 1) AS INT64), 0) AS online_FOOD_tier,
    IFNULL(SAFE_CAST(SUBSTR(online_purchase_subseg_PRIVATE_LABEL, 1, 1) AS INT64), 0) AS online_PRIVATE_LABEL_tier,
    IFNULL(SAFE_CAST(SUBSTR(online_purchase_subseg_OPD, 1, 1) AS INT64), 0) AS online_OPD_tier,
    IFNULL(SAFE_CAST(SUBSTR(online_purchase_subseg_SCHEDULED_DELIVERY, 1, 1) AS INT64), 0) AS online_SCHEDULED_DELIVERY_tier,
    IFNULL(SAFE_CAST(SUBSTR(online_purchase_subseg_EXPRESS_DELIVERY, 1, 1) AS INT64), 0) AS online_EXPRESS_DELIVERY_tier,
    IFNULL(SAFE_CAST(SUBSTR(online_purchase_subseg_SCHEDULED_PICKUP, 1, 1) AS INT64), 0) AS online_SCHEDULED_PICKUP_tier,
    IFNULL(SAFE_CAST(SUBSTR(omni_purchase_subseg, 1, 1) AS INT64), 0) AS omni_tier,
    IFNULL(SAFE_CAST(SUBSTR(omni_purchase_subseg_EBT, 1, 1) AS INT64), 0) AS omni_EBT_tier,
    IFNULL(SAFE_CAST(SUBSTR(browse_app_subseg, 1, 1) AS INT64), 0) AS browse_app_tier
  FROM (
    SELECT
      snapshot_end_dt,
      cust_uniq_id,
      omni_purchase_preferred_zip_code,
      store_purchase_preferred_zip_code,
      online_purchase_preferred_zip_code,
      store_purchase_subseg,
      store_purchase_subseg_FOOD,
      store_purchase_subseg_PRIVATE_LABEL,
      online_purchase_subseg,
      online_purchase_subseg_FOOD,
      online_purchase_subseg_PRIVATE_LABEL,
      online_purchase_subseg_OPD,
      online_purchase_subseg_SCHEDULED_DELIVERY,
      online_purchase_subseg_EXPRESS_DELIVERY,
      online_purchase_subseg_SCHEDULED_PICKUP,
      omni_purchase_subseg,
      omni_purchase_subseg_EBT,
      browse_app_subseg,
      MOD(ABS(FARM_FINGERPRINT(CAST(cust_uniq_id AS STRING))), 1000) AS bucket
    FROM `wmt-mnm-core-intel.cds_core.t52_snapshots_cust_uniq_id`
    WHERE snapshot_end_dt = DATE_SUB((SELECT s_date FROM params), INTERVAL 364 DAY)
  )
  WHERE (bucket BETWEEN 0 AND 9 OR bucket BETWEEN 20 AND 119)
),
cur AS (
  SELECT
    cust_uniq_id,
    bucket,
    CASE WHEN REGEXP_CONTAINS(omni_purchase_preferred_zip_code, r'^[0-9]{5}$') THEN omni_purchase_preferred_zip_code
         WHEN REGEXP_CONTAINS(store_purchase_preferred_zip_code, r'^[0-9]{5}$') THEN store_purchase_preferred_zip_code
         WHEN REGEXP_CONTAINS(online_purchase_preferred_zip_code, r'^[0-9]{5}$') THEN online_purchase_preferred_zip_code END AS zip5,
    CASE WHEN REGEXP_CONTAINS(omni_purchase_preferred_zip_code, r'^[0-9]{5}$') THEN 'omni'
         WHEN REGEXP_CONTAINS(store_purchase_preferred_zip_code, r'^[0-9]{5}$') THEN 'store'
         WHEN REGEXP_CONTAINS(online_purchase_preferred_zip_code, r'^[0-9]{5}$') THEN 'online' END AS zip_source,
    IFNULL(SAFE_CAST(SUBSTR(store_purchase_subseg, 1, 1) AS INT64), 0) AS store_tier,
    IFNULL(SAFE_CAST(SUBSTR(store_purchase_subseg_FOOD, 1, 1) AS INT64), 0) AS store_FOOD_tier,
    IFNULL(SAFE_CAST(SUBSTR(store_purchase_subseg_PRIVATE_LABEL, 1, 1) AS INT64), 0) AS store_PRIVATE_LABEL_tier,
    IFNULL(SAFE_CAST(SUBSTR(online_purchase_subseg, 1, 1) AS INT64), 0) AS online_tier,
    IFNULL(SAFE_CAST(SUBSTR(online_purchase_subseg_FOOD, 1, 1) AS INT64), 0) AS online_FOOD_tier,
    IFNULL(SAFE_CAST(SUBSTR(online_purchase_subseg_PRIVATE_LABEL, 1, 1) AS INT64), 0) AS online_PRIVATE_LABEL_tier,
    IFNULL(SAFE_CAST(SUBSTR(online_purchase_subseg_OPD, 1, 1) AS INT64), 0) AS online_OPD_tier,
    IFNULL(SAFE_CAST(SUBSTR(online_purchase_subseg_SCHEDULED_DELIVERY, 1, 1) AS INT64), 0) AS online_SCHEDULED_DELIVERY_tier,
    IFNULL(SAFE_CAST(SUBSTR(online_purchase_subseg_EXPRESS_DELIVERY, 1, 1) AS INT64), 0) AS online_EXPRESS_DELIVERY_tier,
    IFNULL(SAFE_CAST(SUBSTR(online_purchase_subseg_SCHEDULED_PICKUP, 1, 1) AS INT64), 0) AS online_SCHEDULED_PICKUP_tier,
    IFNULL(SAFE_CAST(SUBSTR(omni_purchase_subseg, 1, 1) AS INT64), 0) AS omni_tier,
    IFNULL(SAFE_CAST(SUBSTR(omni_purchase_subseg_EBT, 1, 1) AS INT64), 0) AS omni_EBT_tier,
    IFNULL(SAFE_CAST(SUBSTR(browse_app_subseg, 1, 1) AS INT64), 0) AS browse_app_tier
  FROM (
    SELECT
      snapshot_end_dt,
      cust_uniq_id,
      omni_purchase_preferred_zip_code,
      store_purchase_preferred_zip_code,
      online_purchase_preferred_zip_code,
      store_purchase_subseg,
      store_purchase_subseg_FOOD,
      store_purchase_subseg_PRIVATE_LABEL,
      online_purchase_subseg,
      online_purchase_subseg_FOOD,
      online_purchase_subseg_PRIVATE_LABEL,
      online_purchase_subseg_OPD,
      online_purchase_subseg_SCHEDULED_DELIVERY,
      online_purchase_subseg_EXPRESS_DELIVERY,
      online_purchase_subseg_SCHEDULED_PICKUP,
      omni_purchase_subseg,
      omni_purchase_subseg_EBT,
      browse_app_subseg,
      MOD(ABS(FARM_FINGERPRINT(CAST(cust_uniq_id AS STRING))), 1000) AS bucket
    FROM `wmt-mnm-core-intel.cds_core.t52_snapshots_cust_uniq_id`
    WHERE snapshot_end_dt = (SELECT s_date FROM params)
  )
  WHERE (bucket BETWEEN 0 AND 9 OR bucket BETWEEN 20 AND 119)
),
j AS (
  SELECT
    (SELECT s_date FROM params) AS s_date,
    COALESCE(p.cust_uniq_id, c.cust_uniq_id) AS cust_uniq_id,
    COALESCE(p.bucket, c.bucket) AS bucket,
    p.cust_uniq_id IS NOT NULL AS has_row_at_s_minus_364,
    c.cust_uniq_id IS NOT NULL AS has_row_at_s,
    p.zip5 AS zip5_prev,
    p.zip_source AS zip_source_prev,
    c.zip5 AS zip5_cur,
    c.zip_source AS zip_source_cur,
    IFNULL(p.store_tier, 0) AS store_tier_prev,
    IFNULL(c.store_tier, 0) AS store_tier_cur,
    IFNULL(p.store_FOOD_tier, 0) AS store_FOOD_tier_prev,
    IFNULL(c.store_FOOD_tier, 0) AS store_FOOD_tier_cur,
    IFNULL(p.store_PRIVATE_LABEL_tier, 0) AS store_PRIVATE_LABEL_tier_prev,
    IFNULL(c.store_PRIVATE_LABEL_tier, 0) AS store_PRIVATE_LABEL_tier_cur,
    IFNULL(p.online_tier, 0) AS online_tier_prev,
    IFNULL(c.online_tier, 0) AS online_tier_cur,
    IFNULL(p.online_FOOD_tier, 0) AS online_FOOD_tier_prev,
    IFNULL(c.online_FOOD_tier, 0) AS online_FOOD_tier_cur,
    IFNULL(p.online_PRIVATE_LABEL_tier, 0) AS online_PRIVATE_LABEL_tier_prev,
    IFNULL(c.online_PRIVATE_LABEL_tier, 0) AS online_PRIVATE_LABEL_tier_cur,
    IFNULL(p.online_OPD_tier, 0) AS online_OPD_tier_prev,
    IFNULL(c.online_OPD_tier, 0) AS online_OPD_tier_cur,
    IFNULL(p.online_SCHEDULED_DELIVERY_tier, 0) AS online_SCHEDULED_DELIVERY_tier_prev,
    IFNULL(c.online_SCHEDULED_DELIVERY_tier, 0) AS online_SCHEDULED_DELIVERY_tier_cur,
    IFNULL(p.online_EXPRESS_DELIVERY_tier, 0) AS online_EXPRESS_DELIVERY_tier_prev,
    IFNULL(c.online_EXPRESS_DELIVERY_tier, 0) AS online_EXPRESS_DELIVERY_tier_cur,
    IFNULL(p.online_SCHEDULED_PICKUP_tier, 0) AS online_SCHEDULED_PICKUP_tier_prev,
    IFNULL(c.online_SCHEDULED_PICKUP_tier, 0) AS online_SCHEDULED_PICKUP_tier_cur,
    IFNULL(p.omni_tier, 0) AS omni_tier_prev,
    IFNULL(c.omni_tier, 0) AS omni_tier_cur,
    IFNULL(p.omni_EBT_tier, 0) AS omni_EBT_tier_prev,
    IFNULL(c.omni_EBT_tier, 0) AS omni_EBT_tier_cur,
    IFNULL(p.browse_app_tier, 0) AS browse_app_tier_prev,
    IFNULL(c.browse_app_tier, 0) AS browse_app_tier_cur
  FROM prev AS p
  FULL OUTER JOIN cur AS c
    ON p.cust_uniq_id = c.cust_uniq_id
)
SELECT
    cust_uniq_id,
    s_date AS snapshot_end_dt,
    DATE_SUB(s_date, INTERVAL 364 DAY) AS prev_snapshot_end_dt,
    bucket,
    has_row_at_s_minus_364,
    has_row_at_s,
    zip5_prev,
    zip_source_prev,
    zip5_cur,
    zip_source_cur,
    store_tier_prev,
    store_tier_cur,
    CASE WHEN store_tier_prev = 0 AND store_tier_cur = 0 THEN 'INACTIVE'
         WHEN store_tier_prev = 0 AND store_tier_cur >= 1 THEN 'ACTIVATE'
         WHEN store_tier_prev >= 1 AND store_tier_cur = 0 THEN 'CHURN'
         WHEN store_tier_cur > store_tier_prev THEN 'UPGRADE'
         WHEN store_tier_cur < store_tier_prev THEN 'DOWNGRADE'
         ELSE 'MAINTAIN' END AS store_transition,
    store_FOOD_tier_prev,
    store_FOOD_tier_cur,
    CASE WHEN store_FOOD_tier_prev = 0 AND store_FOOD_tier_cur = 0 THEN 'INACTIVE'
         WHEN store_FOOD_tier_prev = 0 AND store_FOOD_tier_cur >= 1 THEN 'ACTIVATE'
         WHEN store_FOOD_tier_prev >= 1 AND store_FOOD_tier_cur = 0 THEN 'CHURN'
         WHEN store_FOOD_tier_cur > store_FOOD_tier_prev THEN 'UPGRADE'
         WHEN store_FOOD_tier_cur < store_FOOD_tier_prev THEN 'DOWNGRADE'
         ELSE 'MAINTAIN' END AS store_FOOD_transition,
    store_PRIVATE_LABEL_tier_prev,
    store_PRIVATE_LABEL_tier_cur,
    CASE WHEN store_PRIVATE_LABEL_tier_prev = 0 AND store_PRIVATE_LABEL_tier_cur = 0 THEN 'INACTIVE'
         WHEN store_PRIVATE_LABEL_tier_prev = 0 AND store_PRIVATE_LABEL_tier_cur >= 1 THEN 'ACTIVATE'
         WHEN store_PRIVATE_LABEL_tier_prev >= 1 AND store_PRIVATE_LABEL_tier_cur = 0 THEN 'CHURN'
         WHEN store_PRIVATE_LABEL_tier_cur > store_PRIVATE_LABEL_tier_prev THEN 'UPGRADE'
         WHEN store_PRIVATE_LABEL_tier_cur < store_PRIVATE_LABEL_tier_prev THEN 'DOWNGRADE'
         ELSE 'MAINTAIN' END AS store_PRIVATE_LABEL_transition,
    online_tier_prev,
    online_tier_cur,
    CASE WHEN online_tier_prev = 0 AND online_tier_cur = 0 THEN 'INACTIVE'
         WHEN online_tier_prev = 0 AND online_tier_cur >= 1 THEN 'ACTIVATE'
         WHEN online_tier_prev >= 1 AND online_tier_cur = 0 THEN 'CHURN'
         WHEN online_tier_cur > online_tier_prev THEN 'UPGRADE'
         WHEN online_tier_cur < online_tier_prev THEN 'DOWNGRADE'
         ELSE 'MAINTAIN' END AS online_transition,
    online_FOOD_tier_prev,
    online_FOOD_tier_cur,
    CASE WHEN online_FOOD_tier_prev = 0 AND online_FOOD_tier_cur = 0 THEN 'INACTIVE'
         WHEN online_FOOD_tier_prev = 0 AND online_FOOD_tier_cur >= 1 THEN 'ACTIVATE'
         WHEN online_FOOD_tier_prev >= 1 AND online_FOOD_tier_cur = 0 THEN 'CHURN'
         WHEN online_FOOD_tier_cur > online_FOOD_tier_prev THEN 'UPGRADE'
         WHEN online_FOOD_tier_cur < online_FOOD_tier_prev THEN 'DOWNGRADE'
         ELSE 'MAINTAIN' END AS online_FOOD_transition,
    online_PRIVATE_LABEL_tier_prev,
    online_PRIVATE_LABEL_tier_cur,
    CASE WHEN online_PRIVATE_LABEL_tier_prev = 0 AND online_PRIVATE_LABEL_tier_cur = 0 THEN 'INACTIVE'
         WHEN online_PRIVATE_LABEL_tier_prev = 0 AND online_PRIVATE_LABEL_tier_cur >= 1 THEN 'ACTIVATE'
         WHEN online_PRIVATE_LABEL_tier_prev >= 1 AND online_PRIVATE_LABEL_tier_cur = 0 THEN 'CHURN'
         WHEN online_PRIVATE_LABEL_tier_cur > online_PRIVATE_LABEL_tier_prev THEN 'UPGRADE'
         WHEN online_PRIVATE_LABEL_tier_cur < online_PRIVATE_LABEL_tier_prev THEN 'DOWNGRADE'
         ELSE 'MAINTAIN' END AS online_PRIVATE_LABEL_transition,
    online_OPD_tier_prev,
    online_OPD_tier_cur,
    CASE WHEN online_OPD_tier_prev = 0 AND online_OPD_tier_cur = 0 THEN 'INACTIVE'
         WHEN online_OPD_tier_prev = 0 AND online_OPD_tier_cur >= 1 THEN 'ACTIVATE'
         WHEN online_OPD_tier_prev >= 1 AND online_OPD_tier_cur = 0 THEN 'CHURN'
         WHEN online_OPD_tier_cur > online_OPD_tier_prev THEN 'UPGRADE'
         WHEN online_OPD_tier_cur < online_OPD_tier_prev THEN 'DOWNGRADE'
         ELSE 'MAINTAIN' END AS online_OPD_transition,
    online_SCHEDULED_DELIVERY_tier_prev,
    online_SCHEDULED_DELIVERY_tier_cur,
    CASE WHEN online_SCHEDULED_DELIVERY_tier_prev = 0 AND online_SCHEDULED_DELIVERY_tier_cur = 0 THEN 'INACTIVE'
         WHEN online_SCHEDULED_DELIVERY_tier_prev = 0 AND online_SCHEDULED_DELIVERY_tier_cur >= 1 THEN 'ACTIVATE'
         WHEN online_SCHEDULED_DELIVERY_tier_prev >= 1 AND online_SCHEDULED_DELIVERY_tier_cur = 0 THEN 'CHURN'
         WHEN online_SCHEDULED_DELIVERY_tier_cur > online_SCHEDULED_DELIVERY_tier_prev THEN 'UPGRADE'
         WHEN online_SCHEDULED_DELIVERY_tier_cur < online_SCHEDULED_DELIVERY_tier_prev THEN 'DOWNGRADE'
         ELSE 'MAINTAIN' END AS online_SCHEDULED_DELIVERY_transition,
    online_EXPRESS_DELIVERY_tier_prev,
    online_EXPRESS_DELIVERY_tier_cur,
    CASE WHEN online_EXPRESS_DELIVERY_tier_prev = 0 AND online_EXPRESS_DELIVERY_tier_cur = 0 THEN 'INACTIVE'
         WHEN online_EXPRESS_DELIVERY_tier_prev = 0 AND online_EXPRESS_DELIVERY_tier_cur >= 1 THEN 'ACTIVATE'
         WHEN online_EXPRESS_DELIVERY_tier_prev >= 1 AND online_EXPRESS_DELIVERY_tier_cur = 0 THEN 'CHURN'
         WHEN online_EXPRESS_DELIVERY_tier_cur > online_EXPRESS_DELIVERY_tier_prev THEN 'UPGRADE'
         WHEN online_EXPRESS_DELIVERY_tier_cur < online_EXPRESS_DELIVERY_tier_prev THEN 'DOWNGRADE'
         ELSE 'MAINTAIN' END AS online_EXPRESS_DELIVERY_transition,
    online_SCHEDULED_PICKUP_tier_prev,
    online_SCHEDULED_PICKUP_tier_cur,
    CASE WHEN online_SCHEDULED_PICKUP_tier_prev = 0 AND online_SCHEDULED_PICKUP_tier_cur = 0 THEN 'INACTIVE'
         WHEN online_SCHEDULED_PICKUP_tier_prev = 0 AND online_SCHEDULED_PICKUP_tier_cur >= 1 THEN 'ACTIVATE'
         WHEN online_SCHEDULED_PICKUP_tier_prev >= 1 AND online_SCHEDULED_PICKUP_tier_cur = 0 THEN 'CHURN'
         WHEN online_SCHEDULED_PICKUP_tier_cur > online_SCHEDULED_PICKUP_tier_prev THEN 'UPGRADE'
         WHEN online_SCHEDULED_PICKUP_tier_cur < online_SCHEDULED_PICKUP_tier_prev THEN 'DOWNGRADE'
         ELSE 'MAINTAIN' END AS online_SCHEDULED_PICKUP_transition,
    omni_tier_prev,
    omni_tier_cur,
    CASE WHEN omni_tier_prev = 0 AND omni_tier_cur = 0 THEN 'INACTIVE'
         WHEN omni_tier_prev = 0 AND omni_tier_cur >= 1 THEN 'ACTIVATE'
         WHEN omni_tier_prev >= 1 AND omni_tier_cur = 0 THEN 'CHURN'
         WHEN omni_tier_cur > omni_tier_prev THEN 'UPGRADE'
         WHEN omni_tier_cur < omni_tier_prev THEN 'DOWNGRADE'
         ELSE 'MAINTAIN' END AS omni_transition,
    omni_EBT_tier_prev,
    omni_EBT_tier_cur,
    CASE WHEN omni_EBT_tier_prev = 0 AND omni_EBT_tier_cur = 0 THEN 'INACTIVE'
         WHEN omni_EBT_tier_prev = 0 AND omni_EBT_tier_cur >= 1 THEN 'ACTIVATE'
         WHEN omni_EBT_tier_prev >= 1 AND omni_EBT_tier_cur = 0 THEN 'CHURN'
         WHEN omni_EBT_tier_cur > omni_EBT_tier_prev THEN 'UPGRADE'
         WHEN omni_EBT_tier_cur < omni_EBT_tier_prev THEN 'DOWNGRADE'
         ELSE 'MAINTAIN' END AS omni_EBT_transition,
    browse_app_tier_prev,
    browse_app_tier_cur,
    CASE WHEN browse_app_tier_prev = 0 AND browse_app_tier_cur = 0 THEN 'INACTIVE'
         WHEN browse_app_tier_prev = 0 AND browse_app_tier_cur >= 1 THEN 'ACTIVATE'
         WHEN browse_app_tier_prev >= 1 AND browse_app_tier_cur = 0 THEN 'CHURN'
         WHEN browse_app_tier_cur > browse_app_tier_prev THEN 'UPGRADE'
         WHEN browse_app_tier_cur < browse_app_tier_prev THEN 'DOWNGRADE'
         ELSE 'MAINTAIN' END AS browse_app_transition
FROM j
