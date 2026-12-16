# wmt-rev-cdi-prod.campaign_features_level_2.customer_journey_journey_behavior_v1

- **Logical names:** `customer_journey_journey_behavior@1`, `features.level_2.customer_journey_journey_behavior@1`
- **Layer/status:** features.level_2 / slice_versioned; BigQuery: **Not listed in current metadata**.
- **What a row means:** Journey family 6k. For each customer with a purchase line in a finished calendar month, as of the first day of the next month: the six dense blocks of the journey vector as plain measures, eight per block (deals, subcategory, price level, popularity, repeat buying, time patterns). A measure that needs an earlier month, a reference table or an unbound source is a column that stays NULL (see known issues, dated); it is never 0.
- **Declared grain:** customer_id, as_of_date, window_end, window_days, window_kind. This is not a uniqueness test.
- **Partition / cluster:** as_of_date (spec) / customer_bucket, customer_id (spec).
- **Coverage:** not built in BigQuery yet to not built in BigQuery yet, not built. Gaps: not applicable.
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** not in BigQuery yet (checked in `__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, 2026-12-16).
- **Spec:** `tables/features/level_2/customer_journey/journey_behavior/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | not built in BigQuery yet (column `as_of_date`) |
| Last date | not built in BigQuery yet |
| Cadence | not built |
| Gaps | not applicable |
| Size of the date range | none |
| Other date columns | none |
| Known lag | 1 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | not in BigQuery yet |
| Last changed in BigQuery | not in BigQuery yet |
| Evidence | `__TABLES__` and INFORMATION_SCHEMA.COLUMNS show no such table (2026-12-16) |

## Lineage

- Spec input `raw.purchase_lines_with_health@1`. Lookback 31 days; known_from not set.
- Spec input `features.level_1.daily_customer_category_activity@2`. Lookback 31 days; known_from not set.
- Upstream: [wmt-rev-cdi-prod.campaign_features_level_1.daily_customer_category_activity_v2](daily_customer_category_activity_v2.md).
- Upstream: [wmt-rev-cdi-prod.campaign_raw.purchase_lines_with_health_v1](purchase_lines_with_health_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_features_level_2.customer_journey_monthly_matrix_v1](customer_journey_monthly_matrix_v1.md).

## Columns

Schema source: final SELECT of `tables/features/level_2/customer_journey/journey_behavior/build.sql` (table not in BigQuery yet; types guessed from the same column name elsewhere, else from the name). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable |
| `customer_bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable |
| `as_of_date` | DATE | From the name: as of date. | not profiled | not profiled | — | nullable |
| `window_end` | DATE | last day of the window read; the month end or the send-log end | not profiled | not profiled | — | nullable |
| `window_days` | INT64 | From the name: window days. | not profiled | not profiled | — | nullable |
| `window_kind` | STRING | From the name: window kind. | not profiled | not profiled | — | nullable |
| `coverage_status` | STRING | From the name: coverage status. | not profiled | not profiled | — | nullable |
| `coverage_reason` | STRING | From the name: coverage reason. | not profiled | not profiled | — | nullable |
| `covered_days` | INT64 | From the name: covered days. | not profiled | not profiled | — | nullable |
| `max_input_known_date` | DATE | From the name: max input known date. | not profiled | not profiled | — | nullable |
| `deals_line_share` | FLOAT64 | From the name: deals line share. | not profiled | not profiled | — | nullable |
| `deals_dollar_share` | FLOAT64 | From the name: deals dollar share. | not profiled | not profiled | — | nullable |
| `deals_unknown_share` | FLOAT64 | From the name: deals unknown share. | not profiled | not profiled | — | nullable |
| `deals_online_share` | FLOAT64 | From the name: deals online share. | not profiled | not profiled | — | nullable |
| `deals_store_share` | FLOAT64 | From the name: deals store share. | not profiled | not profiled | — | nullable |
| `deals_depth` | FLOAT64 | From the name: deals depth. | not profiled | not profiled | — | nullable |
| `deals_order_share` | FLOAT64 | From the name: deals order share. | not profiled | not profiled | — | nullable |
| `deals_mix_lift` | FLOAT64 | From the name: deals mix lift. | not profiled | not profiled | — | nullable |
| `subcategory_distinct_count` | INT64 | From the name: subcategory distinct count. | not profiled | not profiled | — | nullable |
| `subcategory_top1_spend_share` | FLOAT64 | From the name: subcategory top1 spend share. | not profiled | not profiled | — | nullable |
| `subcategory_top3_spend_share` | FLOAT64 | From the name: subcategory top3 spend share. | not profiled | not profiled | — | nullable |
| `subcategory_spend_entropy` | FLOAT64 | From the name: subcategory spend entropy. | not profiled | not profiled | — | nullable |
| `subcategory_new_share` | FLOAT64 | From the name: subcategory new share. | not profiled | not profiled | — | nullable |
| `subcategory_drift_3m` | FLOAT64 | From the name: subcategory drift 3m. | not profiled | not profiled | — | nullable |
| `subcategory_department_distinct_count` | INT64 | From the name: subcategory department distinct count. | not profiled | not profiled | — | nullable |
| `subcategory_top_department_spend_share` | FLOAT64 | From the name: subcategory top department spend share. | not profiled | not profiled | — | nullable |
| `price_weighted_percentile` | FLOAT64 | From the name: price weighted percentile. | not profiled | not profiled | — | nullable |
| `price_premium_share` | FLOAT64 | From the name: price premium share. | not profiled | not profiled | — | nullable |
| `price_middle_share` | FLOAT64 | From the name: price middle share. | not profiled | not profiled | — | nullable |
| `price_value_share` | FLOAT64 | From the name: price value share. | not profiled | not profiled | — | nullable |
| `price_trade_up` | FLOAT64 | From the name: price trade up. | not profiled | not profiled | — | nullable |
| `price_trade_down` | FLOAT64 | From the name: price trade down. | not profiled | not profiled | — | nullable |
| `price_private_label_share` | FLOAT64 | From the name: price private label share. | not profiled | not profiled | — | nullable |
| `price_unit_price_variation` | FLOAT64 | From the name: price unit price variation. | not profiled | not profiled | — | nullable |
| `popularity_weighted_percentile` | FLOAT64 | From the name: popularity weighted percentile. | not profiled | not profiled | — | nullable |
| `popularity_top_1pct_spend_share` | FLOAT64 | From the name: popularity top 1pct spend share. | not profiled | not profiled | — | nullable |
| `popularity_top_10pct_spend_share` | FLOAT64 | From the name: popularity top 10pct spend share. | not profiled | not profiled | — | nullable |
| `popularity_long_tail_spend_share` | FLOAT64 | From the name: popularity long tail spend share. | not profiled | not profiled | — | nullable |
| `popularity_newly_seen_spend_share` | FLOAT64 | From the name: popularity newly seen spend share. | not profiled | not profiled | — | nullable |
| `popularity_brand_concentration` | FLOAT64 | From the name: popularity brand concentration. | not profiled | not profiled | — | nullable |
| `popularity_brand_loyalty` | FLOAT64 | From the name: popularity brand loyalty. | not profiled | not profiled | — | nullable |
| `popularity_trend` | FLOAT64 | From the name: popularity trend. | not profiled | not profiled | — | nullable |
| `repeat_spend_share` | FLOAT64 | Repeat spend share | not profiled | not profiled | — | nullable |
| `repeat_spend_share_12m` | FLOAT64 | From the name: repeat spend share 12m. | not profiled | not profiled | — | nullable |
| `repeat_median_gap_days` | INT64 | From the name: repeat median gap days. | not profiled | not profiled | — | nullable |
| `repeat_stock_up_spend_share` | FLOAT64 | From the name: repeat stock up spend share. | not profiled | not profiled | — | nullable |
| `repeat_same_item_rate` | FLOAT64 | From the name: repeat same item rate. | not profiled | not profiled | — | nullable |
| `repeat_new_item_share` | FLOAT64 | From the name: repeat new item share. | not profiled | not profiled | — | nullable |
| `repeat_top_department_rate` | FLOAT64 | From the name: repeat top department rate. | not profiled | not profiled | — | nullable |
| `repeat_trend` | FLOAT64 | From the name: repeat trend. | not profiled | not profiled | — | nullable |
| `time_weekend_order_share` | FLOAT64 | From the name: time weekend order share. | not profiled | not profiled | — | nullable |
| `time_daypart_share` | FLOAT64 | From the name: time daypart share. | not profiled | not profiled | — | nullable |
| `time_orders_count` | INT64 | From the name: time orders count. | not profiled | not profiled | — | nullable |
| `time_days_since_last_order` | INT64 | From the name: time days since last order. | not profiled | not profiled | — | nullable |
| `time_first_order_day_of_month` | INT64 | From the name: time first order day of month. | not profiled | not profiled | — | nullable |
| `time_snap_window_share` | FLOAT64 | From the name: time snap window share. | not profiled | not profiled | — | nullable |
| `time_trend_3m_vs_12m` | FLOAT64 | From the name: time trend 3m vs 12m. | not profiled | not profiled | — | nullable |
| `time_prior_year_ratio` | FLOAT64 | From the name: time prior year ratio. | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false): test builds only (`--test`, reading same-tag test builds of `raw.purchase_lines_with_health@1` and `features.level_1.daily_customer_category_activity@2`) until the journey graph is reviewed and the owner approves a backfill.
- Rows exist only for as-of dates that are the first day of a month and for customers with a purchase line in that month (returns count). There is no customer spine in the pipeline yet, so an inactive customer has no row here; the monthly matrix (M1) adds the spine and reads a missing row in a covered month as an observed zero. A month before 2024-06-01 has no lines and no rows.
- window_kind is `calendar_month` only; exact send-slot windows need the anchor plan and are not built in version 1.
- Deals block (all eight `deals_*`) is NULL (2026-12-15): version 1 binds no deal state. The deals family (6c, `customer_journey_deals`) owns the real deal shares and its `*_proxy` columns; the monthly matrix takes the block from there.
- Popularity block (all eight `popularity_*`) is NULL (2026-12-15): `features.level_2.item_popularity@1` is a same-layer read, carries `known_from: 2025-09-01` with a 90-day lookback (so no as-of date before 2025-11-30 is allowed) and reads buckets 0-9 only, not the 120-159 item pool. A popularity measure must come from a strictly earlier window.
- Price block: only `price_unit_price_variation` is filled (spend-weighted variation of the unit price of items bought on two or more lines). The other seven `price_*` columns are NULL (2026-12-15): `features.level_1.item_price_state_weekly@1` has no weekly cadence in the runner and no built table, and a within-subcategory percentile needs a reference window before the month.
- NULL because they need months before the window, which version 1 does not read (2026-12-15): `subcategory_new_share`, `subcategory_drift_3m`, `repeat_spend_share_12m`, `repeat_new_item_share`, `repeat_trend`, `time_trend_3m_vs_12m`, `time_prior_year_ratio`.
- NULL for lack of a source (2026-12-15): `time_daypart_share` (the timezone of `visit_timestamp` is not proven, and online has no hour), `time_snap_window_share` (no published SNAP or payday calendar is bound).
- Measures are published only when every window day has a row in both inputs (`covered_days = window_days`) and the lines started on or before the window start; otherwise coverage_status is `short_history` (or `no_data` before 2024-06-01) and the measures are NULL, never partial totals.
- Repeat buying uses the customer's own order lines with an item, a positive quantity and a positive amount. An item is a repeat when it is bought on two or more distinct days of the window. A stock-up item has 4 or more units in one trip. `repeat_median_gap_days` pools the gaps between the buy days of all repeat items.
- `subcategory_*` shares are over the spend of nodes the lines could name; the department share is the biggest department's share of named department spend.
- Rows are buckets 0-9 only (both inputs hold nothing else).

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `customer_bucket` | 3 | 7 | 0 |
| `as_of_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `window_end` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `window_days` | 1 | 3 | 0 |
| `window_kind` | syn_window_kind_1 | syn_window_kind_2 | syn_window_kind_3 |
| `coverage_status` | syn_coverage_sta_1 | syn_coverage_sta_2 | syn_coverage_sta_3 |
| `coverage_reason` | syn_coverage_rea_1 | syn_coverage_rea_2 | syn_coverage_rea_3 |
| `covered_days` | 1 | 3 | 0 |
| `max_input_known_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `deals_line_share` | 12.48 | 3.97 | 0.0 |
| `deals_dollar_share` | 12.48 | 3.97 | 0.0 |
| `deals_unknown_share` | 12.48 | 3.97 | 0.0 |
| `deals_online_share` | 12.48 | 3.97 | 0.0 |
| `deals_store_share` | 12.48 | 3.97 | 0.0 |
| `deals_depth` | 12.48 | 3.97 | 0.0 |
| `deals_order_share` | 12.48 | 3.97 | 0.0 |
| `deals_mix_lift` | 12.48 | 3.97 | 0.0 |
| `subcategory_distinct_count` | 1 | 3 | 0 |
| `subcategory_top1_spend_share` | 12.48 | 3.97 | 0.0 |
| `subcategory_top3_spend_share` | 12.48 | 3.97 | 0.0 |
| `subcategory_spend_entropy` | 12.48 | 3.97 | 0.0 |
| `subcategory_new_share` | 12.48 | 3.97 | 0.0 |
| `subcategory_drift_3m` | 12.48 | 3.97 | 0.0 |
| `subcategory_department_distinct_count` | 1 | 3 | 0 |
| `subcategory_top_department_spend_share` | 12.48 | 3.97 | 0.0 |
| `price_weighted_percentile` | 12.48 | 3.97 | 0.0 |
| `price_premium_share` | 12.48 | 3.97 | 0.0 |
| `price_middle_share` | 12.48 | 3.97 | 0.0 |
| `price_value_share` | 12.48 | 3.97 | 0.0 |
| `price_trade_up` | 12.48 | 3.97 | 0.0 |
| `price_trade_down` | 12.48 | 3.97 | 0.0 |
| `price_private_label_share` | 12.48 | 3.97 | 0.0 |
| `price_unit_price_variation` | 12.48 | 3.97 | 0.0 |
| `popularity_weighted_percentile` | 12.48 | 3.97 | 0.0 |
| `popularity_top_1pct_spend_share` | 12.48 | 3.97 | 0.0 |
| `popularity_top_10pct_spend_share` | 12.48 | 3.97 | 0.0 |
| `popularity_long_tail_spend_share` | 12.48 | 3.97 | 0.0 |
| `popularity_newly_seen_spend_share` | 12.48 | 3.97 | 0.0 |
| `popularity_brand_concentration` | 12.48 | 3.97 | 0.0 |
| `popularity_brand_loyalty` | 12.48 | 3.97 | 0.0 |
| `popularity_trend` | 12.48 | 3.97 | 0.0 |
| `repeat_spend_share` | 12.48 | 3.97 | 0.0 |
| `repeat_spend_share_12m` | 12.48 | 3.97 | 0.0 |
| `repeat_median_gap_days` | 1 | 3 | 0 |
| `repeat_stock_up_spend_share` | 12.48 | 3.97 | 0.0 |
| `repeat_same_item_rate` | 12.48 | 3.97 | 0.0 |
| `repeat_new_item_share` | 12.48 | 3.97 | 0.0 |
| `repeat_top_department_rate` | 12.48 | 3.97 | 0.0 |
| `repeat_trend` | 12.48 | 3.97 | 0.0 |
| `time_weekend_order_share` | 12.48 | 3.97 | 0.0 |
| `time_daypart_share` | 12.48 | 3.97 | 0.0 |
| `time_orders_count` | 1 | 3 | 0 |
| `time_days_since_last_order` | 1 | 3 | 0 |
| `time_first_order_day_of_month` | 1 | 3 | 0 |
| `time_snap_window_share` | 12.48 | 3.97 | 0.0 |
| `time_trend_3m_vs_12m` | 12.48 | 3.97 | 0.0 |
| `time_prior_year_ratio` | 12.48 | 3.97 | 0.0 |

## Evidence

- TABLES: `f25fdd9c-3b3e-4055-b627-64772fd82835` (dataset metadata query).
- COLUMNS: `b8ce7dd1-4de6-418b-ba8f-eaafc96ba518` (dataset metadata query).
- COLUMN_FIELD_PATHS: `282a95a4-7d4f-4a9c-bbc8-2c763a21b491` (dataset metadata query).
- TABLE_OPTIONS: `851501d4-2bb7-4a37-9b83-bfa45ce54045` (dataset metadata query).
- PARTITIONS: `cf7ff785-fdee-4fba-b2f2-4a8003399f3c` (dataset metadata query).
- VIEWS: `50bc1010-bb2f-4cb5-b58f-12dace6e5651` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
