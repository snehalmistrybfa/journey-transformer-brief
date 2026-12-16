# wmt-rev-cdi-prod.campaign_features_level_1.item_price_state_weekly_v1

- **Logical names:** `features.level_1.item_price_state_weekly@1`, `item_price_state_weekly@1`
- **Layer/status:** features.level_1 / slice_versioned; BigQuery: **Not listed in current metadata**.
- **What a row means:** For each item and channel, count weekly pool purchase lines, compare the median unit price with a trailing reference and mark the price reduced or regular.
- **Declared grain:** channel, item_number, week_start. This is not a uniqueness test.
- **Partition / cluster:** week_start (spec) / item_number, channel (spec).
- **Coverage:** not built in BigQuery yet to not built in BigQuery yet, not built. Gaps: not applicable.
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** not in BigQuery yet (checked in `__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, 2026-12-16).
- **Spec:** `tables/features/level_1/item_price_state_weekly/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | not built in BigQuery yet (column `week_start`) |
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

- Spec input `raw.purchase_lines_health_free@1`. Lookback 84 days; known_from not set.
- Upstream: [wmt-rev-cdi-prod.campaign_raw.purchase_lines_health_free_v1](purchase_lines_health_free_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_features_level_2.customer_journey_deals_v1](customer_journey_deals_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_features_level_2.item_deal_share_v1](item_deal_share_v1.md).

## Columns

Schema source: final SELECT of `tables/features/level_1/item_price_state_weekly/build.sql` (table not in BigQuery yet; types guessed from the same column name elsewhere, else from the name). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `channel` | STRING | vehicle: eml or push | not profiled | not profiled | — | nullable |
| `item_number` | INT64 | Item number | not profiled | not profiled | — | nullable |
| `week_start` | DATE | Week start | not profiled | not profiled | — | nullable |
| `known_at` | DATE | Known at | not profiled | not profiled | — | nullable |
| `lines` | INT64 | From the name: lines. | not profiled | not profiled | — | nullable |
| `week_median_price` | FLOAT64 | Week median price | not profiled | not profiled | — | nullable |
| `prior_weeks` | INT64 | Prior weeks | not profiled | not profiled | — | nullable |
| `trailing_reference_price` | FLOAT64 | This is the reference item price calculated from prior weekly median prices. | not profiled | not profiled | — | nullable |
| `price_state` | STRING | From the name: price state. | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false): uses the separate item pool (buckets 120-159), not the standard customer slice; only test builds are enabled.
- NEW TABLE (ruling 44). It follows the rule of the old `cce_item_week_price_pool_v1` (migrated as `features.level_2.item_weekly_price_v1`) but is not a copy: it reads the health-free pool lines, while the old table read lines with health (OP-158), so health items are missing here.
- The architecture map builds this table from `features.level_2.item_weekly_price_v1` and the deal tables. A level 1 table cannot read level 2, and the online deal lines (`cce_l0_coim_deal_line_withhealth_v1`) are buckets 0-9 and 20-99, which item measures may not use. So the weekly price is rebuilt here from the pool lines.
- Only two states: 'reduced' (a price at least 10% under the trailing reference) and 'regular'. Rollback and clearance (ruling 44) need a native flag that no pool source carries; the K4 online deal state (2025-06 to 2026-08) is not used.
- Weekly table: only Saturday partitions are scheduled. A scheduled date is complete only when it has rows.
- The median is BigQuery's approximate median (`APPROX_QUANTILES(x, 2)[OFFSET(1)]`), as in the old table. The offline tests use an exact median with odd counts.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `channel` | OG | DOTCOM | STORE |
| `item_number` | SYN-ITEM-1 | SYN-ITEM-2 | SYN-ITEM-3 |
| `week_start` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `known_at` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `lines` | 1 | 3 | 0 |
| `week_median_price` | 12.48 | 3.97 | 0.0 |
| `prior_weeks` | 1 | 3 | 0 |
| `trailing_reference_price` | 12.48 | 3.97 | 0.0 |
| `price_state` | syn_price_state_1 | syn_price_state_2 | syn_price_state_3 |

## Evidence

- TABLES: `4c9d50ad-e164-4cfb-842f-e001439ffab7` (dataset metadata query).
- COLUMNS: `3b09b2ef-a05f-43d7-ab5d-121ad657bf6f` (dataset metadata query).
- COLUMN_FIELD_PATHS: `7f93efb6-97db-4c65-9cad-bdc3ed80ee36` (dataset metadata query).
- TABLE_OPTIONS: `776804fe-79ec-42c8-95a4-8ac5c3a0f002` (dataset metadata query).
- PARTITIONS: `d9656a29-137a-4f55-a6ee-d3a45d05e13c` (dataset metadata query).
- VIEWS: `cb209182-63b2-4c23-bae2-b76d783fca57` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
