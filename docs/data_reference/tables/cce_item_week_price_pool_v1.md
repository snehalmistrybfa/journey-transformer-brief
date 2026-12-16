# wmt-rev-cdi-prod.persona_labeling_campaign.cce_item_week_price_pool_v1

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2025-08-01 to 2026-11-01, monthly partitions (partition IDs). Gaps: none (no missing month between first and last).
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 51,010,371 rows, 2.8 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2025-08-01 (column `week_start`) |
| Last date | 2026-11-01 |
| Cadence | monthly partitions (partition IDs) |
| Gaps | none (no missing month between first and last) |
| Size of the date range | 16 partitions |
| Other date columns | none |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-12-12 |
| Last changed in BigQuery | 2026-12-12 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 62a2e7e7-8ebc-4b5a-9733-70e69c6ef34d) |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_features_level_2.item_weekly_price_v1](item_weekly_price_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `item_nbr` | INT64 | Item number | not profiled | not profiled | — | nullable, cluster column 1 |
| `channel` | STRING | vehicle: eml or push | not profiled | not profiled | — | nullable, cluster column 2 |
| `week_start` | DATE | Week start | not profiled | not profiled | — | nullable, partition column |
| `known_at` | DATE | Known at | not profiled | not profiled | — | nullable |
| `lines` | INT64 | From the name: lines. | not profiled | not profiled | — | nullable |
| `week_median_price` | FLOAT64 | Week median price | not profiled | not profiled | — | nullable |
| `prior_weeks` | INT64 | Prior weeks | not profiled | not profiled | — | nullable |
| `trailing_ref_price` | FLOAT64 | This is the reference item price calculated from prior weekly median prices. | not profiled | not profiled | — | nullable |
| `price_drop_flag` | BOOL | Price drop flag | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `item_nbr` | SYN-ITEM-1 | SYN-ITEM-2 | SYN-ITEM-3 |
| `channel` | OG | DOTCOM | STORE |
| `week_start` | 2026-11-01 | 2026-10-23 | 2026-09-22 |
| `known_at` | 2026-11-01 | 2026-10-23 | 2026-09-22 |
| `lines` | 1 | 3 | 0 |
| `week_median_price` | 12.48 | 3.97 | 0.0 |
| `prior_weeks` | 1 | 3 | 0 |
| `trailing_ref_price` | 12.48 | 3.97 | 0.0 |
| `price_drop_flag` | true | false | false |

## Evidence

- TABLES: `773b42e7-d16d-4516-8f60-ab1ab2ac089d` (dataset metadata query).
- COLUMNS: `6803b089-5f44-4930-9fc0-9d16f6553e18` (dataset metadata query).
- COLUMN_FIELD_PATHS: `5c8cb28c-f1fd-4a5f-a393-5cb5db1cf073` (dataset metadata query).
- TABLE_OPTIONS: `2ead557b-3918-4f32-8cf4-59276b76599e` (dataset metadata query).
- PARTITIONS: `1fbce3ed-5d49-49c9-be88-5331e9283eb5` (dataset metadata query).
- VIEWS: `73ef7705-e502-461b-858d-0e2dd8c2d81a` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
