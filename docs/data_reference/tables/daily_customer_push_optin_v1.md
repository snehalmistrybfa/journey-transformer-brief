# wmt-rev-cdi-prod.campaign_features_level_1.daily_customer_push_optin_v1

- **Logical names:** `daily_customer_push_optin@1`, `features.level_1.daily_customer_push_optin@1`
- **Layer/status:** features.level_1 / slice_versioned; BigQuery: **CLONE**.
- **What a row means:** For each customer and each daily snapshot of the push opt-in list: whether any of the customer's email hashes is opted in to batch push (`has_any_push_opt_in`), how many email hashes the customer has, and how many of them are opted in.
- **Declared grain:** customer_id, snapshot_dt. This is not a uniqueness test.
- **Partition / cluster:** snapshot_dt / customer_bucket, customer_id.
- **Coverage:** 2026-07-30 to 2026-08-31, daily (partition IDs). Gaps: none (no missing day between first and last).
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** 612,139,919 rows, 31.9 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/features/level_1/daily_customer_push_optin/spec.yaml` (see sibling README and SQL)
- **Profile:** 2930dd1b-a194-47e1-bb1a-b62f8b3b4283.

## Dates

| Item | Value |
| --- | --- |
| First date | 2026-07-30 (column `snapshot_dt`) |
| Last date | 2026-08-31 |
| Cadence | daily (partition IDs) |
| Gaps | none (no missing day between first and last) |
| Size of the date range | 33 partitions |
| Other date columns | none |
| Known lag | 1 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | input `legacy.cce_push_optin_daily_c0831_v1` known from 2026-08-31 |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 2fb1a33a-6e47-40b3-ba3a-f03fc42948e7) |

## Lineage

BigQuery description: "optin_storefmt: daily push opt-in per customer, snapshots 2026-07-30..2026-08-31, known_at = snapshot_dt; no source for cut 2026-05-31; sql harness/sql/optin_storefmt/03_push_optin_daily_c0831_v1.sql"

- Spec input `legacy.cce_push_optin_daily_c0831_v1`. Lookback 0 days; known_from 2026-08-31.
- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.cce_push_optin_daily_c0831_v1](cce_push_optin_daily_c0831_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_features_level_2.customer_journey_send_fatigue_v1](customer_journey_send_fatigue_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | 0.000 | 2056059 | — | nullable, cluster column 2 |
| `customer_bucket` | INT64 | Customer bucket | 0.000 | 10 | — | nullable, cluster column 1 |
| `snapshot_dt` | DATE | Snapshot date | 0.000 | 1 | — | nullable, partition column |
| `known_at` | DATE | Known at | 0.000 | 1 | — | nullable |
| `has_any_push_opt_in` | INT64 | This indicates whether the customer has opted in to push notifications in the daily snapshot. | 0.000 | 2 | — | nullable |
| `email_hash_count` | INT64 | This counts email hashes associated with the customer in the push opt-in snapshot. | not profiled | not profiled | — | nullable |
| `opted_in_email_hash_count` | INT64 | This counts email hashes associated with the customer that are marked as opted in. | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false): the runner does not know the old input table name yet (tables/TODO.md); the migrated table is not replaced.
- Same rows and values as the old table for buckets 0-9; NOT a rebuild from sources. The old table holds buckets 0-9 and 20-99; only 0-9 is read.
- Daily snapshots exist only for 2026-07-30 to 2026-08-31 (33 days). There is no source for the 2026-05-31 cut.
- The email-to-customer map was made at the 2026-08-31 cut and is applied to every snapshot day, so an earlier snapshot is linked to customers with a later map. Hence known_from 2026-08-31 on the input.
- The old builder reads the opt-in copy gpa_wplus_stg.push_optin_copy in project wmt-ecommerce-operations (outside the pipeline) and the email map (a level 1 table of batch l1-1).
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `customer_bucket` | 3 | 7 | 0 |
| `snapshot_dt` | 2026-08-31 | 2026-08-22 | 2026-07-30 |
| `known_at` | 2026-08-31 | 2026-08-22 | 2026-07-30 |
| `has_any_push_opt_in` | 1 | 3 | 0 |
| `email_hash_count` | 1 | 3 | 0 |
| `opted_in_email_hash_count` | 1 | 3 | 0 |

## Evidence

- TABLES: `4c9d50ad-e164-4cfb-842f-e001439ffab7` (dataset metadata query).
- COLUMNS: `3b09b2ef-a05f-43d7-ab5d-121ad657bf6f` (dataset metadata query).
- COLUMN_FIELD_PATHS: `7f93efb6-97db-4c65-9cad-bdc3ed80ee36` (dataset metadata query).
- TABLE_OPTIONS: `776804fe-79ec-42c8-95a4-8ac5c3a0f002` (dataset metadata query).
- PARTITIONS: `d9656a29-137a-4f55-a6ee-d3a45d05e13c` (dataset metadata query).
- VIEWS: `cb209182-63b2-4c23-bae2-b76d783fca57` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
