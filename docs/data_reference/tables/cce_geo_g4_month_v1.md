# wmt-rev-cdi-prod.persona_labeling_scratch.cce_geo_g4_month_v1

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2024-09-01 to 2026-08-01, monthly (distinct values of `month`). Gaps: none (no missing month between first and last).
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 644,923 rows, 73.7 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2024-09-01 (column `month`) |
| Last date | 2026-08-01 |
| Cadence | monthly (distinct values of `month`) |
| Gaps | none (no missing month between first and last) |
| Size of the date range | 24 distinct dates; about 644,900 rows; NULL dates in 0 rows |
| Other date columns | `event_date_max` runs 2023-01-08 to 2026-08-27; `usable_from` runs 2024-09-01 to 2026-08-01 |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-12-07 |
| Last changed in BigQuery | 2026-12-12 |
| Evidence | aggregate query job bc3accb0-9d93-4b5b-912a-92ef8cf3231f |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_raw.geo_g4_month_v1](geo_g4_month_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `unit_type` | STRING | Unit type | not profiled | not profiled | — | nullable, cluster column 1 |
| `unit_id` | STRING | Unit id | not profiled | not profiled | — | nullable, cluster column 3 |
| `month` | DATE | Month | not profiled | not profiled | — | nullable |
| `measure` | STRING | Measure | not profiled | not profiled | — | nullable, cluster column 2 |
| `value` | FLOAT64 | Value | not profiled | not profiled | — | nullable |
| `n` | INT64 | The number of source records or responses behind the measure for the county, state, or store and month. | not profiled | not profiled | — | nullable |
| `event_date_max` | DATE | Event date max | not profiled | not profiled | — | nullable |
| `usable_from` | DATE | Usable from | not profiled | not profiled | — | nullable |
| `source` | STRING | activity_day (crm_activity via sql 16) or crm_slim (CRM copy) | not profiled | not profiled | — | nullable |
| `as_of_ok` | BOOL | This indicates whether the source or record is suitable under the applicable as-of-date check. | not profiled | not profiled | — | nullable |
| `as_of` | DATE | As of | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `unit_type` | syn_unit_type_1 | syn_unit_type_2 | syn_unit_type_3 |
| `unit_id` | syn_unit_id_1 | syn_unit_id_2 | syn_unit_id_3 |
| `month` | 2026-08-01 | 2026-07-23 | 2026-06-22 |
| `measure` | syn_measure_1 | syn_measure_2 | syn_measure_3 |
| `value` | 12.48 | 3.97 | 0.0 |
| `n` | 1 | 3 | 0 |
| `event_date_max` | 2026-08-01 | 2026-07-23 | 2026-06-22 |
| `usable_from` | 2026-08-01 | 2026-07-23 | 2026-06-22 |
| `source` | syn_source_1 | syn_source_2 | syn_source_3 |
| `as_of_ok` | true | false | false |
| `as_of` | 2026-08-01 | 2026-07-23 | 2026-06-22 |

## Evidence

- TABLES: `53c20673-5f52-4102-be31-dfa9978fb3ab` (dataset metadata query).
- COLUMNS: `ab39b48f-ec9b-4ddc-934e-d32be7f163fc` (dataset metadata query).
- COLUMN_FIELD_PATHS: `b0f5b017-5b37-4dab-9cf8-35f60c13d479` (dataset metadata query).
- TABLE_OPTIONS: `ea3f37c6-3f9a-4ab3-92a5-3684662d06ce` (dataset metadata query).
- PARTITIONS: `2fcf07ef-538b-48b8-80e6-dd1c1485e50c` (dataset metadata query).
- VIEWS: `58bea679-7087-4bf1-97bb-b2b8f777ed73` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
