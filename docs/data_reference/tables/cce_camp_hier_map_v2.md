# wmt-rev-cdi-prod.persona_labeling_campaign.cce_camp_hier_map_v2

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2025-11-04 to 2026-11-15, daily (distinct values of `campaign_start`). Gaps: days with no row: 80 gap(s): 2025-11-05 to 2025-11-12 missing; 2025-11-14 to 2025-11-15 missing; 2025-11-19 to 2025-11-23 missing; 2025-11-25 to 2025-11-27 missing; 2025-11-29 to 2025-11-29 missing; 2025-12-03 to 2025-12-03 missing; 2025-12-19 to 2025-12-19 missing; 2025-12-24 to 2025-12-25 missing; plus 72 more gaps (this is an event date in a small table, so a day with no row is normal, not missing data).
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 2,386 rows, 764.0 KB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2025-11-04 (column `campaign_start`) |
| Last date | 2026-11-15 |
| Cadence | daily (distinct values of `campaign_start`) |
| Gaps | days with no row: 80 gap(s): 2025-11-05 to 2025-11-12 missing; 2025-11-14 to 2025-11-15 missing; 2025-11-19 to 2025-11-23 missing; 2025-11-25 to 2025-11-27 missing; 2025-11-29 to 2025-11-29 missing; 2025-12-03 to 2025-12-03 missing; 2025-12-19 to 2025-12-19 missing; 2025-12-24 to 2025-12-25 missing; plus 72 more gaps (this is an event date in a small table, so a day with no row is normal, not missing data) |
| Size of the date range | 236 distinct dates; about 2,400 rows; NULL dates in 0 rows |
| Other date columns | `created_ts` runs 2026-12-12 to 2026-12-12 |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-12-12 |
| Last changed in BigQuery | 2026-12-12 |
| Evidence | aggregate query job 7e7598f9-6da5-4221-9521-10e4a1211769 |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_features_level_1.campaign_department_category_v2](campaign_department_category_v2.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `map_version` | STRING | Map version | not profiled | not profiled | — | nullable |
| `campaign_id` | INT64 | This identifies the campaign associated with the record. | not profiled | not profiled | — | nullable |
| `campaign_name` | STRING | Campaign name | not profiled | not profiled | — | nullable |
| `channel` | STRING | vehicle: eml or push | not profiled | not profiled | — | nullable |
| `camp_cat_id` | STRING | This is the identifier for a campaign category. | not profiled | not profiled | — | nullable |
| `layer1_scope` | STRING | Scope assigned to the campaign in the first layer of the mapping. | not profiled | not profiled | — | nullable |
| `native_level` | STRING | Native level | not profiled | not profiled | — | nullable |
| `multi_dept_deal` | BOOL | Multi department deal | not profiled | not profiled | — | nullable |
| `hier_level` | STRING | Identifies the level of the hierarchy assigned to the campaign or category node. | not profiled | not profiled | — | nullable |
| `hier_node_id` | STRING | Holds the identifier for the hierarchy node assigned to the campaign or category. | not profiled | not profiled | — | nullable |
| `hier_node_name` | STRING | Holds the name of the hierarchy node assigned to the campaign or category. | not profiled | not profiled | — | nullable |
| `parent_node_id` | STRING | Parent node id | not profiled | not profiled | — | nullable |
| `is_primary` | BOOL | Is primary | not profiled | not profiled | — | nullable |
| `node_rank` | INT64 | Node rank | not profiled | not profiled | — | nullable |
| `node_weight` | FLOAT64 | Node weight | not profiled | not profiled | — | nullable |
| `is_rolled_up` | BOOL | Is rolled up | not profiled | not profiled | — | nullable |
| `match_source` | STRING | Match source | not profiled | not profiled | — | nullable |
| `vote_agreement` | FLOAT64 | Vote agreement | not profiled | not profiled | — | nullable |
| `arms` | STRING | Arms | not profiled | not profiled | — | nullable |
| `confidence` | STRING | Confidence | not profiled | not profiled | — | nullable |
| `evidence_quote` | STRING | Evidence quote | not profiled | not profiled | — | nullable |
| `is_health` | BOOL | Is health | not profiled | not profiled | — | nullable |
| `campaign_start` | DATE | Campaign start | not profiled | not profiled | — | nullable |
| `is_precut_safe_c0831` | BOOL | Whether the mapping marks the campaign record as safe to use before the August cutoff. | not profiled | not profiled | — | nullable |
| `camp_type` | STRING | This describes the type assigned to the campaign. | not profiled | not profiled | — | nullable |
| `wplus_subtype` | STRING | Walmart plus subtype | not profiled | not profiled | — | nullable |
| `is_seasonal_event` | BOOL | Is seasonal event | not profiled | not profiled | — | nullable |
| `outcome_level` | STRING | Outcome level | not profiled | not profiled | — | nullable |
| `outcome_hold` | BOOL | Outcome hold | not profiled | not profiled | — | nullable |
| `outcome_hold_reason` | STRING | Outcome hold reason | not profiled | not profiled | — | nullable |
| `created_ts` | TIMESTAMP | Created timestamp | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `map_version` | syn_map_version_1 | syn_map_version_2 | syn_map_version_3 |
| `campaign_id` | SYN-CAMP-1 | SYN-CAMP-2 | SYN-CAMP-3 |
| `campaign_name` | syn_campaign_nam_1 | syn_campaign_nam_2 | syn_campaign_nam_3 |
| `channel` | OG | DOTCOM | STORE |
| `camp_cat_id` | syn_camp_cat_id_1 | syn_camp_cat_id_2 | syn_camp_cat_id_3 |
| `layer1_scope` | syn_layer1_scope_1 | syn_layer1_scope_2 | syn_layer1_scope_3 |
| `native_level` | syn_native_level_1 | syn_native_level_2 | syn_native_level_3 |
| `multi_dept_deal` | true | false | false |
| `hier_level` | syn_hier_level_1 | syn_hier_level_2 | syn_hier_level_3 |
| `hier_node_id` | syn_hier_node_id_1 | syn_hier_node_id_2 | syn_hier_node_id_3 |
| `hier_node_name` | syn_hier_node_na_1 | syn_hier_node_na_2 | syn_hier_node_na_3 |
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
| `is_precut_safe_c0831` | true | false | false |
| `camp_type` | syn_camp_type_1 | syn_camp_type_2 | syn_camp_type_3 |
| `wplus_subtype` | syn_wplus_subtyp_1 | syn_wplus_subtyp_2 | syn_wplus_subtyp_3 |
| `is_seasonal_event` | true | false | false |
| `outcome_level` | syn_outcome_leve_1 | syn_outcome_leve_2 | syn_outcome_leve_3 |
| `outcome_hold` | true | false | false |
| `outcome_hold_reason` | syn_outcome_hold_1 | syn_outcome_hold_2 | syn_outcome_hold_3 |
| `created_ts` | 2026-11-15 10:10:00 | 2026-11-06 10:11:00 | 2026-10-06 10:12:00 |

## Evidence

- TABLES: `773b42e7-d16d-4516-8f60-ab1ab2ac089d` (dataset metadata query).
- COLUMNS: `6803b089-5f44-4930-9fc0-9d16f6553e18` (dataset metadata query).
- COLUMN_FIELD_PATHS: `5c8cb28c-f1fd-4a5f-a393-5cb5db1cf073` (dataset metadata query).
- TABLE_OPTIONS: `2ead557b-3918-4f32-8cf4-59276b76599e` (dataset metadata query).
- PARTITIONS: `1fbce3ed-5d49-49c9-be88-5331e9283eb5` (dataset metadata query).
- VIEWS: `73ef7705-e502-461b-858d-0e2dd8c2d81a` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
