# wmt-rev-cdi-prod.campaign_features_level_1.item_category_map_v3

- **Logical names:** `features.level_1.item_category_map@3`, `item_category_map@3`
- **Layer/status:** features.level_1 / slice_versioned; BigQuery: **Not listed in current metadata**.
- **What a row means:** Gives every item of the item bridge (with health items) exactly one canonical node, made from the sources: the deepest one it has (subcategory, else category, else `U:NO_HIER`), with its canonical subcategory, category, department and super department and a health flag.
- **Declared grain:** source_channel, source_item_id. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2026-12-03 to 2026-12-03, planned window in spec.yaml; not built in BigQuery. Gaps: unknown (not built).
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** not in BigQuery yet (checked in `__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, 2026-12-16).
- **Spec:** `tables/features/level_1/item_category_map_v3/spec.yaml` (see sibling README and SQL)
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
- Spec input `raw.item_dimension_with_health@2`. Lookback 0 days; known_from not set.
- Upstream: [wmt-rev-cdi-prod.campaign_raw.item_dimension_with_health_v2](item_dimension_with_health_v2.md).
- Upstream: [wmt-rev-cdi-prod.persona_labeling_scratch.cce_l1_item_hier_v0](cce_l1_item_hier_v0.md).

## Columns

Schema source: final SELECT of `tables/features/level_1/item_category_map_v3/build.sql` (table not in BigQuery yet; types guessed from the same column name elsewhere, else from the name). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `source_channel` | STRING | Source channel | not profiled | not profiled | — | nullable |
| `source_item_id` | INT64 | Source item id | not profiled | not profiled | — | nullable |
| `catalog_item_id` | INT64 | Catalog item id | not profiled | not profiled | — | nullable |
| `canonical_node_id` | STRING | This identifies the canonical hierarchy node associated with the item or mapped node. | not profiled | not profiled | — | nullable |
| `canonical_hierarchy_level` | STRING | This indicates the item's level in the canonical hierarchy. | not profiled | not profiled | — | nullable |
| `canonical_subcategory_id` | STRING | This identifies the canonical subcategory assigned to the item. | not profiled | not profiled | — | nullable |
| `canonical_category_id` | STRING | This identifies the canonical category assigned to the item. | not profiled | not profiled | — | nullable |
| `canonical_department_id` | STRING | This identifies the canonical department assigned to the item. | not profiled | not profiled | — | nullable |
| `canonical_super_department_id` | STRING | This identifies the canonical super-department assigned to the item. | not profiled | not profiled | — | nullable |
| `is_health` | BOOL | Is health | not profiled | not profiled | — | nullable |
| `taxonomy_version` | STRING | Taxonomy version | not profiled | not profiled | — | nullable |
| `bridge_version` | STRING | Bridge version | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false): test builds only (`--test --inputs migrated`) until a review settles the known issues. It replaces version 2, which read the old canonical tables `cce_hier_canon_idmap_v1` and `cce_hier_canon_v1` (7c move M8).
- Made from the sources: the canonical id map, the category parents and the health flag are made inside this build by the same steps as `category_id_map@1` and `category_hierarchy@2` (the id map SQL block is kept word for word the same; `test_build.py` checks it and checks that the rows equal version 2 built over those two tables). Version 2 read the old canonical tables instead. The old helper `helpers/camp_hier_map` (b3) is retired (rule R0).
- Only the bridge with health items (version 2) is rebuilt. Version 1 (the round 2 bridge without health items) has no from-sources version; a reader that needs it gets a new version on that bridge.
- The grain `source_channel, source_item_id` is not guaranteed unique: each item of a category that sits under two departments gets two rows, one for each parent (as in the old table; on today's sources neither table has one: 0 repeated keys in hb1). For that reason the unique-grain check is not used.
- The canonical ancestors come from the category node only. An item with a subcategory but no category id has a canonical node but no category, department, super department or health flag (the flag is FALSE).
- The id map steps settle ties the old query left open (`category_id_map` known issues); where the old table went the other way, an item can differ. Test build hb1 (2026-12-14) against the migrated table `item_category_map_v2`: 14,626,250 rows on both sides, every row the same (`parity/comparisons/hb1/`).
- The `U:NO_HIER` node id and the health departments (38, 40, 49, 50) are written in the SQL, as in the old queries.
- Build once (full_window_only): the key has no date.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `source_channel` | syn_source_chann_1 | syn_source_chann_2 | syn_source_chann_3 |
| `source_item_id` | SYN-SOUR-1 | SYN-SOUR-2 | SYN-SOUR-3 |
| `catalog_item_id` | SYN-CATA-1 | SYN-CATA-2 | SYN-CATA-3 |
| `canonical_node_id` | syn_canonical_no_1 | syn_canonical_no_2 | syn_canonical_no_3 |
| `canonical_hierarchy_level` | syn_canonical_hi_1 | syn_canonical_hi_2 | syn_canonical_hi_3 |
| `canonical_subcategory_id` | syn_canonical_su_1 | syn_canonical_su_2 | syn_canonical_su_3 |
| `canonical_category_id` | syn_canonical_ca_1 | syn_canonical_ca_2 | syn_canonical_ca_3 |
| `canonical_department_id` | syn_canonical_de_1 | syn_canonical_de_2 | syn_canonical_de_3 |
| `canonical_super_department_id` | syn_canonical_su_1 | syn_canonical_su_2 | syn_canonical_su_3 |
| `is_health` | true | false | false |
| `taxonomy_version` | syn_taxonomy_ver_1 | syn_taxonomy_ver_2 | syn_taxonomy_ver_3 |
| `bridge_version` | syn_bridge_versi_1 | syn_bridge_versi_2 | syn_bridge_versi_3 |

## Evidence

- TABLES: `4c9d50ad-e164-4cfb-842f-e001439ffab7` (dataset metadata query).
- COLUMNS: `3b09b2ef-a05f-43d7-ab5d-121ad657bf6f` (dataset metadata query).
- COLUMN_FIELD_PATHS: `7f93efb6-97db-4c65-9cad-bdc3ed80ee36` (dataset metadata query).
- TABLE_OPTIONS: `776804fe-79ec-42c8-95a4-8ac5c3a0f002` (dataset metadata query).
- PARTITIONS: `d9656a29-137a-4f55-a6ee-d3a45d05e13c` (dataset metadata query).
- VIEWS: `cb209182-63b2-4c23-bae2-b76d783fca57` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
