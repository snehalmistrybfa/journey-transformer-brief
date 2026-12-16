# wmt-rev-cdi-prod.campaign_features_level_2.customer_returns_cancels_v2

- **Logical names:** `customer_returns_cancels@2`
- **Layer/status:** features.level_2 / slice_versioned; BigQuery: **BASE TABLE**.
- **What a row means:** For each customer and as-of date D: how many orders, how many units and how much money the customer bought in the 30, 90, 180 and 365 days before D (D-30 to D-1 and so on), for all channels together, online only and in store only.
- **Declared grain:** customer_id, as_of_date. This is not a uniqueness test.
- **Partition / cluster:** cut_date / customer_bucket, customer_id.
- **Coverage:** 2026-05-31 to 2026-08-31, irregular snapshots (2 dates, median 92 days apart) (partition IDs). Gaps: all dates: 2026-05-31, 2026-08-31.
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** 35,110,046 rows, 11.7 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/features/level_2/customer_returns_cancels_v2/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2026-05-31 (column `cut_date`) |
| Last date | 2026-08-31 |
| Cadence | irregular snapshots (2 dates, median 92 days apart) (partition IDs) |
| Gaps | all dates: 2026-05-31, 2026-08-31 |
| Size of the date range | 2 partitions |
| Other date columns | none |
| Known lag | 1 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | input `raw.store_order_lines_health_free@1` known from 2026-08-31; input `raw.online_order_lines_health_free@1` known from 2026-08-31 |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 5d87fdeb-8577-4f1a-afde-dc23a7849832) |

## Lineage

BigQuery description: "task 2.1.2 r2 purchase denominators per (cust_uniq_id, bucket, cut_date); cut 2026-05-31; buckets 0-9 and 20-99; health-free; return and cancel columns blocked"

- Spec input `raw.store_order_lines_health_free@1`. Lookback 365 days; known_from 2026-08-31.
- Spec input `raw.online_order_lines_health_free@1`. Lookback 365 days; known_from 2026-08-31.

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `customer_bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable, cluster column 1 |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 2 |
| `overall_purchase_amount_total_last_180d` | FLOAT64 | Overall purchase amount total over the last 180 days | not profiled | not profiled | — | nullable |
| `overall_purchase_amount_total_last_30d` | FLOAT64 | Overall purchase amount total over the last 30 days | not profiled | not profiled | — | nullable |
| `overall_purchase_amount_total_last_365d` | FLOAT64 | Overall purchase amount total over the last 365 days | not profiled | not profiled | — | nullable |
| `overall_purchase_amount_total_last_90d` | FLOAT64 | Overall purchase amount total over the last 90 days | not profiled | not profiled | — | nullable |
| `overall_purchase_amount_total_to_date` | FLOAT64 | Overall purchase amount total to date | not profiled | not profiled | — | nullable |
| `online_purchase_amount_total_last_180d` | FLOAT64 | Online purchase amount total over the last 180 days | not profiled | not profiled | — | nullable |
| `online_purchase_amount_total_last_30d` | FLOAT64 | Online purchase amount total over the last 30 days | not profiled | not profiled | — | nullable |
| `online_purchase_amount_total_last_365d` | FLOAT64 | Online purchase amount total over the last 365 days | not profiled | not profiled | — | nullable |
| `online_purchase_amount_total_last_90d` | FLOAT64 | Online purchase amount total over the last 90 days | not profiled | not profiled | — | nullable |
| `online_purchase_amount_total_to_date` | FLOAT64 | Online purchase amount total to date | not profiled | not profiled | — | nullable |
| `store_purchase_amount_total_last_180d` | FLOAT64 | Store purchase amount total over the last 180 days | not profiled | not profiled | — | nullable |
| `store_purchase_amount_total_last_30d` | FLOAT64 | Store purchase amount total over the last 30 days | not profiled | not profiled | — | nullable |
| `store_purchase_amount_total_last_365d` | FLOAT64 | Store purchase amount total over the last 365 days | not profiled | not profiled | — | nullable |
| `store_purchase_amount_total_last_90d` | FLOAT64 | Store purchase amount total over the last 90 days | not profiled | not profiled | — | nullable |
| `store_purchase_amount_total_to_date` | FLOAT64 | Store purchase amount total to date | not profiled | not profiled | — | nullable |
| `overall_purchase_orders_count_last_180d` | INT64 | Overall purchase orders count over the last 180 days | not profiled | not profiled | — | nullable |
| `overall_purchase_orders_count_last_30d` | INT64 | Overall purchase orders count over the last 30 days | not profiled | not profiled | — | nullable |
| `overall_purchase_orders_count_last_365d` | INT64 | Overall purchase orders count over the last 365 days | not profiled | not profiled | — | nullable |
| `overall_purchase_orders_count_last_90d` | INT64 | Overall purchase orders count over the last 90 days | not profiled | not profiled | — | nullable |
| `overall_purchase_orders_count_to_date` | INT64 | Overall purchase orders count to date | not profiled | not profiled | — | nullable |
| `online_purchase_orders_count_last_180d` | INT64 | Online purchase orders count over the last 180 days | not profiled | not profiled | — | nullable |
| `online_purchase_orders_count_last_30d` | INT64 | Online purchase orders count over the last 30 days | not profiled | not profiled | — | nullable |
| `online_purchase_orders_count_last_365d` | INT64 | Online purchase orders count over the last 365 days | not profiled | not profiled | — | nullable |
| `online_purchase_orders_count_last_90d` | INT64 | Online purchase orders count over the last 90 days | not profiled | not profiled | — | nullable |
| `online_purchase_orders_count_to_date` | INT64 | Online purchase orders count to date | not profiled | not profiled | — | nullable |
| `store_purchase_orders_count_last_180d` | INT64 | Store purchase orders count over the last 180 days | not profiled | not profiled | — | nullable |
| `store_purchase_orders_count_last_30d` | INT64 | Store purchase orders count over the last 30 days | not profiled | not profiled | — | nullable |
| `store_purchase_orders_count_last_365d` | INT64 | Store purchase orders count over the last 365 days | not profiled | not profiled | — | nullable |
| `store_purchase_orders_count_last_90d` | INT64 | Store purchase orders count over the last 90 days | not profiled | not profiled | — | nullable |
| `store_purchase_orders_count_to_date` | INT64 | Store purchase orders count to date | not profiled | not profiled | — | nullable |
| `overall_purchase_units_total_last_180d` | FLOAT64 | Overall purchase units total over the last 180 days | not profiled | not profiled | — | nullable |
| `overall_purchase_units_total_last_30d` | FLOAT64 | Overall purchase units total over the last 30 days | not profiled | not profiled | — | nullable |
| `overall_purchase_units_total_last_365d` | FLOAT64 | Overall purchase units total over the last 365 days | not profiled | not profiled | — | nullable |
| `overall_purchase_units_total_last_90d` | FLOAT64 | Overall purchase units total over the last 90 days | not profiled | not profiled | — | nullable |
| `overall_purchase_units_total_to_date` | FLOAT64 | Overall purchase units total to date | not profiled | not profiled | — | nullable |
| `online_purchase_units_total_last_180d` | FLOAT64 | Online purchase units total over the last 180 days | not profiled | not profiled | — | nullable |
| `online_purchase_units_total_last_30d` | FLOAT64 | Online purchase units total over the last 30 days | not profiled | not profiled | — | nullable |
| `online_purchase_units_total_last_365d` | FLOAT64 | Online purchase units total over the last 365 days | not profiled | not profiled | — | nullable |
| `online_purchase_units_total_last_90d` | FLOAT64 | Online purchase units total over the last 90 days | not profiled | not profiled | — | nullable |
| `online_purchase_units_total_to_date` | FLOAT64 | Online purchase units total to date | not profiled | not profiled | — | nullable |
| `store_purchase_units_total_last_180d` | FLOAT64 | Store purchase units total over the last 180 days | not profiled | not profiled | — | nullable |
| `store_purchase_units_total_last_30d` | FLOAT64 | Store purchase units total over the last 30 days | not profiled | not profiled | — | nullable |
| `store_purchase_units_total_last_365d` | FLOAT64 | Store purchase units total over the last 365 days | not profiled | not profiled | — | nullable |
| `store_purchase_units_total_last_90d` | FLOAT64 | Store purchase units total over the last 90 days | not profiled | not profiled | — | nullable |
| `store_purchase_units_total_to_date` | FLOAT64 | Store purchase units total to date | not profiled | not profiled | — | nullable |
| `is_customer_data_unavailable_last_365d` | BOOL | This indicates whether customer purchase data is unavailable for the last 365 days. | not profiled | not profiled | — | nullable |
| `observed_days_count` | INT64 | This counts the days on which customer activity was observed in the available history. | not profiled | not profiled | — | nullable |
| `cut_date` | DATE | Cut date | not profiled | not profiled | — | nullable, partition column |

## Quirks and traps

- Switched off (enabled: false): the migrated table is not replaced, and the runner cannot yet run an input that carries both a lookback and a known_from date (tables/TODO.md).
- Same rule as the old build, but no parity record and no comparison with the migrated table yet. The old table was built from the scratch views of store and online lines; this reads the raw tables, slices of those views (buckets 0-9).
- Eleven old columns are not built: the nine `*_to_date` (cumulative) purchase columns, `observed_days_count` and `is_customer_data_unavailable_last_365d`. The old SQL starts the cumulative columns at a hard-coded first day of line history (2025-09-01) and writes the observed days as a number; the runner has no history start date to give. A 365-day window is always whole here because the runner refuses a fill with a gap in its lookback; the old table showed a shorter history as NULL in the 365d columns.
- Identical lines of one order (same item, quantity, amount and day) count once, as in the old build.
- The old table's return and cancel columns were blocked and are not carried; the table holds purchase counts, units and amounts only. The name is old: it is not a returns table.
- The lines input is limited to the customer universe made at the 2026-08-31 cut for every date (`known_from: 2026-08-31`). With the 365-day lookback the runner refuses every as-of date before 2027-08-31.
- The old table holds buckets 0-9 and 20-99; this build reads 0-9 only.
- The old table holds the two cuts 2026-05-31 and 2026-08-31, which are the as-of dates 2026-06-01 and 2026-09-01. One build computes every as-of date in the range.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `customer_bucket` | 3 | 7 | 0 |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `overall_purchase_amount_total_last_180d` | 12.48 | 3.97 | 0.0 |
| `overall_purchase_amount_total_last_30d` | 12.48 | 3.97 | 0.0 |
| `overall_purchase_amount_total_last_365d` | 12.48 | 3.97 | 0.0 |
| `overall_purchase_amount_total_last_90d` | 12.48 | 3.97 | 0.0 |
| `overall_purchase_amount_total_to_date` | 12.48 | 3.97 | 0.0 |
| `online_purchase_amount_total_last_180d` | 12.48 | 3.97 | 0.0 |
| `online_purchase_amount_total_last_30d` | 12.48 | 3.97 | 0.0 |
| `online_purchase_amount_total_last_365d` | 12.48 | 3.97 | 0.0 |
| `online_purchase_amount_total_last_90d` | 12.48 | 3.97 | 0.0 |
| `online_purchase_amount_total_to_date` | 12.48 | 3.97 | 0.0 |
| `store_purchase_amount_total_last_180d` | 12.48 | 3.97 | 0.0 |
| `store_purchase_amount_total_last_30d` | 12.48 | 3.97 | 0.0 |
| `store_purchase_amount_total_last_365d` | 12.48 | 3.97 | 0.0 |
| `store_purchase_amount_total_last_90d` | 12.48 | 3.97 | 0.0 |
| `store_purchase_amount_total_to_date` | 12.48 | 3.97 | 0.0 |
| `overall_purchase_orders_count_last_180d` | 1 | 3 | 0 |
| `overall_purchase_orders_count_last_30d` | 1 | 3 | 0 |
| `overall_purchase_orders_count_last_365d` | 1 | 3 | 0 |
| `overall_purchase_orders_count_last_90d` | 1 | 3 | 0 |
| `overall_purchase_orders_count_to_date` | 1 | 3 | 0 |
| `online_purchase_orders_count_last_180d` | 1 | 3 | 0 |
| `online_purchase_orders_count_last_30d` | 1 | 3 | 0 |
| `online_purchase_orders_count_last_365d` | 1 | 3 | 0 |
| `online_purchase_orders_count_last_90d` | 1 | 3 | 0 |
| `online_purchase_orders_count_to_date` | 1 | 3 | 0 |
| `store_purchase_orders_count_last_180d` | 1 | 3 | 0 |
| `store_purchase_orders_count_last_30d` | 1 | 3 | 0 |
| `store_purchase_orders_count_last_365d` | 1 | 3 | 0 |
| `store_purchase_orders_count_last_90d` | 1 | 3 | 0 |
| `store_purchase_orders_count_to_date` | 1 | 3 | 0 |
| `overall_purchase_units_total_last_180d` | 12.48 | 3.97 | 0.0 |
| `overall_purchase_units_total_last_30d` | 12.48 | 3.97 | 0.0 |
| `overall_purchase_units_total_last_365d` | 12.48 | 3.97 | 0.0 |
| `overall_purchase_units_total_last_90d` | 12.48 | 3.97 | 0.0 |
| `overall_purchase_units_total_to_date` | 12.48 | 3.97 | 0.0 |
| `online_purchase_units_total_last_180d` | 12.48 | 3.97 | 0.0 |
| `online_purchase_units_total_last_30d` | 12.48 | 3.97 | 0.0 |
| `online_purchase_units_total_last_365d` | 12.48 | 3.97 | 0.0 |
| `online_purchase_units_total_last_90d` | 12.48 | 3.97 | 0.0 |
| `online_purchase_units_total_to_date` | 12.48 | 3.97 | 0.0 |
| `store_purchase_units_total_last_180d` | 12.48 | 3.97 | 0.0 |
| `store_purchase_units_total_last_30d` | 12.48 | 3.97 | 0.0 |
| `store_purchase_units_total_last_365d` | 12.48 | 3.97 | 0.0 |
| `store_purchase_units_total_last_90d` | 12.48 | 3.97 | 0.0 |
| `store_purchase_units_total_to_date` | 12.48 | 3.97 | 0.0 |
| `is_customer_data_unavailable_last_365d` | true | false | false |
| `observed_days_count` | 1 | 3 | 0 |
| `cut_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |

## Evidence

- TABLES: `f25fdd9c-3b3e-4055-b627-64772fd82835` (dataset metadata query).
- COLUMNS: `b8ce7dd1-4de6-418b-ba8f-eaafc96ba518` (dataset metadata query).
- COLUMN_FIELD_PATHS: `282a95a4-7d4f-4a9c-bbc8-2c763a21b491` (dataset metadata query).
- TABLE_OPTIONS: `851501d4-2bb7-4a37-9b83-bfa45ce54045` (dataset metadata query).
- PARTITIONS: `cf7ff785-fdee-4fba-b2f2-4a8003399f3c` (dataset metadata query).
- VIEWS: `50bc1010-bb2f-4cb5-b58f-12dace6e5651` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
