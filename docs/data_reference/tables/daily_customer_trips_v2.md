# wmt-rev-cdi-prod.campaign_features_level_1.daily_customer_trips_v2

- **Logical names:** `daily_customer_trips@2`, `features.level_1.daily_customer_trips@2`
- **Layer/status:** features.level_1 / slice_versioned; BigQuery: **Not listed in current metadata**.
- **What a row means:** For each customer and each day with a purchase: how many trips the customer made, counted from the purchase lines.
- **Declared grain:** customer_id, activity_date. This is not a uniqueness test.
- **Partition / cluster:** activity_date (spec) / customer_bucket, customer_id (spec).
- **Coverage:** not built in BigQuery yet to not built in BigQuery yet, not built. Gaps: not applicable.
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** not in BigQuery yet (checked in `__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, 2026-12-16).
- **Spec:** `tables/features/level_1/daily_customer_trips_v2/spec.yaml` (see sibling README and SQL)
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

## Columns

Schema source: final SELECT of `tables/features/level_1/daily_customer_trips_v2/build.sql` (table not in BigQuery yet; types guessed from the same column name elsewhere, else from the name). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable |
| `customer_bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable |
| `activity_date` | DATE | From the name: activity date. | not profiled | not profiled | — | nullable |
| `trip_count` | INT64 | From the name: trip count. | not profiled | not profiled | — | nullable |
| `trip_count_without_health` | INT64 | This is the number of distinct trips on the date that included non-health purchase lines. | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false): test builds only (`--test`, reading a same-tag test build of the input) until a review. Its input `raw.purchase_lines_with_health@1` is switched off too, and its real name holds a migrated copy, a view over the old line tables that the runner cannot check by day.
- Withheld
- Store data after 2026-08-31 waits on the open fall-2026 store ID check (note in the old builder).
- A day with only health lines has `trip_count_without_health` = 0 (the row is kept).
- The input lines end on 2026-11-30 (their migrated copy), as the old table did.
- A store trip is one visit time of one customer (`trip_key` of the purchase lines: customer and visit timestamp); an online trip is one order number. Two store visits with the same time stamp count as one trip.
- Same counts as `order_count`, `online_order_count` and `store_order_count` of `daily_customer_order_days@4`, which reads the same lines with the same rule. Version 1 overlapped with `daily_customer_category_activity` too (its `all` rows); that table moves to the same lines in its version 2 (7c M5).

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `customer_bucket` | 3 | 7 | 0 |
| `activity_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `trip_count` | 1 | 3 | 0 |
| `trip_count_without_health` | 1 | 3 | 0 |

## Evidence

- TABLES: `4c9d50ad-e164-4cfb-842f-e001439ffab7` (dataset metadata query).
- COLUMNS: `3b09b2ef-a05f-43d7-ab5d-121ad657bf6f` (dataset metadata query).
- COLUMN_FIELD_PATHS: `7f93efb6-97db-4c65-9cad-bdc3ed80ee36` (dataset metadata query).
- TABLE_OPTIONS: `776804fe-79ec-42c8-95a4-8ac5c3a0f002` (dataset metadata query).
- PARTITIONS: `d9656a29-137a-4f55-a6ee-d3a45d05e13c` (dataset metadata query).
- VIEWS: `cb209182-63b2-4c23-bae2-b76d783fca57` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
