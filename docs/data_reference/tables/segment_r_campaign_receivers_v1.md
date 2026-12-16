# wmt-rev-cdi-prod.campaign_raw.segment_r_campaign_receivers_v1

- **Logical names:** `segment_r_campaign_receivers@1`
- **Layer/status:** raw / migrated_copy_only; BigQuery: **CLONE**.
- **What a row means:** One row for each matched Segment R campaign and each customer who was sent it: the first send day, how many sends, whether the customer id is known, and where the send came from.
- **Declared grain:** campaign_id, customer_id, campaign_send_log_id_key. This is not a uniqueness test.
- **Partition / cluster:** first_send_dt / campaign_id, customer_id.
- **Coverage:** 2025-12-01 to 2026-11-17, daily (distinct values of `first_send_dt`). Gaps: days with no row: 22 gap(s): 2026-01-22 to 2026-01-24 missing; 2026-02-10 to 2026-02-10 missing; 2026-02-22 to 2026-02-22 missing; 2026-02-24 to 2026-02-25 missing; 2026-03-14 to 2026-03-15 missing; 2026-03-23 to 2026-03-25 missing; 2026-03-29 to 2026-03-31 missing; 2026-04-05 to 2026-04-05 missing; plus 14 more gaps (this is an event date in a small table, so a day with no row is normal, not missing data).
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 4,130,160,197 rows, 312.0 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/segment_r_campaign_receivers/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2025-12-01 (column `first_send_dt`) |
| Last date | 2026-11-17 |
| Cadence | daily (distinct values of `first_send_dt`) |
| Gaps | days with no row: 22 gap(s): 2026-01-22 to 2026-01-24 missing; 2026-02-10 to 2026-02-10 missing; 2026-02-22 to 2026-02-22 missing; 2026-02-24 to 2026-02-25 missing; 2026-03-14 to 2026-03-15 missing; 2026-03-23 to 2026-03-25 missing; 2026-03-29 to 2026-03-31 missing; 2026-04-05 to 2026-04-05 missing; plus 14 more gaps (this is an event date in a small table, so a day with no row is normal, not missing data) |
| Size of the date range | 318 distinct dates; about 4,130,160,200 rows; NULL dates in 0 rows |
| Other date columns |  Table is partitioned by month (12 monthly partitions, 2025-12 to 2026-11); dates below are day values inside them. |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | aggregate query job 63b39e5a-0fc9-4d29-bbc3-d2c9e6010364 |

## Lineage

BigQuery description: "One row = one matched campaign x customer sent it (pcid_key only when the PCID has no customer id). Source query files sql/90_campaign/9x20..9x22_segx_receiver_*.sql; run time in built_at, code version in code_version. Sends read from campaign_send_v1 to 2026-05-15 and crm_activity_slim from 2026-05-16. Aggregates leave BigQuery only through release_table."

- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.segx_receiver_v1](segx_receiver_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `campaign_id` | INT64 | This identifies the campaign associated with the record. | not profiled | not profiled | — | nullable, cluster column 1 |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 2 |
| `campaign_send_log_id_key` | STRING | This is the key for a campaign send-log identifier when no customer identifier is available. | not profiled | not profiled | — | nullable |
| `channel` | STRING | vehicle: eml or push | not profiled | not profiled | — | nullable |
| `first_send_dt` | DATE | First send date | not profiled | not profiled | — | nullable, partition column |
| `send_count` | INT64 | Send count | not profiled | not profiled | — | nullable |
| `keyed` | BOOL | Keyed | not profiled | not profiled | — | nullable |
| `send_source` | STRING | Send source | not profiled | not profiled | — | nullable |
| `code_version` | STRING | Code version | not profiled | not profiled | — | nullable |
| `built_at` | TIMESTAMP | Built at | not profiled | not profiled | — | nullable |
| `message_id_shared` | BOOL | Message id shared | not profiled | not profiled | — | nullable |
| `in_rebuilt_audience` | BOOL | In rebuilt audience | not profiled | not profiled | — | nullable |
| `audience_snapshot_date` | DATE | Audience snapshot date | not profiled | not profiled | — | nullable |
| `audience_label_after_send` | BOOL | Audience label after send | not profiled | not profiled | — | nullable |
| `audience_bindings_version` | STRING | Audience bindings version | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated v1 table is not replaced.
- Customer rows of all buckets, including the locked ones. Read it only through a build that joins to the allowed bucket keys.
- The customer id comes from a send-log-to-customer map. The old settings name the November send-log-to-customer map (made 2026-11-17, banned by the leak guard) for the signal keys; the map the receiver step used (`tbl_cust_key`) was not confirmed. If it is that map, the customer ids are not safe for any cut before 2026-11-17.
- Sends are counted for 7 days after the campaign's first send; later months were filled until 2026-11. It holds sends after the 2026-08-31 cut.
- Old columns `cust_uniq_id` and `pcid_key` are `customer_id` and `campaign_send_log_id_key` here. The migrated copy has four more columns than the old create file lists (`in_rebuilt_audience`, `audience_snapshot_date`, `audience_label_after_send`, `audience_bindings_version`); a later step added them.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `campaign_id` | SYN-CAMP-1 | SYN-CAMP-2 | SYN-CAMP-3 |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `campaign_send_log_id_key` | syn_campaign_sen_1 | syn_campaign_sen_2 | syn_campaign_sen_3 |
| `channel` | OG | DOTCOM | STORE |
| `first_send_dt` | 2026-11-17 | 2026-11-08 | 2026-10-08 |
| `send_count` | 1 | 3 | 0 |
| `keyed` | true | false | false |
| `send_source` | syn_send_source_1 | syn_send_source_2 | syn_send_source_3 |
| `code_version` | syn_code_version_1 | syn_code_version_2 | syn_code_version_3 |
| `built_at` | 2026-11-17 10:10:00 | 2026-11-08 10:11:00 | 2026-10-08 10:12:00 |
| `message_id_shared` | true | false | false |
| `in_rebuilt_audience` | true | false | false |
| `audience_snapshot_date` | 2026-11-17 | 2026-11-08 | 2026-10-08 |
| `audience_label_after_send` | true | false | false |
| `audience_bindings_version` | syn_audience_bin_1 | syn_audience_bin_2 | syn_audience_bin_3 |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
