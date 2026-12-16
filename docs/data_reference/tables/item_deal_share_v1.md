# wmt-rev-cdi-prod.campaign_features_level_2.item_deal_share_v1

- **Logical names:** `features.level_2.item_deal_share@1`, `item_deal_share@1`
- **Layer/status:** features.level_2 / slice_versioned; BigQuery: **Not listed in current metadata**.
- **What a row means:** Measure the share of an item’s pool purchase lines bought in reduced-price weeks, using finished weeks in the past 90 days with a known price state.
- **Declared grain:** channel, item_number, as_of_date. This is not a uniqueness test.
- **Partition / cluster:** as_of_date (spec) / item_number, channel (spec).
- **Coverage:** not built in BigQuery yet to not built in BigQuery yet, not built. Gaps: not applicable.
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** not in BigQuery yet (checked in `__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, 2026-12-16).
- **Spec:** `tables/features/level_2/item_deal_share/spec.yaml` (see sibling README and SQL)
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

- Spec input `features.level_1.item_price_state_weekly@1`. Lookback 90 days; known_from not set.
- Upstream: [wmt-rev-cdi-prod.campaign_features_level_1.item_price_state_weekly_v1](item_price_state_weekly_v1.md).

## Columns

Schema source: final SELECT of `tables/features/level_2/item_deal_share/build.sql` (table not in BigQuery yet; types guessed from the same column name elsewhere, else from the name). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `channel` | STRING | vehicle: eml or push | not profiled | not profiled | — | nullable |
| `item_number` | INT64 | Item number | not profiled | not profiled | — | nullable |
| `as_of_date` | DATE | From the name: as of date. | not profiled | not profiled | — | nullable |
| `item_lines_count_last_90d` | INT64 | From the name: item lines count last 90d. | not profiled | not profiled | — | nullable |
| `item_lines_with_price_state_last_90d` | FLOAT64 | From the name: item lines with price state last 90d. | not profiled | not profiled | — | nullable |
| `item_reduced_price_line_share_last_90d` | FLOAT64 | From the name: item reduced price line share last 90d. | not profiled | not profiled | — | nullable |
| `max_input_known_date` | DATE | From the name: max input known date. | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false): its input `features.level_1.item_price_state_weekly@1` is switched off (pool bucket range, weekly cadence).
- NEW TABLE (ruling 43): no old table to compare with.
- 'Deal' means a week priced at least 10% under the item's trailing reference price (the weekly table's 'reduced' state). It is a price-drop proxy: real deal flags (rollback, clearance, online K4 deal state) are not in any pool source.
- The architecture map also lists `raw.purchase_lines_*` as an input. The weekly table already holds the pool line count of each week, so the lines are not read again.
- The window is whole weeks (12 or 13), not exactly 90 days: a week that ends on or after the as-of date is not finished and is left out.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `channel` | OG | DOTCOM | STORE |
| `item_number` | SYN-ITEM-1 | SYN-ITEM-2 | SYN-ITEM-3 |
| `as_of_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `item_lines_count_last_90d` | 1 | 3 | 0 |
| `item_lines_with_price_state_last_90d` | 12.48 | 3.97 | 0.0 |
| `item_reduced_price_line_share_last_90d` | 12.48 | 3.97 | 0.0 |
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
