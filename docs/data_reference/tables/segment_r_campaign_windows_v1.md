# wmt-rev-cdi-prod.campaign_raw.segment_r_campaign_windows_v1

- **Logical names:** `segment_r_campaign_windows@1`
- **Layer/status:** raw / migrated_copy_only; BigQuery: **CLONE**.
- **What a row means:** One row for each campaign with its date windows: the first send day (from the receiver list when the campaign has receivers, otherwise from the match evidence), the 90 days before it for features, the days after it for outcomes, the same windows one year earlier, and yes/no flags saying whether each result window is complete.
- **Declared grain:** campaign_id. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2025-11-16 to 2026-11-16, daily (distinct values of `first_send_date`). Gaps: days with no row: 73 gap(s): 2025-11-17 to 2025-11-30 missing; 2025-12-18 to 2025-12-18 missing; 2025-12-24 to 2025-12-24 missing; 2025-12-27 to 2025-12-27 missing; 2025-12-29 to 2025-12-29 missing; 2026-01-01 to 2026-01-01 missing; 2026-01-13 to 2026-01-13 missing; 2026-01-20 to 2026-01-24 missing; plus 65 more gaps (this is an event date in a small table, so a day with no row is normal, not missing data).
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 880 rows, 105.0 KB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/segment_r_campaign_windows/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2025-11-16 (column `first_send_date`) |
| Last date | 2026-11-16 |
| Cadence | daily (distinct values of `first_send_date`) |
| Gaps | days with no row: 73 gap(s): 2025-11-17 to 2025-11-30 missing; 2025-12-18 to 2025-12-18 missing; 2025-12-24 to 2025-12-24 missing; 2025-12-27 to 2025-12-27 missing; 2025-12-29 to 2025-12-29 missing; 2026-01-01 to 2026-01-01 missing; 2026-01-13 to 2026-01-13 missing; 2026-01-20 to 2026-01-24 missing; plus 65 more gaps (this is an event date in a small table, so a day with no row is normal, not missing data) |
| Size of the date range | 245 distinct dates; about 900 rows; NULL dates in 53 rows |
| Other date columns | `pre_start` runs 2025-08-18 to 2026-08-18; `pre_end` runs 2025-11-15 to 2026-11-15 |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | aggregate query job 48d91ab7-e9cf-4500-8232-660a3b2b9e63 |

## Lineage

BigQuery description: "One row per campaign; first send from receivers, else match evidence. sql/90_campaign/9x15_segx_campaign_windows.sql; aggregates leave BigQuery only through release_table"

- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.segx_campaign_window_v1](segx_campaign_window_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `campaign_id` | INT64 | This identifies the campaign associated with the record. | not profiled | not profiled | — | nullable |
| `first_send_date` | DATE | First send date | not profiled | not profiled | — | nullable |
| `pre_start` | DATE | Pre start | not profiled | not profiled | — | nullable |
| `pre_end` | DATE | Pre end | not profiled | not profiled | — | nullable |
| `post_start` | DATE | Post start | not profiled | not profiled | — | nullable |
| `post_end` | DATE | Post end | not profiled | not profiled | — | nullable |
| `observed_post_end` | DATE | Observed post end | not profiled | not profiled | — | nullable |
| `post_complete` | BOOL | Post complete | not profiled | not profiled | — | nullable |
| `message_post_complete` | BOOL | Message post complete | not profiled | not profiled | — | nullable |
| `is_unsubscribe_followup_complete` | BOOL | Whether the campaign's entire post-send window falls within the available unsubscribe data. | not profiled | not profiled | — | nullable |
| `year_pre_start` | DATE | Year pre start | not profiled | not profiled | — | nullable |
| `year_pre_end` | DATE | Year pre end | not profiled | not profiled | — | nullable |
| `year_post_start` | DATE | Year post start | not profiled | not profiled | — | nullable |
| `year_post_end` | DATE | Year post end | not profiled | not profiled | — | nullable |
| `first_send_source` | STRING | First send source | not profiled | not profiled | — | nullable |
| `first_send_match_day_difference` | INT64 | This is the difference in days between the campaign's first send and the matched campaign evidence. | not profiled | not profiled | — | nullable |
| `built_at` | TIMESTAMP | Built at | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated v1 table is not replaced.
- The first send can come from the receiver list, which holds sends up to 2026-11 (after the 2026-08-31 cut), so the window of a campaign can use post-cut facts.
- `post_complete` and the other flags depend on the result cut 2026-11-15, written in the config, not in the table.
- Old names renamed here: `first_send_dt` is `first_send_date`, `msg_post_complete` is `message_post_complete`, `unsub_post_complete` is `is_unsubscribe_followup_complete`, `first_send_vs_match_days` is `first_send_match_day_difference`.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `campaign_id` | SYN-CAMP-1 | SYN-CAMP-2 | SYN-CAMP-3 |
| `first_send_date` | 2026-11-16 | 2026-11-07 | 2026-10-07 |
| `pre_start` | 2026-11-16 | 2026-11-07 | 2026-10-07 |
| `pre_end` | 2026-11-16 | 2026-11-07 | 2026-10-07 |
| `post_start` | 2026-11-16 | 2026-11-07 | 2026-10-07 |
| `post_end` | 2026-11-16 | 2026-11-07 | 2026-10-07 |
| `observed_post_end` | 2026-11-16 | 2026-11-07 | 2026-10-07 |
| `post_complete` | true | false | false |
| `message_post_complete` | true | false | false |
| `is_unsubscribe_followup_complete` | true | false | false |
| `year_pre_start` | 2026-11-16 | 2026-11-07 | 2026-10-07 |
| `year_pre_end` | 2026-11-16 | 2026-11-07 | 2026-10-07 |
| `year_post_start` | 2026-11-16 | 2026-11-07 | 2026-10-07 |
| `year_post_end` | 2026-11-16 | 2026-11-07 | 2026-10-07 |
| `first_send_source` | syn_first_send_s_1 | syn_first_send_s_2 | syn_first_send_s_3 |
| `first_send_match_day_difference` | 1 | 3 | 0 |
| `built_at` | 2026-11-16 10:10:00 | 2026-11-07 10:11:00 | 2026-10-07 10:12:00 |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
