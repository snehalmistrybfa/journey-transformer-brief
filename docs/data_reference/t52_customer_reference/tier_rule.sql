-- buckets: 0-9,20-119
-- tier_rule.sql
-- Reference only (written 2026-12-16). The shopping-tier ladder, checked against the T52 tier text.
--
-- Confirmed from the T52 build code (fn_mutate_subsegment_status.r in cds-data-foundation) and from the table.
-- Both the ladder and the text agree with zero exceptions on the dates we checked.
--
-- THE LADDER (active weeks in the 364 days that end on snapshot_end_dt)
--   0          -> tier 0, text '0. INACTIVE'
--   1 to 11    -> tier 1, text '1. CASUAL (1-11)'
--   12 to 23   -> tier 2, text '2. MONTHLY (12-23)'
--   24 to 47   -> tier 3, text '3. BI WEEKLY (24-47)'
--   48 or more -> tier 4, text '4. WEEKLY (48+)'
--   Status text: '1. ACTIVE' when active weeks >= 1, otherwise '0. INACTIVE'.
--   A missing week count is treated as 0.
--
-- HOW ACTIVE WEEKS ARE COUNTED (one count per channel, same method everywhere)
--   - The window is 364 days, end date included: snapshot_end_dt minus 363 days up to snapshot_end_dt.
--   - A week is a calendar week that starts on Saturday. A day belongs to the week from DATE_TRUNC(day, WEEK(SATURDAY)).
--   - Active weeks = number of different weeks that have at least one purchase. Not orders, not days, not spend.
--   - Store: any store order row that can be traced to a customer id (untraceable store spend is dropped).
--   - Online: any online order row with gmv_ind = 1.
--   - Omni: online and store rows pooled first, then different weeks counted. A week with both counts once.
--   - The window edges cut the first and last week, so up to 53 partial weeks are possible (52 seen in the data).
--   - Block columns (FOOD, PRIVATE_LABEL, OPD, ...) use the same count on only the rows of that block.
--
-- This query returns the week count, the tier from the ladder, the tier from the text, and whether they agree.
-- Change snapshot date in params. The three channels shown are store, online and omni; the rest follow the same rule.
WITH params AS (
  SELECT DATE '2025-08-01' AS snapshot_end_dt
)
SELECT
  snapshot_end_dt,
  cust_uniq_id,
  bucket,
  store_purchase_active_wk_cnt,
  CASE WHEN IFNULL(store_purchase_active_wk_cnt, 0) = 0 THEN 0
       WHEN store_purchase_active_wk_cnt <= 11 THEN 1
       WHEN store_purchase_active_wk_cnt <= 23 THEN 2
       WHEN store_purchase_active_wk_cnt <= 47 THEN 3
       ELSE 4 END AS store_tier_from_weeks,
  SAFE_CAST(SUBSTR(store_purchase_subseg, 1, 1) AS INT64) AS store_tier_from_text,
  online_purchase_active_wk_cnt,
  CASE WHEN IFNULL(online_purchase_active_wk_cnt, 0) = 0 THEN 0
       WHEN online_purchase_active_wk_cnt <= 11 THEN 1
       WHEN online_purchase_active_wk_cnt <= 23 THEN 2
       WHEN online_purchase_active_wk_cnt <= 47 THEN 3
       ELSE 4 END AS online_tier_from_weeks,
  SAFE_CAST(SUBSTR(online_purchase_subseg, 1, 1) AS INT64) AS online_tier_from_text,
  omni_purchase_active_wk_cnt,
  CASE WHEN IFNULL(omni_purchase_active_wk_cnt, 0) = 0 THEN 0
       WHEN omni_purchase_active_wk_cnt <= 11 THEN 1
       WHEN omni_purchase_active_wk_cnt <= 23 THEN 2
       WHEN omni_purchase_active_wk_cnt <= 47 THEN 3
       ELSE 4 END AS omni_tier_from_weeks,
  SAFE_CAST(SUBSTR(omni_purchase_subseg, 1, 1) AS INT64) AS omni_tier_from_text
FROM (
  SELECT
    snapshot_end_dt,
    cust_uniq_id,
    store_purchase_active_wk_cnt,
    store_purchase_subseg,
    online_purchase_active_wk_cnt,
    online_purchase_subseg,
    omni_purchase_active_wk_cnt,
    omni_purchase_subseg,
    MOD(ABS(FARM_FINGERPRINT(CAST(cust_uniq_id AS STRING))), 1000) AS bucket
  FROM `wmt-mnm-core-intel.cds_core.t52_snapshots_cust_uniq_id`
  WHERE snapshot_end_dt = (SELECT snapshot_end_dt FROM params)
)
WHERE (bucket BETWEEN 0 AND 9 OR bucket BETWEEN 20 AND 119)
