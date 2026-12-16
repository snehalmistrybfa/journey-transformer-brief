# wmt-rev-cdi-prod.campaign_features_level_1.daily_customer_trips_v1

- **Logical names:** `daily_customer_trips@1`, `features.level_1.daily_customer_trips@1`
- **Layer/status:** features.level_1 / slice_versioned; BigQuery: **CLONE**.
- **What a row means:** For each customer and each day with a purchase: how many trips the customer made.
- **Declared grain:** customer_id, activity_date. This is not a uniqueness test.
- **Partition / cluster:** event_date / customer_bucket, customer_id.
- **Coverage:** 2024-06-01 to 2026-11-30, daily (partition IDs). Gaps: none (no missing day between first and last).
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** 1,140,630,740 rows, 42.5 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/features/level_1/daily_customer_trips/spec.yaml` (see sibling README and SQL)
- **Profile:** 2ad80bbb-2968-4f24-9866-1b4c42a3092a.

## Dates

| Item | Value |
| --- | --- |
| First date | 2024-06-01 (column `event_date`) |
| Last date | 2026-11-30 |
| Cadence | daily (partition IDs) |
| Gaps | none (no missing day between first and last) |
| Size of the date range | 913 partitions |
| Other date columns | none |
| Known lag | 1 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 2fb1a33a-6e47-40b3-ba3a-f03fc42948e7) |

## Lineage

BigQuery description: "3.0a exact daily trips per customer from cce_l0_lines_ext2y_withhealth_v1 (2024-06-01..2026-11-30), buckets 0-9, 20-64, 120-159. trips_withhealth = distinct trip_key over all purchase lines (is_return = false); trips_nohealth = same over non-health purchase lines. includes health lines (OP-158). NOTE: store data after 2026-08-31 waits on the open fall-2026 store ID check."

- Spec input `legacy.cce_daily_cust_trips_v1`. Lookback 0 days; known_from not set.
- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.cce_daily_cust_trips_v1](cce_daily_cust_trips_v1.md).
- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.cce_l0_lines_ext2y_withhealth_v1](cce_l0_lines_ext2y_withhealth_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | 0.000 | 141615 | — | nullable, cluster column 2 |
| `customer_bucket` | INT64 | Customer bucket | 0.000 | 10 | — | nullable, cluster column 1 |
| `event_date` | DATE | From the name: event date. | 0.000 | 1 | — | nullable, partition column |
| `trip_count_including_health` | INT64 | This is the number of distinct trips on the date across all purchase lines, including health items. | 0.000 | 30 | mean 1.384, p50 1, p95 3 | nullable |
| `trip_count_without_health` | INT64 | This is the number of distinct trips on the date that included non-health purchase lines. | 0.000 | 30 | mean 1.361, p50 1, p95 3 | nullable |

## Quirks and traps

- Store data after 2026-08-31 waits on the open fall-2026 store ID check (note in the old builder).
- A day with only health lines has `trip_count_without_health` = 0 (the row is kept).
- The old table ends on 2026-11-30.
- This table overlaps with the `all` rows of `daily_customer_category_activity` (its `trips`). The old check `91_check_totals` compares them; whether to keep both is for the migration map (step 2).
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `customer_bucket` | 3 | 7 | 0 |
| `event_date` | 2026-11-30 | 2026-11-21 | 2026-10-21 |
| `trip_count_including_health` | 1 | 3 | 0 |
| `trip_count_without_health` | 1 | 3 | 0 |

## Evidence

- TABLES: `4c9d50ad-e164-4cfb-842f-e001439ffab7` (dataset metadata query).
- COLUMNS: `3b09b2ef-a05f-43d7-ab5d-121ad657bf6f` (dataset metadata query).
- COLUMN_FIELD_PATHS: `7f93efb6-97db-4c65-9cad-bdc3ed80ee36` (dataset metadata query).
- TABLE_OPTIONS: `776804fe-79ec-42c8-95a4-8ac5c3a0f002` (dataset metadata query).
- PARTITIONS: `d9656a29-137a-4f55-a6ee-d3a45d05e13c` (dataset metadata query).
- VIEWS: `cb209182-63b2-4c23-bae2-b76d783fca57` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
