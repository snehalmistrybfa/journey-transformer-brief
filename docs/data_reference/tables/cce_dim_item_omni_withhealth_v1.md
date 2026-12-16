# wmt-rev-cdi-prod.persona_labeling_campaign.cce_dim_item_omni_withhealth_v1

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2026-12-12 to 2026-12-12, one date only (distinct values of `built_dt`). Gaps: not applicable (one date).
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 12,407,506 rows, 2.3 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2026-12-12 (column `built_dt`) |
| Last date | 2026-12-12 |
| Cadence | one date only (distinct values of `built_dt`) |
| Gaps | not applicable (one date) |
| Size of the date range | 1 distinct dates; about 12,407,500 rows; NULL dates in 0 rows |
| Other date columns | none |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-12-12 |
| Last changed in BigQuery | 2026-12-12 |
| Evidence | aggregate query job dec73e4f-33c7-4cad-8064-668eadbac3cb |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_raw.item_dimension_with_health_v1](item_dimension_with_health_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `src_channel` | STRING | Source channel | not profiled | not profiled | — | nullable, cluster column 1 |
| `src_item_id` | INT64 | Source item id | not profiled | not profiled | — | nullable |
| `catlg_item_id` | INT64 | Catalog item id | not profiled | not profiled | — | nullable, cluster column 2 |
| `mds_fam_id` | INT64 | This identifies the merchandise family associated with the item. | not profiled | not profiled | — | nullable |
| `upc_norm` | STRING | Stores the item's universal product code in normalized form. | not profiled | not profiled | — | nullable |
| `dept_id` | INT64 | Department id | not profiled | not profiled | — | nullable |
| `catg_id` | INT64 | Category id | not profiled | not profiled | — | nullable |
| `subcatg_id` | INT64 | Subcategory id | not profiled | not profiled | — | nullable |
| `fineline_nbr` | INT64 | Fineline number | not profiled | not profiled | — | nullable |
| `hier_source` | STRING | Identifies the source of the item's hierarchy information. | not profiled | not profiled | — | nullable |
| `is_no_brand` | BOOL | Is no brand | not profiled | not profiled | — | nullable |
| `brand_nm_raw` | STRING | Brand name raw | not profiled | not profiled | — | nullable |
| `brand_source` | STRING | Brand source | not profiled | not profiled | — | nullable |
| `brand_parent_nm` | STRING | Brand parent name | not profiled | not profiled | — | nullable |
| `src_brand_id` | INT64 | Source brand id | not profiled | not profiled | — | nullable |
| `brand_clean_key` | STRING | Brand clean key | not profiled | not profiled | — | nullable |
| `brand_canon_id` | INT64 | Identifies the canonical brand assigned to an item. | not profiled | not profiled | — | nullable |
| `brand_canon_nm` | STRING | Names the canonical brand assigned to an item. | not profiled | not profiled | — | nullable |
| `brand_cat_id` | INT64 | Identifies the category associated with a brand. | not profiled | not profiled | — | nullable |
| `line_brand_type` | STRING | Line brand type | not profiled | not profiled | — | nullable |
| `brand_type_filled` | STRING | Brand type filled | not profiled | not profiled | — | nullable |
| `brand_type_source` | STRING | Brand type source | not profiled | not profiled | — | nullable |
| `n_lines` | INT64 | This is the number of product lines on the customer order. | not profiled | not profiled | — | nullable |
| `n_bt_null` | INT64 | Number of source lines for the item that have no brand type. | not profiled | not profiled | — | nullable |
| `bridge_version` | STRING | Bridge version | not profiled | not profiled | — | nullable |
| `built_dt` | DATE | Built date | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `src_channel` | syn_src_channel_1 | syn_src_channel_2 | syn_src_channel_3 |
| `src_item_id` | SYN-SRC-1 | SYN-SRC-2 | SYN-SRC-3 |
| `catlg_item_id` | SYN-CATL-1 | SYN-CATL-2 | SYN-CATL-3 |
| `mds_fam_id` | 1 | 3 | 0 |
| `upc_norm` | syn_upc_norm_1 | syn_upc_norm_2 | syn_upc_norm_3 |
| `dept_id` | 1 | 3 | 0 |
| `catg_id` | 1 | 3 | 0 |
| `subcatg_id` | 1 | 3 | 0 |
| `fineline_nbr` | SYN-FINE-1 | SYN-FINE-2 | SYN-FINE-3 |
| `hier_source` | syn_hier_source_1 | syn_hier_source_2 | syn_hier_source_3 |
| `is_no_brand` | true | false | false |
| `brand_nm_raw` | syn_brand_nm_raw_1 | syn_brand_nm_raw_2 | syn_brand_nm_raw_3 |
| `brand_source` | syn_brand_source_1 | syn_brand_source_2 | syn_brand_source_3 |
| `brand_parent_nm` | syn_brand_parent_1 | syn_brand_parent_2 | syn_brand_parent_3 |
| `src_brand_id` | 1 | 3 | 0 |
| `brand_clean_key` | syn_brand_clean__1 | syn_brand_clean__2 | syn_brand_clean__3 |
| `brand_canon_id` | 1 | 3 | 0 |
| `brand_canon_nm` | syn_brand_canon__1 | syn_brand_canon__2 | syn_brand_canon__3 |
| `brand_cat_id` | 1 | 3 | 0 |
| `line_brand_type` | syn_line_brand_t_1 | syn_line_brand_t_2 | syn_line_brand_t_3 |
| `brand_type_filled` | syn_brand_type_f_1 | syn_brand_type_f_2 | syn_brand_type_f_3 |
| `brand_type_source` | syn_brand_type_s_1 | syn_brand_type_s_2 | syn_brand_type_s_3 |
| `n_lines` | 1 | 3 | 0 |
| `n_bt_null` | 1 | 3 | 0 |
| `bridge_version` | syn_bridge_versi_1 | syn_bridge_versi_2 | syn_bridge_versi_3 |
| `built_dt` | 2026-12-12 | 2026-12-12 | 2026-12-12 |

## Evidence

- TABLES: `773b42e7-d16d-4516-8f60-ab1ab2ac089d` (dataset metadata query).
- COLUMNS: `6803b089-5f44-4930-9fc0-9d16f6553e18` (dataset metadata query).
- COLUMN_FIELD_PATHS: `5c8cb28c-f1fd-4a5f-a393-5cb5db1cf073` (dataset metadata query).
- TABLE_OPTIONS: `2ead557b-3918-4f32-8cf4-59276b76599e` (dataset metadata query).
- PARTITIONS: `1fbce3ed-5d49-49c9-be88-5331e9283eb5` (dataset metadata query).
- VIEWS: `73ef7705-e502-461b-858d-0e2dd8c2d81a` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
