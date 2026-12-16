# wmt-rev-cdi-prod.campaign_features_level_2.customer_data_store_history_v2

- **Logical names:** `customer_data_store_history@2`
- **Layer/status:** features.level_2 / migrated_copy_only; BigQuery: **CLONE**.
- **What a row means:** History component of the customer data store (CDS) block, at the cuts 2026-05-31 and 2026-08-31.
- **Declared grain:** customer_bucket, customer_id, cut_date. This is not a uniqueness test.
- **Partition / cluster:** — / cut_date, customer_bucket, customer_id.
- **Coverage:** 2026-05-31 to 2026-08-31, irregular snapshots (2 dates, median 92 days apart) (distinct values of `cut_date`). Gaps: all dates: 2026-05-31, 2026-08-31.
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 4,107,106 rows, 922.1 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/features/level_2/customer_data_store_history_v2/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2026-05-31 (column `cut_date`) |
| Last date | 2026-08-31 |
| Cadence | irregular snapshots (2 dates, median 92 days apart) (distinct values of `cut_date`) |
| Gaps | all dates: 2026-05-31, 2026-08-31 |
| Size of the date range | 2 distinct dates; about 4,107,100 rows in buckets 0-9; NULL dates in 0 rows |
| Other date columns | `trailing_52_week_snapshot_end_date` runs 2026-07-31 to 2026-07-31; `trailing_52_week_snapshot_version_date` runs 2026-08-01 to 2026-08-01 |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | aggregate query job e774da6e-b705-4187-a1f3-229bf896c305, buckets 0-9 only |

## Lineage

BigQuery description: "plan v3 2.3.1 history component of cce_f_cds_ext_v1: plain T52 2y health-free SBU spend, browse, scheduled delivery (cut 08-31 only; 05-31 NULL, 0 of 12 snapshots safe) + daily sessions via frozen pre-cut feb26 id map + has_precut_map + W+ cancels via same map (source ends 2026-05-25, ruling H2); sessions NULL (H1); buckets 0-9; sql harness/sql/cds_ext_2_3_1/gen.py"

- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.cce_f_cds_ext_history_v2](cce_f_cds_ext_history_v2.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `customer_bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable, cluster column 2 |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 3 |
| `cut_date` | DATE | Cut date | not profiled | not profiled | — | nullable, cluster column 1 |
| `trailing_52_week_store_food_sales_amount_this_year` | FLOAT64 | This is the customer's store sales amount for food in the current-year trailing 52-week data. | not profiled | not profiled | — | nullable |
| `trailing_52_week_store_consumables_sales_amount_this_year` | FLOAT64 | This is the customer's store sales amount for consumables in the current-year trailing 52-week data. | not profiled | not profiled | — | nullable |
| `trailing_52_week_store_general_merchandise_sales_amount_this_year` | FLOAT64 | This is the customer's store sales amount for general merchandise in the current-year trailing 52-week data. | not profiled | not profiled | — | nullable |
| `trailing_52_week_store_fashion_sales_amount_this_year` | FLOAT64 | This is the customer's store sales amount for fashion in the current-year trailing 52-week data. | not profiled | not profiled | — | nullable |
| `store_health_free_sales_amount_last_52w` | FLOAT64 | This is the customer's in-store sales amount excluding health items over the trailing 52 weeks at the current snapshot. | not profiled | not profiled | — | nullable |
| `trailing_52_week_online_sales_amount_food_this_year` | FLOAT64 | This is the customer's online sales amount for food in the current-year trailing 52-week snapshot. | not profiled | not profiled | — | nullable |
| `trailing_52_week_online_sales_amount_consumables_this_year` | FLOAT64 | This is the customer's online sales amount for consumables in the current-year trailing 52-week snapshot. | not profiled | not profiled | — | nullable |
| `trailing_52_week_online_sales_amount_general_merchandise_this_year` | FLOAT64 | This is the customer's online sales amount for the presumed general merchandise category in the current-year trailing 52-week snapshot. | not profiled | not profiled | — | nullable |
| `trailing_52_week_online_sales_amount_fashion_this_year` | FLOAT64 | This is the customer's online sales amount for fashion in the current-year trailing 52-week snapshot. | not profiled | not profiled | — | nullable |
| `online_non_health_sales_amount_period_0_last_52w` | FLOAT64 | Online sales across food, consumables, general merchandise and fashion in the current trailing 52-week period. | not profiled | not profiled | — | nullable |
| `trailing_52_week_store_food_sales_amount_1_year_ago` | FLOAT64 | This is the customer's store sales amount for food in the trailing 52-week period one year ago. | not profiled | not profiled | — | nullable |
| `trailing_52_week_store_consumables_sales_amount_1_year_ago` | FLOAT64 | This is the customer's store sales amount for consumables in the trailing 52-week period one year ago. | not profiled | not profiled | — | nullable |
| `trailing_52_week_store_general_merchandise_sales_amount_1_year_ago` | FLOAT64 | This is the customer's store sales amount for general merchandise in the trailing 52-week period one year ago. | not profiled | not profiled | — | nullable |
| `trailing_52_week_store_fashion_sales_amount_1_year_ago` | FLOAT64 | This is the customer's store sales amount for fashion in the trailing 52-week period one year ago. | not profiled | not profiled | — | nullable |
| `store_health_free_sales_amount_last_52w_1y_ago` | FLOAT64 | This is the customer's in-store sales amount excluding health items over the trailing 52 weeks, measured at a snapshot from one year ago. | not profiled | not profiled | — | nullable |
| `trailing_52_week_online_sales_amount_food_one_year_ago` | FLOAT64 | This is the customer's online sales amount for food in the trailing 52-week snapshot from one year ago. | not profiled | not profiled | — | nullable |
| `trailing_52_week_online_sales_amount_consumables_one_year_ago` | FLOAT64 | This is the customer's online sales amount for consumables in the trailing 52-week snapshot from one year ago. | not profiled | not profiled | — | nullable |
| `trailing_52_week_online_sales_amount_general_merchandise_one_year_ago` | FLOAT64 | This is the customer's online sales amount for the presumed general merchandise category in the trailing 52-week snapshot from one year ago. | not profiled | not profiled | — | nullable |
| `trailing_52_week_online_sales_amount_fashion_one_year_ago` | FLOAT64 | This is the customer's online sales amount for fashion in the trailing 52-week snapshot from one year ago. | not profiled | not profiled | — | nullable |
| `trailing_52_week_online_health_free_sales_amount_1_year_ago` | FLOAT64 | This is the customer's online sales amount excluding health items for the trailing 52-week period one year ago. | not profiled | not profiled | — | nullable |
| `trailing_52_week_store_food_sales_amount_2_years_ago` | FLOAT64 | This is the customer's store sales amount for food in the trailing 52-week period two years ago. | not profiled | not profiled | — | nullable |
| `trailing_52_week_store_consumables_sales_amount_2_years_ago` | FLOAT64 | This is the customer's store sales amount for consumables in the trailing 52-week period two years ago. | not profiled | not profiled | — | nullable |
| `store_general_merchandise_sales_amount_last_52w_2y_ago` | FLOAT64 | This is the customer's general merchandise sales amount in stores over the trailing 52 weeks, measured at a snapshot from two years ago. | not profiled | not profiled | — | nullable |
| `trailing_52_week_store_fashion_sales_amount_2_years_ago` | FLOAT64 | This is the customer's store sales amount for fashion in the trailing 52-week period two years ago. | not profiled | not profiled | — | nullable |
| `store_health_free_sales_amount_last_52w_2y_ago` | FLOAT64 | This is the customer's in-store sales amount excluding health items over the trailing 52 weeks, measured at a snapshot from two years ago. | not profiled | not profiled | — | nullable |
| `trailing_52_week_online_sales_amount_food_two_years_ago` | FLOAT64 | This is the customer's online sales amount for food in the trailing 52-week snapshot from two years ago. | not profiled | not profiled | — | nullable |
| `trailing_52_week_online_sales_amount_consumables_two_years_ago` | FLOAT64 | This is the customer's online sales amount for consumables in the trailing 52-week snapshot from two years ago. | not profiled | not profiled | — | nullable |
| `trailing_52_week_online_sales_amount_general_merchandise_two_years_ago` | FLOAT64 | This is the customer's online sales amount for the presumed general merchandise category in the trailing 52-week snapshot from two years ago. | not profiled | not profiled | — | nullable |
| `trailing_52_week_online_sales_amount_fashion_two_years_ago` | FLOAT64 | This is the customer's online sales amount for fashion in the trailing 52-week snapshot from two years ago. | not profiled | not profiled | — | nullable |
| `trailing_52_week_online_health_free_sales_amount_2_years_ago` | FLOAT64 | This is the customer's online sales amount excluding health items for the trailing 52-week period two years ago. | not profiled | not profiled | — | nullable |
| `store_health_free_sales_amount_year_over_year_ratio` | FLOAT64 | This is the ratio comparing the customer's health-item-excluded in-store sales amount across year-over-year periods. | not profiled | not profiled | — | nullable |
| `trailing_52_week_online_health_free_sales_amount_year_over_year_ratio` | FLOAT64 | This compares the customer's online sales amount excluding health items across year-over-year trailing 52-week periods. | not profiled | not profiled | — | nullable |
| `overall_browse_active_week_count_last_52w` | INT64 | This is the number of weeks with customer browsing activity during the trailing 52 weeks. | not profiled | not profiled | — | nullable |
| `trailing_52_week_browse_recency_days` | INT64 | This is the number of days since the customer's most recent browsing activity in the trailing 52-week profile. | not profiled | not profiled | — | nullable |
| `overall_browse_app_active_week_count_last_52w` | INT64 | This is the number of weeks with customer browsing activity in the app during the trailing 52 weeks. | not profiled | not profiled | — | nullable |
| `trailing_52_week_browse_session_count` | INT64 | This is the count of the customer's browsing sessions recorded in the trailing 52-week profile. | not profiled | not profiled | — | nullable |
| `trailing_52_week_scheduled_delivery_active_week_count` | INT64 | This is the number of weeks in the trailing 52-week period when the customer used scheduled delivery. | not profiled | not profiled | — | nullable |
| `trailing_52_week_scheduled_delivery_recency_days` | INT64 | This is the number of days since the customer's most recent scheduled delivery activity in the trailing 52-week history. | not profiled | not profiled | — | nullable |
| `trailing_52_week_snapshot_count_two_years` | INT64 | This counts the customer's available profile snapshots across the two-year period. | not profiled | not profiled | — | nullable |
| `has_trailing_52_week_row_this_year` | BOOL | This indicates whether a trailing 52-week profile row is present for the current year. | not profiled | not profiled | — | nullable |
| `has_trailing_52_week_row_one_year_ago` | BOOL | This indicates whether a trailing 52-week profile row is present for the snapshot from one year ago. | not profiled | not profiled | — | nullable |
| `trailing_52_week_snapshot_end_date` | DATE | This is the end date of the trailing 52-week customer data snapshot. | not profiled | not profiled | — | nullable |
| `trailing_52_week_snapshot_version_date` | DATE | This is the date associated with the version of the trailing 52-week customer data snapshot. | not profiled | not profiled | — | nullable |
| `trailing_52_week_missing_reason` | STRING | This gives the reason the customer's trailing 52-week profile data is missing. | not profiled | not profiled | — | nullable |
| `overall_session_days_last_30d` | INT64 | The number of distinct days the customer had a session during the last 30 days. | not profiled | not profiled | — | nullable |
| `overall_session_days_last_90d` | INT64 | The number of distinct days the customer had a session during the last 90 days. | not profiled | not profiled | — | nullable |
| `overall_session_days_last_365d` | INT64 | The number of distinct days the customer had a session during the last 365 days. | not profiled | not profiled | — | nullable |
| `overall_app_session_days_last_30d` | INT64 | The number of distinct days the customer had an app session during the last 30 days. | not profiled | not profiled | — | nullable |
| `overall_app_session_days_last_90d` | INT64 | The number of distinct days the customer had an app session during the last 90 days. | not profiled | not profiled | — | nullable |
| `overall_app_session_days_last_365d` | INT64 | The number of distinct days the customer had an app session during the last 365 days. | not profiled | not profiled | — | nullable |
| `overall_session_count_last_90d` | INT64 | The number of sessions recorded for the customer during the last 90 days. | not profiled | not profiled | — | nullable |
| `days_since_last_session` | INT64 | The number of days elapsed since the customer's most recent recorded session. | not profiled | not profiled | — | nullable |
| `overall_app_session_day_share_last_365d` | FLOAT64 | The share of the customer's session days recorded as app session days during the last 365 days. | not profiled | not profiled | — | nullable |
| `has_pre_cut_id_map` | BOOL | This indicates whether the customer has a mapping in the frozen identifier map created before the cut date. | not profiled | not profiled | — | nullable |
| `session_map_version` | STRING | This identifies the version of the mapping used to associate customer records with daily sessions. | not profiled | not profiled | — | nullable |
| `session_missing_reason` | STRING | This states why a customer's session data is missing. | not profiled | not profiled | — | nullable |
| `walmart_plus_cancel_count_last_365d` | INT64 | Walmart plus cancel count over the last 365 days | not profiled | not profiled | — | nullable |
| `walmart_plus_cancel_count_last_2y` | INT64 | This counts the customer's Walmart Plus cancellations in the two years before the cutoff, subject to the available cancellation-log end date. | not profiled | not profiled | — | nullable |
| `walmart_plus_days_since_last_cancel` | INT64 | Walmart plus days since last cancel | not profiled | not profiled | — | nullable |
| `walmart_plus_cancel_ever_flag` | BOOL | Walmart plus cancel ever flag | not profiled | not profiled | — | nullable |
| `walmart_plus_cancel_source_last_date` | DATE | Walmart plus cancel source last date | not profiled | not profiled | — | nullable |
| `walmart_plus_missing_reason` | STRING | Walmart plus missing reason | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated table is not replaced.
- Cut 2026-05-31: every T52 column is NULL with reason `plain_t52_unsafe_for_cut_0_of_12_snapshots`, because none of the 12 snapshots passes the date check (all were modified 2026-08-04). Cut 2026-08-31 uses the snapshots dated 2026-07-31, 2025-08-01 and 2024-08-02.
- All session columns are NULL with reason `source_rebuilt_unverified`: the session table was rewritten on 2026-12-11, so rows before the cut cannot be shown stable (leak guard status `rejected`).
- The Walmart+ cancel log stops at 2026-05-25 (last loaded 2026-05-26). For cut 2026-08-31 the '365d', '2y' and 'ever' cancel columns only cover cancels up to 2026-05-25. 'Ever' means since 2023-02-01.
- The old table holds buckets 0-9 only.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `customer_bucket` | 3 | 7 | 0 |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `cut_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `trailing_52_week_store_food_sales_amount_this_year` | 12.48 | 3.97 | 0.0 |
| `trailing_52_week_store_consumables_sales_amount_this_year` | 12.48 | 3.97 | 0.0 |
| `trailing_52_week_store_general_merchandise_sales_amount_this_year` | 12.48 | 3.97 | 0.0 |
| `trailing_52_week_store_fashion_sales_amount_this_year` | 12.48 | 3.97 | 0.0 |
| `store_health_free_sales_amount_last_52w` | 12.48 | 3.97 | 0.0 |
| `trailing_52_week_online_sales_amount_food_this_year` | 12.48 | 3.97 | 0.0 |
| `trailing_52_week_online_sales_amount_consumables_this_year` | 12.48 | 3.97 | 0.0 |
| `trailing_52_week_online_sales_amount_general_merchandise_this_year` | 12.48 | 3.97 | 0.0 |
| `trailing_52_week_online_sales_amount_fashion_this_year` | 12.48 | 3.97 | 0.0 |
| `online_non_health_sales_amount_period_0_last_52w` | 12.48 | 3.97 | 0.0 |
| `trailing_52_week_store_food_sales_amount_1_year_ago` | 12.48 | 3.97 | 0.0 |
| `trailing_52_week_store_consumables_sales_amount_1_year_ago` | 12.48 | 3.97 | 0.0 |
| `trailing_52_week_store_general_merchandise_sales_amount_1_year_ago` | 12.48 | 3.97 | 0.0 |
| `trailing_52_week_store_fashion_sales_amount_1_year_ago` | 12.48 | 3.97 | 0.0 |
| `store_health_free_sales_amount_last_52w_1y_ago` | 12.48 | 3.97 | 0.0 |
| `trailing_52_week_online_sales_amount_food_one_year_ago` | 12.48 | 3.97 | 0.0 |
| `trailing_52_week_online_sales_amount_consumables_one_year_ago` | 12.48 | 3.97 | 0.0 |
| `trailing_52_week_online_sales_amount_general_merchandise_one_year_ago` | 12.48 | 3.97 | 0.0 |
| `trailing_52_week_online_sales_amount_fashion_one_year_ago` | 12.48 | 3.97 | 0.0 |
| `trailing_52_week_online_health_free_sales_amount_1_year_ago` | 12.48 | 3.97 | 0.0 |
| `trailing_52_week_store_food_sales_amount_2_years_ago` | 12.48 | 3.97 | 0.0 |
| `trailing_52_week_store_consumables_sales_amount_2_years_ago` | 12.48 | 3.97 | 0.0 |
| `store_general_merchandise_sales_amount_last_52w_2y_ago` | 12.48 | 3.97 | 0.0 |
| `trailing_52_week_store_fashion_sales_amount_2_years_ago` | 12.48 | 3.97 | 0.0 |
| `store_health_free_sales_amount_last_52w_2y_ago` | 12.48 | 3.97 | 0.0 |
| `trailing_52_week_online_sales_amount_food_two_years_ago` | 12.48 | 3.97 | 0.0 |
| `trailing_52_week_online_sales_amount_consumables_two_years_ago` | 12.48 | 3.97 | 0.0 |
| `trailing_52_week_online_sales_amount_general_merchandise_two_years_ago` | 12.48 | 3.97 | 0.0 |
| `trailing_52_week_online_sales_amount_fashion_two_years_ago` | 12.48 | 3.97 | 0.0 |
| `trailing_52_week_online_health_free_sales_amount_2_years_ago` | 12.48 | 3.97 | 0.0 |
| `store_health_free_sales_amount_year_over_year_ratio` | 12.48 | 3.97 | 0.0 |
| `trailing_52_week_online_health_free_sales_amount_year_over_year_ratio` | 12.48 | 3.97 | 0.0 |
| `overall_browse_active_week_count_last_52w` | 1 | 3 | 0 |
| `trailing_52_week_browse_recency_days` | 1 | 3 | 0 |
| `overall_browse_app_active_week_count_last_52w` | 1 | 3 | 0 |
| `trailing_52_week_browse_session_count` | 1 | 3 | 0 |
| `trailing_52_week_scheduled_delivery_active_week_count` | 1 | 3 | 0 |
| `trailing_52_week_scheduled_delivery_recency_days` | 1 | 3 | 0 |
| `trailing_52_week_snapshot_count_two_years` | 1 | 3 | 0 |
| `has_trailing_52_week_row_this_year` | true | false | false |
| `has_trailing_52_week_row_one_year_ago` | true | false | false |
| `trailing_52_week_snapshot_end_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `trailing_52_week_snapshot_version_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `trailing_52_week_missing_reason` | syn_trailing_52__1 | syn_trailing_52__2 | syn_trailing_52__3 |
| `overall_session_days_last_30d` | 1 | 3 | 0 |
| `overall_session_days_last_90d` | 1 | 3 | 0 |
| `overall_session_days_last_365d` | 1 | 3 | 0 |
| `overall_app_session_days_last_30d` | 1 | 3 | 0 |
| `overall_app_session_days_last_90d` | 1 | 3 | 0 |
| `overall_app_session_days_last_365d` | 1 | 3 | 0 |
| `overall_session_count_last_90d` | 1 | 3 | 0 |
| `days_since_last_session` | 1 | 3 | 0 |
| `overall_app_session_day_share_last_365d` | 12.48 | 3.97 | 0.0 |
| `has_pre_cut_id_map` | true | false | false |
| `session_map_version` | syn_session_map__1 | syn_session_map__2 | syn_session_map__3 |
| `session_missing_reason` | syn_session_miss_1 | syn_session_miss_2 | syn_session_miss_3 |
| `walmart_plus_cancel_count_last_365d` | 1 | 3 | 0 |
| `walmart_plus_cancel_count_last_2y` | 1 | 3 | 0 |
| `walmart_plus_days_since_last_cancel` | 1 | 3 | 0 |
| `walmart_plus_cancel_ever_flag` | true | false | false |
| `walmart_plus_cancel_source_last_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `walmart_plus_missing_reason` | syn_walmart_plus_1 | syn_walmart_plus_2 | syn_walmart_plus_3 |

## Evidence

- TABLES: `f25fdd9c-3b3e-4055-b627-64772fd82835` (dataset metadata query).
- COLUMNS: `b8ce7dd1-4de6-418b-ba8f-eaafc96ba518` (dataset metadata query).
- COLUMN_FIELD_PATHS: `282a95a4-7d4f-4a9c-bbc8-2c763a21b491` (dataset metadata query).
- TABLE_OPTIONS: `851501d4-2bb7-4a37-9b83-bfa45ce54045` (dataset metadata query).
- PARTITIONS: `cf7ff785-fdee-4fba-b2f2-4a8003399f3c` (dataset metadata query).
- VIEWS: `50bc1010-bb2f-4cb5-b58f-12dace6e5651` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
