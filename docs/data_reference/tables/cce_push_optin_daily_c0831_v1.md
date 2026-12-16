# wmt-rev-cdi-prod.persona_labeling_campaign.cce_push_optin_daily_c0831_v1

- **Logical names:** `legacy.cce_push_optin_daily_c0831_v1`
- **Layer/status:** — / —; BigQuery: **BASE TABLE**.
- **What a row means:** "optin_storefmt: daily push opt-in per customer, snapshots 2026-07-30..2026-08-31, known_at = snapshot_dt; no source for cut 2026-05-31; sql harness/sql/optin_storefmt/03_push_optin_daily_c0831_v1.sql"
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** snapshot_dt / bucket, cust_uniq_id.
- **Coverage:** 2026-07-30 to 2026-08-31, daily (partition IDs). Gaps: none (no missing day between first and last).
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 612,139,919 rows, 31.9 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2026-07-30 (column `snapshot_dt`) |
| Last date | 2026-08-31 |
| Cadence | daily (partition IDs) |
| Gaps | none (no missing day between first and last) |
| Size of the date range | 33 partitions |
| Other date columns | none |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-12-12 |
| Last changed in BigQuery | 2026-12-12 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 62a2e7e7-8ebc-4b5a-9733-70e69c6ef34d) |

## Lineage

BigQuery description: "optin_storefmt: daily push opt-in per customer, snapshots 2026-07-30..2026-08-31, known_at = snapshot_dt; no source for cut 2026-05-31; sql harness/sql/optin_storefmt/03_push_optin_daily_c0831_v1.sql"

- Downstream: [wmt-rev-cdi-prod.campaign_features_level_1.daily_customer_push_optin_v1](daily_customer_push_optin_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `cust_uniq_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 2 |
| `bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable, cluster column 1 |
| `snapshot_dt` | DATE | Snapshot date | not profiled | not profiled | — | nullable, partition column |
| `known_at` | DATE | Known at | not profiled | not profiled | — | nullable |
| `push_optin_any` | INT64 | This indicates whether the customer has opted in to push notifications in the daily snapshot. | not profiled | not profiled | — | nullable |
| `n_email_hashes` | INT64 | This counts email hashes associated with the customer in the push opt-in snapshot. | not profiled | not profiled | — | nullable |
| `n_email_hashes_optin` | INT64 | This counts email hashes associated with the customer that are marked as opted in. | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `cust_uniq_id` | 1 | 3 | 0 |
| `bucket` | 3 | 7 | 0 |
| `snapshot_dt` | 2026-08-31 | 2026-08-22 | 2026-07-30 |
| `known_at` | 2026-08-31 | 2026-08-22 | 2026-07-30 |
| `push_optin_any` | 1 | 3 | 0 |
| `n_email_hashes` | 1 | 3 | 0 |
| `n_email_hashes_optin` | 1 | 3 | 0 |

## Evidence

- TABLES: `773b42e7-d16d-4516-8f60-ab1ab2ac089d` (dataset metadata query).
- COLUMNS: `6803b089-5f44-4930-9fc0-9d16f6553e18` (dataset metadata query).
- COLUMN_FIELD_PATHS: `5c8cb28c-f1fd-4a5f-a393-5cb5db1cf073` (dataset metadata query).
- TABLE_OPTIONS: `2ead557b-3918-4f32-8cf4-59276b76599e` (dataset metadata query).
- PARTITIONS: `1fbce3ed-5d49-49c9-be88-5331e9283eb5` (dataset metadata query).
- VIEWS: `73ef7705-e502-461b-858d-0e2dd8c2d81a` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
