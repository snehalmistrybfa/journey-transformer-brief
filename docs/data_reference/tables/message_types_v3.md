# wmt-rev-cdi-prod.campaign_features_level_1.message_types_v3

- **Logical names:** `features.level_1.message_types@3`, `message_types@3`
- **Layer/status:** features.level_1 / slice_versioned; BigQuery: **Not listed in current metadata**.
- **What a row means:** Give each CRM message its type and, where applicable, its Walmart+ subtype.
- **Declared grain:** message_id, label_level, node_rank. This is not a uniqueness test.
- **Partition / cluster:** label_run_date (spec) / message_id (spec).
- **Coverage:** not built in BigQuery yet to not built in BigQuery yet, not built. Gaps: not applicable.
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** not in BigQuery yet (checked in `__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, 2026-12-16).
- **Spec:** `tables/features/level_1/message_types_v3/spec.yaml` (see sibling README and SQL)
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

- Spec input `legacy.msg_types_v3`. Lookback 0 days; known_from not set.
- Upstream: [wmt-rev-cdi-prod.campaign_labels.msg_types_v3](msg_types_v3.md).

## Columns

Schema source: final SELECT of `tables/features/level_1/message_types_v3/build.sql` (table not in BigQuery yet; types guessed from the same column name elsewhere, else from the name). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `message_id` | STRING | Braze message_id | not profiled | not profiled | — | nullable |
| `label_version` | STRING | Label version | not profiled | not profiled | — | nullable |
| `label_level` | STRING | From the name: label level. | not profiled | not profiled | — | nullable |
| `node_rank` | INT64 | Node rank | not profiled | not profiled | — | nullable |
| `nothing_named` | STRING | From the name: nothing named. | not profiled | not profiled | — | nullable |
| `label_value` | STRING | From the name: label value. | not profiled | not profiled | — | nullable |
| `label_name` | STRING | Label name | not profiled | not profiled | — | nullable |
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

- Switched off (enabled: false): the labeling engine task `msg_types` is switched off (outside Segment R scope), so `msg_types_v3` will not exist.
- The engine task is switched off: `labeling/msg_types/spec.yaml` says `Legacy message labeling is outside Segment R scope; database access is disabled.` The engine cannot make `msg_types_v3`, so this build has nothing to read.
- The input is outside `persona_labeling_campaign`: `pipeline/specs.py` maps `legacy.msg_types_v3` to `wmt-rev-cdi-prod.campaign_labels.msg_types_v3`.
- The engine writes into `campaign_labels`, the dataset of the `labels` layer, and this level 1 table reads it. The engine table is a source written outside the pipeline (like a raw copy), not a pipeline label table, but the layer rule cannot see that.
- Labels describe campaign or message text, which exists before the first send, but they were made later (`label_run_date`). Whether a label may describe sends before its run day is an owner question (the same one as for `campaign_sends@6`).
- The columns differ from versions 1 and 2 (wide layout, one row per message). This version keeps the engine's long layout.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `message_id` | SYN-MESS-1 | SYN-MESS-2 | SYN-MESS-3 |
| `label_version` | syn_label_versio_1 | syn_label_versio_2 | syn_label_versio_3 |
| `label_level` | syn_label_level_1 | syn_label_level_2 | syn_label_level_3 |
| `node_rank` | 1 | 3 | 0 |
| `nothing_named` | syn_nothing_name_1 | syn_nothing_name_2 | syn_nothing_name_3 |
| `label_value` | syn_label_value_1 | syn_label_value_2 | syn_label_value_3 |
| `label_name` | syn_label_name_1 | syn_label_name_2 | syn_label_name_3 |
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
