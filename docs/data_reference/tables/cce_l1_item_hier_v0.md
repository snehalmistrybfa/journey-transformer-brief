# wmt-rev-cdi-prod.persona_labeling_scratch.cce_l1_item_hier_v0

- **Logical names:** `legacy.cce_l1_item_hier_v0`
- **Layer/status:** — / —; BigQuery: **BASE TABLE**.
- **What a row means:** "cce_l1_item_map, cce_l2_lines (R: ofh mode, line counts), GENAI_TSM_DISTILLED, cce_l1_pdim_items, cce_l1_item_static, cce_l1_brand; sql=l1_item_hier.sql; as_of=2026-08-31; slice_max_bucket=99; built=2026-12-03T06:27Z"
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / catlg_item_id.
- **Coverage:** no date column to no date column, static table, written once (see Created date). Gaps: not applicable.
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 10,731,522 rows, 2.8 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | no date column (column `none`) |
| Last date | no date column |
| Cadence | static table, written once (see Created date) |
| Gaps | not applicable |
| Size of the date range | none |
| Other date columns | none |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-12-03 |
| Last changed in BigQuery | 2026-12-12 |
| Evidence | table metadata |

## Lineage

BigQuery description: "cce_l1_item_map, cce_l2_lines (R: ofh mode, line counts), GENAI_TSM_DISTILLED, cce_l1_pdim_items, cce_l1_item_static, cce_l1_brand; sql=l1_item_hier.sql; as_of=2026-08-31; slice_max_bucket=99; built=2026-12-03T06:27Z"

- Downstream: [wmt-rev-cdi-prod.campaign_features_level_1.campaign_category_map_v2](campaign_category_map_v2.md).
- Downstream: [wmt-rev-cdi-prod.campaign_features_level_1.category_hierarchy_v1](category_hierarchy_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_features_level_1.category_hierarchy_v2](category_hierarchy_v2.md).
- Downstream: [wmt-rev-cdi-prod.campaign_features_level_1.item_category_map_v3](item_category_map_v3.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `catlg_item_id` | INT64 | Catalog item id | not profiled | not profiled | — | nullable, cluster column 1 |
| `ofh_seg_id` | INT64 | Segment identifier assigned to the item in the source merchandise hierarchy. | not profiled | not profiled | — | nullable |
| `ofh_subgroup_id` | INT64 | Subgroup identifier assigned to the item in the source merchandise hierarchy. | not profiled | not profiled | — | nullable |
| `ofh_dept_id` | INT64 | Department identifier assigned to the item in the source merchandise hierarchy. | not profiled | not profiled | — | nullable |
| `ofh_catg_grp_id` | INT64 | Category group identifier assigned to the item in the source merchandise hierarchy. | not profiled | not profiled | — | nullable |
| `ofh_catg_id` | INT64 | Category identifier assigned to the item in the source merchandise hierarchy. | not profiled | not profiled | — | nullable |
| `ofh_subcatg_id` | INT64 | Subcategory identifier assigned to the item in the source merchandise hierarchy. | not profiled | not profiled | — | nullable |
| `ofh_fineline_nbr` | INT64 | Fine line number assigned to the item in the source merchandise hierarchy. | not profiled | not profiled | — | nullable |
| `hier_source` | STRING | Identifies the source of the item's hierarchy information. | not profiled | not profiled | — | nullable |
| `seg_desc` | STRING | From the name: seg desc. | not profiled | not profiled | — | nullable |
| `dept_desc` | STRING | From the name: dept desc. | not profiled | not profiled | — | nullable |
| `catg_desc` | STRING | From the name: catg desc. | not profiled | not profiled | — | nullable |
| `subcatg_desc` | STRING | From the name: subcatg desc. | not profiled | not profiled | — | nullable |
| `prod_type_nm` | STRING | From the name: prod type nm. | not profiled | not profiled | — | nullable |
| `prod_type_fam_nm` | STRING | From the name: prod type fam nm. | not profiled | not profiled | — | nullable |
| `prod_class_type_nm` | STRING | From the name: prod class type nm. | not profiled | not profiled | — | nullable |
| `cnsmbl_type_nm` | STRING | From the name: cnsmbl type nm. | not profiled | not profiled | — | nullable |
| `is_food` | BOOL | From the name: is food. | not profiled | not profiled | — | nullable |
| `is_consumable` | BOOL | This indicates whether the item is classified as a consumable. | not profiled | not profiled | — | nullable |
| `unit_uom` | STRING | From the name: unit uom. | not profiled | not profiled | — | nullable |
| `cond` | STRING | From the name: cond. | not profiled | not profiled | — | nullable |
| `peer_pt` | STRING | From the name: peer pt. | not profiled | not profiled | — | nullable |
| `peer_sub` | STRING | From the name: peer sub. | not profiled | not profiled | — | nullable |
| `peer_cat` | STRING | From the name: peer cat. | not profiled | not profiled | — | nullable |
| `peer_id` | STRING | From the name: peer id. | not profiled | not profiled | — | nullable |
| `peer_level` | STRING | From the name: peer level. | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `catlg_item_id` | SYN-CATL-1 | SYN-CATL-2 | SYN-CATL-3 |
| `ofh_seg_id` | 1 | 3 | 0 |
| `ofh_subgroup_id` | 1 | 3 | 0 |
| `ofh_dept_id` | 1 | 3 | 0 |
| `ofh_catg_grp_id` | 1 | 3 | 0 |
| `ofh_catg_id` | 1 | 3 | 0 |
| `ofh_subcatg_id` | 1 | 3 | 0 |
| `ofh_fineline_nbr` | SYN-OFH-1 | SYN-OFH-2 | SYN-OFH-3 |
| `hier_source` | syn_hier_source_1 | syn_hier_source_2 | syn_hier_source_3 |
| `seg_desc` | syn_seg_desc_1 | syn_seg_desc_2 | syn_seg_desc_3 |
| `dept_desc` | syn_dept_desc_1 | syn_dept_desc_2 | syn_dept_desc_3 |
| `catg_desc` | syn_catg_desc_1 | syn_catg_desc_2 | syn_catg_desc_3 |
| `subcatg_desc` | syn_subcatg_desc_1 | syn_subcatg_desc_2 | syn_subcatg_desc_3 |
| `prod_type_nm` | syn_prod_type_nm_1 | syn_prod_type_nm_2 | syn_prod_type_nm_3 |
| `prod_type_fam_nm` | syn_prod_type_fa_1 | syn_prod_type_fa_2 | syn_prod_type_fa_3 |
| `prod_class_type_nm` | syn_prod_class_t_1 | syn_prod_class_t_2 | syn_prod_class_t_3 |
| `cnsmbl_type_nm` | syn_cnsmbl_type__1 | syn_cnsmbl_type__2 | syn_cnsmbl_type__3 |
| `is_food` | true | false | false |
| `is_consumable` | true | false | false |
| `unit_uom` | syn_unit_uom_1 | syn_unit_uom_2 | syn_unit_uom_3 |
| `cond` | syn_cond_1 | syn_cond_2 | syn_cond_3 |
| `peer_pt` | syn_peer_pt_1 | syn_peer_pt_2 | syn_peer_pt_3 |
| `peer_sub` | syn_peer_sub_1 | syn_peer_sub_2 | syn_peer_sub_3 |
| `peer_cat` | syn_peer_cat_1 | syn_peer_cat_2 | syn_peer_cat_3 |
| `peer_id` | syn_peer_id_1 | syn_peer_id_2 | syn_peer_id_3 |
| `peer_level` | syn_peer_level_1 | syn_peer_level_2 | syn_peer_level_3 |

## Evidence

- TABLES: `53c20673-5f52-4102-be31-dfa9978fb3ab` (dataset metadata query).
- COLUMNS: `ab39b48f-ec9b-4ddc-934e-d32be7f163fc` (dataset metadata query).
- COLUMN_FIELD_PATHS: `b0f5b017-5b37-4dab-9cf8-35f60c13d479` (dataset metadata query).
- TABLE_OPTIONS: `ea3f37c6-3f9a-4ab3-92a5-3684662d06ce` (dataset metadata query).
- PARTITIONS: `2fcf07ef-538b-48b8-80e6-dd1c1485e50c` (dataset metadata query).
- VIEWS: `58bea679-7087-4bf1-97bb-b2b8f777ed73` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
