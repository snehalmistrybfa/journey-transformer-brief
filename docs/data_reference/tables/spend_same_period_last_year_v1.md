# wmt-rev-cdi-prod.campaign_features_level_2.spend_same_period_last_year_v1

- **Logical names:** `spend_same_period_last_year@1`
- **Layer/status:** features.level_2 / migrated_copy_only; BigQuery: **CLONE**.
- **What a row means:** For each send row of the first campaign population (`P1`): the spend, trips and units the customer had in the same coming period one year earlier, for the next 14 and 30 days.
- **Declared grain:** row_id, scope_type, scope_id. This is not a uniqueness test.
- **Partition / cluster:** — / customer_bucket, customer_id, scope_type.
- **Coverage:** 2024-12-01 to 2026-08-31, daily (distinct values of `send_date`). Gaps: none (no missing day between first and last).
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 192,725,139 rows, 54.4 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/features/level_2/spend_same_period_last_year_v1/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2024-12-01 (column `send_date`) |
| Last date | 2026-08-31 |
| Cadence | daily (distinct values of `send_date`) |
| Gaps | none (no missing day between first and last) |
| Size of the date range | 639 distinct dates; about 192,725,100 rows in buckets 0-9; NULL dates in 0 rows |
| Other date columns | `same_period_last_year_latest_source_date` runs 2024-06-01 to 2025-10-07; `prior_year_7_day_buffer_latest_source_date` runs 2024-06-01 to 2025-10-07 |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | aggregate query job 910f7729-4a30-48e1-b9a3-99a3f5c328df, buckets 0-9 only |

## Lineage

BigQuery description: "95 columns by the registry. K1, K2 for store columns; health variants; 'sw'-type names pending."

- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.cce_f_scply_p1_v1](cce_f_scply_p1_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 2 |
| `customer_bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable, cluster column 1 |
| `customer_send_id` | STRING | From the name: customer send id. | not profiled | not profiled | — | nullable |
| `message_send_id` | STRING | From the name: message send id. | not profiled | not profiled | — | nullable |
| `send_date` | DATE | From the name: send date. | not profiled | not profiled | — | nullable |
| `campaign_id` | INT64 | This identifies the campaign associated with the record. | not profiled | not profiled | — | nullable |
| `campaign_type` | STRING | This describes the type assigned to the campaign. | not profiled | not profiled | — | nullable |
| `scope_type` | STRING | From the name: scope type. | not profiled | not profiled | — | nullable, cluster column 3 |
| `scope_id` | STRING | From the name: scope id. | not profiled | not profiled | — | nullable |
| `is_in_may_cutoff_group` | BOOL | Whether the send row belongs to the May cutoff group. | not profiled | not profiled | — | nullable |
| `is_in_august_cutoff_group` | BOOL | Whether the send row belongs to the August cutoff group. | not profiled | not profiled | — | nullable |
| `includes_health_lines` | INT64 | Includes health lines | not profiled | not profiled | — | nullable |
| `overall_spend_total_year_ago_14d` | FLOAT64 | From the name: overall spend total year ago 14d. | not profiled | not profiled | — | nullable |
| `overall_trips_count_year_ago_14d` | INT64 | Overall trips count year ago 14 days | not profiled | not profiled | — | nullable |
| `overall_units_total_year_ago_14d` | FLOAT64 | Overall units total year ago 14 days | not profiled | not profiled | — | nullable |
| `overall_spend_total_year_ago_30d` | FLOAT64 | From the name: overall spend total year ago 30d. | not profiled | not profiled | — | nullable |
| `overall_trips_count_year_ago_30d` | INT64 | Overall trips count year ago 30 days | not profiled | not profiled | — | nullable |
| `overall_units_total_year_ago_30d` | FLOAT64 | Overall units total year ago 30 days | not profiled | not profiled | — | nullable |
| `has_same_period_last_year_history` | INT64 | Whether the same-period-last-year window has source coverage. | not profiled | not profiled | — | nullable |
| `same_period_last_year_latest_source_date` | DATE | Latest contributing date for prior-year history, or the coverage fallback date when no event contributed. | not profiled | not profiled | — | nullable |
| `overall_spend_total_year_ago_holiday_buffer_14d` | FLOAT64 | From the name: overall spend total year ago holiday buffer 14d. | not profiled | not profiled | — | nullable |
| `overall_trips_count_year_ago_holiday_buffer_14d` | INT64 | Overall trips count holiday buffer year ago 14 days | not profiled | not profiled | — | nullable |
| `overall_units_total_year_ago_holiday_buffer_14d` | FLOAT64 | Overall units total holiday buffer year ago 14 days | not profiled | not profiled | — | nullable |
| `overall_spend_total_year_ago_holiday_buffer_30d` | FLOAT64 | From the name: overall spend total year ago holiday buffer 30d. | not profiled | not profiled | — | nullable |
| `overall_trips_count_year_ago_holiday_buffer_30d` | INT64 | Overall trips count holiday buffer year ago 30 days | not profiled | not profiled | — | nullable |
| `overall_units_total_year_ago_holiday_buffer_30d` | FLOAT64 | Overall units total holiday buffer year ago 30 days | not profiled | not profiled | — | nullable |
| `has_prior_year_history_with_7_day_buffer` | INT64 | Whether the buffered same-period-last-year window has source coverage. | not profiled | not profiled | — | nullable |
| `prior_year_7_day_buffer_latest_source_date` | DATE | Latest contributing date for buffered prior-year history, or the coverage fallback date when no event contributed. | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated table is not replaced.
- The 267-day rule: the window used is [row date - 372, row date - 358 + H], so the newest day read is at least 321 days before the row date for H up to 30 (the older chunk report states 267 days for H up to 91). No fact from after the row date is read.
- The daily rollup starts on 2024-06-01, so rows before about 2025-06-08 have no history; for them the values are NULL and `scply_has_history` is 0. In the build report, 140,061,157 of the 192,725,139 rows have history.
- The exact arm is not exact: it reads [row date - 372, row date - 344 or 328], seven days on each side of the same period last year.
- The moving-holiday arm uses a list of holiday dates written into the SQL (Easter, Thanksgiving and the day after, 2023 to 2027).
- The ids `row_id`, `send_id` and `camp_id` are the old send ids. The migrated table keeps them as written.
- Buckets 0-9 only. Rows come from the union of the two cut spines; `in_c0531` and `in_c0831` say which holds the row.
- Most typed sends have no campaign department or category, so they have only the `global` scope (open question in the old report).
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `customer_bucket` | 3 | 7 | 0 |
| `customer_send_id` | SYN-CUST-1 | SYN-CUST-2 | SYN-CUST-3 |
| `message_send_id` | SYN-MESS-1 | SYN-MESS-2 | SYN-MESS-3 |
| `send_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `campaign_id` | SYN-CAMP-1 | SYN-CAMP-2 | SYN-CAMP-3 |
| `campaign_type` | department | deals_only | walmart_plus |
| `scope_type` | syn_scope_type_1 | syn_scope_type_2 | syn_scope_type_3 |
| `scope_id` | syn_scope_id_1 | syn_scope_id_2 | syn_scope_id_3 |
| `is_in_may_cutoff_group` | true | false | false |
| `is_in_august_cutoff_group` | true | false | false |
| `includes_health_lines` | 1 | 3 | 0 |
| `overall_spend_total_year_ago_14d` | 12.48 | 3.97 | 0.0 |
| `overall_trips_count_year_ago_14d` | 1 | 3 | 0 |
| `overall_units_total_year_ago_14d` | 12.48 | 3.97 | 0.0 |
| `overall_spend_total_year_ago_30d` | 12.48 | 3.97 | 0.0 |
| `overall_trips_count_year_ago_30d` | 1 | 3 | 0 |
| `overall_units_total_year_ago_30d` | 12.48 | 3.97 | 0.0 |
| `has_same_period_last_year_history` | 1 | 3 | 0 |
| `same_period_last_year_latest_source_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `overall_spend_total_year_ago_holiday_buffer_14d` | 12.48 | 3.97 | 0.0 |
| `overall_trips_count_year_ago_holiday_buffer_14d` | 1 | 3 | 0 |
| `overall_units_total_year_ago_holiday_buffer_14d` | 12.48 | 3.97 | 0.0 |
| `overall_spend_total_year_ago_holiday_buffer_30d` | 12.48 | 3.97 | 0.0 |
| `overall_trips_count_year_ago_holiday_buffer_30d` | 1 | 3 | 0 |
| `overall_units_total_year_ago_holiday_buffer_30d` | 12.48 | 3.97 | 0.0 |
| `has_prior_year_history_with_7_day_buffer` | 1 | 3 | 0 |
| `prior_year_7_day_buffer_latest_source_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |

## Evidence

- TABLES: `f25fdd9c-3b3e-4055-b627-64772fd82835` (dataset metadata query).
- COLUMNS: `b8ce7dd1-4de6-418b-ba8f-eaafc96ba518` (dataset metadata query).
- COLUMN_FIELD_PATHS: `282a95a4-7d4f-4a9c-bbc8-2c763a21b491` (dataset metadata query).
- TABLE_OPTIONS: `851501d4-2bb7-4a37-9b83-bfa45ce54045` (dataset metadata query).
- PARTITIONS: `cf7ff785-fdee-4fba-b2f2-4a8003399f3c` (dataset metadata query).
- VIEWS: `50bc1010-bb2f-4cb5-b58f-12dace6e5651` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
