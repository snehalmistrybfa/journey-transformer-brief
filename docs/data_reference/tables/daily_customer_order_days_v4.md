# wmt-rev-cdi-prod.campaign_features_level_1.daily_customer_order_days_v4

- **Logical names:** `daily_customer_order_days@4`, `features.level_1.daily_customer_order_days@4`
- **Layer/status:** features.level_1 / slice_versioned; BigQuery: **Not listed in current metadata**.
- **What a row means:** One row for each customer and each day on which the customer bought something: orders, lines and spend, online and in store, counted from the purchase lines.
- **Declared grain:** customer_id, activity_date. This is not a uniqueness test.
- **Partition / cluster:** activity_date (spec) / customer_bucket, customer_id (spec).
- **Coverage:** not built in BigQuery yet to not built in BigQuery yet, not built. Gaps: not applicable.
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** not in BigQuery yet (checked in `__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, 2026-12-16).
- **Spec:** `tables/features/level_1/daily_customer_order_days_v4/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | not built in BigQuery yet (column `activity_date`) |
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

- Spec input `raw.purchase_lines_with_health@1`. Lookback 0 days; known_from not set.
- Upstream: [wmt-rev-cdi-prod.campaign_raw.purchase_lines_with_health_v1](purchase_lines_with_health_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_features_level_2.customer_journey_campaign_context_v1](customer_journey_campaign_context_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_features_level_2.customer_journey_past_response_v1](customer_journey_past_response_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_features_level_2.customer_journey_send_fatigue_v1](customer_journey_send_fatigue_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_features_level_2.spend_same_period_last_year_v2](spend_same_period_last_year_v2.md).

## Columns

Schema source: final SELECT of `tables/features/level_1/daily_customer_order_days_v4/build.sql` (table not in BigQuery yet; types guessed from the same column name elsewhere, else from the name). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable |
| `customer_bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable |
| `activity_date` | DATE | From the name: activity date. | not profiled | not profiled | — | nullable |
| `order_count` | INT64 | From the name: order count. | not profiled | not profiled | — | nullable |
| `online_order_count` | INT64 | From the name: online order count. | not profiled | not profiled | — | nullable |
| `store_order_count` | INT64 | This is the number of orders the customer placed through stores. | not profiled | not profiled | — | nullable |
| `line_count` | INT64 | This is the number of product lines on the customer order. | not profiled | not profiled | — | nullable |
| `online_line_count` | INT64 | From the name: online line count. | not profiled | not profiled | — | nullable |
| `store_line_count` | INT64 | From the name: store line count. | not profiled | not profiled | — | nullable |
| `spend_total` | FLOAT64 | From the name: spend total. | not profiled | not profiled | — | nullable |
| `online_spend_total` | FLOAT64 | From the name: online spend total. | not profiled | not profiled | — | nullable |
| `store_spend_total` | FLOAT64 | From the name: store spend total. | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false): test builds only (`--test`, reading a same-tag test build of the input) until a review and the owner settle the known issues. Its input `raw.purchase_lines_with_health@1` is switched off too, and its real name holds a migrated copy, a view over the old line tables that the runner cannot check by day.
- NOT the same values as version 3. Version 3 copies `campaign_cust_order_days_v3`, whose builder read two other outside tables (online `cds_core.coim_rpt_lvl_2_cbb_id`, one row per order and department; store `cds_core.cust_scan_rpt_lvl_0_cbb_id`) that are no pipeline input. This version counts the purchase lines (`csol_v4_online` and `csol_v4_store` behind them). Test week 2026-03-02..2026-03-08 (run tag dr1), buckets 0-9, both sides limited to the customers of the version 3 key table: version 3 has 692,914 customer days, this version 714,832; 607,874 are in both, 85,040 (12.3% of version 3) only in version 3 and 106,958 only here. Against version 3: spend +21.5% (online +18.2%, store +23.1%), orders +15.5% (online -2.1%, store +22.4%), and `line_count` counts item lines, 4.1 times the old order-department lines. Of the days in both, 78.7% have the same order count and 68.2% the same spend within one cent. Numbers per day: `parity/comparisons/dr1/summary.txt`.
- Readers stay on version 3 (`labels.campaign_outcomes@4`, `features.level_2.customer_spend_history@1`) because the values differ. `features.level_2.spend_same_period_last_year@2` (switched off) already reads this version.
- Returns are left out: lines with `is_return` do not count, so `spend_total` is the gross spend of purchases (the open question of version 3). A day with only returns has no row.
- An order is a trip of the purchase lines: an online order number, or a store visit (customer and visit timestamp). Version 3 counted distinct `group_order_nbr` of its two sources.
- All customers of buckets 0-9 are kept. Version 3 kept only the customers of its key table (the 2026-08-31 send list, made at that cut), so its key-table input carries `known_from: 2026-08-31`; this version has no key table and no frozen input, so it has no `known_from`.
- Store data after 2026-08-31 waits on the open fall-2026 store ID check (note in the old line builders).
- The input lines run from 2024-06-01 to 2026-11-30 (their migrated copy). Version 3 ran from 2024-12-01 to 2026-11-15.
- Same order counts as `daily_customer_trips@2` (same lines, same rule).
- Days with no purchase have no row, so this table alone cannot tell "no orders" from "day not built". Readers use the days that have any row at all as the proof that a day was built.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `customer_bucket` | 3 | 7 | 0 |
| `activity_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `order_count` | 1 | 3 | 0 |
| `online_order_count` | 1 | 3 | 0 |
| `store_order_count` | 1 | 3 | 0 |
| `line_count` | 1 | 3 | 0 |
| `online_line_count` | 1 | 3 | 0 |
| `store_line_count` | 1 | 3 | 0 |
| `spend_total` | 12.48 | 3.97 | 0.0 |
| `online_spend_total` | 12.48 | 3.97 | 0.0 |
| `store_spend_total` | 12.48 | 3.97 | 0.0 |

## Evidence

- TABLES: `4c9d50ad-e164-4cfb-842f-e001439ffab7` (dataset metadata query).
- COLUMNS: `3b09b2ef-a05f-43d7-ab5d-121ad657bf6f` (dataset metadata query).
- COLUMN_FIELD_PATHS: `7f93efb6-97db-4c65-9cad-bdc3ed80ee36` (dataset metadata query).
- TABLE_OPTIONS: `776804fe-79ec-42c8-95a4-8ac5c3a0f002` (dataset metadata query).
- PARTITIONS: `d9656a29-137a-4f55-a6ee-d3a45d05e13c` (dataset metadata query).
- VIEWS: `cb209182-63b2-4c23-bae2-b76d783fca57` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
