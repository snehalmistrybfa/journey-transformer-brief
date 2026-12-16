# wmt-rev-cdi-prod.campaign_raw.crm_message_days_v1

- **Logical names:** `crm_message_days@1`
- **Layer/status:** raw / slice_versioned; BigQuery: **CLONE**.
- **What a row means:** One row for each Braze message id that was sent: its channel, first and last send day, number of send days, number of send rows and number of customer sends.
- **Declared grain:** channel, message_id. This is not a uniqueness test.
- **Partition / cluster:** — / channel, message_id.
- **Coverage:** 2025-12-01 to 2026-05-15, daily (distinct values of `first_send`). Gaps: days with no row: 1 gap(s): 2026-02-27 to 2026-02-27 missing (this is an event date in a small table, so a day with no row is normal, not missing data).
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** 2,870 rows, 245.5 KB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/crm_message_days/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2025-12-01 (column `first_send`) |
| Last date | 2026-05-15 |
| Cadence | daily (distinct values of `first_send`) |
| Gaps | days with no row: 1 gap(s): 2026-02-27 to 2026-02-27 missing (this is an event date in a small table, so a day with no row is normal, not missing data) |
| Size of the date range | 165 distinct dates; about 2,900 rows; NULL dates in 0 rows |
| Other date columns | `last_send` runs 2025-12-01 to 2026-05-15 |
| Known lag | 1 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | aggregate query job 365927a8-53d5-4cf7-898e-43cd3fdd4e96 (run on the twin copy `wmt-rev-cdi-prod.persona_labeling_campaign.campaign_message_v1`, same rows and columns) |

## Lineage

BigQuery description: "campaign_message_v1: Braze message_id sent, first/last day and volume. sql/90_campaign/18_message_dim.sql"

- Spec input `legacy.cce_camp_send_mapstatus_c0831_v3`. Lookback 0 days; known_from not set.
- Spec input `raw.crm_activity_daily@1`. Lookback 0 days; known_from not set.
- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.campaign_message_v1](campaign_message_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `channel` | STRING | vehicle: eml or push | not profiled | not profiled | — | nullable, cluster column 1 |
| `message_id` | STRING | Braze message_id | not profiled | not profiled | — | nullable, cluster column 2 |
| `first_send` | DATE | First send | not profiled | not profiled | — | nullable |
| `last_send` | DATE | Last send | not profiled | not profiled | — | nullable |
| `send_days` | INT64 | Send days | not profiled | not profiled | — | nullable |
| `send_rows` | INT64 | Send rows | not profiled | not profiled | — | nullable |
| `customer_sends` | INT64 | Customer sends | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated v1 table is not replaced. Sample build only: see the known issues.
- Only customers of buckets 0-9 are counted and only customers in the bucket key table, so volumes are about a tenth of the full table. Full-size values need a later bucket-range placeholder.
- A message sent before and after the date range gets a row that only counts the range.
- NOT a v1 rebuild of the migrated table: only customers of buckets 0-9 whose id is in the frozen id map are read, while the old builder kept every id. The migrated v1 table stays the real one and this build must not fill it. A faithful full build needs a bucket-range placeholder and a safe way to keep unmapped ids (a later version).
- OWNER DECISION: inherits the id map date issue of crm_activity_daily (the map is frozen at 2026-08-31 and applied to every date); not for historical features before 2026-08-31.
- Build once over one full source window (full_window_only): the grain has no date, so two chunks would write two partial rows for one key. A rebuild is a new version, never an append.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `channel` | OG | DOTCOM | STORE |
| `message_id` | SYN-MESS-1 | SYN-MESS-2 | SYN-MESS-3 |
| `first_send` | 2026-05-15 | 2026-05-06 | 2026-04-05 |
| `last_send` | 2026-05-15 | 2026-05-06 | 2026-04-05 |
| `send_days` | 1 | 3 | 0 |
| `send_rows` | 1 | 3 | 0 |
| `customer_sends` | 1 | 3 | 0 |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
