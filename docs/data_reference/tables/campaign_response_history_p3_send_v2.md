# wmt-rev-cdi-prod.campaign_features_level_2.campaign_response_history_p3_send_v2

- **Logical names:** `campaign_response_history_p3_send@2`
- **Layer/status:** features.level_2 / migrated_copy_only; BigQuery: **CLONE**.
- **What a row means:** Piece 3 of the response history: for each customer and channel, counts over their sends (delivered, opened, clicked, unsubscribed, bounced, visited, converted) up to 2026-05-15.
- **Declared grain:** customer_id, channel. This is not a uniqueness test.
- **Partition / cluster:** — / customer_bucket, customer_id.
- **Coverage:** 2026-05-15 to 2026-05-15, one date only (distinct values of `source_end`). Gaps: not applicable (one date).
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 3,242,551 rows, 394.6 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/features/level_2/campaign_response_history_p3_send_v2/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2026-05-15 (column `source_end`) |
| Last date | 2026-05-15 |
| Cadence | one date only (distinct values of `source_end`) |
| Gaps | not applicable (one date) |
| Size of the date range | 1 distinct dates; about 928,100 rows in buckets 0-9; NULL dates in 0 rows |
| Other date columns | `as_of` runs 2026-08-31 to 2026-08-31 |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | aggregate query job 54405a83-8e7b-4b86-977e-bca5c88cae6a, buckets 0-9 only |

## Lineage

BigQuery description: "F.camp_resp.v2 piece 3: per-send flags by channel to 2026-05-15 (send_v0), health messages dropped, build_resp_v2_p3_send.sql"

- Upstream: [wmt-rev-cdi-prod.persona_labeling_scratch.cce_camp_resp_v2_p3_send](cce_camp_resp_v2_p3_send.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 2 |
| `customer_bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable, cluster column 1 |
| `channel` | STRING | vehicle: eml or push | not profiled | not profiled | — | nullable |
| `campaign_send_count_by_channel` | INT64 | The number of campaign sends to the customer in this channel from December 1, 2025 through May 15, 2026, excluding health campaigns. | not profiled | not profiled | — | nullable |
| `delivered_count` | INT64 | This counts campaign messages delivered to the customer on the recorded channel. | not profiled | not profiled | — | nullable |
| `opened_count` | INT64 | This counts recorded opens for the campaign send. | not profiled | not profiled | — | nullable |
| `click_count` | INT64 | The value counts clicks attributed to the customer’s send. | not profiled | not profiled | — | nullable |
| `unsubscribe_count` | INT64 | This is the number of campaign sends on which the customer unsubscribed. | not profiled | not profiled | — | nullable |
| `bounced_message_count` | INT64 | The value counts messages sent to the customer that bounced. | not profiled | not profiled | — | nullable |
| `visit_count` | INT64 | This is the number of campaign sends credited with a customer visit. | not profiled | not profiled | — | nullable |
| `converted_send_count` | INT64 | The value counts sends to the customer marked as converted. | not profiled | not profiled | — | nullable |
| `campaign_open_count_last_90d` | INT64 | This counts campaign opens recorded during the last 90 days. | not profiled | not profiled | — | nullable |
| `overall_click_count_last_90d` | INT64 | The value counts the customer’s campaign clicks during the last 90 days. | not profiled | not profiled | — | nullable |
| `overall_delivered_count_last_90d` | INT64 | This counts campaign messages delivered to the customer across channels in the last 90 days. | not profiled | not profiled | — | nullable |
| `opens_never_click` | BOOL | Opens never click | not profiled | not profiled | — | nullable |
| `source_end` | DATE | Source end | not profiled | not profiled | — | nullable |
| `as_of` | DATE | As of | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated table is not replaced.
- The old table holds customers of buckets 10-14. Buckets 10-19 are locked test samples that nobody may read. Read only buckets 0-9 or 20-39. Use `-- buckets: 0-9` with `customer_bucket BETWEEN 0 AND 9`, or `-- buckets: 20-99` with `customer_bucket BETWEEN 20 AND 39`. Leave locked buckets out of any new version.
- The old table sits in the scratch dataset and was made with a table expiry of 2027-05-31 (see the old builder). Check that the migrated copy has no expiry; project rules say none of our tables expires.
- The `last_90d` columns end on 2026-05-15 (the end of the send source), not on the cut day 2026-08-31. A reader who takes them as 'the last 90 days before the cut' is wrong by 108 days.
- No send after 2026-05-15 is counted, so 108 days before the cut are missing for every customer.
- The channel is written `eml` in some sources and `email` in others; both are kept as read (`channel` can hold either).
- Only one cut exists (2026-08-31), so the table cannot serve a send before 2026-09-01 and cannot show how a customer changed over time.
- Its main source is a scratch table that has no new name and no folder in the pipeline.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `customer_bucket` | 3 | 7 | 0 |
| `channel` | OG | DOTCOM | STORE |
| `campaign_send_count_by_channel` | 1 | 3 | 0 |
| `delivered_count` | 1 | 3 | 0 |
| `opened_count` | 1 | 3 | 0 |
| `click_count` | 1 | 3 | 0 |
| `unsubscribe_count` | 1 | 3 | 0 |
| `bounced_message_count` | 1 | 3 | 0 |
| `visit_count` | 1 | 3 | 0 |
| `converted_send_count` | 1 | 3 | 0 |
| `campaign_open_count_last_90d` | 1 | 3 | 0 |
| `overall_click_count_last_90d` | 1 | 3 | 0 |
| `overall_delivered_count_last_90d` | 1 | 3 | 0 |
| `opens_never_click` | true | false | false |
| `source_end` | 2026-05-15 | 2026-05-15 | 2026-05-15 |
| `as_of` | 2026-05-15 | 2026-05-15 | 2026-05-15 |

## Evidence

- TABLES: `f25fdd9c-3b3e-4055-b627-64772fd82835` (dataset metadata query).
- COLUMNS: `b8ce7dd1-4de6-418b-ba8f-eaafc96ba518` (dataset metadata query).
- COLUMN_FIELD_PATHS: `282a95a4-7d4f-4a9c-bbc8-2c763a21b491` (dataset metadata query).
- TABLE_OPTIONS: `851501d4-2bb7-4a37-9b83-bfa45ce54045` (dataset metadata query).
- PARTITIONS: `cf7ff785-fdee-4fba-b2f2-4a8003399f3c` (dataset metadata query).
- VIEWS: `50bc1010-bb2f-4cb5-b58f-12dace6e5651` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
