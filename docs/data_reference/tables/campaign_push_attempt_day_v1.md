# wmt-rev-cdi-prod.persona_labeling_campaign.campaign_push_attempt_day_v1

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2026-06-01 to 2026-11-16, daily (partition IDs). Gaps: none (no missing day between first and last).
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 6,657,348,061 rows, 554.1 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2026-06-01 (column `day`) |
| Last date | 2026-11-16 |
| Cadence | daily (partition IDs) |
| Gaps | none (no missing day between first and last) |
| Size of the date range | 169 partitions |
| Other date columns | none |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-11-18 |
| Last changed in BigQuery | 2026-11-18 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 62a2e7e7-8ebc-4b5a-9733-70e69c6ef34d) |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_raw.crm_push_attempts_daily_v1](crm_push_attempts_daily_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `day` | DATE | UTC date of the AE hand-off (activated row); for other_batch_sends, UTC date of the Braze send | not profiled | not profiled | — | nullable, partition column |
| `cust_uniq_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 1 |
| `key_source` | STRING | pcid (unique PCID map), hem_cas (email hash -> CAS 2026-04-20, unique owner) or both | not profiled | not profiled | — | nullable |
| `plan_local_date` | DATE | date part of the AE batch plan schedule_date: the planned send day in the customer own time zone (day 0 for B2) | not profiled | not profiled | — | nullable |
| `ae_batch_attempts` | INT64 | AE push batch hand-offs to Braze (activated, push_batch), distinct messages: the batch send attempt | not profiled | not profiled | — | nullable |
| `ae_batch_not_2xx` | INT64 | of those, hand-offs whose API status is not 2xx (refused call) | not profiled | not profiled | — | nullable |
| `ae_batch_no_send` | INT64 | of those, hand-offs with no Braze send event of the same pcid and message_id on the day or the next day (failed delivery as far as the log shows) | not profiled | not profiled | — | nullable |
| `other_batch_sends` | INT64 | Braze campaign push sends on the day with no AE batch hand-off of the same pcid and message_id that day or the day before (a late send of a plan of the previous day is not a new attempt) | not profiled | not profiled | — | nullable |
| `ae_trigger_handoffs` | INT64 | AE push trigger hand-offs (activated, push_trigger), WITHOUT post-purchase (PP) canvases: canvas entries, not sends | not profiled | not profiled | — | nullable |
| `ae_trigger_unnamed_handoffs` | INT64 | of ae_trigger_handoffs, canvases with no name (PP status unknown) | not profiled | not profiled | — | nullable |
| `ae_trigger_pp_handoffs` | INT64 | post-purchase (PP) canvas hand-offs, kept out of the trigger flag (decision 06:2x) | not profiled | not profiled | — | nullable |
| `first_batch_attempt_ts` | TIMESTAMP | First batch attempt timestamp | not profiled | not profiled | — | nullable |
| `planned_local_time` | STRING | time part of the AE batch plan schedule_date (14:00, customer local time; SQL 112) | not profiled | not profiled | — | nullable |
| `copy_gap_day` | BOOL | day copied in the late gap fill: 2026-09-21..10-09, 11-03, 11-04 | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `day` | 2026-11-16 | 2026-11-07 | 2026-10-07 |
| `cust_uniq_id` | 1 | 3 | 0 |
| `key_source` | syn_key_source_1 | syn_key_source_2 | syn_key_source_3 |
| `plan_local_date` | 2026-11-16 | 2026-11-07 | 2026-10-07 |
| `ae_batch_attempts` | 1 | 3 | 0 |
| `ae_batch_not_2xx` | 1 | 3 | 0 |
| `ae_batch_no_send` | 1 | 3 | 0 |
| `other_batch_sends` | 1 | 3 | 0 |
| `ae_trigger_handoffs` | 1 | 3 | 0 |
| `ae_trigger_unnamed_handoffs` | 1 | 3 | 0 |
| `ae_trigger_pp_handoffs` | 1 | 3 | 0 |
| `first_batch_attempt_ts` | 2026-11-16 10:10:00 | 2026-11-07 10:11:00 | 2026-10-07 10:12:00 |
| `planned_local_time` | syn_planned_loca_1 | syn_planned_loca_2 | syn_planned_loca_3 |
| `copy_gap_day` | true | false | false |

## Evidence

- TABLES: `773b42e7-d16d-4516-8f60-ab1ab2ac089d` (dataset metadata query).
- COLUMNS: `6803b089-5f44-4930-9fc0-9d16f6553e18` (dataset metadata query).
- COLUMN_FIELD_PATHS: `5c8cb28c-f1fd-4a5f-a393-5cb5db1cf073` (dataset metadata query).
- TABLE_OPTIONS: `2ead557b-3918-4f32-8cf4-59276b76599e` (dataset metadata query).
- PARTITIONS: `1fbce3ed-5d49-49c9-be88-5331e9283eb5` (dataset metadata query).
- VIEWS: `73ef7705-e502-461b-858d-0e2dd8c2d81a` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
