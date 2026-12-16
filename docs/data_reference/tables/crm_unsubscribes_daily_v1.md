# wmt-rev-cdi-prod.campaign_raw.crm_unsubscribes_daily_v1

- **Logical names:** `crm_unsubscribes_daily@1`, `raw.crm_unsubscribes_daily@1`
- **Layer/status:** raw / slice_versioned; BigQuery: **CLONE**.
- **What a row means:** For each day, channel and Braze message id: how many send log ids were sent, how many unsubscribed, how many unsubscribed on a send day, how many bounced, and the unsubscribe rows.
- **Declared grain:** activity_date, channel, message_id. This is not a uniqueness test.
- **Partition / cluster:** activity_date / channel, message_id.
- **Coverage:** 2025-12-01 to 2026-05-15, daily (partition IDs). Gaps: none (no missing day between first and last).
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** 722,124 rows, 76.5 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/crm_unsubscribes_daily/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2025-12-01 (column `activity_date`) |
| Last date | 2026-05-15 |
| Cadence | daily (partition IDs) |
| Gaps | none (no missing day between first and last) |
| Size of the date range | 166 partitions |
| Other date columns | none |
| Known lag | 1 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | input `legacy.cce_camp_send_mapstatus_c0831_v3` known from 2026-08-31 |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 1fe12f90-0dfb-4494-ab2a-0a59384357ab) |

## Lineage

BigQuery description: "campaign_unsub_day_v1: day x channel x message_id: PCIDs sent, unsubscribed, bounced (send log, eml and push). Campaign level. sql/90_campaign/18u"

- Spec input `legacy.cce_camp_send_mapstatus_c0831_v3`. Lookback 0 days; known_from 2026-08-31.
- Spec input `raw.crm_activity_daily@1`. Lookback 0 days; known_from not set.
- Upstream: [wmt-rev-cdi-prod.campaign_raw.crm_activity_daily_v1](crm_activity_daily_v1.md).
- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.campaign_unsub_day_v1](campaign_unsub_day_v1.md).
- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.cce_camp_send_mapstatus_c0831_v3](cce_camp_send_mapstatus_c0831_v3.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `activity_date` | DATE | From the name: activity date. | not profiled | not profiled | — | nullable, partition column |
| `channel` | STRING | vehicle: eml or push | not profiled | not profiled | — | nullable, cluster column 1 |
| `message_id` | STRING | Braze message_id | not profiled | not profiled | — | nullable, cluster column 2 |
| `campaign_send_log_ids_sent_count` | INT64 | This counts campaign send-log identifiers sent the recorded day, by channel and message. | not profiled | not profiled | — | nullable |
| `campaign_send_log_ids_unsubscribed_count` | INT64 | This counts campaign send-log identifiers that unsubscribed for the recorded day, channel, and message. | not profiled | not profiled | — | nullable |
| `campaign_send_log_ids_unsubscribed_same_day_send_count` | INT64 | This counts campaign send-log identifiers that unsubscribed on the same day they were sent, by channel and message. | not profiled | not profiled | — | nullable |
| `campaign_send_log_ids_bounced_count` | INT64 | This counts campaign send-log identifiers with a bounce for the recorded day, channel, and message. | not profiled | not profiled | — | nullable |
| `keyed_customer_ids_sent` | INT64 | This is the number of keyed customer identifiers sent for the campaign message. | not profiled | not profiled | — | nullable |
| `keyed_customer_ids_unsubscribed` | INT64 | This is the number of keyed customer identifiers that unsubscribed from the campaign message. | not profiled | not profiled | — | nullable |
| `unsubscribe_rows` | INT64 | Unsubscribe rows | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated v1 table is not replaced. Sample build only: see the known issues.
- NOT a v1 rebuild of the migrated table: only customers of buckets 0-9 are read, while the old builder kept every customer. The migrated v1 table stays the real one and this build must not fill it.
- OWNER DECISION: the bucket key table (cce_camp_send_mapstatus_c0831_v3) was made at the 2026-08-31 cut and is applied to every date in the range. For an earlier date a customer can be placed in a bucket from facts known later. Kept as is for v1; not for historical features before 2026-08-31. The input has `known_from: 2026-08-31`, so the runner refuses earlier dates, and while the send log ends in 2026-05 a real run gives no rows.
- Inherits the id map date issue of `raw.crm_activity_daily` (the map is frozen at 2026-08-31 and applied to every date) and its bucket 0-9 slice; not for historical features before 2026-08-31.
- The keyed columns equal the totals here: the daily activity table keeps only ids that map to a customer (in buckets 0-9). The old table counted ids with no customer in the totals but not in the keyed columns.
- The send log has no rows after 2026-05-15, so a later range gives an empty table.
- 2026-02-01 was loaded twice in the send log: `send_rows` on that day are doubled, but the counts here count ids, so they are safe.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `activity_date` | 2026-05-15 | 2026-05-06 | 2026-04-05 |
| `channel` | OG | DOTCOM | STORE |
| `message_id` | SYN-MESS-1 | SYN-MESS-2 | SYN-MESS-3 |
| `campaign_send_log_ids_sent_count` | 1 | 3 | 0 |
| `campaign_send_log_ids_unsubscribed_count` | 1 | 3 | 0 |
| `campaign_send_log_ids_unsubscribed_same_day_send_count` | 1 | 3 | 0 |
| `campaign_send_log_ids_bounced_count` | 1 | 3 | 0 |
| `keyed_customer_ids_sent` | 1 | 3 | 0 |
| `keyed_customer_ids_unsubscribed` | 1 | 3 | 0 |
| `unsubscribe_rows` | 1 | 3 | 0 |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
