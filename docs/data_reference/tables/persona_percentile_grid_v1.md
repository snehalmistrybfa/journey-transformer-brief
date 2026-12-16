# wmt-rev-cdi-prod.campaign_features_level_1.persona_percentile_grid_v1

- **Logical names:** `persona_percentile_grid@1`
- **Layer/status:** features.level_1 / migrated_copy_only; BigQuery: **CLONE**.
- **What a row means:** Frozen reference grids of 1,001 points each, fitted once on sample A (the table `features_a_base_v3`).
- **Declared grain:** unknown. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** no date column to no date column, static table, written once (see Created date). Gaps: not applicable.
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 1 rows, 1.5 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/features/level_1/persona_percentile_grid/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | no date column (column `none`) |
| Last date | no date column |
| Cadence | static table, written once (see Created date) |
| Gaps | not applicable |
| Size of the date range | none |
| Other date columns | none |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | table metadata |

## Lineage

BigQuery description: "frozen 1,001-point quantile grids of sample A (features_a_base_v3)"

- Upstream: [wmt-rev-cdi-prod.persona_labeling_scratch.pctl_ref_v1](pctl_ref_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `spend__omni_gmv__t52_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the persona feature spend__omni_gmv__t52_pctl. | not profiled | not profiled | — | not null |
| `omni_gmv_3m_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the persona feature omni_gmv_3m_pctl. | not profiled | not profiled | — | not null |
| `omni_gmv_6m_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the persona feature omni_gmv_6m_pctl. | not profiled | not profiled | — | not null |
| `omni_gmv_12m_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the persona feature omni_gmv_12m_pctl. | not profiled | not profiled | — | not null |
| `store_gmv_6m_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the persona feature store_gmv_6m_pctl. | not profiled | not profiled | — | not null |
| `store_gmv_12m_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the persona feature store_gmv_12m_pctl. | not profiled | not profiled | — | not null |
| `online_gmv_6m_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the persona feature online_gmv_6m_pctl. | not profiled | not profiled | — | not null |
| `online_gmv_12m_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the persona feature online_gmv_12m_pctl. | not profiled | not profiled | — | not null |
| `spend__omni_gmv_ex_fuel_services__t52_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the persona feature spend__omni_gmv_ex_fuel_services__t52_pctl. | not profiled | not profiled | — | not null |
| `omni_aov_52w_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the persona feature omni_aov_52w_pctl. | not profiled | not profiled | — | not null |
| `store_aov_6m_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the persona feature store_aov_6m_pctl. | not profiled | not profiled | — | not null |
| `online_aov_6m_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the persona feature online_aov_6m_pctl. | not profiled | not profiled | — | not null |
| `freq__omni_active_wk__t52_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the persona feature freq__omni_active_wk__t52_pctl. | not profiled | not profiled | — | not null |
| `omni_active_weeks_3m_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the persona feature omni_active_weeks_3m_pctl. | not profiled | not profiled | — | not null |
| `omni_active_weeks_6m_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the persona feature omni_active_weeks_6m_pctl. | not profiled | not profiled | — | not null |
| `omni_active_weeks_12m_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the persona feature omni_active_weeks_12m_pctl. | not profiled | not profiled | — | not null |
| `store_trips_6m_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the persona feature store_trips_6m_pctl. | not profiled | not profiled | — | not null |
| `store_trips_12m_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the persona feature store_trips_12m_pctl. | not profiled | not profiled | — | not null |
| `online_orders_6m_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the persona feature online_orders_6m_pctl. | not profiled | not profiled | — | not null |
| `online_orders_12m_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the persona feature online_orders_12m_pctl. | not profiled | not profiled | — | not null |
| `omni_gmv_trend_ratio_3m_vs_prior_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the persona feature omni_gmv_trend_ratio_3m_vs_prior_pctl. | not profiled | not profiled | — | not null |
| `omni_active_weeks_12m_prior_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the persona feature omni_active_weeks_12m_prior_pctl. | not profiled | not profiled | — | not null |
| `price__index_3m_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the persona feature price__index_3m_pctl. | not profiled | not profiled | — | not null |
| `dept_sg__base_gmv_6m_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the persona feature dept_sg__base_gmv_6m_pctl. | not profiled | not profiled | — | not null |
| `store_share_neighborhood_market_trips_3m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature store_share_neighborhood_market_trips_3m. | not profiled | not profiled | — | not null |
| `store_share_neighborhood_market_trips_6m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature store_share_neighborhood_market_trips_6m. | not profiled | not profiled | — | not null |
| `store_share_neighborhood_market_trips_12m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature store_share_neighborhood_market_trips_12m. | not profiled | not profiled | — | not null |
| `store_share_weekend_trips_3m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature store_share_weekend_trips_3m. | not profiled | not profiled | — | not null |
| `store_share_weekend_trips_6m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature store_share_weekend_trips_6m. | not profiled | not profiled | — | not null |
| `store_share_weekend_trips_12m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature store_share_weekend_trips_12m. | not profiled | not profiled | — | not null |
| `store_share_food_gmv_3m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature store_share_food_gmv_3m. | not profiled | not profiled | — | not null |
| `store_share_food_gmv_6m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature store_share_food_gmv_6m. | not profiled | not profiled | — | not null |
| `store_share_food_gmv_12m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature store_share_food_gmv_12m. | not profiled | not profiled | — | not null |
| `store_share_consumables_gmv_3m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature store_share_consumables_gmv_3m. | not profiled | not profiled | — | not null |
| `store_share_consumables_gmv_6m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature store_share_consumables_gmv_6m. | not profiled | not profiled | — | not null |
| `store_share_consumables_gmv_12m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature store_share_consumables_gmv_12m. | not profiled | not profiled | — | not null |
| `store_share_hardlines_gmv_3m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature store_share_hardlines_gmv_3m. | not profiled | not profiled | — | not null |
| `store_share_hardlines_gmv_6m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature store_share_hardlines_gmv_6m. | not profiled | not profiled | — | not null |
| `store_share_hardlines_gmv_12m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature store_share_hardlines_gmv_12m. | not profiled | not profiled | — | not null |
| `store_share_style_gmv_3m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature store_share_style_gmv_3m. | not profiled | not profiled | — | not null |
| `store_share_style_gmv_6m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature store_share_style_gmv_6m. | not profiled | not profiled | — | not null |
| `store_share_style_gmv_12m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature store_share_style_gmv_12m. | not profiled | not profiled | — | not null |
| `store_share_std_gmv_3m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature store_share_std_gmv_3m. | not profiled | not profiled | — | not null |
| `store_share_std_gmv_6m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature store_share_std_gmv_6m. | not profiled | not profiled | — | not null |
| `store_share_std_gmv_12m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature store_share_std_gmv_12m. | not profiled | not profiled | — | not null |
| `online_share_delivery_orders_3m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_delivery_orders_3m. | not profiled | not profiled | — | not null |
| `online_share_delivery_orders_6m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_delivery_orders_6m. | not profiled | not profiled | — | not null |
| `online_share_delivery_orders_12m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_delivery_orders_12m. | not profiled | not profiled | — | not null |
| `online_share_pickup_orders_3m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_pickup_orders_3m. | not profiled | not profiled | — | not null |
| `online_share_pickup_orders_6m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_pickup_orders_6m. | not profiled | not profiled | — | not null |
| `online_share_pickup_orders_12m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_pickup_orders_12m. | not profiled | not profiled | — | not null |
| `online_share_unscheduled_orders_3m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_unscheduled_orders_3m. | not profiled | not profiled | — | not null |
| `online_share_unscheduled_orders_6m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_unscheduled_orders_6m. | not profiled | not profiled | — | not null |
| `online_share_unscheduled_orders_12m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_unscheduled_orders_12m. | not profiled | not profiled | — | not null |
| `online_share_express_orders_3m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_express_orders_3m. | not profiled | not profiled | — | not null |
| `online_share_express_orders_6m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_express_orders_6m. | not profiled | not profiled | — | not null |
| `online_share_express_orders_12m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_express_orders_12m. | not profiled | not profiled | — | not null |
| `online_share_app_orders_3m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_app_orders_3m. | not profiled | not profiled | — | not null |
| `online_share_app_orders_6m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_app_orders_6m. | not profiled | not profiled | — | not null |
| `online_share_app_orders_12m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_app_orders_12m. | not profiled | not profiled | — | not null |
| `online_share_og_orders_3m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_og_orders_3m. | not profiled | not profiled | — | not null |
| `online_share_og_orders_6m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_og_orders_6m. | not profiled | not profiled | — | not null |
| `online_share_og_orders_12m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_og_orders_12m. | not profiled | not profiled | — | not null |
| `online_share_wplus_paid_orders_3m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_wplus_paid_orders_3m. | not profiled | not profiled | — | not null |
| `online_share_wplus_paid_orders_6m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_wplus_paid_orders_6m. | not profiled | not profiled | — | not null |
| `online_share_wplus_paid_orders_12m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_wplus_paid_orders_12m. | not profiled | not profiled | — | not null |
| `online_share_3p_gmv_3m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_3p_gmv_3m. | not profiled | not profiled | — | not null |
| `online_share_3p_gmv_6m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_3p_gmv_6m. | not profiled | not profiled | — | not null |
| `online_share_3p_gmv_12m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_3p_gmv_12m. | not profiled | not profiled | — | not null |
| `online_share_food_gmv_3m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_food_gmv_3m. | not profiled | not profiled | — | not null |
| `online_share_food_gmv_6m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_food_gmv_6m. | not profiled | not profiled | — | not null |
| `online_share_food_gmv_12m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_food_gmv_12m. | not profiled | not profiled | — | not null |
| `online_share_consumables_gmv_3m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_consumables_gmv_3m. | not profiled | not profiled | — | not null |
| `online_share_consumables_gmv_6m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_consumables_gmv_6m. | not profiled | not profiled | — | not null |
| `online_share_consumables_gmv_12m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_consumables_gmv_12m. | not profiled | not profiled | — | not null |
| `online_share_hardlines_gmv_3m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_hardlines_gmv_3m. | not profiled | not profiled | — | not null |
| `online_share_hardlines_gmv_6m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_hardlines_gmv_6m. | not profiled | not profiled | — | not null |
| `online_share_hardlines_gmv_12m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_hardlines_gmv_12m. | not profiled | not profiled | — | not null |
| `online_share_style_gmv_3m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_style_gmv_3m. | not profiled | not profiled | — | not null |
| `online_share_style_gmv_6m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_style_gmv_6m. | not profiled | not profiled | — | not null |
| `online_share_style_gmv_12m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_style_gmv_12m. | not profiled | not profiled | — | not null |
| `online_return_rate_units_3m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_return_rate_units_3m. | not profiled | not profiled | — | not null |
| `online_return_rate_units_6m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_return_rate_units_6m. | not profiled | not profiled | — | not null |
| `online_return_rate_units_12m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_return_rate_units_12m. | not profiled | not profiled | — | not null |
| `online_refund_rate_gmv_3m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_refund_rate_gmv_3m. | not profiled | not profiled | — | not null |
| `online_refund_rate_gmv_6m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_refund_rate_gmv_6m. | not profiled | not profiled | — | not null |
| `online_refund_rate_gmv_12m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_refund_rate_gmv_12m. | not profiled | not profiled | — | not null |
| `online_cancel_rate_gmv_3m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_cancel_rate_gmv_3m. | not profiled | not profiled | — | not null |
| `online_cancel_rate_gmv_6m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_cancel_rate_gmv_6m. | not profiled | not profiled | — | not null |
| `online_cancel_rate_gmv_12m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_cancel_rate_gmv_12m. | not profiled | not profiled | — | not null |
| `online_share_cancel_orders_3m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_cancel_orders_3m. | not profiled | not profiled | — | not null |
| `online_share_cancel_orders_6m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_cancel_orders_6m. | not profiled | not profiled | — | not null |
| `online_share_cancel_orders_12m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_cancel_orders_12m. | not profiled | not profiled | — | not null |
| `online_share_return_orders_3m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_return_orders_3m. | not profiled | not profiled | — | not null |
| `online_share_return_orders_6m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_return_orders_6m. | not profiled | not profiled | — | not null |
| `online_share_return_orders_12m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_return_orders_12m. | not profiled | not profiled | — | not null |
| `online_return_rate_units_all_3m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_return_rate_units_all_3m. | not profiled | not profiled | — | not null |
| `online_return_rate_units_all_6m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_return_rate_units_all_6m. | not profiled | not profiled | — | not null |
| `online_return_rate_units_all_12m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_return_rate_units_all_12m. | not profiled | not profiled | — | not null |
| `online_share_slot_fresh_gmv_3m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_slot_fresh_gmv_3m. | not profiled | not profiled | — | not null |
| `online_share_slot_fresh_gmv_6m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_slot_fresh_gmv_6m. | not profiled | not profiled | — | not null |
| `online_share_slot_fresh_gmv_12m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_slot_fresh_gmv_12m. | not profiled | not profiled | — | not null |
| `online_share_slot_pantry_gmv_3m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_slot_pantry_gmv_3m. | not profiled | not profiled | — | not null |
| `online_share_slot_pantry_gmv_6m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_slot_pantry_gmv_6m. | not profiled | not profiled | — | not null |
| `online_share_slot_pantry_gmv_12m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_slot_pantry_gmv_12m. | not profiled | not profiled | — | not null |
| `online_share_slot_consumables_gmv_3m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_slot_consumables_gmv_3m. | not profiled | not profiled | — | not null |
| `online_share_slot_consumables_gmv_6m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_slot_consumables_gmv_6m. | not profiled | not profiled | — | not null |
| `online_share_slot_consumables_gmv_12m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_slot_consumables_gmv_12m. | not profiled | not profiled | — | not null |
| `online_share_slot_apparel_gmv_3m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_slot_apparel_gmv_3m. | not profiled | not profiled | — | not null |
| `online_share_slot_apparel_gmv_6m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_slot_apparel_gmv_6m. | not profiled | not profiled | — | not null |
| `online_share_slot_apparel_gmv_12m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_slot_apparel_gmv_12m. | not profiled | not profiled | — | not null |
| `online_share_slot_home_gmv_3m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_slot_home_gmv_3m. | not profiled | not profiled | — | not null |
| `online_share_slot_home_gmv_6m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_slot_home_gmv_6m. | not profiled | not profiled | — | not null |
| `online_share_slot_home_gmv_12m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_slot_home_gmv_12m. | not profiled | not profiled | — | not null |
| `online_share_slot_hardlines_gmv_3m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_slot_hardlines_gmv_3m. | not profiled | not profiled | — | not null |
| `online_share_slot_hardlines_gmv_6m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_slot_hardlines_gmv_6m. | not profiled | not profiled | — | not null |
| `online_share_slot_hardlines_gmv_12m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_slot_hardlines_gmv_12m. | not profiled | not profiled | — | not null |
| `online_share_slot_ets_gmv_3m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_slot_ets_gmv_3m. | not profiled | not profiled | — | not null |
| `online_share_slot_ets_gmv_6m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_slot_ets_gmv_6m. | not profiled | not profiled | — | not null |
| `online_share_slot_ets_gmv_12m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_slot_ets_gmv_12m. | not profiled | not profiled | — | not null |
| `online_share_slot_pet_gmv_3m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_slot_pet_gmv_3m. | not profiled | not profiled | — | not null |
| `online_share_slot_pet_gmv_6m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_slot_pet_gmv_6m. | not profiled | not profiled | — | not null |
| `online_share_slot_pet_gmv_12m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_slot_pet_gmv_12m. | not profiled | not profiled | — | not null |
| `online_share_slot_kids_gmv_3m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_slot_kids_gmv_3m. | not profiled | not profiled | — | not null |
| `online_share_slot_kids_gmv_6m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_slot_kids_gmv_6m. | not profiled | not profiled | — | not null |
| `online_share_slot_kids_gmv_12m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_slot_kids_gmv_12m. | not profiled | not profiled | — | not null |
| `online_share_slot_baby_gmv_3m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_slot_baby_gmv_3m. | not profiled | not profiled | — | not null |
| `online_share_slot_baby_gmv_6m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_slot_baby_gmv_6m. | not profiled | not profiled | — | not null |
| `online_share_slot_baby_gmv_12m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_share_slot_baby_gmv_12m. | not profiled | not profiled | — | not null |
| `dept_omni__food__share_3m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature dept_omni__food__share_3m. | not profiled | not profiled | — | not null |
| `dept_omni__consumables__share_3m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature dept_omni__consumables__share_3m. | not profiled | not profiled | — | not null |
| `dept_omni__hardlines__share_3m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature dept_omni__hardlines__share_3m. | not profiled | not profiled | — | not null |
| `dept_omni__style__share_3m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature dept_omni__style__share_3m. | not profiled | not profiled | — | not null |
| `dept_omni__food__share_6m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature dept_omni__food__share_6m. | not profiled | not profiled | — | not null |
| `dept_omni__consumables__share_6m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature dept_omni__consumables__share_6m. | not profiled | not profiled | — | not null |
| `dept_omni__hardlines__share_6m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature dept_omni__hardlines__share_6m. | not profiled | not profiled | — | not null |
| `dept_omni__style__share_6m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature dept_omni__style__share_6m. | not profiled | not profiled | — | not null |
| `dept_omni__food__share_12m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature dept_omni__food__share_12m. | not profiled | not profiled | — | not null |
| `dept_omni__consumables__share_12m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature dept_omni__consumables__share_12m. | not profiled | not profiled | — | not null |
| `dept_omni__hardlines__share_12m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature dept_omni__hardlines__share_12m. | not profiled | not profiled | — | not null |
| `dept_omni__style__share_12m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature dept_omni__style__share_12m. | not profiled | not profiled | — | not null |
| `dept__consumables__share__t52_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature dept__consumables__share__t52. | not profiled | not profiled | — | not null |
| `hh__kids_share__t52_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature hh__kids_share__t52. | not profiled | not profiled | — | not null |
| `dept_sg__fresh__share_3m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature dept_sg__fresh__share_3m. | not profiled | not profiled | — | not null |
| `dept_sg__pantry__share_3m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature dept_sg__pantry__share_3m. | not profiled | not profiled | — | not null |
| `dept_sg__consumables__share_3m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature dept_sg__consumables__share_3m. | not profiled | not profiled | — | not null |
| `dept_sg__pet__share_3m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature dept_sg__pet__share_3m. | not profiled | not profiled | — | not null |
| `dept_sg__apparel__share_3m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature dept_sg__apparel__share_3m. | not profiled | not profiled | — | not null |
| `dept_sg__home__share_3m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature dept_sg__home__share_3m. | not profiled | not profiled | — | not null |
| `dept_sg__hardlines__share_3m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature dept_sg__hardlines__share_3m. | not profiled | not profiled | — | not null |
| `dept_sg__ets__share_3m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature dept_sg__ets__share_3m. | not profiled | not profiled | — | not null |
| `dept_sg__kids__share_3m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature dept_sg__kids__share_3m. | not profiled | not profiled | — | not null |
| `dept_sg__baby__share_3m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature dept_sg__baby__share_3m. | not profiled | not profiled | — | not null |
| `dept_sg__fresh__share_6m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature dept_sg__fresh__share_6m. | not profiled | not profiled | — | not null |
| `dept_sg__pantry__share_6m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature dept_sg__pantry__share_6m. | not profiled | not profiled | — | not null |
| `dept_sg__consumables__share_6m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature dept_sg__consumables__share_6m. | not profiled | not profiled | — | not null |
| `dept_sg__pet__share_6m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature dept_sg__pet__share_6m. | not profiled | not profiled | — | not null |
| `dept_sg__apparel__share_6m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature dept_sg__apparel__share_6m. | not profiled | not profiled | — | not null |
| `dept_sg__home__share_6m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature dept_sg__home__share_6m. | not profiled | not profiled | — | not null |
| `dept_sg__hardlines__share_6m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature dept_sg__hardlines__share_6m. | not profiled | not profiled | — | not null |
| `dept_sg__ets__share_6m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature dept_sg__ets__share_6m. | not profiled | not profiled | — | not null |
| `dept_sg__kids__share_6m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature dept_sg__kids__share_6m. | not profiled | not profiled | — | not null |
| `dept_sg__baby__share_6m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature dept_sg__baby__share_6m. | not profiled | not profiled | — | not null |
| `share_online_gmv_52w_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature share_online_gmv_52w. | not profiled | not profiled | — | not null |
| `share_pl_gmv_omni_52w_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature share_pl_gmv_omni_52w. | not profiled | not profiled | — | not null |
| `share_pl_gmv_store_52w_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature share_pl_gmv_store_52w. | not profiled | not profiled | — | not null |
| `share_pl_gmv_online_52w_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature share_pl_gmv_online_52w. | not profiled | not profiled | — | not null |
| `brand__pl_share__t52_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature brand__pl_share__t52. | not profiled | not profiled | — | not null |
| `mission__lead_share__t52_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature mission__lead_share__t52. | not profiled | not profiled | — | not null |
| `chan__online_blend_share__t52_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature chan__online_blend_share__t52. | not profiled | not profiled | — | not null |
| `share_food_gmv_omni_52w_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature share_food_gmv_omni_52w. | not profiled | not profiled | — | not null |
| `share_consumables_gmv_omni_52w_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature share_consumables_gmv_omni_52w. | not profiled | not profiled | — | not null |
| `share_gm_gmv_omni_52w_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature share_gm_gmv_omni_52w. | not profiled | not profiled | — | not null |
| `share_fashion_gmv_omni_52w_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature share_fashion_gmv_omni_52w. | not profiled | not profiled | — | not null |
| `share_app_of_online_gmv_52w_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature share_app_of_online_gmv_52w. | not profiled | not profiled | — | not null |
| `share_pickup_of_online_gmv_52w_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature share_pickup_of_online_gmv_52w. | not profiled | not profiled | — | not null |
| `share_sched_delivery_of_online_gmv_52w_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature share_sched_delivery_of_online_gmv_52w. | not profiled | not profiled | — | not null |
| `share_unsched_delivery_of_online_gmv_52w_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature share_unsched_delivery_of_online_gmv_52w. | not profiled | not profiled | — | not null |
| `share_opd_of_online_gmv_52w_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature share_opd_of_online_gmv_52w. | not profiled | not profiled | — | not null |
| `share_express_of_online_gmv_52w_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature share_express_of_online_gmv_52w. | not profiled | not profiled | — | not null |
| `share_3p_of_online_gmv_52w_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature share_3p_of_online_gmv_52w. | not profiled | not profiled | — | not null |
| `share_wplus_txn_of_online_gmv_52w_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature share_wplus_txn_of_online_gmv_52w. | not profiled | not profiled | — | not null |
| `share_pet_active_weeks_52w_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature share_pet_active_weeks_52w. | not profiled | not profiled | — | not null |
| `share_baby_active_weeks_52w_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature share_baby_active_weeks_52w. | not profiled | not profiled | — | not null |
| `dig__app_order_share__t52_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature dig__app_order_share__t52. | not profiled | not profiled | — | not null |
| `ful__express_share__t52_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature ful__express_share__t52. | not profiled | not profiled | — | not null |
| `ful__sched_delivery_share__t52_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature ful__sched_delivery_share__t52. | not profiled | not profiled | — | not null |
| `ful__sched_pickup_share__t52_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature ful__sched_pickup_share__t52. | not profiled | not profiled | — | not null |
| `ful__ship_share__t52_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature ful__ship_share__t52. | not profiled | not profiled | — | not null |
| `facet_share_pickup_sales_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature facet_share_pickup_sales. | not profiled | not profiled | — | not null |
| `facet_share_delivery_from_store_sales_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature facet_share_delivery_from_store_sales. | not profiled | not profiled | — | not null |
| `facet_share_shipped_fc_mp_sales_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature facet_share_shipped_fc_mp_sales. | not profiled | not profiled | — | not null |
| `facet_share_app_orders_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature facet_share_app_orders. | not profiled | not profiled | — | not null |
| `facet_perfect_order_rate_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature facet_perfect_order_rate. | not profiled | not profiled | — | not null |
| `facet_nil_pick_order_rate_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature facet_nil_pick_order_rate. | not profiled | not profiled | — | not null |
| `facet_cancel_order_rate_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature facet_cancel_order_rate. | not profiled | not profiled | — | not null |
| `ret__unit_return_rate__t52_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature ret__unit_return_rate__t52. | not profiled | not profiled | — | not null |
| `exp__issue_rate__t52_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature exp__issue_rate__t52. | not profiled | not profiled | — | not null |
| `online_pl_share_units_3m_eb_pctl` | ARRAY<FLOAT64> | 1,001-point quantile grid (frozen, sample A) of the smoothed persona feature online_pl_share_units_3m. | not profiled | not profiled | — | not null |

## Quirks and traps

- Switched off (enabled: false): a copy-only table; the runner never writes it and the migrated table is not replaced.
- No builder and no schema are known. The grain in the spec is the placeholder `unknown`.
- The fit date and the exact list of grids are not recorded in any file found.
- The old table sits in the scratch dataset; the migrated copy must be checked for a table expiry before anyone relies on it (project rules say none of our tables expires).
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `spend__omni_gmv__t52_pctl` | [] | [] | [] |
| `omni_gmv_3m_pctl` | [] | [] | [] |
| `omni_gmv_6m_pctl` | [] | [] | [] |
| `omni_gmv_12m_pctl` | [] | [] | [] |
| `store_gmv_6m_pctl` | [] | [] | [] |
| `store_gmv_12m_pctl` | [] | [] | [] |
| `online_gmv_6m_pctl` | [] | [] | [] |
| `online_gmv_12m_pctl` | [] | [] | [] |
| `spend__omni_gmv_ex_fuel_services__t52_pctl` | [] | [] | [] |
| `omni_aov_52w_pctl` | [] | [] | [] |
| `store_aov_6m_pctl` | [] | [] | [] |
| `online_aov_6m_pctl` | [] | [] | [] |
| `freq__omni_active_wk__t52_pctl` | [] | [] | [] |
| `omni_active_weeks_3m_pctl` | [] | [] | [] |
| `omni_active_weeks_6m_pctl` | [] | [] | [] |
| `omni_active_weeks_12m_pctl` | [] | [] | [] |
| `store_trips_6m_pctl` | [] | [] | [] |
| `store_trips_12m_pctl` | [] | [] | [] |
| `online_orders_6m_pctl` | [] | [] | [] |
| `online_orders_12m_pctl` | [] | [] | [] |
| `omni_gmv_trend_ratio_3m_vs_prior_pctl` | [] | [] | [] |
| `omni_active_weeks_12m_prior_pctl` | [] | [] | [] |
| `price__index_3m_pctl` | [] | [] | [] |
| `dept_sg__base_gmv_6m_pctl` | [] | [] | [] |
| `store_share_neighborhood_market_trips_3m_eb_pctl` | [] | [] | [] |
| `store_share_neighborhood_market_trips_6m_eb_pctl` | [] | [] | [] |
| `store_share_neighborhood_market_trips_12m_eb_pctl` | [] | [] | [] |
| `store_share_weekend_trips_3m_eb_pctl` | [] | [] | [] |
| `store_share_weekend_trips_6m_eb_pctl` | [] | [] | [] |
| `store_share_weekend_trips_12m_eb_pctl` | [] | [] | [] |
| `store_share_food_gmv_3m_eb_pctl` | [] | [] | [] |
| `store_share_food_gmv_6m_eb_pctl` | [] | [] | [] |
| `store_share_food_gmv_12m_eb_pctl` | [] | [] | [] |
| `store_share_consumables_gmv_3m_eb_pctl` | [] | [] | [] |
| `store_share_consumables_gmv_6m_eb_pctl` | [] | [] | [] |
| `store_share_consumables_gmv_12m_eb_pctl` | [] | [] | [] |
| `store_share_hardlines_gmv_3m_eb_pctl` | [] | [] | [] |
| `store_share_hardlines_gmv_6m_eb_pctl` | [] | [] | [] |
| `store_share_hardlines_gmv_12m_eb_pctl` | [] | [] | [] |
| `store_share_style_gmv_3m_eb_pctl` | [] | [] | [] |
| `store_share_style_gmv_6m_eb_pctl` | [] | [] | [] |
| `store_share_style_gmv_12m_eb_pctl` | [] | [] | [] |
| `store_share_std_gmv_3m_eb_pctl` | [] | [] | [] |
| `store_share_std_gmv_6m_eb_pctl` | [] | [] | [] |
| `store_share_std_gmv_12m_eb_pctl` | [] | [] | [] |
| `online_share_delivery_orders_3m_eb_pctl` | [] | [] | [] |
| `online_share_delivery_orders_6m_eb_pctl` | [] | [] | [] |
| `online_share_delivery_orders_12m_eb_pctl` | [] | [] | [] |
| `online_share_pickup_orders_3m_eb_pctl` | [] | [] | [] |
| `online_share_pickup_orders_6m_eb_pctl` | [] | [] | [] |
| `online_share_pickup_orders_12m_eb_pctl` | [] | [] | [] |
| `online_share_unscheduled_orders_3m_eb_pctl` | [] | [] | [] |
| `online_share_unscheduled_orders_6m_eb_pctl` | [] | [] | [] |
| `online_share_unscheduled_orders_12m_eb_pctl` | [] | [] | [] |
| `online_share_express_orders_3m_eb_pctl` | [] | [] | [] |
| `online_share_express_orders_6m_eb_pctl` | [] | [] | [] |
| `online_share_express_orders_12m_eb_pctl` | [] | [] | [] |
| `online_share_app_orders_3m_eb_pctl` | [] | [] | [] |
| `online_share_app_orders_6m_eb_pctl` | [] | [] | [] |
| `online_share_app_orders_12m_eb_pctl` | [] | [] | [] |
| `online_share_og_orders_3m_eb_pctl` | [] | [] | [] |
| `online_share_og_orders_6m_eb_pctl` | [] | [] | [] |
| `online_share_og_orders_12m_eb_pctl` | [] | [] | [] |
| `online_share_wplus_paid_orders_3m_eb_pctl` | [] | [] | [] |
| `online_share_wplus_paid_orders_6m_eb_pctl` | [] | [] | [] |
| `online_share_wplus_paid_orders_12m_eb_pctl` | [] | [] | [] |
| `online_share_3p_gmv_3m_eb_pctl` | [] | [] | [] |
| `online_share_3p_gmv_6m_eb_pctl` | [] | [] | [] |
| `online_share_3p_gmv_12m_eb_pctl` | [] | [] | [] |
| `online_share_food_gmv_3m_eb_pctl` | [] | [] | [] |
| `online_share_food_gmv_6m_eb_pctl` | [] | [] | [] |
| `online_share_food_gmv_12m_eb_pctl` | [] | [] | [] |
| `online_share_consumables_gmv_3m_eb_pctl` | [] | [] | [] |
| `online_share_consumables_gmv_6m_eb_pctl` | [] | [] | [] |
| `online_share_consumables_gmv_12m_eb_pctl` | [] | [] | [] |
| `online_share_hardlines_gmv_3m_eb_pctl` | [] | [] | [] |
| `online_share_hardlines_gmv_6m_eb_pctl` | [] | [] | [] |
| `online_share_hardlines_gmv_12m_eb_pctl` | [] | [] | [] |
| `online_share_style_gmv_3m_eb_pctl` | [] | [] | [] |
| `online_share_style_gmv_6m_eb_pctl` | [] | [] | [] |
| `online_share_style_gmv_12m_eb_pctl` | [] | [] | [] |
| `online_return_rate_units_3m_eb_pctl` | [] | [] | [] |
| `online_return_rate_units_6m_eb_pctl` | [] | [] | [] |
| `online_return_rate_units_12m_eb_pctl` | [] | [] | [] |
| `online_refund_rate_gmv_3m_eb_pctl` | [] | [] | [] |
| `online_refund_rate_gmv_6m_eb_pctl` | [] | [] | [] |
| `online_refund_rate_gmv_12m_eb_pctl` | [] | [] | [] |
| `online_cancel_rate_gmv_3m_eb_pctl` | [] | [] | [] |
| `online_cancel_rate_gmv_6m_eb_pctl` | [] | [] | [] |
| `online_cancel_rate_gmv_12m_eb_pctl` | [] | [] | [] |
| `online_share_cancel_orders_3m_eb_pctl` | [] | [] | [] |
| `online_share_cancel_orders_6m_eb_pctl` | [] | [] | [] |
| `online_share_cancel_orders_12m_eb_pctl` | [] | [] | [] |
| `online_share_return_orders_3m_eb_pctl` | [] | [] | [] |
| `online_share_return_orders_6m_eb_pctl` | [] | [] | [] |
| `online_share_return_orders_12m_eb_pctl` | [] | [] | [] |
| `online_return_rate_units_all_3m_eb_pctl` | [] | [] | [] |
| `online_return_rate_units_all_6m_eb_pctl` | [] | [] | [] |
| `online_return_rate_units_all_12m_eb_pctl` | [] | [] | [] |
| `online_share_slot_fresh_gmv_3m_eb_pctl` | [] | [] | [] |
| `online_share_slot_fresh_gmv_6m_eb_pctl` | [] | [] | [] |
| `online_share_slot_fresh_gmv_12m_eb_pctl` | [] | [] | [] |
| `online_share_slot_pantry_gmv_3m_eb_pctl` | [] | [] | [] |
| `online_share_slot_pantry_gmv_6m_eb_pctl` | [] | [] | [] |
| `online_share_slot_pantry_gmv_12m_eb_pctl` | [] | [] | [] |
| `online_share_slot_consumables_gmv_3m_eb_pctl` | [] | [] | [] |
| `online_share_slot_consumables_gmv_6m_eb_pctl` | [] | [] | [] |
| `online_share_slot_consumables_gmv_12m_eb_pctl` | [] | [] | [] |
| `online_share_slot_apparel_gmv_3m_eb_pctl` | [] | [] | [] |
| `online_share_slot_apparel_gmv_6m_eb_pctl` | [] | [] | [] |
| `online_share_slot_apparel_gmv_12m_eb_pctl` | [] | [] | [] |
| `online_share_slot_home_gmv_3m_eb_pctl` | [] | [] | [] |
| `online_share_slot_home_gmv_6m_eb_pctl` | [] | [] | [] |
| `online_share_slot_home_gmv_12m_eb_pctl` | [] | [] | [] |
| `online_share_slot_hardlines_gmv_3m_eb_pctl` | [] | [] | [] |
| `online_share_slot_hardlines_gmv_6m_eb_pctl` | [] | [] | [] |
| `online_share_slot_hardlines_gmv_12m_eb_pctl` | [] | [] | [] |
| `online_share_slot_ets_gmv_3m_eb_pctl` | [] | [] | [] |
| `online_share_slot_ets_gmv_6m_eb_pctl` | [] | [] | [] |
| `online_share_slot_ets_gmv_12m_eb_pctl` | [] | [] | [] |
| `online_share_slot_pet_gmv_3m_eb_pctl` | [] | [] | [] |
| `online_share_slot_pet_gmv_6m_eb_pctl` | [] | [] | [] |
| `online_share_slot_pet_gmv_12m_eb_pctl` | [] | [] | [] |
| `online_share_slot_kids_gmv_3m_eb_pctl` | [] | [] | [] |
| `online_share_slot_kids_gmv_6m_eb_pctl` | [] | [] | [] |
| `online_share_slot_kids_gmv_12m_eb_pctl` | [] | [] | [] |
| `online_share_slot_baby_gmv_3m_eb_pctl` | [] | [] | [] |
| `online_share_slot_baby_gmv_6m_eb_pctl` | [] | [] | [] |
| `online_share_slot_baby_gmv_12m_eb_pctl` | [] | [] | [] |
| `dept_omni__food__share_3m_eb_pctl` | [] | [] | [] |
| `dept_omni__consumables__share_3m_eb_pctl` | [] | [] | [] |
| `dept_omni__hardlines__share_3m_eb_pctl` | [] | [] | [] |
| `dept_omni__style__share_3m_eb_pctl` | [] | [] | [] |
| `dept_omni__food__share_6m_eb_pctl` | [] | [] | [] |
| `dept_omni__consumables__share_6m_eb_pctl` | [] | [] | [] |
| `dept_omni__hardlines__share_6m_eb_pctl` | [] | [] | [] |
| `dept_omni__style__share_6m_eb_pctl` | [] | [] | [] |
| `dept_omni__food__share_12m_eb_pctl` | [] | [] | [] |
| `dept_omni__consumables__share_12m_eb_pctl` | [] | [] | [] |
| `dept_omni__hardlines__share_12m_eb_pctl` | [] | [] | [] |
| `dept_omni__style__share_12m_eb_pctl` | [] | [] | [] |
| `dept__consumables__share__t52_eb_pctl` | [] | [] | [] |
| `hh__kids_share__t52_eb_pctl` | [] | [] | [] |
| `dept_sg__fresh__share_3m_eb_pctl` | [] | [] | [] |
| `dept_sg__pantry__share_3m_eb_pctl` | [] | [] | [] |
| `dept_sg__consumables__share_3m_eb_pctl` | [] | [] | [] |
| `dept_sg__pet__share_3m_eb_pctl` | [] | [] | [] |
| `dept_sg__apparel__share_3m_eb_pctl` | [] | [] | [] |
| `dept_sg__home__share_3m_eb_pctl` | [] | [] | [] |
| `dept_sg__hardlines__share_3m_eb_pctl` | [] | [] | [] |
| `dept_sg__ets__share_3m_eb_pctl` | [] | [] | [] |
| `dept_sg__kids__share_3m_eb_pctl` | [] | [] | [] |
| `dept_sg__baby__share_3m_eb_pctl` | [] | [] | [] |
| `dept_sg__fresh__share_6m_eb_pctl` | [] | [] | [] |
| `dept_sg__pantry__share_6m_eb_pctl` | [] | [] | [] |
| `dept_sg__consumables__share_6m_eb_pctl` | [] | [] | [] |
| `dept_sg__pet__share_6m_eb_pctl` | [] | [] | [] |
| `dept_sg__apparel__share_6m_eb_pctl` | [] | [] | [] |
| `dept_sg__home__share_6m_eb_pctl` | [] | [] | [] |
| `dept_sg__hardlines__share_6m_eb_pctl` | [] | [] | [] |
| `dept_sg__ets__share_6m_eb_pctl` | [] | [] | [] |
| `dept_sg__kids__share_6m_eb_pctl` | [] | [] | [] |
| `dept_sg__baby__share_6m_eb_pctl` | [] | [] | [] |
| `share_online_gmv_52w_eb_pctl` | [] | [] | [] |
| `share_pl_gmv_omni_52w_eb_pctl` | [] | [] | [] |
| `share_pl_gmv_store_52w_eb_pctl` | [] | [] | [] |
| `share_pl_gmv_online_52w_eb_pctl` | [] | [] | [] |
| `brand__pl_share__t52_eb_pctl` | [] | [] | [] |
| `mission__lead_share__t52_eb_pctl` | [] | [] | [] |
| `chan__online_blend_share__t52_eb_pctl` | [] | [] | [] |
| `share_food_gmv_omni_52w_eb_pctl` | [] | [] | [] |
| `share_consumables_gmv_omni_52w_eb_pctl` | [] | [] | [] |
| `share_gm_gmv_omni_52w_eb_pctl` | [] | [] | [] |
| `share_fashion_gmv_omni_52w_eb_pctl` | [] | [] | [] |
| `share_app_of_online_gmv_52w_eb_pctl` | [] | [] | [] |
| `share_pickup_of_online_gmv_52w_eb_pctl` | [] | [] | [] |
| `share_sched_delivery_of_online_gmv_52w_eb_pctl` | [] | [] | [] |
| `share_unsched_delivery_of_online_gmv_52w_eb_pctl` | [] | [] | [] |
| `share_opd_of_online_gmv_52w_eb_pctl` | [] | [] | [] |
| `share_express_of_online_gmv_52w_eb_pctl` | [] | [] | [] |
| `share_3p_of_online_gmv_52w_eb_pctl` | [] | [] | [] |
| `share_wplus_txn_of_online_gmv_52w_eb_pctl` | [] | [] | [] |
| `share_pet_active_weeks_52w_eb_pctl` | [] | [] | [] |
| `share_baby_active_weeks_52w_eb_pctl` | [] | [] | [] |
| `dig__app_order_share__t52_eb_pctl` | [] | [] | [] |
| `ful__express_share__t52_eb_pctl` | [] | [] | [] |
| `ful__sched_delivery_share__t52_eb_pctl` | [] | [] | [] |
| `ful__sched_pickup_share__t52_eb_pctl` | [] | [] | [] |
| `ful__ship_share__t52_eb_pctl` | [] | [] | [] |
| `facet_share_pickup_sales_eb_pctl` | [] | [] | [] |
| `facet_share_delivery_from_store_sales_eb_pctl` | [] | [] | [] |
| `facet_share_shipped_fc_mp_sales_eb_pctl` | [] | [] | [] |
| `facet_share_app_orders_eb_pctl` | [] | [] | [] |
| `facet_perfect_order_rate_eb_pctl` | [] | [] | [] |
| `facet_nil_pick_order_rate_eb_pctl` | [] | [] | [] |
| `facet_cancel_order_rate_eb_pctl` | [] | [] | [] |
| `ret__unit_return_rate__t52_eb_pctl` | [] | [] | [] |
| `exp__issue_rate__t52_eb_pctl` | [] | [] | [] |
| `online_pl_share_units_3m_eb_pctl` | [] | [] | [] |

## Evidence

- TABLES: `4c9d50ad-e164-4cfb-842f-e001439ffab7` (dataset metadata query).
- COLUMNS: `3b09b2ef-a05f-43d7-ab5d-121ad657bf6f` (dataset metadata query).
- COLUMN_FIELD_PATHS: `7f93efb6-97db-4c65-9cad-bdc3ed80ee36` (dataset metadata query).
- TABLE_OPTIONS: `776804fe-79ec-42c8-95a4-8ac5c3a0f002` (dataset metadata query).
- PARTITIONS: `d9656a29-137a-4f55-a6ee-d3a45d05e13c` (dataset metadata query).
- VIEWS: `cb209182-63b2-4c23-bae2-b76d783fca57` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
