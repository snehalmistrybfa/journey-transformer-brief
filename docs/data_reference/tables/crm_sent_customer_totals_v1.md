# wmt-rev-cdi-prod.campaign_raw.crm_sent_customer_totals_v1

- **Logical names:** `crm_sent_customer_totals@1`
- **Layer/status:** raw / slice_versioned; BigQuery: **CLONE**.
- **What a row means:** For each channel and send log id sent at least once in the send window: how many customer message days, send days and different messages, the send rows, how many sends had each response flag (click-through credit, NOT FOR USE AS OUTCOMES), and the first and last send day.
- **Declared grain:** channel, campaign_send_log_id. This is not a uniqueness test.
- **Partition / cluster:** — / channel, customer_id.
- **Coverage:** 2025-12-01 to 2026-05-15, daily (distinct values of `first_send`). Gaps: none (no missing day between first and last).
- **Known lag:** 8 days per spec; not a measured freshness guarantee.
- **Rows and size:** 141,382,954 rows, 18.6 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/crm_sent_customer_totals/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2025-12-01 (column `first_send`) |
| Last date | 2026-05-15 |
| Cadence | daily (distinct values of `first_send`) |
| Gaps | none (no missing day between first and last) |
| Size of the date range | 166 distinct dates; about 141,383,000 rows; NULL dates in 0 rows |
| Other date columns | `last_send` runs 2025-12-01 to 2026-05-15 |
| Known lag | 8 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | input `legacy.cce_camp_send_mapstatus_c0831_v3` known from 2026-08-31 |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | aggregate query job 9cb4a6ab-b671-4759-aeb3-9778887cc646 |

## Lineage

BigQuery description: "campaign_sent_customer_v1: channel x PCID totals over the send window. Response counts are click-through credit, NOT FOR USE AS OUTCOMES. PCID is a send-log id, not a person. sql/90_campaign/18c_sent_customer.sql"

- Spec input `legacy.cce_camp_send_mapstatus_c0831_v3`. Lookback 0 days; known_from 2026-08-31.
- Spec input `raw.crm_sends@1`. Lookback 0 days; known_from not set.
- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.campaign_sent_customer_v1](campaign_sent_customer_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `channel` | STRING | vehicle: eml or push | not profiled | not profiled | — | nullable, cluster column 1 |
| `campaign_send_log_id` | STRING | This is the normalized identifier for a campaign send-log record. | not profiled | not profiled | — | nullable |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 2 |
| `customer_message_days` | INT64 | Customer message days | not profiled | not profiled | — | nullable |
| `send_days` | INT64 | Send days | not profiled | not profiled | — | nullable |
| `messages` | INT64 | Messages | not profiled | not profiled | — | nullable |
| `send_rows` | INT64 | Send rows | not profiled | not profiled | — | nullable |
| `delivered` | INT64 | Delivered | not profiled | not profiled | — | nullable |
| `opened` | INT64 | Opened | not profiled | not profiled | — | nullable |
| `clicked` | INT64 | Clicked | not profiled | not profiled | — | nullable |
| `unsubscribed` | INT64 | Unsubscribed | not profiled | not profiled | — | nullable |
| `visited` | INT64 | Visited | not profiled | not profiled | — | nullable |
| `converted` | INT64 | Converted | not profiled | not profiled | — | nullable |
| `first_send` | DATE | First send | not profiled | not profiled | — | nullable |
| `last_send` | DATE | Last send | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated v1 table is not replaced. Sample build only: see the known issues.
- NOT a v1 rebuild of the migrated table: only customers of buckets 0-9 are read, while the old builder kept every customer. The migrated v1 table stays the real one and this build must not fill it.
- OWNER DECISION: the bucket key table (cce_camp_send_mapstatus_c0831_v3) was made at the 2026-08-31 cut and is applied to every date in the range. For an earlier date a customer can be placed in a bucket from facts known later. Kept as is for v1; not for historical features before 2026-08-31. The input has `known_from: 2026-08-31`, so the runner refuses earlier dates, and while the send log ends in 2026-05 a real run gives no rows.
- Inherits every known issue of `raw.crm_sends` (the response flags, the id map date issue, the slice of buckets 0-9).
- Build once over one full window (`full_window_only`): the key has no date, so two chunks would write two partial rows for one id. A rebuild is a new version, never an append.
- The response counts are click-through credit, NOT FOR USE AS OUTCOMES, and the sends of the last 7 days of the window have cut-off flags.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `channel` | OG | DOTCOM | STORE |
| `campaign_send_log_id` | syn_campaign_sen_1 | syn_campaign_sen_2 | syn_campaign_sen_3 |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `customer_message_days` | 1 | 3 | 0 |
| `send_days` | 1 | 3 | 0 |
| `messages` | 1 | 3 | 0 |
| `send_rows` | 1 | 3 | 0 |
| `delivered` | 1 | 3 | 0 |
| `opened` | 1 | 3 | 0 |
| `clicked` | 1 | 3 | 0 |
| `unsubscribed` | 1 | 3 | 0 |
| `visited` | 1 | 3 | 0 |
| `converted` | 1 | 3 | 0 |
| `first_send` | 2026-05-15 | 2026-05-06 | 2026-04-05 |
| `last_send` | 2026-05-15 | 2026-05-06 | 2026-04-05 |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
