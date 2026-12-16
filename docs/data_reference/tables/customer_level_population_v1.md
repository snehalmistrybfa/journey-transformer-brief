# wmt-rev-cdi-prod.campaign_training.customer_level_population_v1

- **Logical names:** `customer_level_population@1`
- **Layer/status:** training / migrated_copy_only; BigQuery: **CLONE**.
- **What a row means:** Copy of the old customer-level population: one row per customer and cut with a trip in the 365 days before, with the customer level of the next 91 days as a label (never a feature).
- **Declared grain:** cut_date, customer_id. This is not a uniqueness test.
- **Partition / cluster:** cut_date / customer_bucket, customer_id.
- **Coverage:** 2026-02-28 to 2026-08-31, irregular snapshots (3 dates, median 92 days apart) (partition IDs). Gaps: all dates: 2026-02-28, 2026-05-31, 2026-08-31.
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 32,952,455 rows, 2.7 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/training/customer_level_population/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2026-02-28 (column `cut_date`) |
| Last date | 2026-08-31 |
| Cadence | irregular snapshots (3 dates, median 92 days apart) (partition IDs) |
| Gaps | all dates: 2026-02-28, 2026-05-31, 2026-08-31 |
| Size of the date range | 3 partitions |
| Other date columns | none |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 6f612777-4920-49f5-9e24-e0298142d843) |

## Lineage

BigQuery description: "plan v3 1.3b: as-of eligible population customer x cut (>= 1 trip in 365 days to the cut), start and earlier 91-day levels, LABEL 91-day next level (lbl_ columns read after the cut by design), includes health lines; sql helpers/pop_1_3b/sql/p13b_04_pop.sql"

- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.cce_p5_pop_by_start_v1](cce_p5_pop_by_start_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `cut_date` | DATE | Cut date | not profiled | not profiled | — | nullable, partition column |
| `send_date` | DATE | From the name: send date. | not profiled | not profiled | — | nullable |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 2 |
| `customer_bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable, cluster column 1 |
| `earlier_level` | INT64 | Earlier level | not profiled | not profiled | — | nullable |
| `start_level` | INT64 | Start level | not profiled | not profiled | — | nullable |
| `overall_spend_total_last_91d` | FLOAT64 | This is the customer's total spend during the 91-day period. | not profiled | not profiled | — | nullable |
| `overall_trip_count_last_91d` | INT64 | This is the customer's trip count during the 91 days before the cut. | not profiled | not profiled | — | nullable |
| `label_overall_customer_level_within_91d` | INT64 | This gives the customer's level in the next 91-day period after the cut date. | not profiled | not profiled | — | nullable |
| `label_overall_zero_purchase_within_91d` | INT64 | This indicates whether the customer made no purchases in the next 91-day period after the cut date. | not profiled | not profiled | — | nullable |
| `includes_health_lines` | INT64 | Includes health lines | not profiled | not profiled | — | nullable |

## Quirks and traps

- Keep the migrated copy. The old population and levels do not meet the new training rules.
- The old population requires a trip in the 365 days up to the cut. It is not the Segment R send population.
- The send_date column is the as-of day (the day after cut_date), not a campaign send date.
- The August 2026 cut is the only cut whose fitted level boundaries were known before its as-of day.
- label_overall_customer_level_within_91d and label_overall_zero_purchase_within_91d are labels, not features.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `cut_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `send_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `customer_bucket` | 3 | 7 | 0 |
| `earlier_level` | 1 | 3 | 0 |
| `start_level` | 1 | 3 | 0 |
| `overall_spend_total_last_91d` | 12.48 | 3.97 | 0.0 |
| `overall_trip_count_last_91d` | 1 | 3 | 0 |
| `label_overall_customer_level_within_91d` | 1 | 3 | 0 |
| `label_overall_zero_purchase_within_91d` | 1 | 3 | 0 |
| `includes_health_lines` | 1 | 3 | 0 |

## Evidence

- TABLES: `c2882477-0d67-40d7-92d3-e7073c0bbcca` (dataset metadata query).
- COLUMNS: `fa37cb81-9e57-46fb-8fb1-53cc25fec4f5` (dataset metadata query).
- COLUMN_FIELD_PATHS: `15827572-762f-4775-b476-85881dc0e174` (dataset metadata query).
- TABLE_OPTIONS: `ef0edd29-1a7e-47a5-8ff7-80b9078c69f6` (dataset metadata query).
- PARTITIONS: `bd78d7a0-850c-4a71-97dc-9eeaffcf19f5` (dataset metadata query).
- VIEWS: `f59d28c5-f059-41da-a07d-127af360be4d` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
