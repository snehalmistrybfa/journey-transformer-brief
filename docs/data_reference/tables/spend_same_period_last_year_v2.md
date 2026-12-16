# wmt-rev-cdi-prod.campaign_features_level_2.spend_same_period_last_year_v2

- **Logical names:** `features.level_2.spend_same_period_last_year@2`, `spend_same_period_last_year@2`
- **Layer/status:** features.level_2 / slice_versioned; BigQuery: **Not listed in current metadata**.
- **What a row means:** For a customer who gets a send on date D (the as-of date): how much the customer spent, and how many orders they placed, in the same coming period one year ago. "Same coming period" means the next 14 or 30 days counted from the same day last year: D-365 to D-352 (14 days) and D-365 to D-336 (30 days).
- **Declared grain:** customer_id, as_of_date. This is not a uniqueness test.
- **Partition / cluster:** as_of_date (spec) / customer_bucket, customer_id (spec).
- **Coverage:** not built in BigQuery yet to not built in BigQuery yet, not built. Gaps: not applicable.
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** not in BigQuery yet (checked in `__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, 2026-12-16).
- **Spec:** `tables/features/level_2/spend_same_period_last_year_v2/spec.yaml` (see sibling README and SQL)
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
| known_from | input `raw.campaign_send_history@5` known from 2026-08-31; input `features.level_1.daily_customer_order_days@4` known from 2026-08-31 |
| Created in BigQuery | not in BigQuery yet |
| Last changed in BigQuery | not in BigQuery yet |
| Evidence | `__TABLES__` and INFORMATION_SCHEMA.COLUMNS show no such table (2026-12-16) |

## Lineage

- Spec input `raw.campaign_send_history@5`. Lookback 0 days; known_from 2026-08-31.
- Spec input `features.level_1.daily_customer_order_days@4`. Lookback 365 days; known_from 2026-08-31.
- Upstream: [wmt-rev-cdi-prod.campaign_features_level_1.daily_customer_order_days_v4](daily_customer_order_days_v4.md).
- Upstream: [wmt-rev-cdi-prod.campaign_raw.campaign_send_history_v5](campaign_send_history_v5.md).

## Columns

Schema source: final SELECT of `tables/features/level_2/spend_same_period_last_year_v2/build.sql` (table not in BigQuery yet; types guessed from the same column name elsewhere, else from the name). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable |
| `customer_bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable |
| `as_of_date` | DATE | From the name: as of date. | not profiled | not profiled | — | nullable |
| `overall_spend_total_year_ago_14d` | FLOAT64 | From the name: overall spend total year ago 14d. | not profiled | not profiled | — | nullable |
| `overall_spend_total_year_ago_30d` | FLOAT64 | From the name: overall spend total year ago 30d. | not profiled | not profiled | — | nullable |
| `overall_orders_count_year_ago_14d` | INT64 | From the name: overall orders count year ago 14d. | not profiled | not profiled | — | nullable |
| `overall_orders_count_year_ago_30d` | INT64 | From the name: overall orders count year ago 30d. | not profiled | not profiled | — | nullable |
| `max_input_order_date` | DATE | From the name: max input order date. | not profiled | not profiled | — | nullable |
| `max_input_known_date` | DATE | From the name: max input known date. | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false): the runner cannot yet run an input that carries both a lookback and a known_from date (tables/TODO.md), and the owner has not settled the universe date.
- New table: there is no old table to compare with, so no parity record is possible. Version 1 is a different table (one row per send row and scope, exact and holiday arms, trips and units) and stays a copy.
- Only the overall scope and only spend and order counts. Version 1 also had trips, units, department and category scopes, a holiday arm and a surge ratio.
- The window is the exact next 14 or 30 days counted from the same day a year ago (D-365 onward). Version 1's exact arm was wider: seven days on each side.
- The level 1 order-days table starts on 2024-12-01, so as-of dates before 2025-12-01 have NULL values (the window days are not built).
- Both inputs carry `known_from: 2026-08-31` (the send source, its id map and the order-days key table were made at the 2026-08-31 cut and are applied to every date). With the one-year lookback the runner refuses every as-of date before 2027-08-31.
- Both inputs are new builds that do not exist in BigQuery yet: `raw.campaign_send_history@5` (the Segment R filtered sends; the name @3 holds the migrated two-cut copy with no filter) and `features.level_1.daily_customer_order_days@4` (new column names and `customer_bucket`; the name @3 holds the migrated copy with `d`, `spend`, `orders` and no bucket). No copy and no builder has run for either, so no dry run of this SQL has been taken. The earlier 37.04 GB figure used a stand-in table.
- Rows are Segment R sends only (@5). Every send customer must be in the order-days key table (@4), which holds only customers of the 2026-08-31 send list; a send customer missing from it would get 0 where the honest value is unknown. Check this before the first real run.
- The new column names `overall_orders_count_year_ago_14d` and `_30d` are proposed here; the spend names come from the migration column rules. They need approval from the names step.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `customer_bucket` | 3 | 7 | 0 |
| `as_of_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `overall_spend_total_year_ago_14d` | 12.48 | 3.97 | 0.0 |
| `overall_spend_total_year_ago_30d` | 12.48 | 3.97 | 0.0 |
| `overall_orders_count_year_ago_14d` | 1 | 3 | 0 |
| `overall_orders_count_year_ago_30d` | 1 | 3 | 0 |
| `max_input_order_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `max_input_known_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |

## Evidence

- TABLES: `f25fdd9c-3b3e-4055-b627-64772fd82835` (dataset metadata query).
- COLUMNS: `b8ce7dd1-4de6-418b-ba8f-eaafc96ba518` (dataset metadata query).
- COLUMN_FIELD_PATHS: `282a95a4-7d4f-4a9c-bbc8-2c763a21b491` (dataset metadata query).
- TABLE_OPTIONS: `851501d4-2bb7-4a37-9b83-bfa45ce54045` (dataset metadata query).
- PARTITIONS: `cf7ff785-fdee-4fba-b2f2-4a8003399f3c` (dataset metadata query).
- VIEWS: `50bc1010-bb2f-4cb5-b58f-12dace6e5651` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
