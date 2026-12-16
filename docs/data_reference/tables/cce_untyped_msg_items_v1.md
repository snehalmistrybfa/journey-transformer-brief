# wmt-rev-cdi-prod.persona_labeling_campaign.cce_untyped_msg_items_v1

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2024-12-01 to 2026-10-18, daily (distinct values of `first_send`). Gaps: days with no row: 26 gap(s): 2025-05-30 to 2025-05-30 missing; 2025-07-18 to 2025-07-18 missing; 2025-08-13 to 2025-08-13 missing; 2025-10-11 to 2025-10-11 missing; 2025-10-31 to 2025-10-31 missing; 2025-12-24 to 2025-12-24 missing; 2025-12-29 to 2025-12-29 missing; 2025-12-31 to 2025-12-31 missing; plus 18 more gaps (this is an event date in a small table, so a day with no row is normal, not missing data).
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 9,005 rows, 4.6 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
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
| Other date columns | `last_send` runs 2024-12-01 to 2026-10-18 |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-12-12 |
| Last changed in BigQuery | 2026-12-12 |
| Evidence | aggregate query job d5e8f180-fe58-476a-a85d-92b382f1b19c |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_features_level_1.untyped_message_items_v1](untyped_message_items_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `message_id` | STRING | Braze message_id | not profiled | not profiled | — | nullable |
| `channel` | STRING | vehicle: eml or push | not profiled | not profiled | — | nullable |
| `n_channels` | INT64 | The value counts the channels associated with the campaign or message. | not profiled | not profiled | — | nullable |
| `send_rows` | INT64 | push: one per device; 2025-12-02 and 2026-02-01 are double loads | not profiled | not profiled | — | nullable |
| `first_send` | DATE | First send | not profiled | not profiled | — | nullable |
| `last_send` | DATE | Last send | not profiled | not profiled | — | nullable |
| `name` | STRING | Name | not profiled | not profiled | — | nullable |
| `push_alert` | STRING | Push alert | not profiled | not profiled | — | nullable |
| `email_subject` | STRING | Email subject | not profiled | not profiled | — | nullable |
| `email_preheader` | STRING | Email preheader | not profiled | not profiled | — | nullable |
| `email_body_text` | STRING | Email body text | not profiled | not profiled | — | nullable |
| `crm_goal` | STRING | Crm goal | not profiled | not profiled | — | nullable |
| `crm_theme` | STRING | Crm theme | not profiled | not profiled | — | nullable |
| `wf_theme` | STRING | This holds the Workfront marketing theme associated with the campaign or message. | not profiled | not profiled | — | nullable |
| `after_0531` | BOOL | Whether the message had any send after the May cutoff. | not profiled | not profiled | — | nullable |
| `after_0831` | BOOL | Whether the message had any send after the August cutoff. | not profiled | not profiled | — | nullable |
| `send_rank` | INT64 | Send rank | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `message_id` | SYN-MESS-1 | SYN-MESS-2 | SYN-MESS-3 |
| `channel` | OG | DOTCOM | STORE |
| `n_channels` | 1 | 3 | 0 |
| `send_rows` | 1 | 3 | 0 |
| `first_send` | 2026-10-18 | 2026-10-09 | 2026-09-08 |
| `last_send` | 2026-10-18 | 2026-10-09 | 2026-09-08 |
| `name` | syn_name_1 | syn_name_2 | syn_name_3 |
| `push_alert` | syn_push_alert_1 | syn_push_alert_2 | syn_push_alert_3 |
| `email_subject` | syn_email_subjec_1 | syn_email_subjec_2 | syn_email_subjec_3 |
| `email_preheader` | syn_email_prehea_1 | syn_email_prehea_2 | syn_email_prehea_3 |
| `email_body_text` | syn_email_body_t_1 | syn_email_body_t_2 | syn_email_body_t_3 |
| `crm_goal` | syn_crm_goal_1 | syn_crm_goal_2 | syn_crm_goal_3 |
| `crm_theme` | syn_crm_theme_1 | syn_crm_theme_2 | syn_crm_theme_3 |
| `wf_theme` | syn_wf_theme_1 | syn_wf_theme_2 | syn_wf_theme_3 |
| `after_0531` | true | false | false |
| `after_0831` | true | false | false |
| `send_rank` | 1 | 3 | 0 |

## Evidence

- TABLES: `773b42e7-d16d-4516-8f60-ab1ab2ac089d` (dataset metadata query).
- COLUMNS: `6803b089-5f44-4930-9fc0-9d16f6553e18` (dataset metadata query).
- COLUMN_FIELD_PATHS: `5c8cb28c-f1fd-4a5f-a393-5cb5db1cf073` (dataset metadata query).
- TABLE_OPTIONS: `2ead557b-3918-4f32-8cf4-59276b76599e` (dataset metadata query).
- PARTITIONS: `1fbce3ed-5d49-49c9-be88-5331e9283eb5` (dataset metadata query).
- VIEWS: `73ef7705-e502-461b-858d-0e2dd8c2d81a` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
