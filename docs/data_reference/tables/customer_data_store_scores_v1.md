# wmt-rev-cdi-prod.campaign_features_level_2.customer_data_store_scores_v1

- **Logical names:** `customer_data_store_scores@1`
- **Layer/status:** features.level_2 / migrated_copy_only; BigQuery: **CLONE**.
- **What a row means:** Customer data store (CDS) model scores for each customer at a cut: eight propensity scores (paid Walmart+, online purchase, online general merchandise purchase, app engagement, scheduled pickup, scheduled delivery, fast delivery, pickup and delivery) from a snapshot taken on 2026-04-20; the predicted store and online sales amount from the 2026-07-31 snapshot; and the five-year predicted store and online sales for two periods.
- **Declared grain:** customer_bucket, customer_id, cut_date. This is not a uniqueness test.
- **Partition / cluster:** — / customer_bucket, customer_id.
- **Coverage:** 2026-05-31 to 2026-08-31, irregular snapshots (2 dates, median 92 days apart) (distinct values of `cut_date`). Gaps: all dates: 2026-05-31, 2026-08-31.
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 4,107,106 rows, 649.3 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/features/level_2/customer_data_store_scores_v1/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2026-05-31 (column `cut_date`) |
| Last date | 2026-08-31 |
| Cadence | irregular snapshots (2 dates, median 92 days apart) (distinct values of `cut_date`) |
| Gaps | all dates: 2026-05-31, 2026-08-31 |
| Size of the date range | 2 distinct dates; about 4,107,100 rows in buckets 0-9; NULL dates in 0 rows |
| Other date columns | `snapshot_date` runs 2026-04-20 to 2026-04-20; `spend_snapshot_end_date` runs 2026-07-31 to 2026-07-31 |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | aggregate query job bbbfffd5-0950-45e9-be7e-5dc006c6d42f, buckets 0-9 only |

## Lineage

BigQuery description: "task 2.3.3 CDS score component: one row per bucket x cust_uniq_id x cut_date; buckets 0-9; cuts 2026-08-31 and 2026-05-31; INCLUDES HEALTH SPEND (includes_health_spend, ma-ops1861), three-arm use only, never in default features; spend scores pinned snapshot_ver_dt <= cut; sql harness/sql/cds_ext_2_3_3/gen_cds_ext.py"

- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.cce_f_cds_ext_scores_v1](cce_f_cds_ext_scores_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `customer_bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable, cluster column 1 |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 2 |
| `cut_date` | DATE | Cut date | not profiled | not profiled | — | nullable |
| `includes_health_spend` | BOOL | Includes health spend | not profiled | not profiled | — | nullable |
| `customer_data_paid_walmart_plus_propensity_score` | FLOAT64 | Model score for how likely the customer is to have a paid Walmart Plus membership. | not profiled | not profiled | — | nullable |
| `online_purchase_propensity_score` | FLOAT64 | This is the customer's estimated propensity to make an online purchase. | not profiled | not profiled | — | nullable |
| `customer_data_online_general_merchandise_propensity_score` | FLOAT64 | Model score for how likely the customer is to buy general merchandise online. | not profiled | not profiled | — | nullable |
| `customer_data_app_engagement_propensity_score` | FLOAT64 | Model score for how likely the customer is to engage with the app. | not profiled | not profiled | — | nullable |
| `scheduled_pickup_propensity_score` | FLOAT64 | This is the customer's estimated propensity to use scheduled pickup. | not profiled | not profiled | — | nullable |
| `scheduled_delivery_propensity_score` | FLOAT64 | This is the customer's estimated propensity to use scheduled delivery. | not profiled | not profiled | — | nullable |
| `customer_data_fast_delivery_propensity_score` | FLOAT64 | Model score for how likely the customer is to use fast delivery. | not profiled | not profiled | — | nullable |
| `customer_data_pickup_and_delivery_propensity_score` | FLOAT64 | Model score for how likely the customer is to use online pickup or delivery. | not profiled | not profiled | — | nullable |
| `snapshot_date` | DATE | The date of the snapshot used for the customer score record. | not profiled | not profiled | — | nullable |
| `customer_data_snapshot_predicted_store_sales_amount` | FLOAT64 | Customer’s predicted store purchase dollars from the predictive spending snapshot. | not profiled | not profiled | — | nullable |
| `customer_data_snapshot_predicted_online_sales_amount` | FLOAT64 | Customer’s predicted online purchase dollars from the predictive spending snapshot. | not profiled | not profiled | — | nullable |
| `customer_data_5y_predicted_store_sales_amount_period_0` | FLOAT64 | Customer’s predicted store purchase dollars for period 0 from the five-year model. | not profiled | not profiled | — | nullable |
| `customer_data_5y_predicted_online_sales_amount_period_0` | FLOAT64 | Customer’s predicted online purchase dollars for period 0 from the five-year model. | not profiled | not profiled | — | nullable |
| `customer_data_5y_predicted_store_sales_amount_period_1` | FLOAT64 | Customer’s predicted store purchase dollars for period 1 from the five-year model. | not profiled | not profiled | — | nullable |
| `customer_data_5y_predicted_online_sales_amount_period_1` | FLOAT64 | Customer’s predicted online purchase dollars for period 1 from the five-year model. | not profiled | not profiled | — | nullable |
| `spend_snapshot_end_date` | DATE | Spend snapshot end date | not profiled | not profiled | — | nullable |
| `spend_snapshot_version_date` | DATE | This is the date of the snapshot version used to calculate the customer's spend score. | not profiled | not profiled | — | nullable |
| `spend_missing_reason` | STRING | Spend missing reason | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated table is not replaced.
- Includes health spend (column `includes_health_spend` is TRUE on every row). Three-arm use only; never in default features.
- Only the builder for cut 2026-08-31 is on disk. The old table description also names cut 2026-05-31; nothing here shows how those rows (if any) were made.
- The customer list is the scratch table made at the 2026-08-31 cut (known from that day). It is used for every cut, so for the 2026-05-31 cut the list of customers comes from facts known later.
- The spend snapshots were written 2026-08-01 and last changed 2026-08-05 (leak guard note), so they are known from 2026-08-06 at the earliest. They are fine for the 2026-08-31 cut and not for an earlier as-of date.
- The propensity snapshot is dated 2026-04-20 for every customer, so the scores do not move between cuts.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `customer_bucket` | 3 | 7 | 0 |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `cut_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `includes_health_spend` | true | false | false |
| `customer_data_paid_walmart_plus_propensity_score` | 12.48 | 3.97 | 0.0 |
| `online_purchase_propensity_score` | 12.48 | 3.97 | 0.0 |
| `customer_data_online_general_merchandise_propensity_score` | 12.48 | 3.97 | 0.0 |
| `customer_data_app_engagement_propensity_score` | 12.48 | 3.97 | 0.0 |
| `scheduled_pickup_propensity_score` | 12.48 | 3.97 | 0.0 |
| `scheduled_delivery_propensity_score` | 12.48 | 3.97 | 0.0 |
| `customer_data_fast_delivery_propensity_score` | 12.48 | 3.97 | 0.0 |
| `customer_data_pickup_and_delivery_propensity_score` | 12.48 | 3.97 | 0.0 |
| `snapshot_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `customer_data_snapshot_predicted_store_sales_amount` | 12.48 | 3.97 | 0.0 |
| `customer_data_snapshot_predicted_online_sales_amount` | 12.48 | 3.97 | 0.0 |
| `customer_data_5y_predicted_store_sales_amount_period_0` | 12.48 | 3.97 | 0.0 |
| `customer_data_5y_predicted_online_sales_amount_period_0` | 12.48 | 3.97 | 0.0 |
| `customer_data_5y_predicted_store_sales_amount_period_1` | 12.48 | 3.97 | 0.0 |
| `customer_data_5y_predicted_online_sales_amount_period_1` | 12.48 | 3.97 | 0.0 |
| `spend_snapshot_end_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `spend_snapshot_version_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `spend_missing_reason` | syn_spend_missin_1 | syn_spend_missin_2 | syn_spend_missin_3 |

## Evidence

- TABLES: `f25fdd9c-3b3e-4055-b627-64772fd82835` (dataset metadata query).
- COLUMNS: `b8ce7dd1-4de6-418b-ba8f-eaafc96ba518` (dataset metadata query).
- COLUMN_FIELD_PATHS: `282a95a4-7d4f-4a9c-bbc8-2c763a21b491` (dataset metadata query).
- TABLE_OPTIONS: `851501d4-2bb7-4a37-9b83-bfa45ce54045` (dataset metadata query).
- PARTITIONS: `cf7ff785-fdee-4fba-b2f2-4a8003399f3c` (dataset metadata query).
- VIEWS: `50bc1010-bb2f-4cb5-b58f-12dace6e5651` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
