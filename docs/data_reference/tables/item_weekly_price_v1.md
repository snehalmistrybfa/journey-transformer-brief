# wmt-rev-cdi-prod.campaign_features_level_2.item_weekly_price_v1

- **Logical names:** `item_weekly_price@1`
- **Layer/status:** features.level_2 / migrated_copy_only; BigQuery: **CLONE**.
- **What a row means:** The median price of an item in one channel in one week, next to the price it usually sold for in the 12 weeks before, with a flag for a price drop.
- **Declared grain:** item_number, channel, week_start. This is not a uniqueness test.
- **Partition / cluster:** week_start / item_number, channel.
- **Coverage:** 2025-08-30 to 2026-11-28, weekly (distinct values of `week_start`). Gaps: none (no missing week between first and last).
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 51,010,371 rows, 2.8 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/features/level_2/item_weekly_price/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2025-08-30 (column `week_start`) |
| Last date | 2026-11-28 |
| Cadence | weekly (distinct values of `week_start`) |
| Gaps | none (no missing week between first and last) |
| Size of the date range | 66 distinct dates; about 51,010,400 rows; NULL dates in 0 rows |
| Other date columns |  Table is partitioned by month (16 monthly partitions, 2025-08 to 2026-11); dates below are day values inside them. |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | aggregate query job 032fde24-54d3-419e-b25e-8e56c86fe13b |

## Lineage

BigQuery description: "Item x channel x week price and trailing reference price from pool buckets 120-159 only; includes health lines; price_drop_flag = week median <= 0.90 x median of prior 12 weekly medians (>=3 weeks, >=5 lines each); known_at = week_start + 6. Proxy for rollback, not a native flag. raw_checks fix_r2, Neon ruling."

- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.cce_item_week_price_pool_v1](cce_item_week_price_pool_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `item_number` | INT64 | Item number | not profiled | not profiled | — | nullable, cluster column 1 |
| `channel` | STRING | vehicle: eml or push | not profiled | not profiled | — | nullable, cluster column 2 |
| `week_start` | DATE | Week start | not profiled | not profiled | — | nullable, partition column |
| `known_at` | DATE | Known at | not profiled | not profiled | — | nullable |
| `lines` | INT64 | From the name: lines. | not profiled | not profiled | — | nullable |
| `week_median_price` | FLOAT64 | Week median price | not profiled | not profiled | — | nullable |
| `prior_weeks` | INT64 | Prior weeks | not profiled | not profiled | — | nullable |
| `trailing_reference_price` | FLOAT64 | This is the reference item price calculated from prior weekly median prices. | not profiled | not profiled | — | nullable |
| `price_drop_flag` | BOOL | Price drop flag | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false): a copy-only table; the runner never writes it and the migrated table is not replaced.
- Health lines are included on purpose (ruling OP-158). The old build read the pool buckets 120-159 only; the new batch tables of this folder read buckets 0-9 and are not comparable.
- The old file says it replaces `cce_l2_item_deal_week_v0`, which held weeks after the cut and used a full-year reference price. This table has all weeks of the line tables, so a reader must join on `known_at` (known_at < the row's date), never on `week_start`.
- The medians are approximate (`APPROX_QUANTILES`), so a rebuild can differ in the last digits.
- The old SQL drops store returns (`NOT is_return`) but has no return filter on the online half.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `item_number` | SYN-ITEM-1 | SYN-ITEM-2 | SYN-ITEM-3 |
| `channel` | OG | DOTCOM | STORE |
| `week_start` | 2026-11-28 | 2026-11-19 | 2026-10-19 |
| `known_at` | 2026-11-28 | 2026-11-19 | 2026-10-19 |
| `lines` | 1 | 3 | 0 |
| `week_median_price` | 12.48 | 3.97 | 0.0 |
| `prior_weeks` | 1 | 3 | 0 |
| `trailing_reference_price` | 12.48 | 3.97 | 0.0 |
| `price_drop_flag` | true | false | false |

## Evidence

- TABLES: `f25fdd9c-3b3e-4055-b627-64772fd82835` (dataset metadata query).
- COLUMNS: `b8ce7dd1-4de6-418b-ba8f-eaafc96ba518` (dataset metadata query).
- COLUMN_FIELD_PATHS: `282a95a4-7d4f-4a9c-bbc8-2c763a21b491` (dataset metadata query).
- TABLE_OPTIONS: `851501d4-2bb7-4a37-9b83-bfa45ce54045` (dataset metadata query).
- PARTITIONS: `cf7ff785-fdee-4fba-b2f2-4a8003399f3c` (dataset metadata query).
- VIEWS: `50bc1010-bb2f-4cb5-b58f-12dace6e5651` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
