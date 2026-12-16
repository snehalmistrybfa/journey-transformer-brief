# wmt-rev-cdi-prod.persona_labeling_campaign.cce_hier_canon_idmap_v1

- **Logical names:** `legacy.cce_hier_canon_idmap_v1`
- **Layer/status:** — / —; BigQuery: **BASE TABLE**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** no date column to no date column, static table, written once (see Created date). Gaps: not applicable.
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 8,613 rows, 531.1 KB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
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

- Downstream: [wmt-rev-cdi-prod.campaign_features_level_1.category_hierarchy_v1](category_hierarchy_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_features_level_1.category_id_map_v1](category_id_map_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `hier_level` | STRING | Identifies the level of the hierarchy assigned to the campaign or category node. | not profiled | not profiled | — | nullable |
| `old_id` | INT64 | Old id | not profiled | not profiled | — | nullable |
| `old_name` | STRING | Old name | not profiled | not profiled | — | nullable |
| `canon_node_id` | STRING | This identifies the canonical hierarchy node associated with the item or mapped node. | not profiled | not profiled | — | nullable |
| `merge_reason` | STRING | Merge reason | not profiled | not profiled | — | nullable |
| `n_items` | INT64 | This is the number of items associated with the hierarchy entry. | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `hier_level` | syn_hier_level_1 | syn_hier_level_2 | syn_hier_level_3 |
| `old_id` | 1 | 3 | 0 |
| `old_name` | syn_old_name_1 | syn_old_name_2 | syn_old_name_3 |
| `canon_node_id` | syn_canon_node_i_1 | syn_canon_node_i_2 | syn_canon_node_i_3 |
| `merge_reason` | syn_merge_reason_1 | syn_merge_reason_2 | syn_merge_reason_3 |
| `n_items` | 1 | 3 | 0 |

## Evidence

- TABLES: `773b42e7-d16d-4516-8f60-ab1ab2ac089d` (dataset metadata query).
- COLUMNS: `6803b089-5f44-4930-9fc0-9d16f6553e18` (dataset metadata query).
- COLUMN_FIELD_PATHS: `5c8cb28c-f1fd-4a5f-a393-5cb5db1cf073` (dataset metadata query).
- TABLE_OPTIONS: `2ead557b-3918-4f32-8cf4-59276b76599e` (dataset metadata query).
- PARTITIONS: `1fbce3ed-5d49-49c9-be88-5331e9283eb5` (dataset metadata query).
- VIEWS: `73ef7705-e502-461b-858d-0e2dd8c2d81a` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
