# wmt-rev-cdi-prod.persona_labeling_scratch.cce_geo_comp_refresh_zcta_v1

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2022-01-14 to 2026-08-14, irregular snapshots (86 dates, median 24 days apart) (distinct values of `last_opening_date`). Gaps: all dates: 2022-01-14, 2022-02-11, 2022-03-11, 2022-04-15, 2022-05-13, 2022-06-10, 2022-07-15, 2022-08-12, 2022-09-13, 2022-09-16, 2022-10-14, 2022-11-14, 2022-12-16, 2023-01-13, 2023-02-10, 2023-03-07, 2023-03-10, 2023-04-13, 2023-05-05, 2023-05-12 ....
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 47,518 rows, 4.8 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2022-01-14 (column `last_opening_date`) |
| Last date | 2026-08-14 |
| Cadence | irregular snapshots (86 dates, median 24 days apart) (distinct values of `last_opening_date`) |
| Gaps | all dates: 2022-01-14, 2022-02-11, 2022-03-11, 2022-04-15, 2022-05-13, 2022-06-10, 2022-07-15, 2022-08-12, 2022-09-13, 2022-09-16, 2022-10-14, 2022-11-14, 2022-12-16, 2023-01-13, 2023-02-10, 2023-03-07, 2023-03-10, 2023-04-13, 2023-05-05, 2023-05-12 ... |
| Size of the date range | 86 distinct dates; about 47,500 rows; NULL dates in 0 rows |
| Other date columns | `as_of` runs 2026-08-31 to 2026-08-31 |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-12-07 |
| Last changed in BigQuery | 2026-12-12 |
| Evidence | aggregate query job 52d1e6be-d928-4159-91ba-ae9f024ca4e2 |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_raw.geo_comp_refresh_zcta_v1](geo_comp_refresh_zcta_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `zcta5` | STRING | The five-digit identifier for the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `competitor_category` | STRING | Competitor category | not profiled | not profiled | — | nullable |
| `openings_5mi` | INT64 | Counts distinct competitor locations opened within 5 miles of the zip-area centroid during the recorded refresh period. | not profiled | not profiled | — | nullable |
| `openings_10mi` | INT64 | Counts distinct competitor locations opened within 10 miles of the zip-area centroid during the recorded refresh period. | not profiled | not profiled | — | nullable |
| `last_opening_date` | DATE | Last opening date | not profiled | not profiled | — | nullable |
| `as_of` | DATE | As of | not profiled | not profiled | — | nullable |
| `source` | STRING | activity_day (crm_activity via sql 16) or crm_slim (CRM copy) | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `zcta5` | syn_zcta5_1 | syn_zcta5_2 | syn_zcta5_3 |
| `competitor_category` | syn_competitor_c_1 | syn_competitor_c_2 | syn_competitor_c_3 |
| `openings_5mi` | 1 | 3 | 0 |
| `openings_10mi` | 1 | 3 | 0 |
| `last_opening_date` | 2026-08-14 | 2026-08-05 | 2026-07-05 |
| `as_of` | 2026-08-14 | 2026-08-05 | 2026-07-05 |
| `source` | syn_source_1 | syn_source_2 | syn_source_3 |

## Evidence

- TABLES: `53c20673-5f52-4102-be31-dfa9978fb3ab` (dataset metadata query).
- COLUMNS: `ab39b48f-ec9b-4ddc-934e-d32be7f163fc` (dataset metadata query).
- COLUMN_FIELD_PATHS: `b0f5b017-5b37-4dab-9cf8-35f60c13d479` (dataset metadata query).
- TABLE_OPTIONS: `ea3f37c6-3f9a-4ab3-92a5-3684662d06ce` (dataset metadata query).
- PARTITIONS: `2fcf07ef-538b-48b8-80e6-dd1c1485e50c` (dataset metadata query).
- VIEWS: `58bea679-7087-4bf1-97bb-b2b8f777ed73` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
