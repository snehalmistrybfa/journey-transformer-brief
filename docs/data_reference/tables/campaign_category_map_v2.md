# wmt-rev-cdi-prod.campaign_features_level_1.campaign_category_map_v2

- **Logical names:** `campaign_category_map@2`, `features.level_1.campaign_category_map@2`
- **Layer/status:** features.level_1 / slice_versioned; BigQuery: **Not listed in current metadata**.
- **What a row means:** For each campaign category, hierarchy level and node: the average weight that the campaigns of that category give the node, scaled so the weights of one category and level add up to 1. Node names come from the canonical merchandise hierarchy.
- **Declared grain:** map_version, campaign_category_id, hierarchy_level, hierarchy_node_id. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2026-12-03 to 2026-12-03, planned window in spec.yaml; not built in BigQuery. Gaps: unknown (not built).
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** not in BigQuery yet (checked in `__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, 2026-12-16).
- **Spec:** `tables/features/level_1/campaign_category_map_v2/spec.yaml` (see sibling README and SQL)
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

- Spec input `legacy.cce_camp_hier_map_v1`. Lookback 0 days; known_from not set.
- Spec input `legacy.cce_l1_item_hier_v0`. Lookback 0 days; known_from not set.
- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.cce_camp_hier_map_v1](cce_camp_hier_map_v1.md).
- Upstream: [wmt-rev-cdi-prod.persona_labeling_scratch.cce_l1_item_hier_v0](cce_l1_item_hier_v0.md).

## Columns

Schema source: final SELECT of `tables/features/level_1/campaign_category_map_v2/build.sql` (table not in BigQuery yet; types guessed from the same column name elsewhere, else from the name). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `campaign_category_id` | STRING | This is the identifier for a campaign category. | not profiled | not profiled | — | nullable |
| `hierarchy_level` | STRING | Identifies the level of the hierarchy assigned to the campaign or category node. | not profiled | not profiled | — | nullable |
| `hierarchy_node_id` | STRING | Holds the identifier for the hierarchy node assigned to the campaign or category. | not profiled | not profiled | — | nullable |
| `hierarchy_node_name` | STRING | Holds the name of the hierarchy node assigned to the campaign or category. | not profiled | not profiled | — | nullable |
| `map_version` | STRING | Map version | not profiled | not profiled | — | nullable |
| `campaign_count` | INT64 | The value counts campaigns associated with the record. | not profiled | not profiled | — | nullable |
| `campaigns_with_node_count` | INT64 | The value counts campaigns mapped to the hierarchy node. | not profiled | not profiled | — | nullable |
| `node_weight` | FLOAT64 | Node weight | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false): test builds only (`--test --inputs migrated`) until a review. It replaces version 1, which took the node names from the old map only (7c move M8); the migrated v1 view is not replaced.
- SOURCE (coordinator decision 2026-12-15): the campaign to node membership is model output (five labeling arms and a tie-break model) and cannot be rebuilt by a query. The frozen artifact `legacy.cce_camp_hier_map_v1` is accepted as its source under rule R0: a read-only frozen input, and no retired writer is run again. The node names come from the canonical hierarchy (below). A future version moves to a versioned labels output once the labels pipeline (D4) provides one. Move M8 counts as closed with this stated exception.
- NOT FOR HISTORICAL AS-OF FEATURES: the map has no campaign availability cut, and the labels were made after the campaigns ran, so a row can use facts that were not known on an earlier date. A feature built for a date before the labels existed must not read this table.
- Node names: a node of super department, department, category or subcategory level takes the name of the canonical hierarchy (the steps of `category_hierarchy@2`, kept word for word the same; `test_build.py` checks it). Version 1 took any one of the names the map stored (`ANY_VALUE`). Test build m5b1 (2026-12-15) against the migrated view `campaign_category_map_v1`: 656 rows on both sides, 0 missing, 0 different, so no name differs (`parity/comparisons/m5b1/`); a check of the 358 map nodes found 353 in the `category_hierarchy@2` test build with the same name (77 of them brand nodes), the other 5 are virtual nodes, and no node has two names.
- A brand-by-category or virtual node is not in the canonical hierarchy build used here and keeps the name the map gives it (the largest name, `MAX`; `ANY_VALUE` in version 1). A merchandise node the hierarchy does not have also keeps its map name: it is not an error here.
- Derived from hierarchy map version 1 only. The old view was made for version 1 and never for version 2, so version 2 changes (campaign type, health promos, new virtual nodes) are not in it. A roll-up of version 2 needs a new version of this table.
- The old object was a view; this is a table, so it does not follow the map when the map changes. It must be built again after any change.
- Build once over the whole map (full_window_only): the grain has no date, so two chunks would write two partial rows for one key. A rebuild is a new version, never an append.
- The roll-up uses every campaign of a category, whenever it started. It does not use `campaign_start` or the cut flag of the map, so a category weight for an early date can include labels of campaigns that started later (the old view did the same). Not for historical features before the cut without a filter.
- The mean weight is divided by the campaign count and then scaled to add up to 1, so the division cancels out in the final weight; it is kept so the numbers stay the same as the old view. The count itself is a real output column.
- A map row with an empty category id is not matched by the join and is left out. Whether the map has such rows was not checked.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `campaign_category_id` | syn_campaign_cat_1 | syn_campaign_cat_2 | syn_campaign_cat_3 |
| `hierarchy_level` | site | site | site |
| `hierarchy_node_id` | all | all | all |
| `hierarchy_node_name` | syn_hierarchy_no_1 | syn_hierarchy_no_2 | syn_hierarchy_no_3 |
| `map_version` | syn_map_version_1 | syn_map_version_2 | syn_map_version_3 |
| `campaign_count` | 1 | 3 | 0 |
| `campaigns_with_node_count` | 1 | 3 | 0 |
| `node_weight` | 12.48 | 3.97 | 0.0 |

## Evidence

- TABLES: `4c9d50ad-e164-4cfb-842f-e001439ffab7` (dataset metadata query).
- COLUMNS: `3b09b2ef-a05f-43d7-ab5d-121ad657bf6f` (dataset metadata query).
- COLUMN_FIELD_PATHS: `7f93efb6-97db-4c65-9cad-bdc3ed80ee36` (dataset metadata query).
- TABLE_OPTIONS: `776804fe-79ec-42c8-95a4-8ac5c3a0f002` (dataset metadata query).
- PARTITIONS: `d9656a29-137a-4f55-a6ee-d3a45d05e13c` (dataset metadata query).
- VIEWS: `cb209182-63b2-4c23-bae2-b76d783fca57` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
