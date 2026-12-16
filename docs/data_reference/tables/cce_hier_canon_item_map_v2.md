# wmt-rev-cdi-prod.persona_labeling_campaign.cce_hier_canon_item_map_v2

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** no date column to no date column, static table, written once (see Created date). Gaps: not applicable.
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 14,626,250 rows, 1.4 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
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
| Created in BigQuery | 2026-12-12 |
| Last changed in BigQuery | 2026-12-12 |
| Evidence | table metadata |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_features_level_1.item_category_map_v2](item_category_map_v2.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `src_channel` | STRING | Source channel | not profiled | not profiled | — | nullable |
| `src_item_id` | INT64 | Source item id | not profiled | not profiled | — | nullable |
| `catlg_item_id` | INT64 | Catalog item id | not profiled | not profiled | — | nullable |
| `canon_node_id` | STRING | This identifies the canonical hierarchy node associated with the item or mapped node. | not profiled | not profiled | — | nullable |
| `canon_level` | STRING | This indicates the item's level in the canonical hierarchy. | not profiled | not profiled | — | nullable |
| `canon_subcatg_id` | STRING | This identifies the canonical subcategory assigned to the item. | not profiled | not profiled | — | nullable |
| `canon_catg_id` | STRING | This identifies the canonical category assigned to the item. | not profiled | not profiled | — | nullable |
| `canon_dept_id` | STRING | This identifies the canonical department assigned to the item. | not profiled | not profiled | — | nullable |
| `canon_super_dept_id` | STRING | This identifies the canonical super-department assigned to the item. | not profiled | not profiled | — | nullable |
| `is_health` | BOOL | Is health | not profiled | not profiled | — | nullable |
| `taxonomy_version` | STRING | Taxonomy version | not profiled | not profiled | — | nullable |
| `bridge_version` | STRING | Bridge version | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `src_channel` | syn_src_channel_1 | syn_src_channel_2 | syn_src_channel_3 |
| `src_item_id` | SYN-SRC-1 | SYN-SRC-2 | SYN-SRC-3 |
| `catlg_item_id` | SYN-CATL-1 | SYN-CATL-2 | SYN-CATL-3 |
| `canon_node_id` | syn_canon_node_i_1 | syn_canon_node_i_2 | syn_canon_node_i_3 |
| `canon_level` | syn_canon_level_1 | syn_canon_level_2 | syn_canon_level_3 |
| `canon_subcatg_id` | syn_canon_subcat_1 | syn_canon_subcat_2 | syn_canon_subcat_3 |
| `canon_catg_id` | syn_canon_catg_i_1 | syn_canon_catg_i_2 | syn_canon_catg_i_3 |
| `canon_dept_id` | syn_canon_dept_i_1 | syn_canon_dept_i_2 | syn_canon_dept_i_3 |
| `canon_super_dept_id` | syn_canon_super__1 | syn_canon_super__2 | syn_canon_super__3 |
| `is_health` | true | false | false |
| `taxonomy_version` | syn_taxonomy_ver_1 | syn_taxonomy_ver_2 | syn_taxonomy_ver_3 |
| `bridge_version` | syn_bridge_versi_1 | syn_bridge_versi_2 | syn_bridge_versi_3 |

## Evidence

- TABLES: `773b42e7-d16d-4516-8f60-ab1ab2ac089d` (dataset metadata query).
- COLUMNS: `6803b089-5f44-4930-9fc0-9d16f6553e18` (dataset metadata query).
- COLUMN_FIELD_PATHS: `5c8cb28c-f1fd-4a5f-a393-5cb5db1cf073` (dataset metadata query).
- TABLE_OPTIONS: `2ead557b-3918-4f32-8cf4-59276b76599e` (dataset metadata query).
- PARTITIONS: `1fbce3ed-5d49-49c9-be88-5331e9283eb5` (dataset metadata query).
- VIEWS: `73ef7705-e502-461b-858d-0e2dd8c2d81a` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
