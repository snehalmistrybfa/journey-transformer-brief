# wmt-rev-cdi-prod.persona_labeling_campaign.segx_campaign_window_v1

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2025-11-16 to 2026-11-16, daily (distinct values of `first_send_dt`). Gaps: days with no row: 73 gap(s): 2025-11-17 to 2025-11-30 missing; 2025-12-18 to 2025-12-18 missing; 2025-12-24 to 2025-12-24 missing; 2025-12-27 to 2025-12-27 missing; 2025-12-29 to 2025-12-29 missing; 2026-01-01 to 2026-01-01 missing; 2026-01-13 to 2026-01-13 missing; 2026-01-20 to 2026-01-24 missing; plus 65 more gaps (this is an event date in a small table, so a day with no row is normal, not missing data).
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 880 rows, 105.0 KB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2025-11-16 (column `first_send_dt`) |
| Last date | 2026-11-16 |
| Cadence | daily (distinct values of `first_send_dt`) |
| Gaps | days with no row: 73 gap(s): 2025-11-17 to 2025-11-30 missing; 2025-12-18 to 2025-12-18 missing; 2025-12-24 to 2025-12-24 missing; 2025-12-27 to 2025-12-27 missing; 2025-12-29 to 2025-12-29 missing; 2026-01-01 to 2026-01-01 missing; 2026-01-13 to 2026-01-13 missing; 2026-01-20 to 2026-01-24 missing; plus 65 more gaps (this is an event date in a small table, so a day with no row is normal, not missing data) |
| Size of the date range | 245 distinct dates; about 900 rows; NULL dates in 53 rows |
| Other date columns | `pre_start` runs 2025-08-18 to 2026-08-18; `pre_end` runs 2025-11-15 to 2026-11-15 |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-11-19 |
| Last changed in BigQuery | 2026-11-19 |
| Evidence | aggregate query job 8cb02218-dd17-4d95-af75-1ad4c2e03c9d |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_raw.segment_r_campaign_windows_v1](segment_r_campaign_windows_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `campaign_id` | INT64 | This identifies the campaign associated with the record. | not profiled | not profiled | — | nullable |
| `first_send_dt` | DATE | First send date | not profiled | not profiled | — | nullable |
| `pre_start` | DATE | Pre start | not profiled | not profiled | — | nullable |
| `pre_end` | DATE | Pre end | not profiled | not profiled | — | nullable |
| `post_start` | DATE | Post start | not profiled | not profiled | — | nullable |
| `post_end` | DATE | Post end | not profiled | not profiled | — | nullable |
| `observed_post_end` | DATE | Observed post end | not profiled | not profiled | — | nullable |
| `post_complete` | BOOL | Post complete | not profiled | not profiled | — | nullable |
| `msg_post_complete` | BOOL | Message post complete | not profiled | not profiled | — | nullable |
| `unsub_post_complete` | BOOL | Whether the campaign's entire post-send window falls within the available unsubscribe data. | not profiled | not profiled | — | nullable |
| `year_pre_start` | DATE | Year pre start | not profiled | not profiled | — | nullable |
| `year_pre_end` | DATE | Year pre end | not profiled | not profiled | — | nullable |
| `year_post_start` | DATE | Year post start | not profiled | not profiled | — | nullable |
| `year_post_end` | DATE | Year post end | not profiled | not profiled | — | nullable |
| `first_send_source` | STRING | First send source | not profiled | not profiled | — | nullable |
| `first_send_vs_match_days` | INT64 | This is the difference in days between the campaign's first send and the matched campaign evidence. | not profiled | not profiled | — | nullable |
| `built_at` | TIMESTAMP | Built at | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `campaign_id` | SYN-CAMP-1 | SYN-CAMP-2 | SYN-CAMP-3 |
| `first_send_dt` | 2026-11-16 | 2026-11-07 | 2026-10-07 |
| `pre_start` | 2026-11-16 | 2026-11-07 | 2026-10-07 |
| `pre_end` | 2026-11-16 | 2026-11-07 | 2026-10-07 |
| `post_start` | 2026-11-16 | 2026-11-07 | 2026-10-07 |
| `post_end` | 2026-11-16 | 2026-11-07 | 2026-10-07 |
| `observed_post_end` | 2026-11-16 | 2026-11-07 | 2026-10-07 |
| `post_complete` | true | false | false |
| `msg_post_complete` | true | false | false |
| `unsub_post_complete` | true | false | false |
| `year_pre_start` | 2026-11-16 | 2026-11-07 | 2026-10-07 |
| `year_pre_end` | 2026-11-16 | 2026-11-07 | 2026-10-07 |
| `year_post_start` | 2026-11-16 | 2026-11-07 | 2026-10-07 |
| `year_post_end` | 2026-11-16 | 2026-11-07 | 2026-10-07 |
| `first_send_source` | syn_first_send_s_1 | syn_first_send_s_2 | syn_first_send_s_3 |
| `first_send_vs_match_days` | 1 | 3 | 0 |
| `built_at` | 2026-11-16 10:10:00 | 2026-11-07 10:11:00 | 2026-10-07 10:12:00 |

## Evidence

- TABLES: `773b42e7-d16d-4516-8f60-ab1ab2ac089d` (dataset metadata query).
- COLUMNS: `6803b089-5f44-4930-9fc0-9d16f6553e18` (dataset metadata query).
- COLUMN_FIELD_PATHS: `5c8cb28c-f1fd-4a5f-a393-5cb5db1cf073` (dataset metadata query).
- TABLE_OPTIONS: `2ead557b-3918-4f32-8cf4-59276b76599e` (dataset metadata query).
- PARTITIONS: `1fbce3ed-5d49-49c9-be88-5331e9283eb5` (dataset metadata query).
- VIEWS: `73ef7705-e502-461b-858d-0e2dd8c2d81a` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
