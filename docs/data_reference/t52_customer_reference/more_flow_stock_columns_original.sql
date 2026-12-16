-- buckets: 0-9,20-119
-- more_flow_stock_columns_original.sql
-- Copy of ext_repos/embeddings/SQL/more_flow_stock_columns.sql (the SQL behind 4 of the 34 hand-added columns).
-- The SELECT list is unchanged. The only edit is the FROM block: the original read the whole paired table with no
-- customer-bucket filter. Here the same columns are read through a small inner query that adds the bucket
-- (our own customer hash, 0-999) and keeps buckets 0-9 and 20-119. Everything else, including the pinned date, is as written.
-- WARNING: this is a zip-level roll-up with a hard-coded date, and it uses the post side (one year AFTER the date).
-- It is here only so you can see the exact rate definitions. See README.md in this folder for the plain-English meaning.
SELECT
  omni_purchase_preferred_zip_code AS zip,
  SAFE_DIVIDE(
    COUNTIF(online_purchase_subseg IN ('2. MONTHLY (12-23)','3. BI WEEKLY (24-47)','4. WEEKLY (48+)')
            AND online_purchase_subseg_change = 'CHURN'),
    COUNTIF(online_purchase_subseg IN ('2. MONTHLY (12-23)','3. BI WEEKLY (24-47)','4. WEEKLY (48+)'))
  ) AS online_monthly_plus_churn_rate,
  SAFE_DIVIDE(
    COUNTIF(store_purchase_subseg IN ('2. MONTHLY (12-23)','3. BI WEEKLY (24-47)','4. WEEKLY (48+)')
            AND store_purchase_subseg_change = 'CHURN'),
    COUNTIF(store_purchase_subseg IN ('2. MONTHLY (12-23)','3. BI WEEKLY (24-47)','4. WEEKLY (48+)'))
  ) AS store_monthly_plus_churn_rate,
  SAFE_DIVIDE(
    COUNTIF(online_purchase_subseg = '0. INACTIVE'
            AND post_online_purchase_subseg IN ('2. MONTHLY (12-23)','3. BI WEEKLY (24-47)','4. WEEKLY (48+)')),
    COUNTIF(online_purchase_subseg = '0. INACTIVE')
  ) AS online_inactive_monthly_plus_rate,
  SAFE_DIVIDE(
    COUNTIF(online_purchase_subseg = '1. CASUAL (1-11)'
            AND post_online_purchase_subseg IN ('2. MONTHLY (12-23)','3. BI WEEKLY (24-47)','4. WEEKLY (48+)')),
    COUNTIF(online_purchase_subseg = '1. CASUAL (1-11)')
  ) AS online_casual_monthly_plus_rate
FROM (
  SELECT
    omni_purchase_preferred_zip_code,
    online_purchase_subseg,
    online_purchase_subseg_change,
    post_online_purchase_subseg,
    store_purchase_subseg,
    store_purchase_subseg_change,
    MOD(ABS(FARM_FINGERPRINT(CAST(cust_uniq_id AS STRING))), 1000) AS bucket
  FROM `wmt-mnm-core-intel.cds_core.t52_snapshots_cust_uniq_id_pre_post_paired`
  WHERE snapshot_end_dt = DATE '2025-08-01'
)
WHERE (bucket BETWEEN 0 AND 9 OR bucket BETWEEN 20 AND 119)
AND REGEXP_CONTAINS(omni_purchase_preferred_zip_code, r'^[0-9]{5}$')
GROUP BY zip;
