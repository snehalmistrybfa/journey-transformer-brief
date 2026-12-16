# wmt-rev-cdi-prod.persona_labeling_scratch.cce_geo_store_zip_map_v1

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2026-07-31 to 2026-07-31, one date only (distinct values of `snapshot_end_dt`). Gaps: not applicable (one date).
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 4,600 rows, 175.2 KB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2026-07-31 (column `snapshot_end_dt`) |
| Last date | 2026-07-31 |
| Cadence | one date only (distinct values of `snapshot_end_dt`) |
| Gaps | not applicable (one date) |
| Size of the date range | 1 distinct dates; about 4,600 rows; NULL dates in 0 rows |
| Other date columns | none |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-12-07 |
| Last changed in BigQuery | 2026-12-12 |
| Evidence | aggregate query job ad4a3c2c-2966-4795-a35e-c3bf651196ee |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_raw.geo_store_zip_map_v1](geo_store_zip_map_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `store_nbr` | INT64 | Store number | not profiled | not profiled | — | nullable |
| `zip5` | STRING | The five-digit ZIP Code associated with the store location. | not profiled | not profiled | — | nullable |
| `n_zip_values` | INT64 | The number of distinct valid five-digit ZIP codes observed for the store in the selected snapshot. | not profiled | not profiled | — | nullable |
| `is_zcta` | BOOL | Is zcta | not profiled | not profiled | — | nullable |
| `zcta5` | STRING | The five-digit identifier for the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `snapshot_end_dt` | DATE | Snapshot end date | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `store_nbr` | SYN-STOR-1 | SYN-STOR-2 | SYN-STOR-3 |
| `zip5` | syn_zip5_1 | syn_zip5_2 | syn_zip5_3 |
| `n_zip_values` | 1 | 3 | 0 |
| `is_zcta` | true | false | false |
| `zcta5` | syn_zcta5_1 | syn_zcta5_2 | syn_zcta5_3 |
| `snapshot_end_dt` | 2026-07-31 | 2026-07-31 | 2026-07-31 |

## Evidence

- TABLES: `53c20673-5f52-4102-be31-dfa9978fb3ab` (dataset metadata query).
- COLUMNS: `ab39b48f-ec9b-4ddc-934e-d32be7f163fc` (dataset metadata query).
- COLUMN_FIELD_PATHS: `b0f5b017-5b37-4dab-9cf8-35f60c13d479` (dataset metadata query).
- TABLE_OPTIONS: `ea3f37c6-3f9a-4ab3-92a5-3684662d06ce` (dataset metadata query).
- PARTITIONS: `2fcf07ef-538b-48b8-80e6-dd1c1485e50c` (dataset metadata query).
- VIEWS: `58bea679-7087-4bf1-97bb-b2b8f777ed73` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
