# wmt-rev-cdi-prod.campaign_features_level_1.category_hierarchy_v1

- **Logical names:** `category_hierarchy@1`, `features.level_1.category_hierarchy@1`
- **Layer/status:** features.level_1 / slice_versioned; BigQuery: **CLONE**.
- **What a row means:** The canonical merchandise tree: one row for each node of super department > department > category > subcategory > fineline, plus brand-by-category nodes under their category and one row for items with no hierarchy.
- **Declared grain:** node_id. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2026-12-12 to 2026-12-12, planned window in spec.yaml; not built in BigQuery. Gaps: unknown (not built).
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 1,232,852 rows, 141.1 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/features/level_1/category_hierarchy/spec.yaml` (see sibling README and SQL)
- **Profile:** ed81c37a-d616-4d4e-badd-9930bc809e4b.

## Dates

| Item | Value |
| --- | --- |
| First date | 2026-12-12 (column `none`) |
| Last date | 2026-12-12 |
| Cadence | planned window in spec.yaml; not built in BigQuery |
| Gaps | unknown (not built) |
| Size of the date range | none |
| Other date columns | none |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | spec.yaml window |

## Lineage

BigQuery description: "Canonical hierarchy nodes."

- Spec input `legacy.cce_hier_canon_idmap_v1`. Lookback 0 days; known_from not set.
- Spec input `legacy.cce_l1_item_hier_v0`. Lookback 0 days; known_from not set.
- Spec input `raw.item_dimension_round2_copy@1`. Lookback 0 days; known_from not set.
- Upstream: [wmt-rev-cdi-prod.campaign_raw.item_dimension_round2_copy_v1](item_dimension_round2_copy_v1.md).
- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.cce_hier_canon_idmap_v1](cce_hier_canon_idmap_v1.md).
- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.cce_hier_canon_v1](cce_hier_canon_v1.md).
- Upstream: [wmt-rev-cdi-prod.persona_labeling_scratch.cce_l1_item_hier_v0](cce_l1_item_hier_v0.md).
- Downstream: [wmt-rev-cdi-prod.campaign_features_level_2.campaign_labels_v2](campaign_labels_v2.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `taxonomy_version` | STRING | Taxonomy version | 0.000 | 1 | — | nullable |
| `hierarchy_level` | STRING | Identifies the level of the hierarchy assigned to the campaign or category node. | 0.000 | 7 | enum_fineline 38100 | nullable |
| `node_id` | STRING | Node id | 0.000 | 1237956 | — | nullable |
| `node_name` | STRING | Node name | not profiled | not profiled | — | nullable |
| `parent_node_id` | STRING | Parent node id | not profiled | 7906 | — | nullable |
| `item_count` | INT64 | This is the number of items associated with the hierarchy entry. | 0.000 | 3864 | min_value 0, max_value 9269248, mean 45.141, p50 1, p95 33 | nullable |
| `source_id_count` | INT64 | This is the count of source identifiers contributing to the canonical hierarchy record. | 0.000 | 4 | — | nullable |
| `is_health` | BOOL | Is health | 0.000 | 2 | — | nullable |
| `is_prescription_related` | BOOL | Whether the hierarchy node is related to prescription products. | 0.000 | 2 | — | nullable |
| `canonical_brand_id` | STRING | Identifies the canonical brand assigned to an item. | 0.038 | 305456 | — | nullable |
| `is_walmart_brand` | BOOL | Is walmart brand | 0.000 | 2 | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated table is not replaced.
- NOT checked against the migrated table: no comparison has been run (that needs snapshots of the inputs and real writes, which this step does not do). The SQL is the old query rewritten (window functions instead of `ARRAY_AGG ... LIMIT 1`, `MAX` instead of `ANY_VALUE`); the same rows are expected on the same inputs.
- The grain `node_id` is not unique: a category that sits under two departments gets one row for each (the old query joined every parent). The old table has the same repeats; they are not removed here. For that reason the unique-grain check is not used.
- Where the old query used `ANY_VALUE` (the brand-by-category name, parent, department and brand id, and the name and id of a canonical node) this build takes the largest value. The two agree unless one node has two different values: for example one brand-by-category id seen with two category names.
- The input bridge is the lasting copy `item_dimension_round2_copy` of the scratch table the old query read. If the scratch table changed after the copy was made, the brand and fineline nodes can differ from the migrated table.
- Withheld
- The flags are NULL for a fineline or brand node whose bridge rows have no department (the old query had the same behaviour).
- The input hierarchy table is a scratch table with no new name and no known date.
- Build once (full_window_only): the key has no date.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `taxonomy_version` | syn_taxonomy_ver_1 | syn_taxonomy_ver_2 | syn_taxonomy_ver_3 |
| `hierarchy_level` | site | site | site |
| `node_id` | syn_node_id_1 | syn_node_id_2 | syn_node_id_3 |
| `node_name` | syn_node_name_1 | syn_node_name_2 | syn_node_name_3 |
| `parent_node_id` | syn_parent_node__1 | syn_parent_node__2 | syn_parent_node__3 |
| `item_count` | 1 | 3 | 0 |
| `source_id_count` | 1 | 3 | 0 |
| `is_health` | true | false | false |
| `is_prescription_related` | true | false | false |
| `canonical_brand_id` | syn_canonical_br_1 | syn_canonical_br_2 | syn_canonical_br_3 |
| `is_walmart_brand` | true | false | false |

## Evidence

- TABLES: `4c9d50ad-e164-4cfb-842f-e001439ffab7` (dataset metadata query).
- COLUMNS: `3b09b2ef-a05f-43d7-ab5d-121ad657bf6f` (dataset metadata query).
- COLUMN_FIELD_PATHS: `7f93efb6-97db-4c65-9cad-bdc3ed80ee36` (dataset metadata query).
- TABLE_OPTIONS: `776804fe-79ec-42c8-95a4-8ac5c3a0f002` (dataset metadata query).
- PARTITIONS: `d9656a29-137a-4f55-a6ee-d3a45d05e13c` (dataset metadata query).
- VIEWS: `cb209182-63b2-4c23-bae2-b76d783fca57` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
