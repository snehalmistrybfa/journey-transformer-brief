# wmt-rev-cdi-prod.campaign_features_level_2.item_profile_keys_v1

- **Logical names:** `item_profile_keys@1`
- **Layer/status:** features.level_2 / migrated_copy_only; BigQuery: **Not listed in current metadata**.
- **What a row means:** One row per catalog item with the facts the item profile tables share: brand, private label, median price and spend, its category's median price, and a price tier (value, mid or premium).
- **Declared grain:** catalog_item_id. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** not built in BigQuery yet to not built in BigQuery yet, not built. Gaps: not applicable.
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** not in BigQuery yet (checked in `__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, 2026-12-16).
- **Spec:** `tables/features/level_2/item_profile_keys/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | not built in BigQuery yet (column `none`) |
| Last date | not built in BigQuery yet |
| Cadence | not built |
| Gaps | not applicable |
| Size of the date range | none |
| Other date columns | none |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | not in BigQuery yet |
| Last changed in BigQuery | not in BigQuery yet |
| Evidence | `__TABLES__` and INFORMATION_SCHEMA.COLUMNS show no such table (2026-12-16) |

## Lineage


## Columns

Schema source: columns of the migrated copy `campaign_features_level_2.item_profile_keys_v0` in BigQuery (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410); this version is not in BigQuery yet. Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `brand_entity_id` | STRING | Identifies the brand entity assigned to an item, using its parent brand when available. | not profiled | not profiled | — | nullable |
| `category_id` | STRING | The category identifier assigned to the item. | not profiled | not profiled | — | nullable |
| `category_median_price` | FLOAT64 | The median price for the item's category in the item profile pool. | not profiled | not profiled | — | nullable |
| `catalog_item_id` | INT64 | Catalog item id | not profiled | not profiled | — | nullable |
| `pool_median_unit_price` | FLOAT64 | This gives the median unit price for the item's price pool. | not profiled | not profiled | — | nullable |
| `pool_buyer_window_item_spend_total` | FLOAT64 | The total amount pool customers spent on the item during the 91-day buyer window. | not profiled | not profiled | — | nullable |
| `price_tier` | STRING | Price tier | not profiled | not profiled | — | nullable |
| `private_label` | BOOL | Private label | not profiled | not profiled | — | nullable |
| `subcategory_key` | STRING | This identifies the subcategory associated with the item profile. | not profiled | not profiled | — | nullable |
| `cut_date` | DATE | Cut date | not profiled | not profiled | — | nullable, partition column |

## Quirks and traps

- Switched off (enabled: false): a copy-only table; the runner never writes it and the migrated table is not replaced.
- The two cuts (2026-05-31 and 2026-08-31) were merged into one migrated table and the old tables had no column that tells the cuts apart, so the key alone is not unique in it. Not checked in the migrated table. Until a cut column is confirmed, a reader cannot pick the right cut: a send before 2026-08-31 must not use rows learned from facts up to 2026-08-30.
- The old builders learn from the item profile pool (buckets 120-159) and write the cut and the dates into each generated SQL file, so a new cut needs a new file. The pipeline slice reads buckets 0-9 only and cannot rebuild a pool.
- The old tables carried a table expiry of 2027-05-31. The migrated table keeps whatever expiry it has; this folder does not change it.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `brand_entity_id` | syn_brand_entity_1 | syn_brand_entity_2 | syn_brand_entity_3 |
| `category_id` | syn_category_id_1 | syn_category_id_2 | syn_category_id_3 |
| `category_median_price` | 12.48 | 3.97 | 0.0 |
| `catalog_item_id` | SYN-CATA-1 | SYN-CATA-2 | SYN-CATA-3 |
| `pool_median_unit_price` | 12.48 | 3.97 | 0.0 |
| `pool_buyer_window_item_spend_total` | 12.48 | 3.97 | 0.0 |
| `price_tier` | syn_price_tier_1 | syn_price_tier_2 | syn_price_tier_3 |
| `private_label` | true | false | false |
| `subcategory_key` | syn_subcategory__1 | syn_subcategory__2 | syn_subcategory__3 |
| `cut_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |

## Evidence

- TABLES: `f25fdd9c-3b3e-4055-b627-64772fd82835` (dataset metadata query).
- COLUMNS: `b8ce7dd1-4de6-418b-ba8f-eaafc96ba518` (dataset metadata query).
- COLUMN_FIELD_PATHS: `282a95a4-7d4f-4a9c-bbc8-2c763a21b491` (dataset metadata query).
- TABLE_OPTIONS: `851501d4-2bb7-4a37-9b83-bfa45ce54045` (dataset metadata query).
- PARTITIONS: `cf7ff785-fdee-4fba-b2f2-4a8003399f3c` (dataset metadata query).
- VIEWS: `50bc1010-bb2f-4cb5-b58f-12dace6e5651` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
