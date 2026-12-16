# wmt-rev-cdi-prod.campaign_raw.geo_store_zip_map_v1

- **Logical names:** `geo_store_zip_map@1`
- **Layer/status:** raw / migrated_copy_only; BigQuery: **CLONE**.
- **What a row means:** For each Walmart store number, the most common ZIP code of the customers assigned to it (from the last store snapshot on or before 2026-07-31), and the ZIP area (ZCTA) it falls in.
- **Declared grain:** store_number. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2026-07-31 to 2026-07-31, one date only (distinct values of `snapshot_end_date`). Gaps: not applicable (one date).
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 4,600 rows, 175.2 KB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/geo_store_zip_map/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2026-07-31 (column `snapshot_end_date`) |
| Last date | 2026-07-31 |
| Cadence | one date only (distinct values of `snapshot_end_date`) |
| Gaps | not applicable (one date) |
| Size of the date range | 1 distinct dates; about 4,600 rows; NULL dates in 0 rows |
| Other date columns | none |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | aggregate query job fc9000d5-c30d-4e9f-8a5b-e2a2e3019e43 |

## Lineage

BigQuery description: "G02 store_nbr to ZIP5 / ZCTA from t52_cust_uniq_id_x_store_nbr_snapshot snapshot_end_dt 2026-07-31 (modal ZIP per store); store locations only, no customer data; GP"

- Upstream: [wmt-rev-cdi-prod.persona_labeling_scratch.cce_geo_store_zip_map_v1](cce_geo_store_zip_map_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `store_number` | INT64 | Store number | not profiled | not profiled | — | nullable |
| `zip_code` | STRING | The five-digit ZIP Code associated with the store location. | not profiled | not profiled | — | nullable |
| `distinct_zip_code_count` | INT64 | The number of distinct valid five-digit ZIP codes observed for the store in the selected snapshot. | not profiled | not profiled | — | nullable |
| `is_zcta` | BOOL | Is zcta | not profiled | not profiled | — | nullable |
| `zip_code_tabulation_area_5_id` | STRING | The five-digit identifier for the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `snapshot_end_date` | DATE | Snapshot end date | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false): a copy-only table; the runner never writes it and the migrated v1 table is not replaced.
- The old build counts the ZIP of every customer row in the snapshot to find the store's most common ZIP. That reads customer rows of every bucket, including the locked buckets 10-19 and 160-179, and the snapshot has no bucket column to leave them out. A pipeline build would break the rule that locked buckets are never read.
- Ties between two ZIPs with the same count are broken by the engine, not by a rule (`ARRAY_AGG ... ORDER BY n DESC LIMIT 1` with no second sort key), so a rebuild can pick a different ZIP.
- The 2026-07-31 snapshot date is written in the SQL, not in settings.
- The old scratch table was loaded with an explicit expiry of 2027-05-31 00:00 UTC. Whether the migrated copy in campaign_raw kept it was not checked here (no table metadata was read). Project rules say none of our tables expires; check the copy's expiry before relying on it.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `store_number` | SYN-STOR-1 | SYN-STOR-2 | SYN-STOR-3 |
| `zip_code` | syn_zip_code_1 | syn_zip_code_2 | syn_zip_code_3 |
| `distinct_zip_code_count` | 1 | 3 | 0 |
| `is_zcta` | true | false | false |
| `zip_code_tabulation_area_5_id` | syn_zip_code_tab_1 | syn_zip_code_tab_2 | syn_zip_code_tab_3 |
| `snapshot_end_date` | 2026-07-31 | 2026-07-31 | 2026-07-31 |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
