# wmt-rev-cdi-prod.campaign_raw.crm_sends_v1

- **Logical names:** `crm_sends@1`
- **Layer/status:** raw / slice_versioned; BigQuery: **CLONE**.
- **What a row means:** One row for each person sent a CRM message: send day, channel, send log id, message id and 7-day response flags (delivered, opened, machine opened, clicked, unsubscribed, bounced, visited, converted).
- **Declared grain:** send_date, channel, campaign_send_log_id, message_id. This is not a uniqueness test.
- **Partition / cluster:** send_date / channel, message_id, campaign_send_log_id.
- **Coverage:** 2025-12-01 to 2026-05-15, daily (partition IDs). Gaps: none (no missing day between first and last).
- **Known lag:** 8 days per spec; not a measured freshness guarantee.
- **Rows and size:** 13,515,538,611 rows, 1.5 TB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/crm_sends/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2025-12-01 (column `send_date`) |
| Last date | 2026-05-15 |
| Cadence | daily (partition IDs) |
| Gaps | none (no missing day between first and last) |
| Size of the date range | 166 partitions |
| Other date columns | none |
| Known lag | 8 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 1fe12f90-0dfb-4494-ab2a-0a59384357ab) |

## Lineage

BigQuery description: "campaign_send_v1: everyone sent (send day x channel x PCID x message_id) with 7-day response flags. Response flags are click-through credit, NOT FOR USE AS OUTCOMES (re-sends share credit; sends 2026-05-09..05-15 have cut-off windows). Outcomes come from the journeys order and store tables. PCID is a send-log id, not a person. sql/90_campaign/17-18"

- Spec input `legacy.cce_camp_send_mapstatus_c0831_v3`. Lookback 0 days; known_from not set.
- Spec input `raw.crm_activity_daily@1`. Lookback 0 days; known_from not set.
- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.campaign_send_v1](campaign_send_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `send_date` | DATE | From the name: send date. | not profiled | not profiled | — | nullable, partition column |
| `channel` | STRING | eml or push | not profiled | not profiled | — | nullable, cluster column 1 |
| `campaign_send_log_id` | STRING | This is the normalized identifier for a campaign send-log record. | not profiled | not profiled | — | nullable, cluster column 3 |
| `customer_id` | INT64 | persona key; NULL when the PCID is not mapped | not profiled | not profiled | — | nullable |
| `message_id` | STRING | join campaign_message_v1 for Braze campaign / variation / canvas | not profiled | not profiled | — | nullable, cluster column 2 |
| `send_rows` | INT64 | Send rows | not profiled | not profiled | — | nullable |
| `delivered` | BOOL | Delivered | not profiled | not profiled | — | nullable |
| `opened` | BOOL | human open; machine opens excluded | not profiled | not profiled | — | nullable |
| `machine_opened` | BOOL | Machine opened | not profiled | not profiled | — | nullable |
| `clicked` | BOOL | Clicked | not profiled | not profiled | — | nullable |
| `unsubscribed` | BOOL | Unsubscribed | not profiled | not profiled | — | nullable |
| `bounced` | BOOL | Bounced | not profiled | not profiled | — | nullable |
| `visited` | BOOL | Visited | not profiled | not profiled | — | nullable |
| `converted` | BOOL | Converted | not profiled | not profiled | — | nullable |
| `response_days` | INT64 | window used for the flags | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated v1 table is not replaced. Sample build only: see the known issues.
- The response flags are click-through credit, NOT FOR USE AS OUTCOMES: a re-send inside 7 days shares the credit, and sends in the last 7 days of the activity table have short windows.
- The 7-day window is written in the SQL (and as lookahead_days 7 here). Both must change together.
- NOT a v1 rebuild of the migrated table: only customers of buckets 0-9 whose id is in the frozen id map are read, while the old builder kept every id. The migrated v1 table stays the real one and this build must not fill it. A faithful full build needs a bucket-range placeholder and a safe way to keep unmapped ids (a later version).
- OWNER DECISION: inherits the id map date issue of crm_activity_daily (the map is frozen at 2026-08-31 and applied to every date); not for historical features before 2026-08-31.
- The response window includes day D+7 and the activity table is known a day late, so a send is complete on D+8 (known_lag_days 8). If the activity table stops early or has a gap, a missing response day gives FALSE, not unknown; the old builder did the same.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `send_date` | 2026-05-15 | 2026-05-06 | 2026-04-05 |
| `channel` | OG | DOTCOM | STORE |
| `campaign_send_log_id` | syn_campaign_sen_1 | syn_campaign_sen_2 | syn_campaign_sen_3 |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `message_id` | SYN-MESS-1 | SYN-MESS-2 | SYN-MESS-3 |
| `send_rows` | 1 | 3 | 0 |
| `delivered` | true | false | false |
| `opened` | true | false | false |
| `machine_opened` | true | false | false |
| `clicked` | true | false | false |
| `unsubscribed` | true | false | false |
| `bounced` | true | false | false |
| `visited` | true | false | false |
| `converted` | true | false | false |
| `response_days` | 1 | 3 | 0 |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
