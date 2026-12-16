# wmt-rev-cdi-prod.campaign_features_level_1.message_types_v2

- **Logical names:** `message_types@2`
- **Layer/status:** features.level_1 / migrated_copy_only; BigQuery: **CLONE**.
- **What a row means:** Version 1 with a patch: 1,810 campaign messages were looked at again by `gpt-6.2-sol`. 100 of them changed type (29 `other` to `department`, 27 `other` to `deals_and_event`, 44 `multi_department_deal` to `department`; job report).
- **Declared grain:** message_id. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2024-12-01 to 2026-10-18, daily (distinct values of `first_send`). Gaps: days with no row: 26 gap(s): 2025-05-30 to 2025-05-30 missing; 2025-07-18 to 2025-07-18 missing; 2025-08-13 to 2025-08-13 missing; 2025-10-11 to 2025-10-11 missing; 2025-10-31 to 2025-10-31 missing; 2025-12-24 to 2025-12-24 missing; 2025-12-29 to 2025-12-29 missing; 2025-12-31 to 2025-12-31 missing; plus 18 more gaps (this is an event date in a small table, so a day with no row is normal, not missing data).
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 9,005 rows, 2.0 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/features/level_1/message_types_v2/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2024-12-01 (column `first_send`) |
| Last date | 2026-10-18 |
| Cadence | daily (distinct values of `first_send`) |
| Gaps | days with no row: 26 gap(s): 2025-05-30 to 2025-05-30 missing; 2025-07-18 to 2025-07-18 missing; 2025-08-13 to 2025-08-13 missing; 2025-10-11 to 2025-10-11 missing; 2025-10-31 to 2025-10-31 missing; 2025-12-24 to 2025-12-24 missing; 2025-12-29 to 2025-12-29 missing; 2025-12-31 to 2025-12-31 missing; plus 18 more gaps (this is an event date in a small table, so a day with no row is normal, not missing data) |
| Size of the date range | 659 distinct dates; about 9,000 rows; NULL dates in 0 rows |
| Other date columns | `last_send` runs 2024-12-01 to 2026-10-18; `label_run_date` runs 2026-12-12 to 2026-12-12 |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | aggregate query job 99c3c911-844f-4ab4-bbe6-b16b7dc1f759 |

## Lineage

BigQuery description: "Model-made message types; reliability open (ruling 8)."

- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.cce_camp_msg_type_labels_v2](cce_camp_msg_type_labels_v2.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `message_id` | STRING | Braze message_id | not profiled | not profiled | — | nullable |
| `channel` | STRING | vehicle: eml or push | not profiled | not profiled | — | nullable |
| `campaign_type` | STRING | This describes the type assigned to the campaign. | not profiled | not profiled | — | nullable |
| `walmart_plus_subtype` | STRING | Walmart plus subtype | not profiled | not profiled | — | nullable |
| `is_seasonal_event` | BOOL | Is seasonal event | not profiled | not profiled | — | nullable |
| `outcome_level` | STRING | Outcome level | not profiled | not profiled | — | nullable |
| `confidence` | STRING | Confidence | not profiled | not profiled | — | nullable |
| `evidence` | STRING | Evidence | not profiled | not profiled | — | nullable |
| `tag_sources_used` | STRING | Tag sources used | not profiled | not profiled | — | nullable |
| `text_sources` | STRING | Text sources | not profiled | not profiled | — | nullable |
| `first_send` | DATE | First send | not profiled | not profiled | — | nullable |
| `last_send` | DATE | Last send | not profiled | not profiled | — | nullable |
| `label_source` | STRING | Label source | not profiled | not profiled | — | nullable |
| `untyped_reason` | STRING | Untyped reason | not profiled | not profiled | — | nullable |
| `has_send_after_may_cutoff` | BOOL | Whether the message had any send after the May cutoff. | not profiled | not profiled | — | nullable |
| `has_send_after_august_cutoff` | BOOL | Whether the message had any send after the August cutoff. | not profiled | not profiled | — | nullable |
| `is_first_send_after_may_cutoff` | BOOL | Whether the message's first send was after the May cutoff. | not profiled | not profiled | — | nullable |
| `is_first_send_after_august_cutoff` | BOOL | Whether the message's first send was after the August cutoff. | not profiled | not profiled | — | nullable |
| `label_model` | STRING | Label model | not profiled | not profiled | — | nullable |
| `label_run_date` | DATE | Label run date | not profiled | not profiled | — | nullable |
| `other_reason` | STRING | Other reason | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false): a copy-only table; the runner never writes it and the migrated table is not replaced.
- Model-made message types; reliability open (ruling 8). The table description of version 1 says it includes health lines in the campaign taxonomy.
- Messages last sent after 2026-05-31 were typed from the message name and the May email text only (job report). `tag_sources_used` and `text_sources` hold the same text (the builder copies one into the other).
- 794 messages have no allowed text: `campaign_type` is empty and `untyped_reason` is `no_allowed_text` (builder check and job report).
- Grain `message_id` was checked by the old build (9,005 rows, 9,005 different ids, as the builder requires). The migrated table was not checked for repeats here.
- The old query reads the live old version 1 table and fails if any patched row differs from it, so it can only be replayed against the same version 1 values. It writes 2026-12-12 and the counts 9,005, 794 and 1,810 in the code. In this repository the input would be named by its old name (`legacy.cce_camp_msg_type_labels_v1`), because it is a level 1 table of this batch; nothing is built, so no input is declared.
- 1,432 messages changed in any column, including reason-only changes (job report); only 100 changed their type. Not recounted in the migrated table.
- The Sol answers came from the campaign-message metadata export, not from recipient-level sends (job report).
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `message_id` | SYN-MESS-1 | SYN-MESS-2 | SYN-MESS-3 |
| `channel` | OG | DOTCOM | STORE |
| `campaign_type` | department | deals_only | walmart_plus |
| `walmart_plus_subtype` | syn_walmart_plus_1 | syn_walmart_plus_2 | syn_walmart_plus_3 |
| `is_seasonal_event` | true | false | false |
| `outcome_level` | syn_outcome_leve_1 | syn_outcome_leve_2 | syn_outcome_leve_3 |
| `confidence` | syn_confidence_1 | syn_confidence_2 | syn_confidence_3 |
| `evidence` | syn_evidence_1 | syn_evidence_2 | syn_evidence_3 |
| `tag_sources_used` | syn_tag_sources__1 | syn_tag_sources__2 | syn_tag_sources__3 |
| `text_sources` | syn_text_sources_1 | syn_text_sources_2 | syn_text_sources_3 |
| `first_send` | 2026-10-18 | 2026-10-09 | 2026-09-08 |
| `last_send` | 2026-10-18 | 2026-10-09 | 2026-09-08 |
| `label_source` | syn_label_source_1 | syn_label_source_2 | syn_label_source_3 |
| `untyped_reason` | syn_untyped_reas_1 | syn_untyped_reas_2 | syn_untyped_reas_3 |
| `has_send_after_may_cutoff` | true | false | false |
| `has_send_after_august_cutoff` | true | false | false |
| `is_first_send_after_may_cutoff` | true | false | false |
| `is_first_send_after_august_cutoff` | true | false | false |
| `label_model` | syn_label_model_1 | syn_label_model_2 | syn_label_model_3 |
| `label_run_date` | 2026-10-18 | 2026-10-09 | 2026-09-08 |
| `other_reason` | syn_other_reason_1 | syn_other_reason_2 | syn_other_reason_3 |

## Evidence

- TABLES: `4c9d50ad-e164-4cfb-842f-e001439ffab7` (dataset metadata query).
- COLUMNS: `3b09b2ef-a05f-43d7-ab5d-121ad657bf6f` (dataset metadata query).
- COLUMN_FIELD_PATHS: `7f93efb6-97db-4c65-9cad-bdc3ed80ee36` (dataset metadata query).
- TABLE_OPTIONS: `776804fe-79ec-42c8-95a4-8ac5c3a0f002` (dataset metadata query).
- PARTITIONS: `d9656a29-137a-4f55-a6ee-d3a45d05e13c` (dataset metadata query).
- VIEWS: `cb209182-63b2-4c23-bae2-b76d783fca57` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
