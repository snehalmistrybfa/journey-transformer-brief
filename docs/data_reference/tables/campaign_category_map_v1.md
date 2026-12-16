# wmt-rev-cdi-prod.campaign_features_level_1.campaign_category_map_v1

- **Logical names:** `campaign_category_map@1`
- **Layer/status:** features.level_1 / slice_versioned; BigQuery: **VIEW**.
- **What a row means:** For each campaign category, hierarchy level and node: the average weight that the campaigns of that category give the node, scaled so the weights of one category and level add up to 1.
- **Declared grain:** map_version, campaign_category_id, hierarchy_level, hierarchy_node_id. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2026-12-12 to 2026-12-12, planned window in spec.yaml; not built in BigQuery. Gaps: unknown (not built).
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** view (no stored rows) rows, 0 logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/features/level_1/campaign_category_map/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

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

BigQuery description: "View; recreated under the new name, old view stays."

- Spec input `legacy.cce_camp_hier_map_v1`. Lookback 0 days; known_from not set.

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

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

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated v1 view is not replaced.
- Derived from hierarchy map version 1 only. The old view was made for version 1 and never for version 2, so version 2 changes (campaign type, health promos, new virtual nodes) are not in it. A roll-up of version 2 needs a new version of this table.
- The old object was a view; this is a table, so it does not follow the map when the map changes. It must be built again after any change.
- Build once over the whole map (full_window_only): the grain has no date, so two chunks would write two partial rows for one key. A rebuild is a new version, never an append.
- NOT checked against the migrated view: no parity record exists yet. The migrated view in `campaign_features_level_1` stays the real one and this build must not fill it.
- The roll-up uses every campaign of a category, whenever it started. It does not use `campaign_start` or the cut flag of the map, so a category weight for an early date can include labels of campaigns that started later (the old view did the same). Not for historical features before the cut without a filter.
- The mean weight is divided by the campaign count and then scaled to add up to 1, so the division cancels out in the final weight; it is kept so the numbers stay the same as the old view. The count itself is a real output column.
- The node name is any one name of the node (`ANY_VALUE`). Whether one node id carries two names inside one category and level was not checked.
- A map row with an empty category id is not matched by the join and is left out. Whether the map has such rows was not checked.
- This is a view. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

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
