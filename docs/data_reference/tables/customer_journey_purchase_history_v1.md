# wmt-rev-cdi-prod.campaign_features_level_2.customer_journey_purchase_history_v1

- **Logical names:** `customer_journey_purchase_history@1`, `features.level_2.customer_journey_purchase_history@1`
- **Layer/status:** features.level_2 / slice_versioned; BigQuery: **Not listed in current metadata**.
- **What a row means:** Journey family 6a. For each customer with a purchase line in a finished calendar month: spend, units, lines, orders, trips and order days (store, online, health), basket size, recency and gaps between order days, fulfilment mix and returns, as of the first day of the next month. Every measure the design lists is a column; one without a usable source today is NULL and listed under known issues with its date.
- **Declared grain:** customer_id, as_of_date, window_end, window_days, window_kind. This is not a uniqueness test.
- **Partition / cluster:** as_of_date (spec) / customer_bucket, customer_id (spec).
- **Coverage:** not built in BigQuery yet to not built in BigQuery yet, not built. Gaps: not applicable.
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** not in BigQuery yet (checked in `__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, 2026-12-16).
- **Spec:** `tables/features/level_2/customer_journey/purchase_history/spec.yaml` (see sibling README and SQL)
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

- Spec input `raw.purchase_lines_with_health@1`. Lookback 31 days; known_from not set.
- Upstream: [wmt-rev-cdi-prod.campaign_raw.purchase_lines_with_health_v1](purchase_lines_with_health_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_features_level_2.customer_journey_monthly_matrix_v1](customer_journey_monthly_matrix_v1.md).

## Columns

Schema source: final SELECT of `tables/features/level_2/customer_journey/purchase_history/build.sql` (table not in BigQuery yet; types guessed from the same column name elsewhere, else from the name). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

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
| `max_input_known_date` | DATE | From the name: max input known date. | not profiled | not profiled | — | nullable |
| `overall_spend_total` | FLOAT64 | From the name: overall spend total. | not profiled | not profiled | — | nullable |
| `store_spend_total` | FLOAT64 | From the name: store spend total. | not profiled | not profiled | — | nullable |
| `online_spend_total` | FLOAT64 | From the name: online spend total. | not profiled | not profiled | — | nullable |
| `overall_units_total` | FLOAT64 | From the name: overall units total. | not profiled | not profiled | — | nullable |
| `overall_lines_count` | INT64 | From the name: overall lines count. | not profiled | not profiled | — | nullable |
| `overall_orders_count` | INT64 | From the name: overall orders count. | not profiled | not profiled | — | nullable |
| `store_orders_count` | INT64 | From the name: store orders count. | not profiled | not profiled | — | nullable |
| `online_orders_count` | INT64 | From the name: online orders count. | not profiled | not profiled | — | nullable |
| `overall_trips_count` | INT64 | From the name: overall trips count. | not profiled | not profiled | — | nullable |
| `overall_order_days_count` | INT64 | From the name: overall order days count. | not profiled | not profiled | — | nullable |
| `overall_average_basket_spend` | FLOAT64 | From the name: overall average basket spend. | not profiled | not profiled | — | nullable |
| `store_spend_share` | FLOAT64 | From the name: store spend share. | not profiled | not profiled | — | nullable |
| `online_spend_share` | FLOAT64 | From the name: online spend share. | not profiled | not profiled | — | nullable |
| `online_pickup_spend_share` | FLOAT64 | From the name: online pickup spend share. | not profiled | not profiled | — | nullable |
| `online_delivery_spend_share` | FLOAT64 | From the name: online delivery spend share. | not profiled | not profiled | — | nullable |
| `online_ship_spend_share` | FLOAT64 | From the name: online ship spend share. | not profiled | not profiled | — | nullable |
| `online_express_delivery_spend_share` | FLOAT64 | From the name: online express delivery spend share. | not profiled | not profiled | — | nullable |
| `health_spend_share` | FLOAT64 | From the name: health spend share. | not profiled | not profiled | — | nullable |
| `days_since_last_order` | INT64 | From the name: days since last order. | not profiled | not profiled | — | nullable |
| `median_days_between_order_days` | INT64 | From the name: median days between order days. | not profiled | not profiled | — | nullable |
| `overall_returned_spend_total` | FLOAT64 | From the name: overall returned spend total. | not profiled | not profiled | — | nullable |
| `overall_return_lines_count` | INT64 | From the name: overall return lines count. | not profiled | not profiled | — | nullable |
| `overall_cancel_orders_count` | INT64 | From the name: overall cancel orders count. | not profiled | not profiled | — | nullable |
| `service_friction_orders_share` | FLOAT64 | From the name: service friction orders share. | not profiled | not profiled | — | nullable |
| `signed_in_sessions_count` | INT64 | From the name: signed in sessions count. | not profiled | not profiled | — | nullable |
| `overall_spend_trend_vs_prior_month` | FLOAT64 | From the name: overall spend trend vs prior month. | not profiled | not profiled | — | nullable |
| `overall_orders_trend_vs_prior_month` | FLOAT64 | From the name: overall orders trend vs prior month. | not profiled | not profiled | — | nullable |
| `overall_spend_decay_90d` | FLOAT64 | From the name: overall spend decay 90d. | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false): test builds only (`--test`, reading a same-tag test build of `raw.purchase_lines_with_health@1`) until the journey graph is reviewed and the owner approves a backfill.
- Rows exist only for as-of dates that are the first day of a month, and only for customers with at least one purchase line in the month (returns count). There is no customer spine in the pipeline yet (INPUT_STARTS: the dated pool membership spine is unbound), so an inactive customer has no row here; the monthly matrix (M1) adds the spine and reads a missing row in a covered month as an observed zero. A month before 2024-06-01 has no lines and therefore no rows at all, so its no_data state shows in the build report, not in a row.
- window_kind is `calendar_month` only. The exact send-slot windows (15, 30, 60, 90, 180, 365 days before a send day) need the send-day anchor plan and are not built in version 1.
- The window is the single finished month. These measures are NULL because they need earlier months, which version 1 does not read (a pilot test build holds one month of lines): `overall_spend_trend_vs_prior_month`, `overall_orders_trend_vs_prior_month`, `overall_spend_decay_90d` (2026-12-15).
- NULL for lack of a source (2026-12-15): `overall_cancel_orders_count` (no cancel source is bound; `cancel_count` is empty in level 1), `service_friction_orders_share` (no dated service history), `signed_in_sessions_count` (`raw.site_sessions_signed_in@1` has no normal lineage and its id map is frozen at the 2026-02 cut), `online_express_delivery_spend_share` (the lines only say pickup, delivery, ship or other, so express delivery cannot be told apart).
- Measures are published only when every window day has at least one line row in the whole bucket slice (`covered_days = window_days`) and the lines started on or before the window start. Otherwise coverage_status is `short_history` (or `no_data` when the window ends before 2024-06-01) and the measures are NULL, never a partial total.
- An order day has a purchase line with a trip key and a positive amount on that line; a trip day with only zero-amount lines does not count. `overall_orders_count` counts trip keys of positive-amount purchase lines; `overall_trips_count` counts trip keys of all purchase lines. The lines carry no line id, so repeated identical lines stay repeated (the multiset rule of `raw.purchase_lines_with_health@1`).
- Returns are dated on the day of the return line and cannot be tied to the order they undo: they never reduce spend or orders and are reported as `overall_returned_spend_total` and `overall_return_lines_count`.
- `online_*_spend_share` is the share of online dollars by `fulfillment_method` (pickup, delivery, ship; the rest is other). The values come from the line builders' CASE (`pickup`, `delivery`, `ship`, `other`).
- Rows are buckets 0-9 only: the lines input holds nothing else. The pool buckets 120-159 need the lines input rebuilt for them first.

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
| `max_input_known_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `overall_spend_total` | 12.48 | 3.97 | 0.0 |
| `store_spend_total` | 12.48 | 3.97 | 0.0 |
| `online_spend_total` | 12.48 | 3.97 | 0.0 |
| `overall_units_total` | 12.48 | 3.97 | 0.0 |
| `overall_lines_count` | 1 | 3 | 0 |
| `overall_orders_count` | 1 | 3 | 0 |
| `store_orders_count` | 1 | 3 | 0 |
| `online_orders_count` | 1 | 3 | 0 |
| `overall_trips_count` | 1 | 3 | 0 |
| `overall_order_days_count` | 1 | 3 | 0 |
| `overall_average_basket_spend` | 12.48 | 3.97 | 0.0 |
| `store_spend_share` | 12.48 | 3.97 | 0.0 |
| `online_spend_share` | 12.48 | 3.97 | 0.0 |
| `online_pickup_spend_share` | 12.48 | 3.97 | 0.0 |
| `online_delivery_spend_share` | 12.48 | 3.97 | 0.0 |
| `online_ship_spend_share` | 12.48 | 3.97 | 0.0 |
| `online_express_delivery_spend_share` | 12.48 | 3.97 | 0.0 |
| `health_spend_share` | 12.48 | 3.97 | 0.0 |
| `days_since_last_order` | 1 | 3 | 0 |
| `median_days_between_order_days` | 1 | 3 | 0 |
| `overall_returned_spend_total` | 12.48 | 3.97 | 0.0 |
| `overall_return_lines_count` | 1 | 3 | 0 |
| `overall_cancel_orders_count` | 1 | 3 | 0 |
| `service_friction_orders_share` | 12.48 | 3.97 | 0.0 |
| `signed_in_sessions_count` | 1 | 3 | 0 |
| `overall_spend_trend_vs_prior_month` | 12.48 | 3.97 | 0.0 |
| `overall_orders_trend_vs_prior_month` | 12.48 | 3.97 | 0.0 |
| `overall_spend_decay_90d` | 12.48 | 3.97 | 0.0 |

## Evidence

- TABLES: `f25fdd9c-3b3e-4055-b627-64772fd82835` (dataset metadata query).
- COLUMNS: `b8ce7dd1-4de6-418b-ba8f-eaafc96ba518` (dataset metadata query).
- COLUMN_FIELD_PATHS: `282a95a4-7d4f-4a9c-bbc8-2c763a21b491` (dataset metadata query).
- TABLE_OPTIONS: `851501d4-2bb7-4a37-9b83-bfa45ce54045` (dataset metadata query).
- PARTITIONS: `cf7ff785-fdee-4fba-b2f2-4a8003399f3c` (dataset metadata query).
- VIEWS: `50bc1010-bb2f-4cb5-b58f-12dace6e5651` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
