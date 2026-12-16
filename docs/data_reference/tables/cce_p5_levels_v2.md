# wmt-rev-cdi-prod.persona_labeling_campaign.cce_p5_levels_v2

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2026-02-28 to 2026-08-31, irregular snapshots (3 dates, median 92 days apart) (partition IDs). Gaps: all dates: 2026-02-28, 2026-05-31, 2026-08-31.
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 65,904,910 rows, 9.6 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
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

- Downstream: [wmt-rev-cdi-prod.campaign_features_level_2.customer_spend_levels_v2](customer_spend_levels_v2.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `cut_date` | DATE | Cut date | not profiled | not profiled | — | nullable, partition column |
| `row_date` | DATE | Send date used as the reference date for this sampling row. | not profiled | not profiled | — | nullable |
| `win` | STRING | This identifies the analysis window used for the customer level or cutoff measure. | not profiled | not profiled | — | nullable, cluster column 2 |
| `cust_uniq_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 3 |
| `bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable, cluster column 1 |
| `spend_now` | FLOAT64 | Spend now | not profiled | not profiled | — | nullable |
| `trips_now` | INT64 | Trips now | not profiled | not profiled | — | nullable |
| `level_trips_now` | INT64 | Level trips now | not profiled | not profiled | — | nullable |
| `level_spend_now` | INT64 | Level spend now | not profiled | not profiled | — | nullable |
| `level_now` | INT64 | Level now | not profiled | not profiled | — | nullable |
| `spend_earlier` | FLOAT64 | Spend earlier | not profiled | not profiled | — | nullable |
| `trips_earlier` | INT64 | Trips earlier | not profiled | not profiled | — | nullable |
| `level_earlier` | INT64 | Level earlier | not profiled | not profiled | — | nullable |
| `lbl_spend_next` | FLOAT64 | Label spend next | not profiled | not profiled | — | nullable |
| `lbl_trips_next` | INT64 | Label trips next | not profiled | not profiled | — | nullable |
| `lbl_level_trips_next` | INT64 | Label level trips next | not profiled | not profiled | — | nullable |
| `lbl_level_spend_next` | INT64 | Label level spend next | not profiled | not profiled | — | nullable |
| `lbl_level_next` | INT64 | Label level next | not profiled | not profiled | — | nullable |
| `lbl_zero_purchase_next` | INT64 | Label zero purchase next | not profiled | not profiled | — | nullable |
| `includes_health_lines` | INT64 | Includes health lines | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `cut_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `row_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `win` | syn_win_1 | syn_win_2 | syn_win_3 |
| `cust_uniq_id` | 1 | 3 | 0 |
| `bucket` | 3 | 7 | 0 |
| `spend_now` | 12.48 | 3.97 | 0.0 |
| `trips_now` | 1 | 3 | 0 |
| `level_trips_now` | 1 | 3 | 0 |
| `level_spend_now` | 1 | 3 | 0 |
| `level_now` | 1 | 3 | 0 |
| `spend_earlier` | 12.48 | 3.97 | 0.0 |
| `trips_earlier` | 1 | 3 | 0 |
| `level_earlier` | 1 | 3 | 0 |
| `lbl_spend_next` | 12.48 | 3.97 | 0.0 |
| `lbl_trips_next` | 1 | 3 | 0 |
| `lbl_level_trips_next` | 1 | 3 | 0 |
| `lbl_level_spend_next` | 1 | 3 | 0 |
| `lbl_level_next` | 1 | 3 | 0 |
| `lbl_zero_purchase_next` | 1 | 3 | 0 |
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
