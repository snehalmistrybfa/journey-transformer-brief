# wmt-rev-cdi-prod.persona_labeling_campaign.cce_camp_msg_type_labels_v2

- **Logical names:** `legacy.cce_camp_msg_type_labels_v2`
- **Layer/status:** — / —; BigQuery: **BASE TABLE**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2024-12-01 to 2026-10-18, daily (distinct values of `first_send`). Gaps: days with no row: 26 gap(s): 2025-05-30 to 2025-05-30 missing; 2025-07-18 to 2025-07-18 missing; 2025-08-13 to 2025-08-13 missing; 2025-10-11 to 2025-10-11 missing; 2025-10-31 to 2025-10-31 missing; 2025-12-24 to 2025-12-24 missing; 2025-12-29 to 2025-12-29 missing; 2025-12-31 to 2025-12-31 missing; plus 18 more gaps (this is an event date in a small table, so a day with no row is normal, not missing data).
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 9,005 rows, 2.0 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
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
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-12-12 |
| Last changed in BigQuery | 2026-12-12 |
| Evidence | aggregate query job b6076e09-46e6-43b5-a3d6-399fc0c94daa |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_features_level_1.campaign_sends_v6](campaign_sends_v6.md).
- Downstream: [wmt-rev-cdi-prod.campaign_features_level_1.message_types_v2](message_types_v2.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `message_id` | STRING | Braze message_id | not profiled | not profiled | — | nullable |
| `channel` | STRING | vehicle: eml or push | not profiled | not profiled | — | nullable |
| `camp_type` | STRING | This describes the type assigned to the campaign. | not profiled | not profiled | — | nullable |
| `wplus_subtype` | STRING | Walmart plus subtype | not profiled | not profiled | — | nullable |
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
| `after_0531` | BOOL | Whether the message had any send after the May cutoff. | not profiled | not profiled | — | nullable |
| `after_0831` | BOOL | Whether the message had any send after the August cutoff. | not profiled | not profiled | — | nullable |
| `is_post_cut_only_0531` | BOOL | Whether the message's first send was after the May cutoff. | not profiled | not profiled | — | nullable |
| `is_post_cut_only_0831` | BOOL | Whether the message's first send was after the August cutoff. | not profiled | not profiled | — | nullable |
| `label_model` | STRING | Label model | not profiled | not profiled | — | nullable |
| `label_run_date` | DATE | Label run date | not profiled | not profiled | — | nullable |
| `other_reason` | STRING | Other reason | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `message_id` | SYN-MESS-1 | SYN-MESS-2 | SYN-MESS-3 |
| `channel` | OG | DOTCOM | STORE |
| `camp_type` | syn_camp_type_1 | syn_camp_type_2 | syn_camp_type_3 |
| `wplus_subtype` | syn_wplus_subtyp_1 | syn_wplus_subtyp_2 | syn_wplus_subtyp_3 |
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
| `after_0531` | true | false | false |
| `after_0831` | true | false | false |
| `is_post_cut_only_0531` | true | false | false |
| `is_post_cut_only_0831` | true | false | false |
| `label_model` | syn_label_model_1 | syn_label_model_2 | syn_label_model_3 |
| `label_run_date` | 2026-10-18 | 2026-10-09 | 2026-09-08 |
| `other_reason` | syn_other_reason_1 | syn_other_reason_2 | syn_other_reason_3 |

## Evidence

- TABLES: `773b42e7-d16d-4516-8f60-ab1ab2ac089d` (dataset metadata query).
- COLUMNS: `6803b089-5f44-4930-9fc0-9d16f6553e18` (dataset metadata query).
- COLUMN_FIELD_PATHS: `5c8cb28c-f1fd-4a5f-a393-5cb5db1cf073` (dataset metadata query).
- TABLE_OPTIONS: `2ead557b-3918-4f32-8cf4-59276b76599e` (dataset metadata query).
- PARTITIONS: `1fbce3ed-5d49-49c9-be88-5331e9283eb5` (dataset metadata query).
- VIEWS: `73ef7705-e502-461b-858d-0e2dd8c2d81a` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
