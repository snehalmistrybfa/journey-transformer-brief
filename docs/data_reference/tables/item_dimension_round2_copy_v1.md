# wmt-rev-cdi-prod.campaign_raw.item_dimension_round2_copy_v1

- **Logical names:** `item_dimension_round2_copy@1`, `raw.item_dimension_round2_copy@1`
- **Layer/status:** raw / migrated_copy_only; BigQuery: **CLONE**.
- **What a row means:** Lasting copy of the scratch item bridge `cce_dim_item_omni_v1r2`: one row per item key (a store family id or an online catalog id) with its UPC, department, category, brand and brand type.
- **Declared grain:** source_channel, source_item_id. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2026-12-12 to 2026-12-12, one date only (distinct values of `built_date`). Gaps: not applicable (one date).
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 12,116,937 rows, 2.2 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/item_dimension_round2_copy/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2026-12-12 (column `built_date`) |
| Last date | 2026-12-12 |
| Cadence | one date only (distinct values of `built_date`) |
| Gaps | not applicable (one date) |
| Size of the date range | 1 distinct dates; about 12,116,900 rows; NULL dates in 0 rows |
| Other date columns | none |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | aggregate query job a3f32ceb-1236-4044-9d40-753a98135ce9 |

## Lineage

BigQuery description: "Round-2 copy of the item dimension (name had 'v1r2')."

- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.cce_dim_item_omni_v1r2_copy](cce_dim_item_omni_v1r2_copy.md).
- Downstream: [wmt-rev-cdi-prod.campaign_features_level_1.category_hierarchy_v1](category_hierarchy_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_features_level_1.category_hierarchy_v2](category_hierarchy_v2.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `source_channel` | STRING | Source channel | not profiled | not profiled | — | nullable |
| `source_item_id` | INT64 | Source item id | not profiled | not profiled | — | nullable |
| `catalog_item_id` | INT64 | Catalog item id | not profiled | not profiled | — | nullable |
| `merchandise_family_id` | INT64 | This identifies the merchandise family associated with the item. | not profiled | not profiled | — | nullable |
| `normalized_universal_product_code` | STRING | Stores the item's universal product code in normalized form. | not profiled | not profiled | — | nullable |
| `department_id` | INT64 | Department id | not profiled | not profiled | — | nullable |
| `category_id` | INT64 | Category id | not profiled | not profiled | — | nullable |
| `subcategory_id` | INT64 | Subcategory id | not profiled | not profiled | — | nullable |
| `fineline_number` | INT64 | Fineline number | not profiled | not profiled | — | nullable |
| `hierarchy_source` | STRING | Identifies the source of the item's hierarchy information. | not profiled | not profiled | — | nullable |
| `is_no_brand` | BOOL | Is no brand | not profiled | not profiled | — | nullable |
| `brand_name_raw` | STRING | Brand name raw | not profiled | not profiled | — | nullable |
| `brand_source` | STRING | Brand source | not profiled | not profiled | — | nullable |
| `brand_parent_name` | STRING | Brand parent name | not profiled | not profiled | — | nullable |
| `source_brand_id` | INT64 | Source brand id | not profiled | not profiled | — | nullable |
| `brand_clean_key` | STRING | Brand clean key | not profiled | not profiled | — | nullable |
| `canonical_brand_id` | INT64 | Identifies the canonical brand assigned to an item. | not profiled | not profiled | — | nullable |
| `canonical_brand_name` | STRING | Names the canonical brand assigned to an item. | not profiled | not profiled | — | nullable |
| `brand_category_id` | INT64 | Identifies the category associated with a brand. | not profiled | not profiled | — | nullable |
| `line_brand_type` | STRING | Line brand type | not profiled | not profiled | — | nullable |
| `brand_type_filled` | STRING | Brand type filled | not profiled | not profiled | — | nullable |
| `brand_type_source` | STRING | Brand type source | not profiled | not profiled | — | nullable |
| `line_count` | INT64 | This is the number of product lines on the customer order. | not profiled | not profiled | — | nullable |
| `missing_brand_type_line_count` | INT64 | Number of source lines for the item that have no brand type. | not profiled | not profiled | — | nullable |
| `bridge_version` | STRING | Bridge version | not profiled | not profiled | — | nullable |
| `built_date` | DATE | Built date | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated table is not replaced.
- The old copy exists because the scratch source expires about 2027-01-11.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `source_channel` | syn_source_chann_1 | syn_source_chann_2 | syn_source_chann_3 |
| `source_item_id` | SYN-SOUR-1 | SYN-SOUR-2 | SYN-SOUR-3 |
| `catalog_item_id` | SYN-CATA-1 | SYN-CATA-2 | SYN-CATA-3 |
| `merchandise_family_id` | 1 | 3 | 0 |
| `normalized_universal_product_code` | syn_normalized_u_1 | syn_normalized_u_2 | syn_normalized_u_3 |
| `department_id` | 1 | 3 | 0 |
| `category_id` | 1 | 3 | 0 |
| `subcategory_id` | 1 | 3 | 0 |
| `fineline_number` | SYN-FINE-1 | SYN-FINE-2 | SYN-FINE-3 |
| `hierarchy_source` | syn_hierarchy_so_1 | syn_hierarchy_so_2 | syn_hierarchy_so_3 |
| `is_no_brand` | true | false | false |
| `brand_name_raw` | syn_brand_name_r_1 | syn_brand_name_r_2 | syn_brand_name_r_3 |
| `brand_source` | syn_brand_source_1 | syn_brand_source_2 | syn_brand_source_3 |
| `brand_parent_name` | syn_brand_parent_1 | syn_brand_parent_2 | syn_brand_parent_3 |
| `source_brand_id` | 1 | 3 | 0 |
| `brand_clean_key` | syn_brand_clean__1 | syn_brand_clean__2 | syn_brand_clean__3 |
| `canonical_brand_id` | 1 | 3 | 0 |
| `canonical_brand_name` | syn_canonical_br_1 | syn_canonical_br_2 | syn_canonical_br_3 |
| `brand_category_id` | 1 | 3 | 0 |
| `line_brand_type` | syn_line_brand_t_1 | syn_line_brand_t_2 | syn_line_brand_t_3 |
| `brand_type_filled` | syn_brand_type_f_1 | syn_brand_type_f_2 | syn_brand_type_f_3 |
| `brand_type_source` | syn_brand_type_s_1 | syn_brand_type_s_2 | syn_brand_type_s_3 |
| `line_count` | 1 | 3 | 0 |
| `missing_brand_type_line_count` | 1 | 3 | 0 |
| `bridge_version` | syn_bridge_versi_1 | syn_bridge_versi_2 | syn_bridge_versi_3 |
| `built_date` | 2026-12-12 | 2026-12-12 | 2026-12-12 |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
