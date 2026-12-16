# wmt-rev-cdi-prod.persona_labeling_campaign.cce_p5_pop_by_start_v1

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2026-02-28 to 2026-08-31, irregular snapshots (3 dates, median 92 days apart) (partition IDs). Gaps: all dates: 2026-02-28, 2026-05-31, 2026-08-31.
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 32,952,455 rows, 2.7 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2026-02-28 (column `cut_date`) |
| Last date | 2026-08-31 |
| Cadence | irregular snapshots (3 dates, median 92 days apart) (partition IDs) |
| Gaps | all dates: 2026-02-28, 2026-05-31, 2026-08-31 |
| Size of the date range | 3 partitions |
| Other date columns | none |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-12-12 |
| Last changed in BigQuery | 2026-12-12 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 62a2e7e7-8ebc-4b5a-9733-70e69c6ef34d) |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_training.customer_level_population_v1](customer_level_population_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `cut_date` | DATE | Cut date | not profiled | not profiled | — | nullable, partition column |
| `row_date` | DATE | Send date used as the reference date for this sampling row. | not profiled | not profiled | — | nullable |
| `cust_uniq_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 2 |
| `bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable, cluster column 1 |
| `earlier_level` | INT64 | Earlier level | not profiled | not profiled | — | nullable |
| `start_level` | INT64 | Start level | not profiled | not profiled | — | nullable |
| `spend_d91` | FLOAT64 | This is the customer's total spend during the 91-day period. | not profiled | not profiled | — | nullable |
| `trips_d91` | INT64 | This is the customer's trip count during the 91 days before the cut. | not profiled | not profiled | — | nullable |
| `lbl_level_next_d91` | INT64 | This gives the customer's level in the next 91-day period after the cut date. | not profiled | not profiled | — | nullable |
| `lbl_zero_purchase_next_d91` | INT64 | This indicates whether the customer made no purchases in the next 91-day period after the cut date. | not profiled | not profiled | — | nullable |
| `includes_health_lines` | INT64 | Includes health lines | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `cut_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `row_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `cust_uniq_id` | 1 | 3 | 0 |
| `bucket` | 3 | 7 | 0 |
| `earlier_level` | 1 | 3 | 0 |
| `start_level` | 1 | 3 | 0 |
| `spend_d91` | 12.48 | 3.97 | 0.0 |
| `trips_d91` | 1 | 3 | 0 |
| `lbl_level_next_d91` | 1 | 3 | 0 |
| `lbl_zero_purchase_next_d91` | 1 | 3 | 0 |
| `includes_health_lines` | 1 | 3 | 0 |

## Evidence

- TABLES: `773b42e7-d16d-4516-8f60-ab1ab2ac089d` (dataset metadata query).
- COLUMNS: `6803b089-5f44-4930-9fc0-9d16f6553e18` (dataset metadata query).
- COLUMN_FIELD_PATHS: `5c8cb28c-f1fd-4a5f-a393-5cb5db1cf073` (dataset metadata query).
- TABLE_OPTIONS: `2ead557b-3918-4f32-8cf4-59276b76599e` (dataset metadata query).
- PARTITIONS: `1fbce3ed-5d49-49c9-be88-5331e9283eb5` (dataset metadata query).
- VIEWS: `73ef7705-e502-461b-858d-0e2dd8c2d81a` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
