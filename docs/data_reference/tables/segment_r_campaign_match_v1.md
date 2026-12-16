# wmt-rev-cdi-prod.campaign_raw.segment_r_campaign_match_v1

- **Logical names:** `segment_r_campaign_match@1`
- **Layer/status:** raw / migrated_copy_only; BigQuery: **CLONE**.
- **What a row means:** One row for each pair of a Segment R segment and a batch campaign found by their coded names: how strong the match is (`level`, `level_rank`, `confidence`), the gap in days between the segment and the campaign, and several yes/no checks.
- **Declared grain:** segment_id, campaign_name. This is not a uniqueness test.
- **Partition / cluster:** campaign_start / campaign_name, segment_name.
- **Coverage:** 2025-11-04 to 2026-11-23, daily (distinct values of `campaign_start`). Gaps: days with no row: 81 gap(s): 2025-11-05 to 2025-11-12 missing; 2025-11-14 to 2025-11-15 missing; 2025-11-19 to 2025-11-23 missing; 2025-11-25 to 2025-11-27 missing; 2025-11-29 to 2025-11-29 missing; 2025-12-03 to 2025-12-03 missing; 2025-12-19 to 2025-12-19 missing; 2025-12-24 to 2025-12-25 missing; plus 73 more gaps (this is an event date in a small table, so a day with no row is normal, not missing data).
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 1,655 rows, 477.9 KB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/segment_r_campaign_match/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2025-11-04 (column `campaign_start`) |
| Last date | 2026-11-23 |
| Cadence | daily (distinct values of `campaign_start`) |
| Gaps | days with no row: 81 gap(s): 2025-11-05 to 2025-11-12 missing; 2025-11-14 to 2025-11-15 missing; 2025-11-19 to 2025-11-23 missing; 2025-11-25 to 2025-11-27 missing; 2025-11-29 to 2025-11-29 missing; 2025-12-03 to 2025-12-03 missing; 2025-12-19 to 2025-12-19 missing; 2025-12-24 to 2025-12-25 missing; plus 73 more gaps (this is an event date in a small table, so a day with no row is normal, not missing data) |
| Size of the date range | 243 distinct dates; about 1,700 rows; NULL dates in 0 rows |
| Other date columns |  Table is partitioned by month (13 monthly partitions, 2025-11 to 2026-11); dates below are day values inside them. |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | aggregate query job 16c5d76b-6157-4f26-95cf-c5c4444e4478 |

## Lineage

BigQuery description: "segment_campaign_match_v1: Segment R segments matched to CRM batch campaigns by name (seg-campaign-match). Rules: docs/campaign_program/SEGMENT_MATCH.md. Matches are by name, not by an id."

- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.segment_campaign_match_v1](segment_campaign_match_v1.md).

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
| `is_within_guardrail` | BOOL | This indicates whether the campaign match gap falls within the permitted guardrail. | not profiled | not profiled | — | nullable |
| `in_cover` | BOOL | campaign started on or after the first day the segment archive covers | not profiled | not profiled | — | nullable |
| `export_proof` | BOOL | a completed Braze export of the segment 0..7 days before the campaign start (extra proof, not a rule) | not profiled | not profiled | — | nullable |
| `size_ratio` | FLOAT64 | per segment: sends of all its matched campaigns / last Braze export size; NULL if unknown | not profiled | not profiled | — | nullable |
| `goal_conflict` | BOOL | fuzzy levels: RET vs REA vs ACQ words differ (such pairs are already dropped at L5-L7) | not profiled | not profiled | — | nullable |
| `not_exact_word` | BOOL | fuzzy levels: the name words are similar but not equal | not profiled | not profiled | — | nullable |
| `snapshot_date` | DATE | campaign snapshot the run read | not profiled | not profiled | — | nullable |
| `run_date` | DATE | Run date | not profiled | not profiled | — | nullable |
| `code_version` | STRING | hash of the segments package sources and the segment_match settings | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated v1 table is not replaced.
- Matches are by name, not by an id. 1,655 pairs for 880 campaigns, so one campaign can have several segments; `raw.segment_r_campaign_match_best` keeps the strongest.
- Old column `guardrail_ok` is `is_within_guardrail` here.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `segment_id` | syn_segment_id_1 | syn_segment_id_2 | syn_segment_id_3 |
| `segment_name` | syn_segment_name_1 | syn_segment_name_2 | syn_segment_name_3 |
| `segment_created` | 2026-11-23 | 2026-11-14 | 2026-10-14 |
| `segment_creator` | syn_segment_crea_1 | syn_segment_crea_2 | syn_segment_crea_3 |
| `campaign_name` | syn_campaign_nam_1 | syn_campaign_nam_2 | syn_campaign_nam_3 |
| `message_ids` | [] | [] | [] |
| `channel` | OG | DOTCOM | STORE |
| `campaign_start` | 2026-11-23 | 2026-11-14 | 2026-10-14 |
| `real_first_send` | 2026-11-23 | 2026-11-14 | 2026-10-14 |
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
| `snapshot_date` | 2026-11-23 | 2026-11-14 | 2026-10-14 |
| `run_date` | 2026-11-23 | 2026-11-14 | 2026-10-14 |
| `code_version` | syn_code_version_1 | syn_code_version_2 | syn_code_version_3 |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
