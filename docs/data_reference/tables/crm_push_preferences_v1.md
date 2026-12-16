# wmt-rev-cdi-prod.campaign_raw.crm_push_preferences_v1

- **Logical names:** `crm_push_preferences@1`
- **Layer/status:** raw / slice_versioned; BigQuery: **CLONE**.
- **What a row means:** For each eligibility load, run and send log id: the push flags (subscribed, eligible, app installed on iOS or Android, device-level subscription).
- **Declared grain:** load_dt, run_id, campaign_send_log_id. This is not a uniqueness test.
- **Partition / cluster:** load_dt / campaign_send_log_id.
- **Coverage:** 2026-05-31 to 2026-11-17, irregular snapshots (6 dates, median 24 days apart) (partition IDs). Gaps: all dates: 2026-05-31, 2026-06-24, 2026-07-04, 2026-08-15, 2026-10-31, 2026-11-17.
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** 622,236,724 rows, 52.3 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/crm_push_preferences/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2026-05-31 (column `load_dt`) |
| Last date | 2026-11-17 |
| Cadence | irregular snapshots (6 dates, median 24 days apart) (partition IDs) |
| Gaps | all dates: 2026-05-31, 2026-06-24, 2026-07-04, 2026-08-15, 2026-10-31, 2026-11-17 |
| Size of the date range | 6 partitions |
| Other date columns | none |
| Known lag | 1 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | input `legacy.cce_idmap_precut_c0831_v1` known from 2026-08-31 |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 1fe12f90-0dfb-4494-ab2a-0a59384357ab) |

## Lineage

BigQuery description: "campaign_push_pref_v1: push flags per PCID per eligibility load (kept copy of spark_hive_access_scratch.cmpdata_push_pref). sql/90_campaign/19q"

- Spec input `legacy.cce_idmap_precut_c0831_v1`. Lookback 0 days; known_from 2026-08-31.
- Spec input `legacy.cmpdata_push_pref`. Lookback 0 days; known_from not set.
- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.campaign_push_pref_v1](campaign_push_pref_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `load_dt` | DATE | Load date | not profiled | not profiled | — | nullable, partition column |
| `source_load_date` | STRING | Original text value of the push preference load date. | not profiled | not profiled | — | nullable |
| `run_id` | STRING | Run id | not profiled | not profiled | — | nullable |
| `campaign_send_log_id` | STRING | This is the normalized identifier for a campaign send-log record. | not profiled | not profiled | — | nullable, cluster column 1 |
| `is_push_subscribed` | INT64 | This indicates whether the customer is subscribed to push notifications for the eligibility load. | not profiled | not profiled | — | nullable |
| `is_ios_device_push_subscribed` | INT64 | Whether push notifications are subscribed to at the customer's iOS device level. | not profiled | not profiled | — | nullable |
| `is_android_device_level_push_subscribed` | INT64 | This indicates whether the customer's Android device is subscribed to push notifications. | not profiled | not profiled | — | nullable |
| `is_push_eligible` | BOOL | Is push eligible | not profiled | not profiled | — | nullable |
| `has_ios_app` | INT64 | Whether the customer is indicated as having an iOS app. | not profiled | not profiled | — | nullable |
| `has_android_app` | INT64 | This indicates whether the customer has the Android app. | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated v1 table is not replaced. Sample build only: see the known issues.
- NOT a v1 rebuild of the migrated table: only customers of buckets 0-9 whose id is in the frozen id map are read, while the old builder kept every id (and mapped them with the November 2026 id map, which the leak guard bans). The migrated v1 table stays the real one and this build must not fill it. A faithful full build needs a bucket-range placeholder and a safe way to keep unmapped ids (a later version).
- OWNER DECISION: the id map is frozen at the 2026-08-31 cut (cce_idmap_precut_c0831_v1; orders to 2026-08-31 fill gaps) and is applied to every date in the range. For an earlier date a customer can be matched, or given a different customer, from facts known later. Kept as is for v1; not for historical features before 2026-08-31.
- Build once over all loads (`full_window_only`): the scratch table is not partitioned by load date, so every build reads all of it (51 GB); a day-by-day fill would cost 51 GB a day.
- The old table kept every id; here only ids of customers in buckets 0-9 are kept.
- The source is a scratch copy of a Hive table: its past loads cannot be rebuilt if the scratch table is replaced.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `load_dt` | 2026-11-17 | 2026-11-08 | 2026-10-08 |
| `source_load_date` | syn_source_load__1 | syn_source_load__2 | syn_source_load__3 |
| `run_id` | syn_run_id_1 | syn_run_id_2 | syn_run_id_3 |
| `campaign_send_log_id` | syn_campaign_sen_1 | syn_campaign_sen_2 | syn_campaign_sen_3 |
| `is_push_subscribed` | 1 | 3 | 0 |
| `is_ios_device_push_subscribed` | 1 | 3 | 0 |
| `is_android_device_level_push_subscribed` | 1 | 3 | 0 |
| `is_push_eligible` | true | false | false |
| `has_ios_app` | 1 | 3 | 0 |
| `has_android_app` | 1 | 3 | 0 |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
