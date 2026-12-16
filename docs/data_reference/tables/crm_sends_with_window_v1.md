# wmt-rev-cdi-prod.campaign_raw.crm_sends_with_window_v1

- **Logical names:** `crm_sends_with_window@1`
- **Layer/status:** raw / slice_versioned; BigQuery: **VIEW**.
- **What a row means:** Every send of `raw.crm_sends` plus two flags: `window_complete` (the send's response window ends inside the send log, so its response flags are not cut off) and `is_duplicate_load_day` (the source loaded that day twice, so `send_rows` are doubled; the yes/no flags are safe).
- **Declared grain:** send_date, channel, campaign_send_log_id, message_id. This is not a uniqueness test.
- **Partition / cluster:** send_date (spec) / channel, message_id, campaign_send_log_id (spec).
- **Coverage:** 2025-12-01 to 2026-05-15, daily (distinct values of `send_date`). Gaps: none (no missing day between first and last).
- **Known lag:** 8 days per spec; not a measured freshness guarantee.
- **Rows and size:** view (no stored rows) rows, 0 logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/crm_sends_with_window/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2025-12-01 (column `send_date`) |
| Last date | 2026-05-15 |
| Cadence | daily (distinct values of `send_date`) |
| Gaps | none (no missing day between first and last) |
| Size of the date range | 166 distinct dates; about 13,515,538,600 rows; NULL dates in 0 rows |
| Other date columns | none |
| Known lag | 8 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | input `legacy.cce_camp_send_mapstatus_c0831_v3` known from 2026-08-31 |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | aggregate query job 3a338624-d7d0-489f-8cc8-c40e9bc7ac78 |

## Lineage

BigQuery description: "campaign_send_window_v1: campaign_send_v1 plus window_complete (FALSE for sends after 2026-05-08: cut-off response flags) and dup_load_day (2026-02-01 loaded twice: send_rows double). Flags are NOT FOR USE AS OUTCOMES. sql/90_campaign/18w"

- Spec input `legacy.cce_camp_send_mapstatus_c0831_v3`. Lookback 0 days; known_from 2026-08-31.
- Spec input `raw.crm_sends@1`. Lookback 0 days; known_from not set.
- Spec input `raw.crm_program_windows@1`. Lookback 0 days; known_from not set.

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `bounced` | BOOL | Bounced | not profiled | not profiled | — | nullable |
| `channel` | STRING | vehicle: eml or push | not profiled | not profiled | — | nullable |
| `clicked` | BOOL | Clicked | not profiled | not profiled | — | nullable |
| `converted` | BOOL | Converted | not profiled | not profiled | — | nullable |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable |
| `delivered` | BOOL | Delivered | not profiled | not profiled | — | nullable |
| `is_duplicate_load_day` | BOOL | Indicates whether the campaign send rows for that day were loaded twice. | not profiled | not profiled | — | nullable |
| `machine_opened` | BOOL | Machine opened | not profiled | not profiled | — | nullable |
| `message_id` | STRING | Braze message_id | not profiled | not profiled | — | nullable |
| `opened` | BOOL | Opened | not profiled | not profiled | — | nullable |
| `campaign_send_log_id` | STRING | This is the normalized identifier for a campaign send-log record. | not profiled | not profiled | — | nullable |
| `response_days` | INT64 | Response days | not profiled | not profiled | — | nullable |
| `send_date` | DATE | From the name: send date. | not profiled | not profiled | — | nullable |
| `send_rows` | INT64 | Send rows | not profiled | not profiled | — | nullable |
| `unsubscribed` | BOOL | Unsubscribed | not profiled | not profiled | — | nullable |
| `visited` | BOOL | Visited | not profiled | not profiled | — | nullable |
| `window_complete` | BOOL | Window complete | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated v1 table is not replaced. Sample build only: see the known issues.
- NOT a v1 rebuild of the migrated table: only customers of buckets 0-9 are read, while the old builder kept every customer. The migrated v1 table stays the real one and this build must not fill it.
- OWNER DECISION: the bucket key table (cce_camp_send_mapstatus_c0831_v3) was made at the 2026-08-31 cut and is applied to every date in the range. For an earlier date a customer can be placed in a bucket from facts known later. Kept as is for v1; not for historical features before 2026-08-31. The input has `known_from: 2026-08-31`, so the runner refuses earlier dates, and while the send log ends in 2026-05 a real run gives no rows.
- Inherits every known issue of `raw.crm_sends` (the response flags, the id map date issue, the slice of buckets 0-9).
- The old object was a view: a table here repeats the rows of `raw.crm_sends`.
- The windows come from a copy-only one-row table of settings; the last send day with a full response window is 2026-05-08 there.
- This is a view. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `bounced` | true | false | false |
| `channel` | OG | DOTCOM | STORE |
| `clicked` | true | false | false |
| `converted` | true | false | false |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `delivered` | true | false | false |
| `is_duplicate_load_day` | true | false | false |
| `machine_opened` | true | false | false |
| `message_id` | SYN-MESS-1 | SYN-MESS-2 | SYN-MESS-3 |
| `opened` | true | false | false |
| `campaign_send_log_id` | syn_campaign_sen_1 | syn_campaign_sen_2 | syn_campaign_sen_3 |
| `response_days` | 1 | 3 | 0 |
| `send_date` | 2026-05-15 | 2026-05-06 | 2026-04-05 |
| `send_rows` | 1 | 3 | 0 |
| `unsubscribed` | true | false | false |
| `visited` | true | false | false |
| `window_complete` | true | false | false |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
