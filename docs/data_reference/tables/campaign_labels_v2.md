# wmt-rev-cdi-prod.campaign_features_level_2.campaign_labels_v2

- **Logical names:** `campaign_labels@2`, `features.level_2.campaign_labels@2`
- **Layer/status:** features.level_2 / slice_versioned; BigQuery: **Not listed in current metadata**.
- **What a row means:** Department, campaign type and catch-all labels of each Segment R campaign on every as-of date its setup text is known: the answers of two LLM labelers (Sol and GPT-5.2, prompt v4) merged by the D1 rules, with a confidence score, a trust mark and one marker row where nothing was named.
- **Declared grain:** as_of_date, campaign_id, level, node_rank. This is not a uniqueness test.
- **Partition / cluster:** as_of_date (spec) / campaign_id (spec).
- **Coverage:** not built in BigQuery yet to not built in BigQuery yet, not built. Gaps: not applicable.
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** not in BigQuery yet (checked in `__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, 2026-12-16).
- **Spec:** `tables/features/level_2/campaign_labels_v2/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | not built in BigQuery yet (column `as_of_date`) |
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

- Spec input `raw.campaign_setup_text@1`. Lookback 0 days; known_from not set.
- Spec input `features.level_1.category_hierarchy@1`. Lookback 0 days; known_from not set.
- Upstream: [wmt-rev-cdi-prod.campaign_features_level_1.category_hierarchy_v1](category_hierarchy_v1.md).
- Upstream: [wmt-rev-cdi-prod.campaign_raw.campaign_setup_text_v1](campaign_setup_text_v1.md).

## Columns

Schema source: final SELECT of `tables/features/level_2/campaign_labels_v2/fanout.sql` (table not in BigQuery yet; types guessed from the same column name elsewhere). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `as_of_date` | DATE | From the name: as of date. | not profiled | not profiled | — | nullable |
| `campaign_id` | INT64 | This identifies the campaign associated with the record. | not profiled | not profiled | — | nullable |
| `task` | STRING | From the name: task. | not profiled | not profiled | — | nullable |
| `label_version` | STRING | Label version | not profiled | not profiled | — | nullable |
| `item_id` | STRING | From the name: item id. | not profiled | not profiled | — | nullable |
| `level` | STRING | Level | not profiled | not profiled | — | nullable |
| `node_id` | STRING | Node id | not profiled | not profiled | — | nullable |
| `node_name` | STRING | Node name | not profiled | not profiled | — | nullable |
| `parent_node_id` | STRING | Parent node id | not profiled | not profiled | — | nullable |
| `node_rank` | INT64 | Node rank | not profiled | not profiled | — | nullable |
| `is_primary` | BOOL | Is primary | not profiled | not profiled | — | nullable |
| `node_weight` | FLOAT64 | Node weight | not profiled | not profiled | — | nullable |
| `evidence_quote` | STRING | Evidence quote | not profiled | not profiled | — | nullable |
| `confidence` | STRING | Confidence | not profiled | not profiled | — | nullable |
| `match_source` | STRING | Match source | not profiled | not profiled | — | nullable |
| `labeler` | STRING | From the name: labeler. | not profiled | not profiled | — | nullable |
| `prompt_version` | STRING | Prompt version | not profiled | not profiled | — | nullable |
| `is_hard_flag` | BOOL | From the name: is hard flag. | not profiled | not profiled | — | nullable |
| `trust` | STRING | From the name: trust. | not profiled | not profiled | — | nullable |
| `confidence_score` | FLOAT64 | From the name: confidence score. | not profiled | not profiled | — | nullable |
| `text_hash` | STRING | From the name: text hash. | not profiled | not profiled | — | nullable |
| `labelers_used` | STRING | From the name: labelers used. | not profiled | not profiled | — | nullable |
| `max_input_known_date` | DATE | From the name: max input known date. | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the Python-step hook (job P-A) is merged and the first real load (job L5 of the labels design) has imported the paid answers; test mode only until then.
- known_from rule (labels design D4, section 1): a label is known from the as-of date of the setup text it came from, not from the day the LLM ran, so `max_input_known_date = as_of_date`. A campaign has rows on an as-of date only when the setup text has it on that date.
- A label made in December can describe a September send: it is a fixed, versioned function of text that existed before the send (model, prompt version and taxonomy are in the answer key). No outcome reaches the prompt (the task's `forbidden_columns`). What leaks is design-time knowledge only (better prompts, model knowledge after the send), the same for every send. The taxonomy is today's, not the one of the send day.
- `trust = 'confirmed'` means Sol and GPT-5.2 made the same department their main pick. Both are OpenAI-family models that read the same Luna summary, so this is not two independent votes (DECISIONS 2026-12-14). Claude answers are stored as the outside check and never merged.
- Only the department, campaign type and catch-all levels are written (task `output.levels`). Category, subcategory and brand stay in the answer store.
- D1's row checks (`verify_rows`: allowed ids, quotes in the text, weights add to 1, one primary, ranks 1..n, parent rows) and a coverage check (every campaign of the window has rows) run inside the step before anything is staged; a failure is StepFatal. The per-date checks of the design (every campaign of the setup text has rows on each day; the confirmed count per day never falls) are not runner checks yet (pipeline deliverable 7d).
- What the table labels with (voters in tie-break order, references, replicates, merge options) is in `label_output.yaml`, not in this spec: build_hash covers the bytes of assets but only a fixed list of spec fields, so the file is listed in `assets`. The step refuses a `label_output` block written in the spec.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `as_of_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `campaign_id` | SYN-CAMP-1 | SYN-CAMP-2 | SYN-CAMP-3 |
| `task` | syn_task_1 | syn_task_2 | syn_task_3 |
| `label_version` | syn_label_versio_1 | syn_label_versio_2 | syn_label_versio_3 |
| `item_id` | SYN-ITEM-1 | SYN-ITEM-2 | SYN-ITEM-3 |
| `level` | syn_level_1 | syn_level_2 | syn_level_3 |
| `node_id` | syn_node_id_1 | syn_node_id_2 | syn_node_id_3 |
| `node_name` | syn_node_name_1 | syn_node_name_2 | syn_node_name_3 |
| `parent_node_id` | syn_parent_node__1 | syn_parent_node__2 | syn_parent_node__3 |
| `node_rank` | 1 | 3 | 0 |
| `is_primary` | true | false | false |
| `node_weight` | 12.48 | 3.97 | 0.0 |
| `evidence_quote` | syn_evidence_quo_1 | syn_evidence_quo_2 | syn_evidence_quo_3 |
| `confidence` | syn_confidence_1 | syn_confidence_2 | syn_confidence_3 |
| `match_source` | syn_match_source_1 | syn_match_source_2 | syn_match_source_3 |
| `labeler` | syn_labeler_1 | syn_labeler_2 | syn_labeler_3 |
| `prompt_version` | syn_prompt_versi_1 | syn_prompt_versi_2 | syn_prompt_versi_3 |
| `is_hard_flag` | true | false | false |
| `trust` | syn_trust_1 | syn_trust_2 | syn_trust_3 |
| `confidence_score` | 12.48 | 3.97 | 0.0 |
| `text_hash` | syn_text_hash_1 | syn_text_hash_2 | syn_text_hash_3 |
| `labelers_used` | syn_labelers_use_1 | syn_labelers_use_2 | syn_labelers_use_3 |
| `max_input_known_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |

## Evidence

- TABLES: `f25fdd9c-3b3e-4055-b627-64772fd82835` (dataset metadata query).
- COLUMNS: `b8ce7dd1-4de6-418b-ba8f-eaafc96ba518` (dataset metadata query).
- COLUMN_FIELD_PATHS: `282a95a4-7d4f-4a9c-bbc8-2c763a21b491` (dataset metadata query).
- TABLE_OPTIONS: `851501d4-2bb7-4a37-9b83-bfa45ce54045` (dataset metadata query).
- PARTITIONS: `cf7ff785-fdee-4fba-b2f2-4a8003399f3c` (dataset metadata query).
- VIEWS: `50bc1010-bb2f-4cb5-b58f-12dace6e5651` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
