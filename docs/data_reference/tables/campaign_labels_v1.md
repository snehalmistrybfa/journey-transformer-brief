# wmt-rev-cdi-prod.campaign_labels.campaign_labels_v1

- **Logical names:** `legacy.campaign_labels_v1`
- **Layer/status:** — / —; BigQuery: **BASE TABLE**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** run_date / item_id.
- **Coverage:** 2026-12-13 to 2026-12-13, one date only (partition IDs). Gaps: not applicable (one date).
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 2,684 rows, 345.4 KB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2026-12-13 (column `run_date`) |
| Last date | 2026-12-13 |
| Cadence | one date only (partition IDs) |
| Gaps | not applicable (one date) |
| Size of the date range | 1 partitions |
| Other date columns | none |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 09fad5c5-7605-469b-ac1c-5fa88d0185c4) |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_features_level_1.campaign_department_category_v3](campaign_department_category_v3.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `task` | STRING | From the name: task. | not profiled | not profiled | — | nullable |
| `label_version` | STRING | Label version | not profiled | not profiled | — | nullable |
| `item_id` | STRING | From the name: item id. | not profiled | not profiled | — | nullable, cluster column 1 |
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
| `run_date` | DATE | Run date | not profiled | not profiled | — | nullable, partition column |
| `trust` | STRING | From the name: trust. | not profiled | not profiled | — | nullable |
| `created_ts` | TIMESTAMP | Created timestamp | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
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
| `run_date` | 2026-12-13 | 2026-12-13 | 2026-12-13 |
| `trust` | syn_trust_1 | syn_trust_2 | syn_trust_3 |
| `created_ts` | 2026-12-13 10:10:00 | 2026-12-13 10:11:00 | 2026-12-13 10:12:00 |

## Evidence

- TABLES: `5f917853-50ea-4981-a07a-d681441cabcb` (dataset metadata query).
- COLUMNS: `f9617b23-b6bb-466a-b584-b0b4a49e0beb` (dataset metadata query).
- COLUMN_FIELD_PATHS: `2a8607c4-504e-4d7f-a0eb-69fcccc64375` (dataset metadata query).
- TABLE_OPTIONS: `9e6f4d0e-49a0-4f57-9730-2e1c041bd682` (dataset metadata query).
- PARTITIONS: `69c39ba8-feb3-413b-b096-ec884b0698a0` (dataset metadata query).
- VIEWS: `805fcfc8-4995-4e28-9d6b-eccf8f7f855f` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
