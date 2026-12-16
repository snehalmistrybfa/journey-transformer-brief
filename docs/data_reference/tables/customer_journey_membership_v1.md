# wmt-rev-cdi-prod.campaign_features_level_2.customer_journey_membership_v1

- **Logical names:** `customer_journey_membership@1`, `features.level_2.customer_journey_membership@1`
- **Layer/status:** features.level_2 / slice_versioned; BigQuery: **Not listed in current metadata**.
- **What a row means:** For each customer and finished calendar month: online orders by Walmart+ status, scheduled and express delivery history, and the Walmart+ measures that have no source yet (shown as no data with a dated reason).
- **Declared grain:** customer_id, as_of_date, window_end, window_days, window_kind. This is not a uniqueness test.
- **Partition / cluster:** as_of_date (spec) / customer_bucket, customer_id (spec).
- **Coverage:** not built in BigQuery yet to not built in BigQuery yet, not built. Gaps: not applicable.
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** not in BigQuery yet (checked in `__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, 2026-12-16).
- **Spec:** `tables/features/level_2/customer_journey/membership/spec.yaml` (see sibling README and SQL)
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

- Spec input `features.level_1.daily_customer_activity_with_health@1`. Lookback 365 days; known_from not set.
- Spec input `raw.online_fulfilment_lines_with_health@1`. Lookback 365 days; known_from not set.
- Upstream: [wmt-rev-cdi-prod.campaign_features_level_1.daily_customer_activity_with_health_v1](daily_customer_activity_with_health_v1.md).
- Upstream: [wmt-rev-cdi-prod.campaign_raw.online_fulfilment_lines_with_health_v1](online_fulfilment_lines_with_health_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_features_level_2.customer_journey_monthly_matrix_v1](customer_journey_monthly_matrix_v1.md).

## Columns

Schema source: final SELECT of `tables/features/level_2/customer_journey/membership/build.sql` (table not in BigQuery yet; types guessed from the same column name elsewhere, else from the name). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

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
| `history_covered_days` | INT64 | From the name: history covered days. | not profiled | not profiled | — | nullable |
| `max_input_known_date` | DATE | From the name: max input known date. | not profiled | not profiled | — | nullable |
| `input_versions` | STRING | From the name: input versions. | not profiled | not profiled | — | nullable |
| `online_order_count_in_month` | INT64 | From the name: online order count in month. | not profiled | not profiled | — | nullable |
| `plus_paid_order_count_in_month` | INT64 | From the name: plus paid order count in month. | not profiled | not profiled | — | nullable |
| `plus_trial_order_count_in_month` | INT64 | From the name: plus trial order count in month. | not profiled | not profiled | — | nullable |
| `plus_status_unknown_order_count_in_month` | INT64 | From the name: plus status unknown order count in month. | not profiled | not profiled | — | nullable |
| `plus_paid_order_share_in_month` | FLOAT64 | From the name: plus paid order share in month. | not profiled | not profiled | — | nullable |
| `scheduled_delivery_order_count_in_month` | INT64 | From the name: scheduled delivery order count in month. | not profiled | not profiled | — | nullable |
| `express_delivery_order_count_in_month` | INT64 | From the name: express delivery order count in month. | not profiled | not profiled | — | nullable |
| `online_order_count_last_365d` | INT64 | From the name: online order count last 365d. | not profiled | not profiled | — | nullable |
| `plus_paid_order_count_last_365d` | INT64 | From the name: plus paid order count last 365d. | not profiled | not profiled | — | nullable |
| `plus_trial_order_count_last_365d` | INT64 | From the name: plus trial order count last 365d. | not profiled | not profiled | — | nullable |
| `scheduled_delivery_order_count_last_365d` | INT64 | From the name: scheduled delivery order count last 365d. | not profiled | not profiled | — | nullable |
| `plus_status_at_last_order` | STRING | From the name: plus status at last order. | not profiled | not profiled | — | nullable |
| `days_since_last_plus_paid_order` | INT64 | From the name: days since last plus paid order. | not profiled | not profiled | — | nullable |
| `days_since_first_plus_paid_order_in_window` | INT64 | From the name: days since first plus paid order in window. | not profiled | not profiled | — | nullable |
| `days_since_last_scheduled_delivery` | INT64 | From the name: days since last scheduled delivery. | not profiled | not profiled | — | nullable |
| `plus_tenure_days` | FLOAT64 | From the name: plus tenure days. | not profiled | not profiled | — | nullable |
| `plus_plan_tenure_days` | FLOAT64 | From the name: plus plan tenure days. | not profiled | not profiled | — | nullable |
| `plus_trial_start_count` | FLOAT64 | From the name: plus trial start count. | not profiled | not profiled | — | nullable |
| `plus_paid_start_count` | FLOAT64 | From the name: plus paid start count. | not profiled | not profiled | — | nullable |
| `plus_cancel_count` | FLOAT64 | From the name: plus cancel count. | not profiled | not profiled | — | nullable |
| `plus_days_since_cancel` | FLOAT64 | From the name: plus days since cancel. | not profiled | not profiled | — | nullable |
| `plus_cancel_voluntary_share` | FLOAT64 | From the name: plus cancel voluntary share. | not profiled | not profiled | — | nullable |
| `plus_rejoin_flag` | FLOAT64 | From the name: plus rejoin flag. | not profiled | not profiled | — | nullable |
| `plus_benefit_use_count` | FLOAT64 | From the name: plus benefit use count. | not profiled | not profiled | — | nullable |
| `plus_discount_plan_flag` | FLOAT64 | From the name: plus discount plan flag. | not profiled | not profiled | — | nullable |
| `plus_eligible_flag` | FLOAT64 | From the name: plus eligible flag. | not profiled | not profiled | — | nullable |
| `household_plus_paid_flag` | FLOAT64 | From the name: household plus paid flag. | not profiled | not profiled | — | nullable |
| `plus_propensity_score` | FLOAT64 | From the name: plus propensity score. | not profiled | not profiled | — | nullable |
| `delivery_fee_order_count_last_365d` | FLOAT64 | From the name: delivery fee order count last 365d. | not profiled | not profiled | — | nullable |
| `slot_fee_amount_last_365d` | FLOAT64 | From the name: slot fee amount last 365d. | not profiled | not profiled | — | nullable |
| `express_fee_amount_last_365d` | FLOAT64 | From the name: express fee amount last 365d. | not profiled | not profiled | — | nullable |
| `near_free_delivery_line_basket_share_last_365d` | FLOAT64 | From the name: near free delivery line basket share last 365d. | not profiled | not profiled | — | nullable |
| `no_data_measures` | STRING | From the name: no data measures. | not profiled | not profiled | — | nullable |
| `no_data_reason` | STRING | From the name: no data reason. | not profiled | not profiled | — | nullable |

## Quirks and traps

- Population: customers of buckets 0-9 with at least one purchase day in the 365 days before as_of_date, read from the daily activity copy (it starts in 2025-03, so early months see a shorter year). The dated pool membership spine does not exist yet (INPUT_STARTS, 'unbound'); the monthly matrix job adds customers without a row and reads the coverage columns, which are the same for every row of a month.
- Coverage is per month and the same for every customer: `short_history` when the month is built but fewer than 365 days of the online fulfilment copy are built (it starts 2025-09-01); `no_data` when the month has no built day. Month measures are empty unless every day of the month is built; 365-day measures are empty unless every day of the 365 is built. Partial totals are never published.
- Walmart+ status comes from the order lines (`PAID`, `TRIAL`, or no status). An order with no status is counted as `plus_status_unknown`, never as a non-member: the order table cannot tell a non-member from a missing value.
- no data (2026-12-15): Walmart+ tenure, plan tenure, trial and paid starts, cancels, cancel reason, rejoin, benefit use, discount plan, eligibility, household paid flag and propensity have no point-in-time source today (cancel log ends 2026-05 and uses another customer id; activation log ends 2025-09-14; the April 2026 snapshot is frozen; eligibility is a placeholder).
- no data (2026-12-15): delivery and express fees, fee orders and baskets near the free-delivery line: the only source (`order_line_price_delivery@2`) is one cut-dated copy whose settled flags were known only at its cut.
- no data (2026-12-15): the quarterly customer track snapshot holds a Walmart+ membership code (10 snapshots 2024-05-03 to 2026-07-31) but its codes have no dictionary and it has no bucket column; it is not read.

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
| `history_covered_days` | 1 | 3 | 0 |
| `max_input_known_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `input_versions` | syn_input_versio_1 | syn_input_versio_2 | syn_input_versio_3 |
| `online_order_count_in_month` | 1 | 3 | 0 |
| `plus_paid_order_count_in_month` | 1 | 3 | 0 |
| `plus_trial_order_count_in_month` | 1 | 3 | 0 |
| `plus_status_unknown_order_count_in_month` | 1 | 3 | 0 |
| `plus_paid_order_share_in_month` | 12.48 | 3.97 | 0.0 |
| `scheduled_delivery_order_count_in_month` | 1 | 3 | 0 |
| `express_delivery_order_count_in_month` | 1 | 3 | 0 |
| `online_order_count_last_365d` | 1 | 3 | 0 |
| `plus_paid_order_count_last_365d` | 1 | 3 | 0 |
| `plus_trial_order_count_last_365d` | 1 | 3 | 0 |
| `scheduled_delivery_order_count_last_365d` | 1 | 3 | 0 |
| `plus_status_at_last_order` | syn_plus_status__1 | syn_plus_status__2 | syn_plus_status__3 |
| `days_since_last_plus_paid_order` | 1 | 3 | 0 |
| `days_since_first_plus_paid_order_in_window` | 1 | 3 | 0 |
| `days_since_last_scheduled_delivery` | 1 | 3 | 0 |
| `plus_tenure_days` | 12.48 | 3.97 | 0.0 |
| `plus_plan_tenure_days` | 12.48 | 3.97 | 0.0 |
| `plus_trial_start_count` | 12.48 | 3.97 | 0.0 |
| `plus_paid_start_count` | 12.48 | 3.97 | 0.0 |
| `plus_cancel_count` | 12.48 | 3.97 | 0.0 |
| `plus_days_since_cancel` | 12.48 | 3.97 | 0.0 |
| `plus_cancel_voluntary_share` | 12.48 | 3.97 | 0.0 |
| `plus_rejoin_flag` | 12.48 | 3.97 | 0.0 |
| `plus_benefit_use_count` | 12.48 | 3.97 | 0.0 |
| `plus_discount_plan_flag` | 12.48 | 3.97 | 0.0 |
| `plus_eligible_flag` | 12.48 | 3.97 | 0.0 |
| `household_plus_paid_flag` | 12.48 | 3.97 | 0.0 |
| `plus_propensity_score` | 12.48 | 3.97 | 0.0 |
| `delivery_fee_order_count_last_365d` | 12.48 | 3.97 | 0.0 |
| `slot_fee_amount_last_365d` | 12.48 | 3.97 | 0.0 |
| `express_fee_amount_last_365d` | 12.48 | 3.97 | 0.0 |
| `near_free_delivery_line_basket_share_last_365d` | 12.48 | 3.97 | 0.0 |
| `no_data_measures` | syn_no_data_meas_1 | syn_no_data_meas_2 | syn_no_data_meas_3 |
| `no_data_reason` | syn_no_data_reas_1 | syn_no_data_reas_2 | syn_no_data_reas_3 |

## Evidence

- TABLES: `f25fdd9c-3b3e-4055-b627-64772fd82835` (dataset metadata query).
- COLUMNS: `b8ce7dd1-4de6-418b-ba8f-eaafc96ba518` (dataset metadata query).
- COLUMN_FIELD_PATHS: `282a95a4-7d4f-4a9c-bbc8-2c763a21b491` (dataset metadata query).
- TABLE_OPTIONS: `851501d4-2bb7-4a37-9b83-bfa45ce54045` (dataset metadata query).
- PARTITIONS: `cf7ff785-fdee-4fba-b2f2-4a8003399f3c` (dataset metadata query).
- VIEWS: `50bc1010-bb2f-4cb5-b58f-12dace6e5651` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
