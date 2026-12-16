# wmt-rev-cdi-prod.campaign_features_level_1.item_category_map_v2

- **Logical names:** `item_category_map@2`
- **Layer/status:** features.level_1 / slice_versioned; BigQuery: **CLONE**.
- **What a row means:** Gives every item of the item bridge exactly one canonical node: the deepest one it has (subcategory, else category, else `U:NO_HIER`), with its canonical subcategory, category, department and super department and a health flag.
- **Declared grain:** source_channel, source_item_id. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2026-12-12 to 2026-12-12, planned window in spec.yaml; not built in BigQuery. Gaps: unknown (not built).
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 14,626,250 rows, 1.4 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/features/level_1/item_category_map_v2/spec.yaml` (see sibling README and SQL)
- **Profile:** 61278dd3-0789-4da4-a596-ddc07529226a.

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

BigQuery description: "Item to canonical node map; one source of item_attributes (ruling 43). v1 superseded: frozen version."

- Spec input `legacy.cce_hier_canon_idmap_v1`. Lookback 0 days; known_from not set.
- Spec input `legacy.cce_hier_canon_v1`. Lookback 0 days; known_from not set.
- Spec input `raw.item_dimension_with_health@2`. Lookback 0 days; known_from not set.
- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.cce_hier_canon_item_map_v2](cce_hier_canon_item_map_v2.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `source_channel` | STRING | Source channel | 0.000 | 2 | — | nullable |
| `source_item_id` | INT64 | Source item id | 0.000 | 14586026 | — | nullable |
| `catalog_item_id` | INT64 | Catalog item id | not profiled | 12906693 | — | nullable |
| `canonical_node_id` | STRING | This identifies the canonical hierarchy node associated with the item or mapped node. | 0.000 | 8233 | — | nullable |
| `canonical_hierarchy_level` | STRING | This indicates the item's level in the canonical hierarchy. | 0.000 | 3 | — | nullable |
| `canonical_subcategory_id` | STRING | This identifies the canonical subcategory assigned to the item. | 0.161 | 6725 | — | nullable |
| `canonical_category_id` | STRING | This identifies the canonical category assigned to the item. | 0.001 | 1750 | — | nullable |
| `canonical_department_id` | STRING | This identifies the canonical department assigned to the item. | 0.001 | 69 | — | nullable |
| `canonical_super_department_id` | STRING | This identifies the canonical super-department assigned to the item. | 0.001 | 7 | — | nullable |
| `is_health` | BOOL | Is health | 0.000 | 2 | — | nullable |
| `taxonomy_version` | STRING | Taxonomy version | 0.000 | 1 | — | nullable |
| `bridge_version` | STRING | Bridge version | 0.000 | 1 | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated table is not replaced.
- NOT checked against the migrated table: no comparison has been run (that needs snapshots of the inputs and real writes, which this step does not do). The query is the old one with new column names; the same rows are expected on the same inputs.
- The grain `source_channel, source_item_id` is not guaranteed unique: a category that sits under two departments has two rows in the canonical node table (the hierarchy folder explains why), so each item of that category gets two rows, one for each parent. The old query has the same repeats. For that reason the unique-grain check is not used.
- The grain is guessed from the column names and the builder; it was not checked for repeats on the migrated table.
- The canonical ancestors come from the category node only. An item with a subcategory but no category id has a canonical node but no category, department, super department or health flag (the flag is FALSE).
- The `U:NO_HIER` node id is written in the SQL, as in the old query.
- Build once (full_window_only): the key has no date.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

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
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
