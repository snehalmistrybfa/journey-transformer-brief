# wmt-rev-cdi-prod.persona_labeling_campaign.cce_f_scply_p1_v1

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2024-12-01 to 2026-08-31, daily (distinct values of `row_date`). Gaps: none (no missing day between first and last).
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 192,725,139 rows, 54.4 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2024-12-01 (column `row_date`) |
| Last date | 2026-08-31 |
| Cadence | daily (distinct values of `row_date`) |
| Gaps | none (no missing day between first and last) |
| Size of the date range | 639 distinct dates; about 192,725,100 rows in buckets 0-9; NULL dates in 0 rows |
| Other date columns | `scply_max_source_date` runs 2024-06-01 to 2025-10-07; `scply_b7_max_source_date` runs 2024-06-01 to 2025-10-07 |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-12-12 |
| Last changed in BigQuery | 2026-12-12 |
| Evidence | aggregate query job 83ef9203-d3a2-41d6-b663-c35fdb0c006e, buckets 0-9 only |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_features_level_2.spend_same_period_last_year_v1](spend_same_period_last_year_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `cust_uniq_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 2 |
| `bucket_id` | INT64 | From the name: bucket id. | not profiled | not profiled | — | nullable, cluster column 1 |
| `row_id` | STRING | From the name: row id. | not profiled | not profiled | — | nullable |
| `send_id` | STRING | From the name: send id. | not profiled | not profiled | — | nullable |
| `row_date` | DATE | Send date used as the reference date for this sampling row. | not profiled | not profiled | — | nullable |
| `camp_id` | INT64 | This identifies the campaign associated with the record. | not profiled | not profiled | — | nullable |
| `camp_type` | STRING | This describes the type assigned to the campaign. | not profiled | not profiled | — | nullable |
| `scope_type` | STRING | From the name: scope type. | not profiled | not profiled | — | nullable, cluster column 3 |
| `scope_id` | STRING | From the name: scope id. | not profiled | not profiled | — | nullable |
| `in_c0531` | BOOL | Whether the send row belongs to the May cutoff group. | not profiled | not profiled | — | nullable |
| `in_c0831` | BOOL | Whether the send row belongs to the August cutoff group. | not profiled | not profiled | — | nullable |
| `includes_health_lines` | INT64 | Includes health lines | not profiled | not profiled | — | nullable |
| `scply_spend_14d` | FLOAT64 | From the name: scply spend 14d. | not profiled | not profiled | — | nullable |
| `scply_trips_14d` | INT64 | Overall trips count year ago 14 days | not profiled | not profiled | — | nullable |
| `scply_units_14d` | FLOAT64 | Overall units total year ago 14 days | not profiled | not profiled | — | nullable |
| `scply_spend_30d` | FLOAT64 | From the name: scply spend 30d. | not profiled | not profiled | — | nullable |
| `scply_trips_30d` | INT64 | Overall trips count year ago 30 days | not profiled | not profiled | — | nullable |
| `scply_units_30d` | FLOAT64 | Overall units total year ago 30 days | not profiled | not profiled | — | nullable |
| `scply_has_history` | INT64 | Whether the same-period-last-year window has source coverage. | not profiled | not profiled | — | nullable |
| `scply_max_source_date` | DATE | Latest contributing date for prior-year history, or the coverage fallback date when no event contributed. | not profiled | not profiled | — | nullable |
| `scply_b7_spend_14d` | FLOAT64 | From the name: scply b7 spend 14d. | not profiled | not profiled | — | nullable |
| `scply_b7_trips_14d` | INT64 | Overall trips count holiday buffer year ago 14 days | not profiled | not profiled | — | nullable |
| `scply_b7_units_14d` | FLOAT64 | Overall units total holiday buffer year ago 14 days | not profiled | not profiled | — | nullable |
| `scply_b7_spend_30d` | FLOAT64 | From the name: scply b7 spend 30d. | not profiled | not profiled | — | nullable |
| `scply_b7_trips_30d` | INT64 | Overall trips count holiday buffer year ago 30 days | not profiled | not profiled | — | nullable |
| `scply_b7_units_30d` | FLOAT64 | Overall units total holiday buffer year ago 30 days | not profiled | not profiled | — | nullable |
| `scply_b7_has_history` | INT64 | Whether the buffered same-period-last-year window has source coverage. | not profiled | not profiled | — | nullable |
| `scply_b7_max_source_date` | DATE | Latest contributing date for buffered prior-year history, or the coverage fallback date when no event contributed. | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `cust_uniq_id` | 1 | 3 | 0 |
| `bucket_id` | 3 | 7 | 0 |
| `row_id` | syn_row_id_1 | syn_row_id_2 | syn_row_id_3 |
| `send_id` | SYN-SEND-1 | SYN-SEND-2 | SYN-SEND-3 |
| `row_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `camp_id` | 1 | 3 | 0 |
| `camp_type` | syn_camp_type_1 | syn_camp_type_2 | syn_camp_type_3 |
| `scope_type` | syn_scope_type_1 | syn_scope_type_2 | syn_scope_type_3 |
| `scope_id` | syn_scope_id_1 | syn_scope_id_2 | syn_scope_id_3 |
| `in_c0531` | true | false | false |
| `in_c0831` | true | false | false |
| `includes_health_lines` | 1 | 3 | 0 |
| `scply_spend_14d` | 12.48 | 3.97 | 0.0 |
| `scply_trips_14d` | 1 | 3 | 0 |
| `scply_units_14d` | 12.48 | 3.97 | 0.0 |
| `scply_spend_30d` | 12.48 | 3.97 | 0.0 |
| `scply_trips_30d` | 1 | 3 | 0 |
| `scply_units_30d` | 12.48 | 3.97 | 0.0 |
| `scply_has_history` | 1 | 3 | 0 |
| `scply_max_source_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `scply_b7_spend_14d` | 12.48 | 3.97 | 0.0 |
| `scply_b7_trips_14d` | 1 | 3 | 0 |
| `scply_b7_units_14d` | 12.48 | 3.97 | 0.0 |
| `scply_b7_spend_30d` | 12.48 | 3.97 | 0.0 |
| `scply_b7_trips_30d` | 1 | 3 | 0 |
| `scply_b7_units_30d` | 12.48 | 3.97 | 0.0 |
| `scply_b7_has_history` | 1 | 3 | 0 |
| `scply_b7_max_source_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |

## Evidence

- TABLES: `773b42e7-d16d-4516-8f60-ab1ab2ac089d` (dataset metadata query).
- COLUMNS: `6803b089-5f44-4930-9fc0-9d16f6553e18` (dataset metadata query).
- COLUMN_FIELD_PATHS: `5c8cb28c-f1fd-4a5f-a393-5cb5db1cf073` (dataset metadata query).
- TABLE_OPTIONS: `2ead557b-3918-4f32-8cf4-59276b76599e` (dataset metadata query).
- PARTITIONS: `1fbce3ed-5d49-49c9-be88-5331e9283eb5` (dataset metadata query).
- VIEWS: `73ef7705-e502-461b-858d-0e2dd8c2d81a` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
