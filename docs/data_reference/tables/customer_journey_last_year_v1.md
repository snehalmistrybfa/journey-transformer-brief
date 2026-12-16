# wmt-rev-cdi-prod.campaign_features_level_2.customer_journey_last_year_v1

- **Logical names:** `customer_journey_last_year@1`, `features.level_2.customer_journey_last_year@1`
- **Layer/status:** features.level_2 / slice_versioned; BigQuery: **Not listed in current metadata**.
- **What a row means:** For each customer and finished calendar month: what the customer bought in the same period one year earlier (the same month, and the next 14 and 30 days after the same cutoff day a year ago), and how the month compares with a year ago. Journey family 6j, one row per customer, month cutoff and window.
- **Declared grain:** customer_id, as_of_date, window_end, window_days, window_kind. This is not a uniqueness test.
- **Partition / cluster:** as_of_date (spec) / customer_bucket, customer_id (spec).
- **Coverage:** not built in BigQuery yet to not built in BigQuery yet, not built. Gaps: not applicable.
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** not in BigQuery yet (checked in `__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, 2026-12-16).
- **Spec:** `tables/features/level_2/customer_journey/last_year/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | not built in BigQuery yet (column `as_of_date`) |
| Last date | not built in BigQuery yet |
| Cadence | not built |
| Gaps | not applicable |
| Size of the date range | none |
| Other date columns | none |
| Known lag | 1 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | not in BigQuery yet |
| Last changed in BigQuery | not in BigQuery yet |
| Evidence | `__TABLES__` and INFORMATION_SCHEMA.COLUMNS show no such table (2026-12-16) |

## Lineage

- Spec input `raw.purchase_lines_health_free@1`. Lookback 396 days; known_from not set.
- Upstream: [wmt-rev-cdi-prod.campaign_raw.purchase_lines_health_free_v1](purchase_lines_health_free_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_features_level_2.customer_journey_monthly_matrix_v1](customer_journey_monthly_matrix_v1.md).

## Columns

Schema source: final SELECT of `tables/features/level_2/customer_journey/last_year/build.sql` (table not in BigQuery yet; types guessed from the same column name elsewhere, else from the name). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable |
| `customer_bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable |
| `as_of_date` | DATE | From the name: as of date. | not profiled | not profiled | — | nullable |
| `window_end` | DATE | last day of the window read; the month end or the send-log end | not profiled | not profiled | — | nullable |
| `window_days` | INT64 | From the name: window days. | not profiled | not profiled | — | nullable |
| `window_kind` | STRING | From the name: window kind. | not profiled | not profiled | — | nullable |
| `coverage_status` | STRING | From the name: coverage status. | not profiled | not profiled | — | nullable |
| `coverage_reason` | STRING | From the name: coverage reason. | not profiled | not profiled | — | nullable |
| `covered_days` | INT64 | From the name: covered days. | not profiled | not profiled | — | nullable |
| `current_month_covered_days` | INT64 | From the name: current month covered days. | not profiled | not profiled | — | nullable |
| `last_year_next_30d_covered_days` | INT64 | From the name: last year next 30d covered days. | not profiled | not profiled | — | nullable |
| `has_last_year_history` | BOOL | From the name: has last year history. | not profiled | not profiled | — | nullable |
| `max_input_known_date` | DATE | From the name: max input known date. | not profiled | not profiled | — | nullable |
| `current_month_spend` | FLOAT64 | From the name: current month spend. | not profiled | not profiled | — | nullable |
| `current_month_trips` | INT64 | From the name: current month trips. | not profiled | not profiled | — | nullable |
| `last_year_same_month_spend` | FLOAT64 | From the name: last year same month spend. | not profiled | not profiled | — | nullable |
| `last_year_same_month_trips` | INT64 | From the name: last year same month trips. | not profiled | not profiled | — | nullable |
| `last_year_same_month_order_days` | INT64 | From the name: last year same month order days. | not profiled | not profiled | — | nullable |
| `last_year_next_14d_spend` | FLOAT64 | From the name: last year next 14d spend. | not profiled | not profiled | — | nullable |
| `last_year_next_14d_trips` | INT64 | From the name: last year next 14d trips. | not profiled | not profiled | — | nullable |
| `last_year_next_14d_order_days` | INT64 | From the name: last year next 14d order days. | not profiled | not profiled | — | nullable |
| `last_year_next_30d_spend` | FLOAT64 | From the name: last year next 30d spend. | not profiled | not profiled | — | nullable |
| `last_year_next_30d_trips` | INT64 | From the name: last year next 30d trips. | not profiled | not profiled | — | nullable |
| `last_year_next_30d_order_days` | INT64 | From the name: last year next 30d order days. | not profiled | not profiled | — | nullable |
| `year_over_year_spend_ratio` | FLOAT64 | From the name: year over year spend ratio. | not profiled | not profiled | — | nullable |
| `year_over_year_trips_ratio` | FLOAT64 | From the name: year over year trips ratio. | not profiled | not profiled | — | nullable |
| `last_year_next_30d_deal_spend` | FLOAT64 | From the name: last year next 30d deal spend. | not profiled | not profiled | — | nullable |
| `last_year_deal_status` | STRING | From the name: last year deal status. | not profiled | not profiled | — | nullable |
| `last_year_deal_note` | STRING | From the name: last year deal note. | not profiled | not profiled | — | nullable |
| `last_year_next_30d_campaign_responses` | INT64 | From the name: last year next 30d campaign responses. | not profiled | not profiled | — | nullable |
| `last_year_response_status` | STRING | From the name: last year response status. | not profiled | not profiled | — | nullable |
| `last_year_response_note` | STRING | From the name: last year response note. | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false): test builds only (`--test`) until the coordinator approves the journey backfill (journey vectors wave 1, 2026-12-15).
- One row per customer with at least one purchase in the month, in the same month a year ago or in the 30 days after the cutoff day a year ago. A customer with none of these has no row here: the monthly matrix adds such customers from its own key list, and an absent row means 'not seen by this family', not zero.
- Fill only the first day of a month (the cutoff `as_of_date`); any other day writes no rows and the runner shows it as not complete. Exact send-day windows (15 to 365 days before a send day) are not built here: they need the send-day plan, which is not pinned in this repo.
- A year ago is a fixed 365-day shift (leap rule): across 29 February the shifted date is one calendar day later than the same date a year ago, and the window keeps its length in days. The leap day inside a shifted window counts as a normal day.
- Health-free arm only (`raw.purchase_lines_health_free@1`, first day 2024-06-01, last day 2026-08-31): a window that starts before 2024-06-01 is short or empty history, and a month after 2026-08-31 has no current-window data. Health lines are not in these totals.
- The deal and response measures of last year are no_data on 2026-12-15: the real deal state is not a pinned input (its data ends 2026-08) and the deals family is a peer at the same stage, which this family may not read; the clean closed Segment R response history is not bound (the leak guard blocks the copied response history).
- Order days count days with a qualifying purchase line (not a return, amount above 0). In this source an order and a trip are the same count, so there is no separate order column.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `customer_bucket` | 3 | 7 | 0 |
| `as_of_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `window_end` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `window_days` | 1 | 3 | 0 |
| `window_kind` | syn_window_kind_1 | syn_window_kind_2 | syn_window_kind_3 |
| `coverage_status` | syn_coverage_sta_1 | syn_coverage_sta_2 | syn_coverage_sta_3 |
| `coverage_reason` | syn_coverage_rea_1 | syn_coverage_rea_2 | syn_coverage_rea_3 |
| `covered_days` | 1 | 3 | 0 |
| `current_month_covered_days` | 1 | 3 | 0 |
| `last_year_next_30d_covered_days` | 1 | 3 | 0 |
| `has_last_year_history` | true | false | false |
| `max_input_known_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `current_month_spend` | 12.48 | 3.97 | 0.0 |
| `current_month_trips` | 1 | 3 | 0 |
| `last_year_same_month_spend` | 12.48 | 3.97 | 0.0 |
| `last_year_same_month_trips` | 1 | 3 | 0 |
| `last_year_same_month_order_days` | 1 | 3 | 0 |
| `last_year_next_14d_spend` | 12.48 | 3.97 | 0.0 |
| `last_year_next_14d_trips` | 1 | 3 | 0 |
| `last_year_next_14d_order_days` | 1 | 3 | 0 |
| `last_year_next_30d_spend` | 12.48 | 3.97 | 0.0 |
| `last_year_next_30d_trips` | 1 | 3 | 0 |
| `last_year_next_30d_order_days` | 1 | 3 | 0 |
| `year_over_year_spend_ratio` | 12.48 | 3.97 | 0.0 |
| `year_over_year_trips_ratio` | 12.48 | 3.97 | 0.0 |
| `last_year_next_30d_deal_spend` | 12.48 | 3.97 | 0.0 |
| `last_year_deal_status` | syn_last_year_de_1 | syn_last_year_de_2 | syn_last_year_de_3 |
| `last_year_deal_note` | syn_last_year_de_1 | syn_last_year_de_2 | syn_last_year_de_3 |
| `last_year_next_30d_campaign_responses` | 1 | 3 | 0 |
| `last_year_response_status` | syn_last_year_re_1 | syn_last_year_re_2 | syn_last_year_re_3 |
| `last_year_response_note` | syn_last_year_re_1 | syn_last_year_re_2 | syn_last_year_re_3 |

## Evidence

- TABLES: `f25fdd9c-3b3e-4055-b627-64772fd82835` (dataset metadata query).
- COLUMNS: `b8ce7dd1-4de6-418b-ba8f-eaafc96ba518` (dataset metadata query).
- COLUMN_FIELD_PATHS: `282a95a4-7d4f-4a9c-bbc8-2c763a21b491` (dataset metadata query).
- TABLE_OPTIONS: `851501d4-2bb7-4a37-9b83-bfa45ce54045` (dataset metadata query).
- PARTITIONS: `cf7ff785-fdee-4fba-b2f2-4a8003399f3c` (dataset metadata query).
- VIEWS: `50bc1010-bb2f-4cb5-b58f-12dace6e5651` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
