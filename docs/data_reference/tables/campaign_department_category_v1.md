# wmt-rev-cdi-prod.campaign_features_level_1.campaign_department_category_v1

- **Logical names:** `campaign_department_category@1`
- **Layer/status:** features.level_1 / migrated_copy_only; BigQuery: **CLONE**.
- **What a row means:** A model-made map from each campaign to the departments, categories, subcategories, brands and a few virtual nodes of the item hierarchy that it advertises.
- **Declared grain:** map_version, campaign_id, hierarchy_level, hierarchy_node_id. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2025-11-04 to 2026-11-15, daily (distinct values of `campaign_start`). Gaps: days with no row: 80 gap(s): 2025-11-05 to 2025-11-12 missing; 2025-11-14 to 2025-11-15 missing; 2025-11-19 to 2025-11-23 missing; 2025-11-25 to 2025-11-27 missing; 2025-11-29 to 2025-11-29 missing; 2025-12-03 to 2025-12-03 missing; 2025-12-19 to 2025-12-19 missing; 2025-12-24 to 2025-12-25 missing; plus 72 more gaps (this is an event date in a small table, so a day with no row is normal, not missing data).
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 2,398 rows, 659.9 KB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/features/level_1/campaign_department_category_v1/spec.yaml` (see sibling README and SQL)
- **Profile:** bd13ecbf-a684-4197-af5f-ac482a7e3e07.

## Dates

| Item | Value |
| --- | --- |
| First date | 2025-11-04 (column `campaign_start`) |
| Last date | 2026-11-15 |
| Cadence | daily (distinct values of `campaign_start`) |
| Gaps | days with no row: 80 gap(s): 2025-11-05 to 2025-11-12 missing; 2025-11-14 to 2025-11-15 missing; 2025-11-19 to 2025-11-23 missing; 2025-11-25 to 2025-11-27 missing; 2025-11-29 to 2025-11-29 missing; 2025-12-03 to 2025-12-03 missing; 2025-12-19 to 2025-12-19 missing; 2025-12-24 to 2025-12-25 missing; plus 72 more gaps (this is an event date in a small table, so a day with no row is normal, not missing data) |
| Size of the date range | 236 distinct dates; about 2,400 rows; NULL dates in 0 rows |
| Other date columns | `created_timestamp` runs 2026-12-12 to 2026-12-12 |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | aggregate query job cd3dcc27-58b2-42ff-9735-804c0ffafeb7 |

## Lineage

BigQuery description: "Superseded version: renamed as a frozen version. Model-made campaign to department and category map; reliability open (ruling 8)."

- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.cce_camp_hier_map_v1](cce_camp_hier_map_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `map_version` | STRING | Map version | 0.000 | 1 | — | nullable |
| `campaign_id` | INT64 | This identifies the campaign associated with the record. | 0.000 | 855 | — | nullable |
| `campaign_name` | STRING | Campaign name | not profiled | not profiled | — | nullable |
| `channel` | STRING | vehicle: eml or push | 0.000 | 3 | enum_eml 700 | nullable |
| `campaign_category_id` | STRING | This is the identifier for a campaign category. | 0.000 | 88 | — | nullable |
| `layer_1_scope` | STRING | Scope assigned to the campaign in the first layer of the mapping. | 0.000 | 5 | — | nullable |
| `native_level` | STRING | Native level | 0.000 | 5 | — | nullable |
| `multi_department_deal` | BOOL | Multi department deal | 0.000 | 2 | — | nullable |
| `hierarchy_level` | STRING | Identifies the level of the hierarchy assigned to the campaign or category node. | 0.000 | 6 | enum_category 400, enum_subcategory 400 | nullable |
| `hierarchy_node_id` | STRING | Holds the identifier for the hierarchy node assigned to the campaign or category. | 0.000 | 358 | — | nullable |
| `hierarchy_node_name` | STRING | Holds the name of the hierarchy node assigned to the campaign or category. | not profiled | not profiled | — | nullable |
| `parent_node_id` | STRING | Parent node id | 0.399 | 123 | — | nullable |
| `is_primary` | BOOL | Is primary | 0.000 | 2 | — | nullable |
| `node_rank` | INT64 | Node rank | 0.000 | 5 | — | nullable |
| `node_weight` | FLOAT64 | Node weight | 0.000 | 152 | — | nullable |
| `is_rolled_up` | BOOL | Is rolled up | 0.000 | 2 | — | nullable |
| `match_source` | STRING | Match source | 0.000 | 4 | — | nullable |
| `vote_agreement` | FLOAT64 | Vote agreement | 0.152 | 5 | — | nullable |
| `arms` | STRING | Arms | 0.399 | 26 | — | nullable |
| `confidence` | STRING | Confidence | 0.399 | 3 | — | nullable |
| `evidence_quote` | STRING | Evidence quote | 0.399 | 468 | — | nullable |
| `is_health` | BOOL | Is health | 0.000 | 1 | — | nullable |
| `campaign_start` | DATE | Campaign start | 0.000 | 236 | min_value 2025-11-04, max_value 2026-11-15 | nullable |
| `is_safe_to_use_before_august_cutoff` | BOOL | Whether the mapping marks the campaign record as safe to use before the August cutoff. | 0.000 | 2 | — | nullable |
| `created_timestamp` | TIMESTAMP | Created timestamp | 0.000 | 6 | — | nullable |

## Quirks and traps

- Switched off (enabled: false): a copy-only table; the runner never writes it and the migrated table is not replaced.
- The labels are model-made and no person has checked them; their reliability is open (owner ruling 8 in the migration names file).
- The builder SQL lives only in a job folder, not in a repository. The Python that made the rows (`helpers/camp_hier_map/build_map.py`) needs vote files from the same job folder, which are not in a repository either.
- Superseded by version 2, which adds the campaign type and the outcome hold columns and changes the virtual nodes. This version stays as a frozen version.
- Health departments (38, 40, 49 and 50) were left out of the allowed label lists, so the map has no health rows (old report, not checked on the data again).
- Below department the map is thin on purpose. Only 215 campaigns have a category row and 171 have a subcategory row; a level needs three of five arms or a tie-break pick with a quote, otherwise the level is empty (old report).
- The virtual nodes are coarse (for example `V_WPLUS_PROGRAM` for every Walmart+ campaign). Version 2 splits them with the campaign type.
- The taxonomy behind the node ids merged near-duplicate names with a loose key (69 merges listed in `merged_names.csv` of the job folder), so one node can hold two real names.
- `created_timestamp` is the time the rows were loaded, not the time the labels were made (the load SQL sets it with `CURRENT_TIMESTAMP()`).
- The migration names file lists two columns with their old names (`layer1_scope`, `is_precut_safe_c0831`), but the live table has `layer_1_scope` and `is_safe_to_use_before_august_cutoff`. The README uses the live names.
- How the cut flag `is_safe_to_use_before_august_cutoff` is set was not checked.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `map_version` | syn_map_version_1 | syn_map_version_2 | syn_map_version_3 |
| `campaign_id` | SYN-CAMP-1 | SYN-CAMP-2 | SYN-CAMP-3 |
| `campaign_name` | syn_campaign_nam_1 | syn_campaign_nam_2 | syn_campaign_nam_3 |
| `channel` | OG | DOTCOM | STORE |
| `campaign_category_id` | syn_campaign_cat_1 | syn_campaign_cat_2 | syn_campaign_cat_3 |
| `layer_1_scope` | syn_layer_1_scop_1 | syn_layer_1_scop_2 | syn_layer_1_scop_3 |
| `native_level` | syn_native_level_1 | syn_native_level_2 | syn_native_level_3 |
| `multi_department_deal` | true | false | false |
| `hierarchy_level` | site | site | site |
| `hierarchy_node_id` | all | all | all |
| `hierarchy_node_name` | syn_hierarchy_no_1 | syn_hierarchy_no_2 | syn_hierarchy_no_3 |
| `parent_node_id` | syn_parent_node__1 | syn_parent_node__2 | syn_parent_node__3 |
| `is_primary` | true | false | false |
| `node_rank` | 1 | 3 | 0 |
| `node_weight` | 12.48 | 3.97 | 0.0 |
| `is_rolled_up` | true | false | false |
| `match_source` | syn_match_source_1 | syn_match_source_2 | syn_match_source_3 |
| `vote_agreement` | 12.48 | 3.97 | 0.0 |
| `arms` | syn_arms_1 | syn_arms_2 | syn_arms_3 |
| `confidence` | syn_confidence_1 | syn_confidence_2 | syn_confidence_3 |
| `evidence_quote` | syn_evidence_quo_1 | syn_evidence_quo_2 | syn_evidence_quo_3 |
| `is_health` | true | false | false |
| `campaign_start` | 2026-11-15 | 2026-11-06 | 2026-10-06 |
| `is_safe_to_use_before_august_cutoff` | true | false | false |
| `created_timestamp` | 2026-11-15 10:10:00 | 2026-11-06 10:11:00 | 2026-10-06 10:12:00 |

## Evidence

- TABLES: `4c9d50ad-e164-4cfb-842f-e001439ffab7` (dataset metadata query).
- COLUMNS: `3b09b2ef-a05f-43d7-ab5d-121ad657bf6f` (dataset metadata query).
- COLUMN_FIELD_PATHS: `7f93efb6-97db-4c65-9cad-bdc3ed80ee36` (dataset metadata query).
- TABLE_OPTIONS: `776804fe-79ec-42c8-95a4-8ac5c3a0f002` (dataset metadata query).
- PARTITIONS: `d9656a29-137a-4f55-a6ee-d3a45d05e13c` (dataset metadata query).
- VIEWS: `cb209182-63b2-4c23-bae2-b76d783fca57` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
