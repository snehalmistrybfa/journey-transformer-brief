# wmt-rev-cdi-prod.persona_labeling_campaign.segment_campaign_match_v1

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2025-11-01 to 2026-11-01, monthly partitions (partition IDs). Gaps: none (no missing month between first and last).
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 1,655 rows, 477.9 KB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2025-11-01 (column `campaign_start`) |
| Last date | 2026-11-01 |
| Cadence | monthly partitions (partition IDs) |
| Gaps | none (no missing month between first and last) |
| Size of the date range | 13 partitions |
| Other date columns | none |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-11-19 |
| Last changed in BigQuery | 2026-11-19 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 62a2e7e7-8ebc-4b5a-9733-70e69c6ef34d) |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_raw.segment_r_campaign_match_v1](segment_r_campaign_match_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `segment_id` | STRING | Segment R id (name::version) | not profiled | not profiled | — | nullable |
| `segment_name` | STRING | Segment name | not profiled | not profiled | — | nullable, cluster column 2 |
| `segment_created` | DATE | Segment created | not profiled | not profiled | — | nullable |
| `segment_creator` | STRING | Segment creator | not profiled | not profiled | — | nullable |
| `campaign_name` | STRING | Campaign name | not profiled | not profiled | — | nullable, cluster column 1 |
| `message_ids` | ARRAY<STRING> | Message ids | not profiled | not profiled | — | not null |
| `channel` | STRING | vehicle: eml or push | not profiled | not profiled | — | nullable |
| `campaign_start` | DATE | Campaign start | not profiled | not profiled | — | nullable, partition column |
| `real_first_send` | DATE | first real send from the message tables / crm_activity_slim, else the campaign-level date | not profiled | not profiled | — | nullable |
| `level` | STRING | L1 exact, L2/L3 full form, L4/L4b short form, L5/L6 fuzzy name word + date window, L7 no channel, LM monthly list | not profiled | not profiled | — | nullable |
| `level_rank` | INT64 | 1 = strongest level (L1 L2 L3 L4 L4b L5 LM L6 L7) | not profiled | not profiled | — | nullable |
| `confidence` | STRING | sure, high, medium, lower or weak | not profiled | not profiled | — | nullable |
| `gap_days` | INT64 | campaign_start minus segment_created | not profiled | not profiled | — | nullable |
| `gap_name_date_days` | INT64 | date in the segment name minus segment_created | not profiled | not profiled | — | nullable |
| `gap_real_send_days` | INT64 | real_first_send minus segment_created | not profiled | not profiled | — | nullable |
| `guardrail_ok` | BOOL | gap_days inside the 0..30 day guardrail | not profiled | not profiled | — | nullable |
| `in_cover` | BOOL | campaign started on or after the first day the segment archive covers | not profiled | not profiled | — | nullable |
| `export_proof` | BOOL | a completed Braze export of the segment 0..7 days before the campaign start (extra proof, not a rule) | not profiled | not profiled | — | nullable |
| `size_ratio` | FLOAT64 | per segment: sends of all its matched campaigns / last Braze export size; NULL if unknown | not profiled | not profiled | — | nullable |
| `goal_conflict` | BOOL | fuzzy levels: RET vs REA vs ACQ words differ (such pairs are already dropped at L5-L7) | not profiled | not profiled | — | nullable |
| `not_exact_word` | BOOL | fuzzy levels: the name words are similar but not equal | not profiled | not profiled | — | nullable |
| `snapshot_date` | DATE | campaign snapshot the run read | not profiled | not profiled | — | nullable |
| `run_date` | DATE | Run date | not profiled | not profiled | — | nullable |
| `code_version` | STRING | hash of the segments package sources and the segment_match settings | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `segment_id` | syn_segment_id_1 | syn_segment_id_2 | syn_segment_id_3 |
| `segment_name` | syn_segment_name_1 | syn_segment_name_2 | syn_segment_name_3 |
| `segment_created` | 2026-11-01 | 2026-10-23 | 2026-09-22 |
| `segment_creator` | syn_segment_crea_1 | syn_segment_crea_2 | syn_segment_crea_3 |
| `campaign_name` | syn_campaign_nam_1 | syn_campaign_nam_2 | syn_campaign_nam_3 |
| `message_ids` | [] | [] | [] |
| `channel` | OG | DOTCOM | STORE |
| `campaign_start` | 2026-11-01 | 2026-10-23 | 2026-09-22 |
| `real_first_send` | 2026-11-01 | 2026-10-23 | 2026-09-22 |
| `level` | syn_level_1 | syn_level_2 | syn_level_3 |
| `level_rank` | 1 | 3 | 0 |
| `confidence` | syn_confidence_1 | syn_confidence_2 | syn_confidence_3 |
| `gap_days` | 1 | 3 | 0 |
| `gap_name_date_days` | 1 | 3 | 0 |
| `gap_real_send_days` | 1 | 3 | 0 |
| `guardrail_ok` | true | false | false |
| `in_cover` | true | false | false |
| `export_proof` | true | false | false |
| `size_ratio` | 12.48 | 3.97 | 0.0 |
| `goal_conflict` | true | false | false |
| `not_exact_word` | true | false | false |
| `snapshot_date` | 2026-11-01 | 2026-10-23 | 2026-09-22 |
| `run_date` | 2026-11-01 | 2026-10-23 | 2026-09-22 |
| `code_version` | syn_code_version_1 | syn_code_version_2 | syn_code_version_3 |

## Evidence

- TABLES: `773b42e7-d16d-4516-8f60-ab1ab2ac089d` (dataset metadata query).
- COLUMNS: `6803b089-5f44-4930-9fc0-9d16f6553e18` (dataset metadata query).
- COLUMN_FIELD_PATHS: `5c8cb28c-f1fd-4a5f-a393-5cb5db1cf073` (dataset metadata query).
- TABLE_OPTIONS: `2ead557b-3918-4f32-8cf4-59276b76599e` (dataset metadata query).
- PARTITIONS: `1fbce3ed-5d49-49c9-be88-5331e9283eb5` (dataset metadata query).
- VIEWS: `73ef7705-e502-461b-858d-0e2dd8c2d81a` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
