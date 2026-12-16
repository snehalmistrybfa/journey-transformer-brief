# wmt-rev-cdi-prod.campaign_features_level_1.category_id_map_v1

- **Logical names:** `category_id_map@1`
- **Layer/status:** features.level_1 / slice_versioned; BigQuery: **CLONE**.
- **What a row means:** Turns every old hierarchy id of the merchandise tree (super department, department, category, subcategory) into one canonical node id such as `SD:5`, `D:10`, `C:100` or `S:1000`.
- **Declared grain:** hierarchy_level, old_id. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2026-12-03 to 2026-12-03, planned window in spec.yaml; not built in BigQuery. Gaps: unknown (not built).
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 8,613 rows, 531.1 KB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/features/level_1/category_id_map/spec.yaml` (see sibling README and SQL)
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
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | spec.yaml window |

## Lineage

BigQuery description: "Hierarchy id map as of the old build."

- Spec input `legacy.cce_l1_item_hier_v0`. Lookback 0 days; known_from not set.
- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.cce_hier_canon_idmap_v1](cce_hier_canon_idmap_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `hierarchy_level` | STRING | Identifies the level of the hierarchy assigned to the campaign or category node. | not profiled | not profiled | — | nullable |
| `old_id` | INT64 | Old id | not profiled | not profiled | — | nullable |
| `old_name` | STRING | Old name | not profiled | not profiled | — | nullable |
| `canonical_node_id` | STRING | This identifies the canonical hierarchy node associated with the item or mapped node. | not profiled | not profiled | — | nullable |
| `merge_reason` | STRING | Merge reason | not profiled | not profiled | — | nullable |
| `item_count` | INT64 | This is the number of items associated with the hierarchy entry. | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated table is not replaced.
- NOT checked against the migrated table: no comparison has been run (that needs a snapshot of the input and real writes, which this step does not do). The SQL is a rewrite of the old query into forms that run in BigQuery and in the offline tests; the same rows are expected on the same input.
- Ties the old query left open are settled here: a super department name with equal counts goes to the name that comes first (the old query ordered by the count only), and the parent of a category or subcategory seen under several parents is the lowest one (the old query used ANY_VALUE). On the migrated table these ties may have gone the other way.
- A category that appears under two departments is one node under the lower department, with the rows of both counted. Merging by name key then happens inside that department only.
- A name made only of level tags, punctuation or the word AND has the empty key, and all such categories of one department merge into the one with the most items. The old query did the same.
- The old query also built a department to super-department helper (`dseg`) that nothing read; it is not written here.
- The input is a scratch table with no new name and no known date: if it changes, the map changes.
- Build once (full_window_only): the key has no date.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `hierarchy_level` | site | site | site |
| `old_id` | 1 | 3 | 0 |
| `old_name` | syn_old_name_1 | syn_old_name_2 | syn_old_name_3 |
| `canonical_node_id` | syn_canonical_no_1 | syn_canonical_no_2 | syn_canonical_no_3 |
| `merge_reason` | syn_merge_reason_1 | syn_merge_reason_2 | syn_merge_reason_3 |
| `item_count` | 1 | 3 | 0 |

## Evidence

- TABLES: `4c9d50ad-e164-4cfb-842f-e001439ffab7` (dataset metadata query).
- COLUMNS: `3b09b2ef-a05f-43d7-ab5d-121ad657bf6f` (dataset metadata query).
- COLUMN_FIELD_PATHS: `7f93efb6-97db-4c65-9cad-bdc3ed80ee36` (dataset metadata query).
- TABLE_OPTIONS: `776804fe-79ec-42c8-95a4-8ac5c3a0f002` (dataset metadata query).
- PARTITIONS: `d9656a29-137a-4f55-a6ee-d3a45d05e13c` (dataset metadata query).
- VIEWS: `cb209182-63b2-4c23-bae2-b76d783fca57` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
