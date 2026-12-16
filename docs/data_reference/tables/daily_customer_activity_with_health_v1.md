# wmt-rev-cdi-prod.campaign_features_level_1.daily_customer_activity_with_health_v1

- **Logical names:** `daily_customer_activity_with_health@1`, `features.level_1.daily_customer_activity_with_health@1`
- **Layer/status:** features.level_1 / slice_versioned; BigQuery: **CLONE**.
- **What a row means:** For each customer and each day with a purchase: how much the customer spent and how many different trips they made.
- **Declared grain:** customer_id, visit_date. This is not a uniqueness test.
- **Partition / cluster:** visit_date / customer_bucket, customer_id.
- **Coverage:** 2025-03-01 to 2026-11-30, daily (distinct values of `visit_date`). Gaps: none (no missing day between first and last).
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** 465,843,040 rows, 17.4 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/features/level_1/daily_customer_activity_with_health/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2025-03-01 (column `visit_date`) |
| Last date | 2026-11-30 |
| Cadence | daily (distinct values of `visit_date`) |
| Gaps | none (no missing day between first and last) |
| Size of the date range | 640 distinct dates; about 84,699,800 rows in buckets 0-9; NULL dates in 0 rows |
| Other date columns |  Table is partitioned by month (21 monthly partitions, 2025-03 to 2026-11); dates below are day values inside them. |
| Known lag | 1 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | aggregate query job 71a4909a-843a-40b9-95a6-580afb0042fe, buckets 0-9 only |

## Lineage

BigQuery description: "plan v3 1.3b work table: customer x day spend and trips, includes health lines; visit dates 2025-03-01..2026-11-30; customer groups 0-9 and 20-99; sql helpers/pop_1_3b/sql/p13b_01_daily.sql"

- Spec input `legacy.cce_p5_daily_wh_v1`. Lookback 0 days; known_from not set.
- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.cce_p5_daily_wh_v1](cce_p5_daily_wh_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_features_level_2.customer_journey_membership_v1](customer_journey_membership_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_features_level_2.customer_journey_payment_household_v1](customer_journey_payment_household_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 2 |
| `customer_bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable, cluster column 1 |
| `visit_date` | DATE | Visit date | not profiled | not profiled | — | nullable, partition column |
| `spend` | FLOAT64 | SUM(gmv_order_amt) over lines, online + store | not profiled | not profiled | — | nullable |
| `trips` | INT64 | From the name: trips. | not profiled | not profiled | — | nullable |

## Quirks and traps

- Same rows and values as the old table for buckets 0-9; NOT a rebuild from sources. The old table holds buckets 0-9 and 20-64; only 0-9 is read.
- Dates in the old table: 2025-03-01 to 2026-11-30 (the old builder fixed them; the first cut's 365-day population window and the last cut's 91-day label window).
- The old table was made as a short-lived work table in the scratch dataset (old builder comment); it now sits in persona_labeling_campaign. Whether it should be kept is open.
- Store data after 2026-08-31 waits on the open fall-2026 store ID check (note in the old rollup builders), so spend and trips after that day may miss store purchases.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `customer_bucket` | 3 | 7 | 0 |
| `visit_date` | 2026-11-30 | 2026-11-21 | 2026-10-21 |
| `spend` | 12.48 | 3.97 | 0.0 |
| `trips` | 1 | 3 | 0 |

## Evidence

- TABLES: `4c9d50ad-e164-4cfb-842f-e001439ffab7` (dataset metadata query).
- COLUMNS: `3b09b2ef-a05f-43d7-ab5d-121ad657bf6f` (dataset metadata query).
- COLUMN_FIELD_PATHS: `7f93efb6-97db-4c65-9cad-bdc3ed80ee36` (dataset metadata query).
- TABLE_OPTIONS: `776804fe-79ec-42c8-95a4-8ac5c3a0f002` (dataset metadata query).
- PARTITIONS: `d9656a29-137a-4f55-a6ee-d3a45d05e13c` (dataset metadata query).
- VIEWS: `cb209182-63b2-4c23-bae2-b76d783fca57` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
