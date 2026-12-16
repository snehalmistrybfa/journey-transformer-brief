# wmt-rev-cdi-prod.campaign_features_level_1.category_hierarchy_v2

- **Logical names:** `category_hierarchy@2`, `features.level_1.category_hierarchy@2`
- **Layer/status:** features.level_1 / slice_versioned; BigQuery: **Not listed in current metadata**.
- **What a row means:** The canonical merchandise tree, made from the sources: one row for each node of super department > department > category > subcategory > fineline, plus brand-by-category nodes under their category and one row for items with no hierarchy.
- **Declared grain:** node_id. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2026-12-03 to 2026-12-03, planned window in spec.yaml; not built in BigQuery. Gaps: unknown (not built).
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** not in BigQuery yet (checked in `__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, 2026-12-16).
- **Spec:** `tables/features/level_1/category_hierarchy_v2/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2026-12-03 (column `none`) |
| Last date | 2026-12-03 |
| Cadence | planned window in spec.yaml; not built in BigQuery |
| Gaps | unknown (not built) |
| Size of the date range | none |
| Other date columns | none |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | not in BigQuery yet |
| Last changed in BigQuery | not in BigQuery yet |
| Evidence | spec.yaml window |

## Lineage

- Spec input `legacy.cce_l1_item_hier_v0`. Lookback 0 days; known_from not set.
- Spec input `raw.item_dimension_round2_copy@1`. Lookback 0 days; known_from not set.
- Upstream: [wmt-rev-cdi-prod.campaign_raw.item_dimension_round2_copy_v1](item_dimension_round2_copy_v1.md).
- Upstream: [wmt-rev-cdi-prod.persona_labeling_scratch.cce_l1_item_hier_v0](cce_l1_item_hier_v0.md).

## Columns

Schema source: columns of the migrated copy `campaign_features_level_1.category_hierarchy_v1` in BigQuery (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410); this version is not in BigQuery yet. Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `taxonomy_version` | STRING | Taxonomy version | not profiled | not profiled | — | nullable |
| `hierarchy_level` | STRING | Identifies the level of the hierarchy assigned to the campaign or category node. | not profiled | not profiled | — | nullable |
| `node_id` | STRING | Node id | not profiled | not profiled | — | nullable |
| `node_name` | STRING | Node name | not profiled | not profiled | — | nullable |
| `parent_node_id` | STRING | Parent node id | not profiled | not profiled | — | nullable |
| `item_count` | INT64 | This is the number of items associated with the hierarchy entry. | not profiled | not profiled | — | nullable |
| `source_id_count` | INT64 | This is the count of source identifiers contributing to the canonical hierarchy record. | not profiled | not profiled | — | nullable |
| `is_health` | BOOL | Is health | not profiled | not profiled | — | nullable |
| `is_prescription_related` | BOOL | Whether the hierarchy node is related to prescription products. | not profiled | not profiled | — | nullable |
| `canonical_brand_id` | STRING | Identifies the canonical brand assigned to an item. | not profiled | not profiled | — | nullable |
| `is_walmart_brand` | BOOL | Is walmart brand | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false): test builds only (`--test --inputs migrated`) until a review settles the known issues. It replaces version 1, which read the old canonical id map table `cce_hier_canon_idmap_v1` (7c move M8).
- Made from the sources: the canonical id map is made inside this build by the same steps as `category_id_map@1` (the SQL block is kept word for word the same; `test_build.py` checks it). Version 1 read the old id map table instead. The old helper `helpers/camp_hier_map` (b1, b2) is retired (rule R0).
- The id map steps settle ties the old query left open (`category_id_map` known issues): a super department name with equal counts, and the parent of a category or subcategory seen under several parents. Where the old table went the other way, a node can differ. Test build hb1 (2026-12-14) against the migrated table `category_hierarchy_v1`: 1,232,852 rows on both sides, every row the same (`parity/comparisons/hb1/`).
- The grain `node_id` is not guaranteed unique: a category that sits under two departments gets one row for each (the old query joined every parent). The old table has the same repeats; they are not removed here (on today's sources neither table has one: 0 repeated keys in hb1). For that reason the unique-grain check is not used.
- Where the old query used `ANY_VALUE` (the brand-by-category name, parent, department and brand id) this build takes the largest value. The two agree unless one node has two different values.
- The bridge is the lasting copy `item_dimension_round2_copy` of the scratch table the old query read.
- Withheld
- The flags are NULL for a fineline or brand node whose bridge rows have no department (the old query had the same behaviour).
- The item hierarchy table is a frozen scratch table (on the frozen legacy list) with no folder and no known date. Its own builder read purchase lines of buckets up to 99; it is history (rule R0) and is not rebuilt.
- Build once (full_window_only): the key has no date.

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
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
