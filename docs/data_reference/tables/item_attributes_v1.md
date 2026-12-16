# wmt-rev-cdi-prod.campaign_features_level_1.item_attributes_v1

- **Logical names:** `features.level_1.item_attributes@1`, `item_attributes@1`
- **Layer/status:** features.level_1 / slice_versioned; BigQuery: **Not listed in current metadata**.
- **What a row means:** Record each item’s brand, brand type and place in the product hierarchy, with the dates those values were valid.
- **Declared grain:** channel, item_id, valid_from. This is not a uniqueness test.
- **Partition / cluster:** — / channel, item_id (spec).
- **Coverage:** not built in BigQuery yet to not built in BigQuery yet, not built. Gaps: not applicable.
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** not in BigQuery yet (checked in `__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, 2026-12-16).
- **Spec:** `tables/features/level_1/item_attributes/spec.yaml` (see sibling README and SQL)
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

- Spec input `raw.item_dimension@1`. Lookback 0 days; known_from not set.
- Upstream: [wmt-rev-cdi-prod.campaign_raw.item_dimension_v1](item_dimension_v1.md).

## Columns

Schema source: final SELECT of `tables/features/level_1/item_attributes/build.sql` (table not in BigQuery yet; types guessed from the same column name elsewhere, else from the name). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `channel` | STRING | vehicle: eml or push | not profiled | not profiled | — | nullable |
| `item_id` | STRING | From the name: item id. | not profiled | not profiled | — | nullable |
| `catalog_item_id` | INT64 | Catalog item id | not profiled | not profiled | — | nullable |
| `brand_id` | INT64 | Brand id | not profiled | not profiled | — | nullable |
| `brand_name` | STRING | Brand name | not profiled | not profiled | — | nullable |
| `brand_type` | STRING | Brand type | not profiled | not profiled | — | nullable |
| `department_id` | INT64 | Department id | not profiled | not profiled | — | nullable |
| `category_id` | INT64 | Category id | not profiled | not profiled | — | nullable |
| `subcategory_id` | INT64 | Subcategory id | not profiled | not profiled | — | nullable |
| `valid_from` | STRING | From the name: valid from. | not profiled | not profiled | — | nullable |
| `valid_to` | STRING | From the name: valid to. | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false): its only input, the item dimension copy, is copy-only and has no partition, and the owner has not settled how item keys match the purchase lines (see known issues).
- NEW TABLE (ruling 43): no old table to compare with, so no parity record is possible.
- Only one dated state exists: `valid_from` is the `built_date` of the dimension copy for every item. Readers join as of the day before D (`valid_from < D AND (valid_to IS NULL OR valid_to >= D)`), so dates on or before that copy get no attributes and the item and brand price tables have no rows for them. Earlier days need an older copy (a new version of this table).
- The private-label key table named in the architecture map (`cce_ip_itemkeys`, a scratch table) has no folder; `brand_type` keeps the dimension's own brand type (`brand_type_filled`). Which value means private label is not checked.
- The hierarchy is the dimension's own department, category and subcategory ids, not the canonical ids of `features.level_1.item_category_map@2`: reading that table here would break the layer rule (level 1 reading level 1).
- Item key match not checked: the dimension's `source_item_id` is a store family id or an online catalog id, while the purchase lines carry `item_number`. The price tables join `item_id = CAST(item_number AS STRING)` on the same channel; for store lines this may miss items. Check the match rate before any real use.
- The channel values of the dimension (`source_channel`) and of the lines (`line_source`: store, online) must be the same words; not checked.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `channel` | OG | DOTCOM | STORE |
| `item_id` | SYN-ITEM-1 | SYN-ITEM-2 | SYN-ITEM-3 |
| `catalog_item_id` | SYN-CATA-1 | SYN-CATA-2 | SYN-CATA-3 |
| `brand_id` | 1 | 3 | 0 |
| `brand_name` | syn_brand_name_1 | syn_brand_name_2 | syn_brand_name_3 |
| `brand_type` | syn_brand_type_1 | syn_brand_type_2 | syn_brand_type_3 |
| `department_id` | 1 | 3 | 0 |
| `category_id` | 1 | 3 | 0 |
| `subcategory_id` | 1 | 3 | 0 |
| `valid_from` | syn_valid_from_1 | syn_valid_from_2 | syn_valid_from_3 |
| `valid_to` | syn_valid_to_1 | syn_valid_to_2 | syn_valid_to_3 |

## Evidence

- TABLES: `4c9d50ad-e164-4cfb-842f-e001439ffab7` (dataset metadata query).
- COLUMNS: `3b09b2ef-a05f-43d7-ab5d-121ad657bf6f` (dataset metadata query).
- COLUMN_FIELD_PATHS: `7f93efb6-97db-4c65-9cad-bdc3ed80ee36` (dataset metadata query).
- TABLE_OPTIONS: `776804fe-79ec-42c8-95a4-8ac5c3a0f002` (dataset metadata query).
- PARTITIONS: `d9656a29-137a-4f55-a6ee-d3a45d05e13c` (dataset metadata query).
- VIEWS: `cb209182-63b2-4c23-bae2-b76d783fca57` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
