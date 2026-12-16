# wmt-rev-cdi-prod.campaign_features_level_1.campaign_department_category_v3

- **Logical names:** `campaign_department_category@3`, `features.level_1.campaign_department_category@3`
- **Layer/status:** features.level_1 / slice_versioned; BigQuery: **Not listed in current metadata**.
- **What a row means:** Give the department and campaign type labels for each Segment R campaign, including when no label was named at a level.
- **Declared grain:** campaign_id, hierarchy_level, node_rank. This is not a uniqueness test.
- **Partition / cluster:** label_run_date (spec) / campaign_id (spec).
- **Coverage:** not built in BigQuery yet to not built in BigQuery yet, not built. Gaps: not applicable.
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** not in BigQuery yet (checked in `__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, 2026-12-16).
- **Spec:** `tables/features/level_1/campaign_department_category_v3/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | not built in BigQuery yet (column `label_run_date`) |
| Last date | not built in BigQuery yet |
| Cadence | not built |
| Gaps | not applicable |
| Size of the date range | none |
| Other date columns | none |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | not in BigQuery yet |
| Last changed in BigQuery | not in BigQuery yet |
| Evidence | `__TABLES__` and INFORMATION_SCHEMA.COLUMNS show no such table (2026-12-16) |

## Lineage

- Spec input `legacy.campaign_labels_v1`. Lookback 0 days; known_from not set.
- Upstream: [wmt-rev-cdi-prod.campaign_labels.campaign_labels_v1](campaign_labels_v1.md).

## Columns

Schema source: final SELECT of `tables/features/level_1/campaign_department_category_v3/build.sql` (table not in BigQuery yet; types guessed from the same column name elsewhere, else from the name). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `campaign_id` | INT64 | This identifies the campaign associated with the record. | not profiled | not profiled | — | nullable |
| `map_version` | STRING | Map version | not profiled | not profiled | — | nullable |
| `hierarchy_level` | STRING | Identifies the level of the hierarchy assigned to the campaign or category node. | not profiled | not profiled | — | nullable |
| `node_rank` | INT64 | Node rank | not profiled | not profiled | — | nullable |
| `nothing_named` | STRING | From the name: nothing named. | not profiled | not profiled | — | nullable |
| `hierarchy_node_id` | STRING | Holds the identifier for the hierarchy node assigned to the campaign or category. | not profiled | not profiled | — | nullable |
| `hierarchy_node_name` | STRING | Holds the name of the hierarchy node assigned to the campaign or category. | not profiled | not profiled | — | nullable |
| `parent_node_id` | STRING | Parent node id | not profiled | not profiled | — | nullable |
| `is_primary` | BOOL | Is primary | not profiled | not profiled | — | nullable |
| `node_weight` | FLOAT64 | Node weight | not profiled | not profiled | — | nullable |
| `evidence_quote` | STRING | Evidence quote | not profiled | not profiled | — | nullable |
| `confidence` | STRING | Confidence | not profiled | not profiled | — | nullable |
| `match_source` | STRING | Match source | not profiled | not profiled | — | nullable |
| `trust` | STRING | From the name: trust. | not profiled | not profiled | — | nullable |
| `labeler` | STRING | From the name: labeler. | not profiled | not profiled | — | nullable |
| `prompt_version` | STRING | Prompt version | not profiled | not profiled | — | nullable |
| `label_run_date` | DATE | Label run date | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false): the labeling engine has not loaded `campaign_labels_v1` yet (dry run only).
- The engine's load of `campaign_labels_v1` has passed a dry run only (2,684 rows, 880 campaigns, `label_final_opus5` report). The table does not exist until the owner runs the real load, so this build cannot run yet.
- The input is outside `persona_labeling_campaign`: `pipeline/specs.py` maps `legacy.campaign_labels_v1` to `wmt-rev-cdi-prod.campaign_labels.campaign_labels_v1`.
- The engine writes into `campaign_labels`, the dataset of the `labels` layer, and this level 1 table reads it. The engine table is a source written outside the pipeline (like a raw copy), not a pipeline label table, but the layer rule cannot see that.
- Labels describe campaign or message text, which exists before the first send, but they were made later (`label_run_date`). Whether a label may describe sends before its run day is an owner question (the same one as for `campaign_sends@6`).

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `campaign_id` | SYN-CAMP-1 | SYN-CAMP-2 | SYN-CAMP-3 |
| `map_version` | syn_map_version_1 | syn_map_version_2 | syn_map_version_3 |
| `hierarchy_level` | site | site | site |
| `node_rank` | 1 | 3 | 0 |
| `nothing_named` | syn_nothing_name_1 | syn_nothing_name_2 | syn_nothing_name_3 |
| `hierarchy_node_id` | all | all | all |
| `hierarchy_node_name` | syn_hierarchy_no_1 | syn_hierarchy_no_2 | syn_hierarchy_no_3 |
| `parent_node_id` | syn_parent_node__1 | syn_parent_node__2 | syn_parent_node__3 |
| `is_primary` | true | false | false |
| `node_weight` | 12.48 | 3.97 | 0.0 |
| `evidence_quote` | syn_evidence_quo_1 | syn_evidence_quo_2 | syn_evidence_quo_3 |
| `confidence` | syn_confidence_1 | syn_confidence_2 | syn_confidence_3 |
| `match_source` | syn_match_source_1 | syn_match_source_2 | syn_match_source_3 |
| `trust` | syn_trust_1 | syn_trust_2 | syn_trust_3 |
| `labeler` | syn_labeler_1 | syn_labeler_2 | syn_labeler_3 |
| `prompt_version` | syn_prompt_versi_1 | syn_prompt_versi_2 | syn_prompt_versi_3 |
| `label_run_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |

## Evidence

- TABLES: `4c9d50ad-e164-4cfb-842f-e001439ffab7` (dataset metadata query).
- COLUMNS: `3b09b2ef-a05f-43d7-ab5d-121ad657bf6f` (dataset metadata query).
- COLUMN_FIELD_PATHS: `7f93efb6-97db-4c65-9cad-bdc3ed80ee36` (dataset metadata query).
- TABLE_OPTIONS: `776804fe-79ec-42c8-95a4-8ac5c3a0f002` (dataset metadata query).
- PARTITIONS: `d9656a29-137a-4f55-a6ee-d3a45d05e13c` (dataset metadata query).
- VIEWS: `cb209182-63b2-4c23-bae2-b76d783fca57` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
