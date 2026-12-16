# wmt-rev-cdi-prod.persona_labeling_campaign.cce_f_cds_ext_v2

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2026-05-31 to 2026-08-31, irregular snapshots (2 dates, median 92 days apart) (distinct values of `cut_date`). Gaps: all dates: 2026-05-31, 2026-08-31.
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 4,107,106 rows, 1.8 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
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
| Other date columns | `trailing_52_week_snapshot_end_date` runs 2026-07-31 to 2026-07-31; `trailing_52_week_snapshot_version_date` runs 2026-08-01 to 2026-08-01 |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-12-12 |
| Last changed in BigQuery | 2026-12-12 |
| Evidence | aggregate query job 1d2415ce-6d6d-43b3-a2c4-ca7d2c627010 (run on the twin copy `wmt-rev-cdi-prod.campaign_features_level_2.customer_data_store_joined_v1`, same rows and columns), buckets 0-9 only |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_features_level_2.customer_data_store_joined_v2](customer_data_store_joined_v2.md).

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
| `wplus_cancel_cnt_365d` | INT64 | Cancels in the 365 days before the cut. W+ cancel log ends 2026-05-25; at cut 2026-08-31 this counts cancels only up to 2026-05-25 (Neon H2) | not profiled | not profiled | — | nullable |
| `wplus_cancel_cnt_2y` | INT64 | Cancels in the 2 years before the cut. W+ cancel log ends 2026-05-25; at cut 2026-08-31 this counts cancels only up to 2026-05-25 (Neon H2) | not profiled | not profiled | — | nullable |
| `wplus_days_since_last_cancel` | INT64 | Days from last cancel to the cut. W+ cancel log ends 2026-05-25; at cut 2026-08-31 this counts cancels only up to 2026-05-25 (Neon H2) | not profiled | not profiled | — | nullable |
| `wplus_cancel_ever_flag` | BOOL | 1 if any cancel on or before the cut. W+ cancel log ends 2026-05-25; at cut 2026-08-31 this counts cancels only up to 2026-05-25 (Neon H2) | not profiled | not profiled | — | nullable |
| `wplus_cancel_source_last_dt` | DATE | Last date covered by the W+ cancel log for this cut (2026-05-25 at cut 2026-08-31) | not profiled | not profiled | — | nullable |
| `wplus_missing_reason` | STRING | Why W+ cancel columns are NULL | not profiled | not profiled | — | nullable |
| `has_store_row` | BOOL | Has store row | not profiled | not profiled | — | nullable |
| `store_join_missing_reason` | STRING | Store join missing reason | not profiled | not profiled | — | nullable |
| `store_main_trip_share_12m` | FLOAT64 | Share of the customer's store trips made to their main store over 12 months. | not profiled | not profiled | — | nullable |
| `pref_store_traceable_share` | FLOAT64 | This is the share of a customer’s preferred-store activity that can be traced in the store data. | not profiled | not profiled | — | nullable |
| `pref_store_traceable_share_null_reason` | STRING | This gives the reason a customer’s preferred-store traceable share is missing. | not profiled | not profiled | — | nullable |
| `store_nps_12w` | FLOAT64 | This measures the store's net promoter score over the prior 12 weeks. | not profiled | not profiled | — | nullable |
| `store_nps_52w` | FLOAT64 | This measures the store's net promoter score over the prior 52 weeks. | not profiled | not profiled | — | nullable |
| `store_nps_12w_vs_52w_delta` | FLOAT64 | Difference between the store's 12-week and 52-week net promoter scores; left empty when unavailable. | not profiled | not profiled | — | nullable |
| `avg_prod_avlbl_ratg_nbr` | FLOAT64 | This records the average rating for product availability associated with the customer’s store data. | not profiled | not profiled | — | nullable |
| `store_instock_delta` | FLOAT64 | Store instock delta | not profiled | not profiled | — | nullable |
| `store_nps_n_12w` | INT64 | This counts the responses used to calculate the store's net promoter score over the prior 12 weeks. | not profiled | not profiled | — | nullable |
| `store_cx_days_since_last_week` | INT64 | This records how many days have passed since the latest available weekly store customer-experience data. | not profiled | not profiled | — | nullable |
| `store_survey_null_reason` | STRING | Store survey null reason | not profiled | not profiled | — | nullable |
| `store_comp_open_5mi_6m_n` | INT64 | Number of competitor stores opened within five miles of the main store in the preceding 6 months; left empty when unavailable. | not profiled | not profiled | — | nullable |
| `store_comp_open_5mi_12m_n` | INT64 | Number of competitor stores opened within five miles of the main store in the preceding 12 months; left empty when unavailable. | not profiled | not profiled | — | nullable |
| `store_days_since_comp_open_5mi` | INT64 | This records the number of days since a competitor opened within 5 miles of the store. | not profiled | not profiled | — | nullable |
| `store_comp_null_reason` | STRING | This explains why competitor-store information is missing for the customer’s store-related features. | not profiled | not profiled | — | nullable |
| `store_remodel_start_6m_n` | INT64 | Number of store remodels started in the preceding six months; left empty when unavailable. | not profiled | not profiled | — | nullable |
| `store_remodel_done_6m_n` | INT64 | Number of store remodels completed in the preceding six months; left empty when unavailable. | not profiled | not profiled | — | nullable |
| `store_remodel_open_at_cut_n` | INT64 | This counts remodels at the store that were open as of the data cutoff. | not profiled | not profiled | — | nullable |
| `store_days_since_remodel_start` | INT64 | Store days since remodel start | not profiled | not profiled | — | nullable |
| `store_remodel_null_reason` | STRING | Store remodel null reason | not profiled | not profiled | — | nullable |
| `g_zip_changed_1y_flag` | INT64 | Whether the customer's ZIP code changed during the preceding year. | not profiled | not profiled | — | nullable |
| `has_main_store` | BOOL | Has main store | not profiled | not profiled | — | nullable |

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
| `has_store_row` | true | false | false |
| `store_join_missing_reason` | syn_store_join_m_1 | syn_store_join_m_2 | syn_store_join_m_3 |
| `store_main_trip_share_12m` | 12.48 | 3.97 | 0.0 |
| `pref_store_traceable_share` | 12.48 | 3.97 | 0.0 |
| `pref_store_traceable_share_null_reason` | syn_pref_store_t_1 | syn_pref_store_t_2 | syn_pref_store_t_3 |
| `store_nps_12w` | 12.48 | 3.97 | 0.0 |
| `store_nps_52w` | 12.48 | 3.97 | 0.0 |
| `store_nps_12w_vs_52w_delta` | 12.48 | 3.97 | 0.0 |
| `avg_prod_avlbl_ratg_nbr` | SYN-AVG-1 | SYN-AVG-2 | SYN-AVG-3 |
| `store_instock_delta` | 12.48 | 3.97 | 0.0 |
| `store_nps_n_12w` | 1 | 3 | 0 |
| `store_cx_days_since_last_week` | 1 | 3 | 0 |
| `store_survey_null_reason` | syn_store_survey_1 | syn_store_survey_2 | syn_store_survey_3 |
| `store_comp_open_5mi_6m_n` | 1 | 3 | 0 |
| `store_comp_open_5mi_12m_n` | 1 | 3 | 0 |
| `store_days_since_comp_open_5mi` | 1 | 3 | 0 |
| `store_comp_null_reason` | syn_store_comp_n_1 | syn_store_comp_n_2 | syn_store_comp_n_3 |
| `store_remodel_start_6m_n` | 1 | 3 | 0 |
| `store_remodel_done_6m_n` | 1 | 3 | 0 |
| `store_remodel_open_at_cut_n` | 1 | 3 | 0 |
| `store_days_since_remodel_start` | 1 | 3 | 0 |
| `store_remodel_null_reason` | syn_store_remode_1 | syn_store_remode_2 | syn_store_remode_3 |
| `g_zip_changed_1y_flag` | 1 | 3 | 0 |
| `has_main_store` | true | false | false |

## Evidence

- TABLES: `773b42e7-d16d-4516-8f60-ab1ab2ac089d` (dataset metadata query).
- COLUMNS: `6803b089-5f44-4930-9fc0-9d16f6553e18` (dataset metadata query).
- COLUMN_FIELD_PATHS: `5c8cb28c-f1fd-4a5f-a393-5cb5db1cf073` (dataset metadata query).
- TABLE_OPTIONS: `2ead557b-3918-4f32-8cf4-59276b76599e` (dataset metadata query).
- PARTITIONS: `1fbce3ed-5d49-49c9-be88-5331e9283eb5` (dataset metadata query).
- VIEWS: `73ef7705-e502-461b-858d-0e2dd8c2d81a` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
