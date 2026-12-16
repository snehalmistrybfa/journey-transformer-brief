# wmt-rev-cdi-prod.campaign_raw.segment_r_campaign_match_best_v1

- **Logical names:** `segment_r_campaign_match_best@1`
- **Layer/status:** raw / slice_versioned; BigQuery: **Not listed in current metadata**.
- **What a row means:** One row for each Segment R campaign: the one Segment R segment that best matches it.
- **Declared grain:** campaign_name. This is not a uniqueness test.
- **Partition / cluster:** — / campaign_name (spec).
- **Coverage:** 2025-11-01 to 2026-11-30, planned window in spec.yaml; not built in BigQuery. Gaps: unknown (not built).
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** not in BigQuery yet (checked in `__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, 2026-12-16).
- **Spec:** `tables/raw/segment_r_campaign_match_best/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2025-11-01 (column `none`) |
| Last date | 2026-11-30 |
| Cadence | planned window in spec.yaml; not built in BigQuery |
| Gaps | unknown (not built) |
| Size of the date range | none |
| Other date columns | none |
| Known lag | 1 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | not in BigQuery yet |
| Last changed in BigQuery | not in BigQuery yet |
| Evidence | spec.yaml window |

## Lineage

- Spec input `raw.segment_r_campaign_match@1`. Lookback 0 days; known_from not set.

## Columns

Schema source: final SELECT of `tables/raw/segment_r_campaign_match_best/build.sql` (table not in BigQuery yet; types guessed from the same column name elsewhere, else from the name). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `segment_id` | STRING | Segment id | not profiled | not profiled | — | nullable |
| `segment_name` | STRING | Segment name | not profiled | not profiled | — | nullable |
| `segment_created` | DATE | Segment created | not profiled | not profiled | — | nullable |
| `segment_creator` | STRING | Segment creator | not profiled | not profiled | — | nullable |
| `campaign_name` | STRING | Campaign name | not profiled | not profiled | — | nullable |
| `message_ids` | ARRAY<STRING> | Message ids | not profiled | not profiled | — | nullable |
| `channel` | STRING | vehicle: eml or push | not profiled | not profiled | — | nullable |
| `campaign_start` | DATE | Campaign start | not profiled | not profiled | — | nullable |
| `real_first_send` | DATE | Real first send | not profiled | not profiled | — | nullable |
| `level` | STRING | Level | not profiled | not profiled | — | nullable |
| `level_rank` | INT64 | Level rank | not profiled | not profiled | — | nullable |
| `confidence` | STRING | Confidence | not profiled | not profiled | — | nullable |
| `gap_days` | INT64 | Gap days | not profiled | not profiled | — | nullable |
| `gap_name_date_days` | INT64 | Gap name date days | not profiled | not profiled | — | nullable |
| `gap_real_send_days` | INT64 | Gap real send days | not profiled | not profiled | — | nullable |
| `is_within_guardrail` | BOOL | This indicates whether the campaign match gap falls within the permitted guardrail. | not profiled | not profiled | — | nullable |
| `in_cover` | BOOL | In cover | not profiled | not profiled | — | nullable |
| `export_proof` | BOOL | Export proof | not profiled | not profiled | — | nullable |
| `size_ratio` | FLOAT64 | Size ratio | not profiled | not profiled | — | nullable |
| `goal_conflict` | BOOL | Goal conflict | not profiled | not profiled | — | nullable |
| `not_exact_word` | BOOL | Not exact word | not profiled | not profiled | — | nullable |
| `snapshot_date` | DATE | The date of the snapshot used for the customer score record. | not profiled | not profiled | — | nullable |
| `run_date` | DATE | Run date | not profiled | not profiled | — | nullable |
| `code_version` | STRING | Code version | not profiled | not profiled | — | nullable |
| `segment_count` | INT64 | This is the count of campaign or audience segments represented by the record. | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it (raw reading raw, unpartitioned table) and the owner decides whether this stays a view or becomes a table.
- The old object is a VIEW (segment_campaign_match_best_v1). The pipeline writes tables, so this folder builds the same query into a table. The migration could not create the view in campaign_raw (the wrapper refused a column description), so the name is free today.
- The match table is read as it is today. It holds 1,655 pairs for 880 campaigns, found by name; matches are by name, not by an id.
- Column renames from the old view: guardrail_ok is now is_within_guardrail, n_segments is now segment_count (the names the migrated tables use).

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `segment_id` | syn_segment_id_1 | syn_segment_id_2 | syn_segment_id_3 |
| `segment_name` | syn_segment_name_1 | syn_segment_name_2 | syn_segment_name_3 |
| `segment_created` | 2026-11-30 | 2026-11-21 | 2026-10-21 |
| `segment_creator` | syn_segment_crea_1 | syn_segment_crea_2 | syn_segment_crea_3 |
| `campaign_name` | syn_campaign_nam_1 | syn_campaign_nam_2 | syn_campaign_nam_3 |
| `message_ids` | [] | [] | [] |
| `channel` | OG | DOTCOM | STORE |
| `campaign_start` | 2026-11-30 | 2026-11-21 | 2026-10-21 |
| `real_first_send` | 2026-11-30 | 2026-11-21 | 2026-10-21 |
| `level` | syn_level_1 | syn_level_2 | syn_level_3 |
| `level_rank` | 1 | 3 | 0 |
| `confidence` | syn_confidence_1 | syn_confidence_2 | syn_confidence_3 |
| `gap_days` | 1 | 3 | 0 |
| `gap_name_date_days` | 1 | 3 | 0 |
| `gap_real_send_days` | 1 | 3 | 0 |
| `is_within_guardrail` | true | false | false |
| `in_cover` | true | false | false |
| `export_proof` | true | false | false |
| `size_ratio` | 12.48 | 3.97 | 0.0 |
| `goal_conflict` | true | false | false |
| `not_exact_word` | true | false | false |
| `snapshot_date` | 2026-11-30 | 2026-11-21 | 2026-10-21 |
| `run_date` | 2026-11-30 | 2026-11-21 | 2026-10-21 |
| `code_version` | syn_code_version_1 | syn_code_version_2 | syn_code_version_3 |
| `segment_count` | 1 | 3 | 0 |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
