# wmt-rev-cdi-prod.persona_labeling_campaign.cce_f_cds_ext_history_v2

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2026-05-31 to 2026-08-31, irregular snapshots (2 dates, median 92 days apart) (distinct values of `cut_date`). Gaps: all dates: 2026-05-31, 2026-08-31.
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 4,107,106 rows, 922.1 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2026-05-31 (column `cut_date`) |
| Last date | 2026-08-31 |
| Cadence | irregular snapshots (2 dates, median 92 days apart) (distinct values of `cut_date`) |
| Gaps | all dates: 2026-05-31, 2026-08-31 |
| Size of the date range | 2 distinct dates; about 4,107,100 rows in buckets 0-9; NULL dates in 0 rows |
| Other date columns | `t52_snapshot_end_dt` runs 2026-07-31 to 2026-07-31; `t52_snapshot_ver_dt` runs 2026-08-01 to 2026-08-01 |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-12-12 |
| Last changed in BigQuery | 2026-12-12 |
| Evidence | aggregate query job 8c5d0e9d-5771-4da0-84ee-16f3ded841a6, buckets 0-9 only |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_features_level_2.customer_data_store_history_v2](customer_data_store_history_v2.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable, cluster column 2 |
| `cust_uniq_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 3 |
| `cut_date` | DATE | Cut date | not profiled | not profiled | — | nullable, cluster column 1 |
| `t52_store_gmv_food_0` | FLOAT64 | This is the customer's store sales amount for food in the current-year trailing 52-week data. | not profiled | not profiled | — | nullable |
| `t52_store_gmv_consumables_0` | FLOAT64 | This is the customer's store sales amount for consumables in the current-year trailing 52-week data. | not profiled | not profiled | — | nullable |
| `t52_store_gmv_gm_0` | FLOAT64 | This is the customer's store sales amount for general merchandise in the current-year trailing 52-week data. | not profiled | not profiled | — | nullable |
| `t52_store_gmv_fashion_0` | FLOAT64 | This is the customer's store sales amount for fashion in the current-year trailing 52-week data. | not profiled | not profiled | — | nullable |
| `t52_store_gmv_hf_0` | FLOAT64 | This is the customer's in-store sales amount excluding health items over the trailing 52 weeks at the current snapshot. | not profiled | not profiled | — | nullable |
| `t52_online_gmv_food_0` | FLOAT64 | This is the customer's online sales amount for food in the current-year trailing 52-week snapshot. | not profiled | not profiled | — | nullable |
| `t52_online_gmv_consumables_0` | FLOAT64 | This is the customer's online sales amount for consumables in the current-year trailing 52-week snapshot. | not profiled | not profiled | — | nullable |
| `t52_online_gmv_gm_0` | FLOAT64 | This is the customer's online sales amount for the presumed general merchandise category in the current-year trailing 52-week snapshot. | not profiled | not profiled | — | nullable |
| `t52_online_gmv_fashion_0` | FLOAT64 | This is the customer's online sales amount for fashion in the current-year trailing 52-week snapshot. | not profiled | not profiled | — | nullable |
| `t52_online_gmv_hf_0` | FLOAT64 | Online sales across food, consumables, general merchandise and fashion in the current trailing 52-week period. | not profiled | not profiled | — | nullable |
| `t52_store_gmv_food_1y` | FLOAT64 | This is the customer's store sales amount for food in the trailing 52-week period one year ago. | not profiled | not profiled | — | nullable |
| `t52_store_gmv_consumables_1y` | FLOAT64 | This is the customer's store sales amount for consumables in the trailing 52-week period one year ago. | not profiled | not profiled | — | nullable |
| `t52_store_gmv_gm_1y` | FLOAT64 | This is the customer's store sales amount for general merchandise in the trailing 52-week period one year ago. | not profiled | not profiled | — | nullable |
| `t52_store_gmv_fashion_1y` | FLOAT64 | This is the customer's store sales amount for fashion in the trailing 52-week period one year ago. | not profiled | not profiled | — | nullable |
| `t52_store_gmv_hf_1y` | FLOAT64 | This is the customer's in-store sales amount excluding health items over the trailing 52 weeks, measured at a snapshot from one year ago. | not profiled | not profiled | — | nullable |
| `t52_online_gmv_food_1y` | FLOAT64 | This is the customer's online sales amount for food in the trailing 52-week snapshot from one year ago. | not profiled | not profiled | — | nullable |
| `t52_online_gmv_consumables_1y` | FLOAT64 | This is the customer's online sales amount for consumables in the trailing 52-week snapshot from one year ago. | not profiled | not profiled | — | nullable |
| `t52_online_gmv_gm_1y` | FLOAT64 | This is the customer's online sales amount for the presumed general merchandise category in the trailing 52-week snapshot from one year ago. | not profiled | not profiled | — | nullable |
| `t52_online_gmv_fashion_1y` | FLOAT64 | This is the customer's online sales amount for fashion in the trailing 52-week snapshot from one year ago. | not profiled | not profiled | — | nullable |
| `t52_online_gmv_hf_1y` | FLOAT64 | This is the customer's online sales amount excluding health items for the trailing 52-week period one year ago. | not profiled | not profiled | — | nullable |
| `t52_store_gmv_food_2y` | FLOAT64 | This is the customer's store sales amount for food in the trailing 52-week period two years ago. | not profiled | not profiled | — | nullable |
| `t52_store_gmv_consumables_2y` | FLOAT64 | This is the customer's store sales amount for consumables in the trailing 52-week period two years ago. | not profiled | not profiled | — | nullable |
| `t52_store_gmv_gm_2y` | FLOAT64 | This is the customer's general merchandise sales amount in stores over the trailing 52 weeks, measured at a snapshot from two years ago. | not profiled | not profiled | — | nullable |
| `t52_store_gmv_fashion_2y` | FLOAT64 | This is the customer's store sales amount for fashion in the trailing 52-week period two years ago. | not profiled | not profiled | — | nullable |
| `t52_store_gmv_hf_2y` | FLOAT64 | This is the customer's in-store sales amount excluding health items over the trailing 52 weeks, measured at a snapshot from two years ago. | not profiled | not profiled | — | nullable |
| `t52_online_gmv_food_2y` | FLOAT64 | This is the customer's online sales amount for food in the trailing 52-week snapshot from two years ago. | not profiled | not profiled | — | nullable |
| `t52_online_gmv_consumables_2y` | FLOAT64 | This is the customer's online sales amount for consumables in the trailing 52-week snapshot from two years ago. | not profiled | not profiled | — | nullable |
| `t52_online_gmv_gm_2y` | FLOAT64 | This is the customer's online sales amount for the presumed general merchandise category in the trailing 52-week snapshot from two years ago. | not profiled | not profiled | — | nullable |
| `t52_online_gmv_fashion_2y` | FLOAT64 | This is the customer's online sales amount for fashion in the trailing 52-week snapshot from two years ago. | not profiled | not profiled | — | nullable |
| `t52_online_gmv_hf_2y` | FLOAT64 | This is the customer's online sales amount excluding health items for the trailing 52-week period two years ago. | not profiled | not profiled | — | nullable |
| `t52_store_gmv_hf_yoy_ratio` | FLOAT64 | This is the ratio comparing the customer's health-item-excluded in-store sales amount across year-over-year periods. | not profiled | not profiled | — | nullable |
| `t52_online_gmv_hf_yoy_ratio` | FLOAT64 | This compares the customer's online sales amount excluding health items across year-over-year trailing 52-week periods. | not profiled | not profiled | — | nullable |
| `t52_browse_active_wk_cnt` | INT64 | This is the number of weeks with customer browsing activity during the trailing 52 weeks. | not profiled | not profiled | — | nullable |
| `t52_browse_recency_days` | INT64 | This is the number of days since the customer's most recent browsing activity in the trailing 52-week profile. | not profiled | not profiled | — | nullable |
| `t52_browse_app_active_wk_cnt` | INT64 | This is the number of weeks with customer browsing activity in the app during the trailing 52 weeks. | not profiled | not profiled | — | nullable |
| `t52_browse_session_cnt` | INT64 | This is the count of the customer's browsing sessions recorded in the trailing 52-week profile. | not profiled | not profiled | — | nullable |
| `t52_sched_dlvr_active_wk_cnt` | INT64 | This is the number of weeks in the trailing 52-week period when the customer used scheduled delivery. | not profiled | not profiled | — | nullable |
| `t52_sched_dlvr_recency_days` | INT64 | This is the number of days since the customer's most recent scheduled delivery activity in the trailing 52-week history. | not profiled | not profiled | — | nullable |
| `t52_n_snapshots_2y` | INT64 | This counts the customer's available profile snapshots across the two-year period. | not profiled | not profiled | — | nullable |
| `t52_has_row_0` | BOOL | This indicates whether a trailing 52-week profile row is present for the current year. | not profiled | not profiled | — | nullable |
| `t52_has_row_1y` | BOOL | This indicates whether a trailing 52-week profile row is present for the snapshot from one year ago. | not profiled | not profiled | — | nullable |
| `t52_snapshot_end_dt` | DATE | This is the end date of the trailing 52-week customer data snapshot. | not profiled | not profiled | — | nullable |
| `t52_snapshot_ver_dt` | DATE | This is the date associated with the version of the trailing 52-week customer data snapshot. | not profiled | not profiled | — | nullable |
| `t52_missing_reason` | STRING | This gives the reason the customer's trailing 52-week profile data is missing. | not profiled | not profiled | — | nullable |
| `sess_days_30d` | INT64 | The number of distinct days the customer had a session during the last 30 days. | not profiled | not profiled | — | nullable |
| `sess_days_90d` | INT64 | The number of distinct days the customer had a session during the last 90 days. | not profiled | not profiled | — | nullable |
| `sess_days_365d` | INT64 | The number of distinct days the customer had a session during the last 365 days. | not profiled | not profiled | — | nullable |
| `sess_app_days_30d` | INT64 | The number of distinct days the customer had an app session during the last 30 days. | not profiled | not profiled | — | nullable |
| `sess_app_days_90d` | INT64 | The number of distinct days the customer had an app session during the last 90 days. | not profiled | not profiled | — | nullable |
| `sess_app_days_365d` | INT64 | The number of distinct days the customer had an app session during the last 365 days. | not profiled | not profiled | — | nullable |
| `sess_cnt_90d` | INT64 | The number of sessions recorded for the customer during the last 90 days. | not profiled | not profiled | — | nullable |
| `sess_days_since_last` | INT64 | The number of days elapsed since the customer's most recent recorded session. | not profiled | not profiled | — | nullable |
| `sess_app_share_365d` | FLOAT64 | The share of the customer's session days recorded as app session days during the last 365 days. | not profiled | not profiled | — | nullable |
| `has_precut_map` | BOOL | This indicates whether the customer has a mapping in the frozen identifier map created before the cut date. | not profiled | not profiled | — | nullable |
| `sess_map_version` | STRING | This identifies the version of the mapping used to associate customer records with daily sessions. | not profiled | not profiled | — | nullable |
| `sess_missing_reason` | STRING | This states why a customer's session data is missing. | not profiled | not profiled | — | nullable |
| `wplus_cancel_cnt_365d` | INT64 | Walmart plus cancel count over the last 365 days | not profiled | not profiled | — | nullable |
| `wplus_cancel_cnt_2y` | INT64 | This counts the customer's Walmart Plus cancellations in the two years before the cutoff, subject to the available cancellation-log end date. | not profiled | not profiled | — | nullable |
| `wplus_days_since_last_cancel` | INT64 | Walmart plus days since last cancel | not profiled | not profiled | — | nullable |
| `wplus_cancel_ever_flag` | BOOL | Walmart plus cancel ever flag | not profiled | not profiled | — | nullable |
| `wplus_cancel_source_last_dt` | DATE | Walmart plus cancel source last date | not profiled | not profiled | — | nullable |
| `wplus_missing_reason` | STRING | Walmart plus missing reason | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `bucket` | 3 | 7 | 0 |
| `cust_uniq_id` | 1 | 3 | 0 |
| `cut_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `t52_store_gmv_food_0` | 12.48 | 3.97 | 0.0 |
| `t52_store_gmv_consumables_0` | 12.48 | 3.97 | 0.0 |
| `t52_store_gmv_gm_0` | 12.48 | 3.97 | 0.0 |
| `t52_store_gmv_fashion_0` | 12.48 | 3.97 | 0.0 |
| `t52_store_gmv_hf_0` | 12.48 | 3.97 | 0.0 |
| `t52_online_gmv_food_0` | 12.48 | 3.97 | 0.0 |
| `t52_online_gmv_consumables_0` | 12.48 | 3.97 | 0.0 |
| `t52_online_gmv_gm_0` | 12.48 | 3.97 | 0.0 |
| `t52_online_gmv_fashion_0` | 12.48 | 3.97 | 0.0 |
| `t52_online_gmv_hf_0` | 12.48 | 3.97 | 0.0 |
| `t52_store_gmv_food_1y` | 12.48 | 3.97 | 0.0 |
| `t52_store_gmv_consumables_1y` | 12.48 | 3.97 | 0.0 |
| `t52_store_gmv_gm_1y` | 12.48 | 3.97 | 0.0 |
| `t52_store_gmv_fashion_1y` | 12.48 | 3.97 | 0.0 |
| `t52_store_gmv_hf_1y` | 12.48 | 3.97 | 0.0 |
| `t52_online_gmv_food_1y` | 12.48 | 3.97 | 0.0 |
| `t52_online_gmv_consumables_1y` | 12.48 | 3.97 | 0.0 |
| `t52_online_gmv_gm_1y` | 12.48 | 3.97 | 0.0 |
| `t52_online_gmv_fashion_1y` | 12.48 | 3.97 | 0.0 |
| `t52_online_gmv_hf_1y` | 12.48 | 3.97 | 0.0 |
| `t52_store_gmv_food_2y` | 12.48 | 3.97 | 0.0 |
| `t52_store_gmv_consumables_2y` | 12.48 | 3.97 | 0.0 |
| `t52_store_gmv_gm_2y` | 12.48 | 3.97 | 0.0 |
| `t52_store_gmv_fashion_2y` | 12.48 | 3.97 | 0.0 |
| `t52_store_gmv_hf_2y` | 12.48 | 3.97 | 0.0 |
| `t52_online_gmv_food_2y` | 12.48 | 3.97 | 0.0 |
| `t52_online_gmv_consumables_2y` | 12.48 | 3.97 | 0.0 |
| `t52_online_gmv_gm_2y` | 12.48 | 3.97 | 0.0 |
| `t52_online_gmv_fashion_2y` | 12.48 | 3.97 | 0.0 |
| `t52_online_gmv_hf_2y` | 12.48 | 3.97 | 0.0 |
| `t52_store_gmv_hf_yoy_ratio` | 12.48 | 3.97 | 0.0 |
| `t52_online_gmv_hf_yoy_ratio` | 12.48 | 3.97 | 0.0 |
| `t52_browse_active_wk_cnt` | 1 | 3 | 0 |
| `t52_browse_recency_days` | 1 | 3 | 0 |
| `t52_browse_app_active_wk_cnt` | 1 | 3 | 0 |
| `t52_browse_session_cnt` | 1 | 3 | 0 |
| `t52_sched_dlvr_active_wk_cnt` | 1 | 3 | 0 |
| `t52_sched_dlvr_recency_days` | 1 | 3 | 0 |
| `t52_n_snapshots_2y` | 1 | 3 | 0 |
| `t52_has_row_0` | true | false | false |
| `t52_has_row_1y` | true | false | false |
| `t52_snapshot_end_dt` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `t52_snapshot_ver_dt` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `t52_missing_reason` | syn_t52_missing__1 | syn_t52_missing__2 | syn_t52_missing__3 |
| `sess_days_30d` | 1 | 3 | 0 |
| `sess_days_90d` | 1 | 3 | 0 |
| `sess_days_365d` | 1 | 3 | 0 |
| `sess_app_days_30d` | 1 | 3 | 0 |
| `sess_app_days_90d` | 1 | 3 | 0 |
| `sess_app_days_365d` | 1 | 3 | 0 |
| `sess_cnt_90d` | 1 | 3 | 0 |
| `sess_days_since_last` | 1 | 3 | 0 |
| `sess_app_share_365d` | 12.48 | 3.97 | 0.0 |
| `has_precut_map` | true | false | false |
| `sess_map_version` | syn_sess_map_ver_1 | syn_sess_map_ver_2 | syn_sess_map_ver_3 |
| `sess_missing_reason` | syn_sess_missing_1 | syn_sess_missing_2 | syn_sess_missing_3 |
| `wplus_cancel_cnt_365d` | 1 | 3 | 0 |
| `wplus_cancel_cnt_2y` | 1 | 3 | 0 |
| `wplus_days_since_last_cancel` | 1 | 3 | 0 |
| `wplus_cancel_ever_flag` | true | false | false |
| `wplus_cancel_source_last_dt` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `wplus_missing_reason` | syn_wplus_missin_1 | syn_wplus_missin_2 | syn_wplus_missin_3 |

## Evidence

- TABLES: `773b42e7-d16d-4516-8f60-ab1ab2ac089d` (dataset metadata query).
- COLUMNS: `6803b089-5f44-4930-9fc0-9d16f6553e18` (dataset metadata query).
- COLUMN_FIELD_PATHS: `5c8cb28c-f1fd-4a5f-a393-5cb5db1cf073` (dataset metadata query).
- TABLE_OPTIONS: `2ead557b-3918-4f32-8cf4-59276b76599e` (dataset metadata query).
- PARTITIONS: `1fbce3ed-5d49-49c9-be88-5331e9283eb5` (dataset metadata query).
- VIEWS: `73ef7705-e502-461b-858d-0e2dd8c2d81a` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
