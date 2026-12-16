# wmt-rev-cdi-prod.campaign_raw.crm_program_windows_v1

- **Logical names:** `crm_program_windows@1`, `raw.crm_program_windows@1`
- **Layer/status:** raw / migrated_copy_only; BigQuery: **CLONE**.
- **What a row means:** One row that holds the program windows of the CRM work: the first and last send day of the send log, the response window in days, the last send day with a full response window, the day labels are read as of, and the days the send log was loaded twice.
- **Declared grain:** send_start, send_end. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2025-12-01 to 2025-12-01, one date only (distinct values of `send_start`). Gaps: not applicable (one date).
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 1 rows, 48.0 B logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/crm_program_windows/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2025-12-01 (column `send_start`) |
| Last date | 2025-12-01 |
| Cadence | one date only (distinct values of `send_start`) |
| Gaps | not applicable (one date) |
| Size of the date range | 1 distinct dates; 1 rows; NULL dates in 0 rows |
| Other date columns | `send_end` runs 2026-05-15 to 2026-05-15; `last_full_window_send` runs 2026-05-08 to 2026-05-08 |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | aggregate query job 57007a64-b3b1-4967-9f75-dc05905305d3 |

## Lineage

BigQuery description: "campaign_windows_v1: program windows (configs/campaign.yaml windows). sql/90_campaign/18w_windows.sql"

- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.campaign_windows_v1](campaign_windows_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_raw.campaign_send_history_v1](campaign_send_history_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_raw.campaign_send_history_v4](campaign_send_history_v4.md).
- Downstream: [wmt-rev-cdi-prod.campaign_raw.crm_engagement_daily_v1](crm_engagement_daily_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `send_start` | DATE | Send start | not profiled | not profiled | — | nullable |
| `send_end` | DATE | Send end | not profiled | not profiled | — | nullable |
| `response_days` | INT64 | Response days | not profiled | not profiled | — | nullable |
| `last_full_window_send` | DATE | Last full window send | not profiled | not profiled | — | nullable |
| `label_as_of_date` | DATE | Label as of date | not profiled | not profiled | — | nullable |
| `duplicate_load_dates` | ARRAY<DATE> | Lists the dates on which campaign data was loaded more than once. | not profiled | not profiled | — | not null |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated v1 table is not replaced.
- The values are the old project's windows (send log 2025-12-01 to 2026-05-15, 7 response days); they are the only place the send-log end day and the days loaded twice sit in BigQuery.
- The old config also names a second list of days loaded twice for the planning events (`predicted_dup_load_days`); this table holds only the first list.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `send_start` | 2025-12-01 | 2025-12-01 | 2025-12-01 |
| `send_end` | 2025-12-01 | 2025-12-01 | 2025-12-01 |
| `response_days` | 1 | 3 | 0 |
| `last_full_window_send` | 2025-12-01 | 2025-12-01 | 2025-12-01 |
| `label_as_of_date` | 2025-12-01 | 2025-12-01 | 2025-12-01 |
| `duplicate_load_dates` | [] | [] | [] |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
