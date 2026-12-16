# wmt-rev-cdi-prod.campaign_features_level_2.customer_item_profile_receiver_v1

- **Logical names:** `customer_item_profile_receiver@1`
- **Layer/status:** features.level_2 / migrated_copy_only; BigQuery: **Not listed in current metadata**.
- **What a row means:** For each customer in buckets 0-9 who bought in the 91 days before the cut: the item profiles of what they bought, pooled per level (item, brand, fineline up to super department, price tier, brand kind).
- **Declared grain:** customer_bucket, customer_id. This is not a uniqueness test.
- **Partition / cluster:** — / customer_bucket, customer_id (spec).
- **Coverage:** not built in BigQuery yet to not built in BigQuery yet, not built. Gaps: not applicable.
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** not in BigQuery yet (checked in `__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, 2026-12-16).
- **Spec:** `tables/features/level_2/customer_item_profile_receiver/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | not built in BigQuery yet (column `none`) |
| Last date | not built in BigQuery yet |
| Cadence | not built |
| Gaps | not applicable |
| Size of the date range | none |
| Other date columns | none |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | not in BigQuery yet |
| Last changed in BigQuery | not in BigQuery yet |
| Evidence | `__TABLES__` and INFORMATION_SCHEMA.COLUMNS show no such table (2026-12-16) |

## Lineage


## Columns

Schema source: columns of the migrated copy `campaign_features_level_2.customer_item_profile_receiver_v0` in BigQuery (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410); this version is not in BigQuery yet. Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `brand_profile_purchase_gap_median_days_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand profile's median days between purchase days | not profiled | not profiled | — | nullable |
| `brand_profile_purchase_gap_median_days_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand profile's median days between purchase days | not profiled | not profiled | — | nullable |
| `brand_profile_purchase_gap_median_days_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand profile's median days between purchase days | not profiled | not profiled | — | nullable |
| `brand_profile_purchase_gap_median_days_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand profile's median days between purchase days | not profiled | not profiled | — | nullable |
| `brand_profile_entered_new_category_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand profile's lift in entering a new category, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_profile_entered_new_category_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand profile's lift in entering a new category, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_profile_entered_new_category_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand profile's lift in entering a new category, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_profile_entered_new_category_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand profile's lift in entering a new category, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_profile_entered_new_department_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand profile's lift in entering a new department, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_profile_entered_new_department_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand profile's lift in entering a new department, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_profile_entered_new_department_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand profile's lift in entering a new department, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_profile_entered_new_department_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand profile's lift in entering a new department, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_profile_future_online_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand profile's lift in online spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_profile_future_online_spend_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand profile's lift in online spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_profile_future_online_spend_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand profile's lift in online spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_profile_future_online_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand profile's lift in online spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_profile_future_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand profile's lift in spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_profile_future_spend_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand profile's lift in spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_profile_future_spend_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand profile's lift in spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_profile_future_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand profile's lift in spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_profile_future_store_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand profile's lift in store spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_profile_future_store_spend_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand profile's lift in store spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_profile_future_store_spend_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand profile's lift in store spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_profile_future_store_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand profile's lift in store spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_profile_stopped_buying_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand profile's lift in stopping buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_profile_stopped_buying_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand profile's lift in stopping buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_profile_stopped_buying_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand profile's lift in stopping buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_profile_stopped_buying_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand profile's lift in stopping buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_profile_new_department_count_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand profile's lift in the number of new departments, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_profile_new_department_count_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand profile's lift in the number of new departments, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_profile_new_department_count_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand profile's lift in the number of new departments, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_profile_new_department_count_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand profile's lift in the number of new departments, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_profile_online_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand profile's lift in growth in online spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_profile_online_growth_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand profile's lift in growth in online spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_profile_online_growth_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand profile's lift in growth in online spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_profile_online_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand profile's lift in growth in online spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_profile_premium_shift_up_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand profile's lift in a shift up to premium items, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_profile_premium_shift_up_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand profile's lift in a shift up to premium items, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_profile_premium_shift_up_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand profile's lift in a shift up to premium items, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_profile_premium_shift_up_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand profile's lift in a shift up to premium items, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_profile_spend_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand profile's lift in growth in spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_profile_spend_growth_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand profile's lift in growth in spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_profile_spend_growth_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand profile's lift in growth in spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_profile_spend_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand profile's lift in growth in spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_profile_moved_to_online_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand profile's lift in moving to online buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_profile_moved_to_online_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand profile's lift in moving to online buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_profile_moved_to_online_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand profile's lift in moving to online buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_profile_moved_to_online_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand profile's lift in moving to online buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_profile_moved_to_store_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand profile's lift in moving to store buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_profile_moved_to_store_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand profile's lift in moving to store buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_profile_moved_to_store_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand profile's lift in moving to store buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_profile_moved_to_store_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand profile's lift in moving to store buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_profile_trip_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand profile's lift in growth in trips, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_profile_trip_growth_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand profile's lift in growth in trips, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_profile_trip_growth_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand profile's lift in growth in trips, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_profile_trip_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand profile's lift in growth in trips, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_profile_log_buyer_count_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand profile's log of the number of buyers | not profiled | not profiled | — | nullable |
| `brand_low_buyer_count_spend_share` | FLOAT64 | The share of the customer’s spending mapped to brands in the 91 days before the cutoff that went to brands with fewer than 50 profile buyers, including those without a profile. | not profiled | not profiled | — | nullable |
| `brand_minimum_buyer_count` | INT64 | Holds the minimum buyer count used for the brand profile statistics. | not profiled | not profiled | — | nullable |
| `brand_profile_penetration_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand profile's buyers as a share of customers active in the buyer window | not profiled | not profiled | — | nullable |
| `brand_profile_penetration_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand profile's buyers as a share of customers active in the buyer window | not profiled | not profiled | — | nullable |
| `brand_profile_penetration_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand profile's buyers as a share of customers active in the buyer window | not profiled | not profiled | — | nullable |
| `brand_profile_penetration_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand profile's buyers as a share of customers active in the buyer window | not profiled | not profiled | — | nullable |
| `brand_profile_price_index_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand profile's paid unit price relative to the parent category | not profiled | not profiled | — | nullable |
| `brand_profile_price_index_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand profile's paid unit price relative to the parent category | not profiled | not profiled | — | nullable |
| `brand_profile_price_index_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand profile's paid unit price relative to the parent category | not profiled | not profiled | — | nullable |
| `brand_profile_price_index_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand profile's paid unit price relative to the parent category | not profiled | not profiled | — | nullable |
| `brand_profile_entered_new_category_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand profile's raw buyer mean of entering a new category | not profiled | not profiled | — | nullable |
| `brand_profile_entered_new_category_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand profile's raw buyer mean of entering a new category | not profiled | not profiled | — | nullable |
| `brand_profile_entered_new_category_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand profile's raw buyer mean of entering a new category | not profiled | not profiled | — | nullable |
| `brand_profile_entered_new_category_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand profile's raw buyer mean of entering a new category | not profiled | not profiled | — | nullable |
| `brand_profile_entered_new_department_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand profile's raw buyer mean of entering a new department | not profiled | not profiled | — | nullable |
| `brand_profile_entered_new_department_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand profile's raw buyer mean of entering a new department | not profiled | not profiled | — | nullable |
| `brand_profile_entered_new_department_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand profile's raw buyer mean of entering a new department | not profiled | not profiled | — | nullable |
| `brand_profile_entered_new_department_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand profile's raw buyer mean of entering a new department | not profiled | not profiled | — | nullable |
| `brand_profile_future_online_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand profile's raw buyer mean of online spend in the outcome window | not profiled | not profiled | — | nullable |
| `brand_profile_future_online_spend_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand profile's raw buyer mean of online spend in the outcome window | not profiled | not profiled | — | nullable |
| `brand_profile_future_online_spend_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand profile's raw buyer mean of online spend in the outcome window | not profiled | not profiled | — | nullable |
| `brand_profile_future_online_spend_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand profile's raw buyer mean of online spend in the outcome window | not profiled | not profiled | — | nullable |
| `brand_profile_future_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand profile's raw buyer mean of spend in the outcome window | not profiled | not profiled | — | nullable |
| `brand_profile_future_spend_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand profile's raw buyer mean of spend in the outcome window | not profiled | not profiled | — | nullable |
| `brand_profile_future_spend_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand profile's raw buyer mean of spend in the outcome window | not profiled | not profiled | — | nullable |
| `brand_profile_future_spend_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand profile's raw buyer mean of spend in the outcome window | not profiled | not profiled | — | nullable |
| `brand_profile_future_store_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand profile's raw buyer mean of store spend in the outcome window | not profiled | not profiled | — | nullable |
| `brand_profile_future_store_spend_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand profile's raw buyer mean of store spend in the outcome window | not profiled | not profiled | — | nullable |
| `brand_profile_future_store_spend_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand profile's raw buyer mean of store spend in the outcome window | not profiled | not profiled | — | nullable |
| `brand_profile_future_store_spend_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand profile's raw buyer mean of store spend in the outcome window | not profiled | not profiled | — | nullable |
| `brand_profile_stopped_buying_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand profile's raw buyer mean of stopping buying | not profiled | not profiled | — | nullable |
| `brand_profile_stopped_buying_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand profile's raw buyer mean of stopping buying | not profiled | not profiled | — | nullable |
| `brand_profile_stopped_buying_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand profile's raw buyer mean of stopping buying | not profiled | not profiled | — | nullable |
| `brand_profile_stopped_buying_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand profile's raw buyer mean of stopping buying | not profiled | not profiled | — | nullable |
| `brand_profile_new_department_count_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand profile's raw buyer mean of the number of new departments | not profiled | not profiled | — | nullable |
| `brand_profile_new_department_count_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand profile's raw buyer mean of the number of new departments | not profiled | not profiled | — | nullable |
| `brand_profile_new_department_count_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand profile's raw buyer mean of the number of new departments | not profiled | not profiled | — | nullable |
| `brand_profile_new_department_count_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand profile's raw buyer mean of the number of new departments | not profiled | not profiled | — | nullable |
| `brand_profile_online_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand profile's raw buyer mean of growth in online spend | not profiled | not profiled | — | nullable |
| `brand_profile_online_growth_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand profile's raw buyer mean of growth in online spend | not profiled | not profiled | — | nullable |
| `brand_profile_online_growth_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand profile's raw buyer mean of growth in online spend | not profiled | not profiled | — | nullable |
| `brand_profile_online_growth_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand profile's raw buyer mean of growth in online spend | not profiled | not profiled | — | nullable |
| `brand_profile_premium_shift_up_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand profile's raw buyer mean of a shift up to premium items | not profiled | not profiled | — | nullable |
| `brand_profile_premium_shift_up_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand profile's raw buyer mean of a shift up to premium items | not profiled | not profiled | — | nullable |
| `brand_profile_premium_shift_up_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand profile's raw buyer mean of a shift up to premium items | not profiled | not profiled | — | nullable |
| `brand_profile_premium_shift_up_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand profile's raw buyer mean of a shift up to premium items | not profiled | not profiled | — | nullable |
| `brand_profile_spend_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand profile's raw buyer mean of growth in spend | not profiled | not profiled | — | nullable |
| `brand_profile_spend_growth_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand profile's raw buyer mean of growth in spend | not profiled | not profiled | — | nullable |
| `brand_profile_spend_growth_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand profile's raw buyer mean of growth in spend | not profiled | not profiled | — | nullable |
| `brand_profile_spend_growth_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand profile's raw buyer mean of growth in spend | not profiled | not profiled | — | nullable |
| `brand_profile_moved_to_online_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand profile's raw buyer mean of moving to online buying | not profiled | not profiled | — | nullable |
| `brand_profile_moved_to_online_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand profile's raw buyer mean of moving to online buying | not profiled | not profiled | — | nullable |
| `brand_profile_moved_to_online_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand profile's raw buyer mean of moving to online buying | not profiled | not profiled | — | nullable |
| `brand_profile_moved_to_online_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand profile's raw buyer mean of moving to online buying | not profiled | not profiled | — | nullable |
| `brand_profile_moved_to_store_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand profile's raw buyer mean of moving to store buying | not profiled | not profiled | — | nullable |
| `brand_profile_moved_to_store_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand profile's raw buyer mean of moving to store buying | not profiled | not profiled | — | nullable |
| `brand_profile_moved_to_store_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand profile's raw buyer mean of moving to store buying | not profiled | not profiled | — | nullable |
| `brand_profile_moved_to_store_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand profile's raw buyer mean of moving to store buying | not profiled | not profiled | — | nullable |
| `brand_profile_trip_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand profile's raw buyer mean of growth in trips | not profiled | not profiled | — | nullable |
| `brand_profile_trip_growth_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand profile's raw buyer mean of growth in trips | not profiled | not profiled | — | nullable |
| `brand_profile_trip_growth_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand profile's raw buyer mean of growth in trips | not profiled | not profiled | — | nullable |
| `brand_profile_trip_growth_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand profile's raw buyer mean of growth in trips | not profiled | not profiled | — | nullable |
| `brand_profile_rebuy_share_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand profile's share of buyers who buy it again in the outcome window | not profiled | not profiled | — | nullable |
| `brand_profile_rebuy_share_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand profile's share of buyers who buy it again in the outcome window | not profiled | not profiled | — | nullable |
| `brand_profile_rebuy_share_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand profile's share of buyers who buy it again in the outcome window | not profiled | not profiled | — | nullable |
| `brand_profile_rebuy_share_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand profile's share of buyers who buy it again in the outcome window | not profiled | not profiled | — | nullable |
| `brand_profile_profiled_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: the brand profile's share of spend on entities that have a profile | not profiled | not profiled | — | nullable |
| `brand_type_profile_purchase_gap_median_days_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand type profile's median days between purchase days | not profiled | not profiled | — | nullable |
| `brand_type_profile_purchase_gap_median_days_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand type profile's median days between purchase days | not profiled | not profiled | — | nullable |
| `brand_type_profile_purchase_gap_median_days_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand type profile's median days between purchase days | not profiled | not profiled | — | nullable |
| `brand_type_profile_purchase_gap_median_days_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand type profile's median days between purchase days | not profiled | not profiled | — | nullable |
| `brand_type_profile_entered_new_category_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand type profile's lift in entering a new category, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_type_profile_entered_new_category_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand type profile's lift in entering a new category, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_type_profile_entered_new_category_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand type profile's lift in entering a new category, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_type_profile_entered_new_category_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand type profile's lift in entering a new category, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_type_profile_entered_new_department_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand type profile's lift in entering a new department, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_type_profile_entered_new_department_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand type profile's lift in entering a new department, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_type_profile_entered_new_department_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand type profile's lift in entering a new department, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_type_profile_entered_new_department_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand type profile's lift in entering a new department, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_type_profile_future_online_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand type profile's lift in online spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_type_profile_future_online_spend_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand type profile's lift in online spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_type_profile_future_online_spend_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand type profile's lift in online spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_type_profile_future_online_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand type profile's lift in online spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_type_profile_future_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand type profile's lift in spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_type_profile_future_spend_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand type profile's lift in spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_type_profile_future_spend_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand type profile's lift in spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_type_profile_future_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand type profile's lift in spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_type_profile_future_store_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand type profile's lift in store spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_type_profile_future_store_spend_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand type profile's lift in store spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_type_profile_future_store_spend_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand type profile's lift in store spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_type_profile_future_store_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand type profile's lift in store spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_type_profile_stopped_buying_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand type profile's lift in stopping buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_type_profile_stopped_buying_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand type profile's lift in stopping buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_type_profile_stopped_buying_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand type profile's lift in stopping buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_type_profile_stopped_buying_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand type profile's lift in stopping buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_type_profile_new_department_count_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand type profile's lift in the number of new departments, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_type_profile_new_department_count_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand type profile's lift in the number of new departments, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_type_profile_new_department_count_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand type profile's lift in the number of new departments, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_type_profile_new_department_count_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand type profile's lift in the number of new departments, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_type_profile_online_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand type profile's lift in growth in online spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_type_profile_online_growth_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand type profile's lift in growth in online spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_type_profile_online_growth_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand type profile's lift in growth in online spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_type_profile_online_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand type profile's lift in growth in online spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_type_profile_premium_shift_up_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand type profile's lift in a shift up to premium items, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_type_profile_premium_shift_up_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand type profile's lift in a shift up to premium items, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_type_profile_premium_shift_up_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand type profile's lift in a shift up to premium items, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_type_profile_premium_shift_up_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand type profile's lift in a shift up to premium items, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_type_profile_spend_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand type profile's lift in growth in spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_type_profile_spend_growth_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand type profile's lift in growth in spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_type_profile_spend_growth_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand type profile's lift in growth in spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_type_profile_spend_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand type profile's lift in growth in spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_type_profile_moved_to_online_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand type profile's lift in moving to online buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_type_profile_moved_to_online_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand type profile's lift in moving to online buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_type_profile_moved_to_online_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand type profile's lift in moving to online buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_type_profile_moved_to_online_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand type profile's lift in moving to online buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_type_profile_moved_to_store_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand type profile's lift in moving to store buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_type_profile_moved_to_store_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand type profile's lift in moving to store buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_type_profile_moved_to_store_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand type profile's lift in moving to store buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_type_profile_moved_to_store_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand type profile's lift in moving to store buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_type_profile_trip_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand type profile's lift in growth in trips, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_type_profile_trip_growth_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand type profile's lift in growth in trips, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_type_profile_trip_growth_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand type profile's lift in growth in trips, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_type_profile_trip_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand type profile's lift in growth in trips, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `brand_type_profile_log_buyer_count_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand type profile's log of the number of buyers | not profiled | not profiled | — | nullable |
| `brand_type_low_buyer_count_spend_share` | FLOAT64 | This is the share of customer spend on brand-type entities with fewer than 50 buyers in the profile data. | not profiled | not profiled | — | nullable |
| `brand_type_minimum_buyer_count` | INT64 | This is the smallest number of buyers among the brand-type entities represented in the customer profile. | not profiled | not profiled | — | nullable |
| `brand_type_profile_penetration_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand type profile's buyers as a share of customers active in the buyer window | not profiled | not profiled | — | nullable |
| `brand_type_profile_penetration_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand type profile's buyers as a share of customers active in the buyer window | not profiled | not profiled | — | nullable |
| `brand_type_profile_penetration_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand type profile's buyers as a share of customers active in the buyer window | not profiled | not profiled | — | nullable |
| `brand_type_profile_penetration_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand type profile's buyers as a share of customers active in the buyer window | not profiled | not profiled | — | nullable |
| `brand_type_profile_price_index_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand type profile's paid unit price relative to the parent category | not profiled | not profiled | — | nullable |
| `brand_type_profile_price_index_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand type profile's paid unit price relative to the parent category | not profiled | not profiled | — | nullable |
| `brand_type_profile_price_index_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand type profile's paid unit price relative to the parent category | not profiled | not profiled | — | nullable |
| `brand_type_profile_price_index_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand type profile's paid unit price relative to the parent category | not profiled | not profiled | — | nullable |
| `brand_type_profile_entered_new_category_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand type profile's raw buyer mean of entering a new category | not profiled | not profiled | — | nullable |
| `brand_type_profile_entered_new_category_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand type profile's raw buyer mean of entering a new category | not profiled | not profiled | — | nullable |
| `brand_type_profile_entered_new_category_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand type profile's raw buyer mean of entering a new category | not profiled | not profiled | — | nullable |
| `brand_type_profile_entered_new_category_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand type profile's raw buyer mean of entering a new category | not profiled | not profiled | — | nullable |
| `brand_type_profile_entered_new_department_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand type profile's raw buyer mean of entering a new department | not profiled | not profiled | — | nullable |
| `brand_type_profile_entered_new_department_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand type profile's raw buyer mean of entering a new department | not profiled | not profiled | — | nullable |
| `brand_type_profile_entered_new_department_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand type profile's raw buyer mean of entering a new department | not profiled | not profiled | — | nullable |
| `brand_type_profile_entered_new_department_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand type profile's raw buyer mean of entering a new department | not profiled | not profiled | — | nullable |
| `brand_type_profile_future_online_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand type profile's raw buyer mean of online spend in the outcome window | not profiled | not profiled | — | nullable |
| `brand_type_profile_future_online_spend_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand type profile's raw buyer mean of online spend in the outcome window | not profiled | not profiled | — | nullable |
| `brand_type_profile_future_online_spend_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand type profile's raw buyer mean of online spend in the outcome window | not profiled | not profiled | — | nullable |
| `brand_type_profile_future_online_spend_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand type profile's raw buyer mean of online spend in the outcome window | not profiled | not profiled | — | nullable |
| `brand_type_profile_future_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand type profile's raw buyer mean of spend in the outcome window | not profiled | not profiled | — | nullable |
| `brand_type_profile_future_spend_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand type profile's raw buyer mean of spend in the outcome window | not profiled | not profiled | — | nullable |
| `brand_type_profile_future_spend_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand type profile's raw buyer mean of spend in the outcome window | not profiled | not profiled | — | nullable |
| `brand_type_profile_future_spend_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand type profile's raw buyer mean of spend in the outcome window | not profiled | not profiled | — | nullable |
| `brand_type_profile_future_store_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand type profile's raw buyer mean of store spend in the outcome window | not profiled | not profiled | — | nullable |
| `brand_type_profile_future_store_spend_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand type profile's raw buyer mean of store spend in the outcome window | not profiled | not profiled | — | nullable |
| `brand_type_profile_future_store_spend_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand type profile's raw buyer mean of store spend in the outcome window | not profiled | not profiled | — | nullable |
| `brand_type_profile_future_store_spend_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand type profile's raw buyer mean of store spend in the outcome window | not profiled | not profiled | — | nullable |
| `brand_type_profile_stopped_buying_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand type profile's raw buyer mean of stopping buying | not profiled | not profiled | — | nullable |
| `brand_type_profile_stopped_buying_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand type profile's raw buyer mean of stopping buying | not profiled | not profiled | — | nullable |
| `brand_type_profile_stopped_buying_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand type profile's raw buyer mean of stopping buying | not profiled | not profiled | — | nullable |
| `brand_type_profile_stopped_buying_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand type profile's raw buyer mean of stopping buying | not profiled | not profiled | — | nullable |
| `brand_type_profile_new_department_count_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand type profile's raw buyer mean of the number of new departments | not profiled | not profiled | — | nullable |
| `brand_type_profile_new_department_count_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand type profile's raw buyer mean of the number of new departments | not profiled | not profiled | — | nullable |
| `brand_type_profile_new_department_count_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand type profile's raw buyer mean of the number of new departments | not profiled | not profiled | — | nullable |
| `brand_type_profile_new_department_count_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand type profile's raw buyer mean of the number of new departments | not profiled | not profiled | — | nullable |
| `brand_type_profile_online_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand type profile's raw buyer mean of growth in online spend | not profiled | not profiled | — | nullable |
| `brand_type_profile_online_growth_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand type profile's raw buyer mean of growth in online spend | not profiled | not profiled | — | nullable |
| `brand_type_profile_online_growth_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand type profile's raw buyer mean of growth in online spend | not profiled | not profiled | — | nullable |
| `brand_type_profile_online_growth_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand type profile's raw buyer mean of growth in online spend | not profiled | not profiled | — | nullable |
| `brand_type_profile_premium_shift_up_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand type profile's raw buyer mean of a shift up to premium items | not profiled | not profiled | — | nullable |
| `brand_type_profile_premium_shift_up_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand type profile's raw buyer mean of a shift up to premium items | not profiled | not profiled | — | nullable |
| `brand_type_profile_premium_shift_up_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand type profile's raw buyer mean of a shift up to premium items | not profiled | not profiled | — | nullable |
| `brand_type_profile_premium_shift_up_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand type profile's raw buyer mean of a shift up to premium items | not profiled | not profiled | — | nullable |
| `brand_type_profile_spend_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand type profile's raw buyer mean of growth in spend | not profiled | not profiled | — | nullable |
| `brand_type_profile_spend_growth_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand type profile's raw buyer mean of growth in spend | not profiled | not profiled | — | nullable |
| `brand_type_profile_spend_growth_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand type profile's raw buyer mean of growth in spend | not profiled | not profiled | — | nullable |
| `brand_type_profile_spend_growth_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand type profile's raw buyer mean of growth in spend | not profiled | not profiled | — | nullable |
| `brand_type_profile_moved_to_online_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand type profile's raw buyer mean of moving to online buying | not profiled | not profiled | — | nullable |
| `brand_type_profile_moved_to_online_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand type profile's raw buyer mean of moving to online buying | not profiled | not profiled | — | nullable |
| `brand_type_profile_moved_to_online_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand type profile's raw buyer mean of moving to online buying | not profiled | not profiled | — | nullable |
| `brand_type_profile_moved_to_online_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand type profile's raw buyer mean of moving to online buying | not profiled | not profiled | — | nullable |
| `brand_type_profile_moved_to_store_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand type profile's raw buyer mean of moving to store buying | not profiled | not profiled | — | nullable |
| `brand_type_profile_moved_to_store_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand type profile's raw buyer mean of moving to store buying | not profiled | not profiled | — | nullable |
| `brand_type_profile_moved_to_store_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand type profile's raw buyer mean of moving to store buying | not profiled | not profiled | — | nullable |
| `brand_type_profile_moved_to_store_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand type profile's raw buyer mean of moving to store buying | not profiled | not profiled | — | nullable |
| `brand_type_profile_trip_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand type profile's raw buyer mean of growth in trips | not profiled | not profiled | — | nullable |
| `brand_type_profile_trip_growth_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand type profile's raw buyer mean of growth in trips | not profiled | not profiled | — | nullable |
| `brand_type_profile_trip_growth_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand type profile's raw buyer mean of growth in trips | not profiled | not profiled | — | nullable |
| `brand_type_profile_trip_growth_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand type profile's raw buyer mean of growth in trips | not profiled | not profiled | — | nullable |
| `brand_type_profile_rebuy_share_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the brand type profile's share of buyers who buy it again in the outcome window | not profiled | not profiled | — | nullable |
| `brand_type_profile_rebuy_share_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the brand type profile's share of buyers who buy it again in the outcome window | not profiled | not profiled | — | nullable |
| `brand_type_profile_rebuy_share_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the brand type profile's share of buyers who buy it again in the outcome window | not profiled | not profiled | — | nullable |
| `brand_type_profile_rebuy_share_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the brand type profile's share of buyers who buy it again in the outcome window | not profiled | not profiled | — | nullable |
| `brand_type_profile_profiled_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: the brand type profile's share of spend on entities that have a profile | not profiled | not profiled | — | nullable |
| `customer_bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable, cluster column 1 |
| `category_profile_purchase_gap_median_days_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the category profile's median days between purchase days | not profiled | not profiled | — | nullable |
| `category_profile_purchase_gap_median_days_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the category profile's median days between purchase days | not profiled | not profiled | — | nullable |
| `category_profile_purchase_gap_median_days_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the category profile's median days between purchase days | not profiled | not profiled | — | nullable |
| `category_profile_purchase_gap_median_days_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the category profile's median days between purchase days | not profiled | not profiled | — | nullable |
| `category_profile_entered_new_category_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the category profile's lift in entering a new category, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `category_profile_entered_new_category_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the category profile's lift in entering a new category, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `category_profile_entered_new_category_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the category profile's lift in entering a new category, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `category_profile_entered_new_category_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the category profile's lift in entering a new category, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `category_profile_entered_new_department_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the category profile's lift in entering a new department, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `category_profile_entered_new_department_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the category profile's lift in entering a new department, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `category_profile_entered_new_department_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the category profile's lift in entering a new department, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `category_profile_entered_new_department_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the category profile's lift in entering a new department, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `category_profile_future_online_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the category profile's lift in online spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `category_profile_future_online_spend_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the category profile's lift in online spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `category_profile_future_online_spend_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the category profile's lift in online spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `category_profile_future_online_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the category profile's lift in online spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `category_profile_future_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the category profile's lift in spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `category_profile_future_spend_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the category profile's lift in spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `category_profile_future_spend_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the category profile's lift in spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `category_profile_future_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the category profile's lift in spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `category_profile_future_store_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the category profile's lift in store spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `category_profile_future_store_spend_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the category profile's lift in store spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `category_profile_future_store_spend_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the category profile's lift in store spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `category_profile_future_store_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the category profile's lift in store spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `category_profile_stopped_buying_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the category profile's lift in stopping buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `category_profile_stopped_buying_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the category profile's lift in stopping buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `category_profile_stopped_buying_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the category profile's lift in stopping buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `category_profile_stopped_buying_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the category profile's lift in stopping buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `category_profile_new_department_count_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the category profile's lift in the number of new departments, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `category_profile_new_department_count_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the category profile's lift in the number of new departments, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `category_profile_new_department_count_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the category profile's lift in the number of new departments, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `category_profile_new_department_count_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the category profile's lift in the number of new departments, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `category_profile_online_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the category profile's lift in growth in online spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `category_profile_online_growth_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the category profile's lift in growth in online spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `category_profile_online_growth_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the category profile's lift in growth in online spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `category_profile_online_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the category profile's lift in growth in online spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `category_profile_premium_shift_up_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the category profile's lift in a shift up to premium items, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `category_profile_premium_shift_up_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the category profile's lift in a shift up to premium items, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `category_profile_premium_shift_up_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the category profile's lift in a shift up to premium items, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `category_profile_premium_shift_up_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the category profile's lift in a shift up to premium items, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `category_profile_spend_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the category profile's lift in growth in spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `category_profile_spend_growth_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the category profile's lift in growth in spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `category_profile_spend_growth_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the category profile's lift in growth in spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `category_profile_spend_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the category profile's lift in growth in spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `category_profile_moved_to_online_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the category profile's lift in moving to online buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `category_profile_moved_to_online_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the category profile's lift in moving to online buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `category_profile_moved_to_online_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the category profile's lift in moving to online buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `category_profile_moved_to_online_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the category profile's lift in moving to online buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `category_profile_moved_to_store_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the category profile's lift in moving to store buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `category_profile_moved_to_store_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the category profile's lift in moving to store buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `category_profile_moved_to_store_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the category profile's lift in moving to store buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `category_profile_moved_to_store_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the category profile's lift in moving to store buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `category_profile_trip_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the category profile's lift in growth in trips, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `category_profile_trip_growth_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the category profile's lift in growth in trips, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `category_profile_trip_growth_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the category profile's lift in growth in trips, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `category_profile_trip_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the category profile's lift in growth in trips, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `category_profile_log_buyer_count_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the category profile's log of the number of buyers | not profiled | not profiled | — | nullable |
| `category_low_buyer_count_spend_share` | FLOAT64 | The share of the customer's category-related spend associated with profiles having fewer than 50 buyers. | not profiled | not profiled | — | nullable |
| `category_minimum_buyer_count` | INT64 | The minimum buyer count recorded for the customer's category profile. | not profiled | not profiled | — | nullable |
| `category_profile_penetration_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the category profile's buyers as a share of customers active in the buyer window | not profiled | not profiled | — | nullable |
| `category_profile_penetration_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the category profile's buyers as a share of customers active in the buyer window | not profiled | not profiled | — | nullable |
| `category_profile_penetration_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the category profile's buyers as a share of customers active in the buyer window | not profiled | not profiled | — | nullable |
| `category_profile_penetration_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the category profile's buyers as a share of customers active in the buyer window | not profiled | not profiled | — | nullable |
| `category_profile_price_index_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the category profile's paid unit price relative to the parent category | not profiled | not profiled | — | nullable |
| `category_profile_price_index_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the category profile's paid unit price relative to the parent category | not profiled | not profiled | — | nullable |
| `category_profile_price_index_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the category profile's paid unit price relative to the parent category | not profiled | not profiled | — | nullable |
| `category_profile_price_index_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the category profile's paid unit price relative to the parent category | not profiled | not profiled | — | nullable |
| `category_profile_entered_new_category_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the category profile's raw buyer mean of entering a new category | not profiled | not profiled | — | nullable |
| `category_profile_entered_new_category_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the category profile's raw buyer mean of entering a new category | not profiled | not profiled | — | nullable |
| `category_profile_entered_new_category_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the category profile's raw buyer mean of entering a new category | not profiled | not profiled | — | nullable |
| `category_profile_entered_new_category_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the category profile's raw buyer mean of entering a new category | not profiled | not profiled | — | nullable |
| `category_profile_entered_new_department_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the category profile's raw buyer mean of entering a new department | not profiled | not profiled | — | nullable |
| `category_profile_entered_new_department_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the category profile's raw buyer mean of entering a new department | not profiled | not profiled | — | nullable |
| `category_profile_entered_new_department_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the category profile's raw buyer mean of entering a new department | not profiled | not profiled | — | nullable |
| `category_profile_entered_new_department_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the category profile's raw buyer mean of entering a new department | not profiled | not profiled | — | nullable |
| `category_profile_future_online_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the category profile's raw buyer mean of online spend in the outcome window | not profiled | not profiled | — | nullable |
| `category_profile_future_online_spend_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the category profile's raw buyer mean of online spend in the outcome window | not profiled | not profiled | — | nullable |
| `category_profile_future_online_spend_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the category profile's raw buyer mean of online spend in the outcome window | not profiled | not profiled | — | nullable |
| `category_profile_future_online_spend_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the category profile's raw buyer mean of online spend in the outcome window | not profiled | not profiled | — | nullable |
| `category_profile_future_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the category profile's raw buyer mean of spend in the outcome window | not profiled | not profiled | — | nullable |
| `category_profile_future_spend_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the category profile's raw buyer mean of spend in the outcome window | not profiled | not profiled | — | nullable |
| `category_profile_future_spend_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the category profile's raw buyer mean of spend in the outcome window | not profiled | not profiled | — | nullable |
| `category_profile_future_spend_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the category profile's raw buyer mean of spend in the outcome window | not profiled | not profiled | — | nullable |
| `category_profile_future_store_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the category profile's raw buyer mean of store spend in the outcome window | not profiled | not profiled | — | nullable |
| `category_profile_future_store_spend_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the category profile's raw buyer mean of store spend in the outcome window | not profiled | not profiled | — | nullable |
| `category_profile_future_store_spend_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the category profile's raw buyer mean of store spend in the outcome window | not profiled | not profiled | — | nullable |
| `category_profile_future_store_spend_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the category profile's raw buyer mean of store spend in the outcome window | not profiled | not profiled | — | nullable |
| `category_profile_stopped_buying_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the category profile's raw buyer mean of stopping buying | not profiled | not profiled | — | nullable |
| `category_profile_stopped_buying_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the category profile's raw buyer mean of stopping buying | not profiled | not profiled | — | nullable |
| `category_profile_stopped_buying_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the category profile's raw buyer mean of stopping buying | not profiled | not profiled | — | nullable |
| `category_profile_stopped_buying_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the category profile's raw buyer mean of stopping buying | not profiled | not profiled | — | nullable |
| `category_profile_new_department_count_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the category profile's raw buyer mean of the number of new departments | not profiled | not profiled | — | nullable |
| `category_profile_new_department_count_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the category profile's raw buyer mean of the number of new departments | not profiled | not profiled | — | nullable |
| `category_profile_new_department_count_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the category profile's raw buyer mean of the number of new departments | not profiled | not profiled | — | nullable |
| `category_profile_new_department_count_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the category profile's raw buyer mean of the number of new departments | not profiled | not profiled | — | nullable |
| `category_profile_online_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the category profile's raw buyer mean of growth in online spend | not profiled | not profiled | — | nullable |
| `category_profile_online_growth_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the category profile's raw buyer mean of growth in online spend | not profiled | not profiled | — | nullable |
| `category_profile_online_growth_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the category profile's raw buyer mean of growth in online spend | not profiled | not profiled | — | nullable |
| `category_profile_online_growth_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the category profile's raw buyer mean of growth in online spend | not profiled | not profiled | — | nullable |
| `category_profile_premium_shift_up_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the category profile's raw buyer mean of a shift up to premium items | not profiled | not profiled | — | nullable |
| `category_profile_premium_shift_up_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the category profile's raw buyer mean of a shift up to premium items | not profiled | not profiled | — | nullable |
| `category_profile_premium_shift_up_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the category profile's raw buyer mean of a shift up to premium items | not profiled | not profiled | — | nullable |
| `category_profile_premium_shift_up_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the category profile's raw buyer mean of a shift up to premium items | not profiled | not profiled | — | nullable |
| `category_profile_spend_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the category profile's raw buyer mean of growth in spend | not profiled | not profiled | — | nullable |
| `category_profile_spend_growth_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the category profile's raw buyer mean of growth in spend | not profiled | not profiled | — | nullable |
| `category_profile_spend_growth_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the category profile's raw buyer mean of growth in spend | not profiled | not profiled | — | nullable |
| `category_profile_spend_growth_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the category profile's raw buyer mean of growth in spend | not profiled | not profiled | — | nullable |
| `category_profile_moved_to_online_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the category profile's raw buyer mean of moving to online buying | not profiled | not profiled | — | nullable |
| `category_profile_moved_to_online_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the category profile's raw buyer mean of moving to online buying | not profiled | not profiled | — | nullable |
| `category_profile_moved_to_online_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the category profile's raw buyer mean of moving to online buying | not profiled | not profiled | — | nullable |
| `category_profile_moved_to_online_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the category profile's raw buyer mean of moving to online buying | not profiled | not profiled | — | nullable |
| `category_profile_moved_to_store_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the category profile's raw buyer mean of moving to store buying | not profiled | not profiled | — | nullable |
| `category_profile_moved_to_store_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the category profile's raw buyer mean of moving to store buying | not profiled | not profiled | — | nullable |
| `category_profile_moved_to_store_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the category profile's raw buyer mean of moving to store buying | not profiled | not profiled | — | nullable |
| `category_profile_moved_to_store_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the category profile's raw buyer mean of moving to store buying | not profiled | not profiled | — | nullable |
| `category_profile_trip_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the category profile's raw buyer mean of growth in trips | not profiled | not profiled | — | nullable |
| `category_profile_trip_growth_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the category profile's raw buyer mean of growth in trips | not profiled | not profiled | — | nullable |
| `category_profile_trip_growth_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the category profile's raw buyer mean of growth in trips | not profiled | not profiled | — | nullable |
| `category_profile_trip_growth_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the category profile's raw buyer mean of growth in trips | not profiled | not profiled | — | nullable |
| `category_profile_rebuy_share_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the category profile's share of buyers who buy it again in the outcome window | not profiled | not profiled | — | nullable |
| `category_profile_rebuy_share_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the category profile's share of buyers who buy it again in the outcome window | not profiled | not profiled | — | nullable |
| `category_profile_rebuy_share_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the category profile's share of buyers who buy it again in the outcome window | not profiled | not profiled | — | nullable |
| `category_profile_rebuy_share_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the category profile's share of buyers who buy it again in the outcome window | not profiled | not profiled | — | nullable |
| `category_profile_profiled_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: the category profile's share of spend on entities that have a profile | not profiled | not profiled | — | nullable |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 2 |
| `department_profile_purchase_gap_median_days_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the department profile's median days between purchase days | not profiled | not profiled | — | nullable |
| `department_profile_purchase_gap_median_days_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the department profile's median days between purchase days | not profiled | not profiled | — | nullable |
| `department_profile_purchase_gap_median_days_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the department profile's median days between purchase days | not profiled | not profiled | — | nullable |
| `department_profile_purchase_gap_median_days_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the department profile's median days between purchase days | not profiled | not profiled | — | nullable |
| `department_profile_entered_new_category_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the department profile's lift in entering a new category, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `department_profile_entered_new_category_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the department profile's lift in entering a new category, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `department_profile_entered_new_category_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the department profile's lift in entering a new category, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `department_profile_entered_new_category_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the department profile's lift in entering a new category, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `department_profile_entered_new_department_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the department profile's lift in entering a new department, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `department_profile_entered_new_department_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the department profile's lift in entering a new department, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `department_profile_entered_new_department_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the department profile's lift in entering a new department, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `department_profile_entered_new_department_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the department profile's lift in entering a new department, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `department_profile_future_online_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the department profile's lift in online spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `department_profile_future_online_spend_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the department profile's lift in online spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `department_profile_future_online_spend_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the department profile's lift in online spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `department_profile_future_online_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the department profile's lift in online spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `department_profile_future_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the department profile's lift in spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `department_profile_future_spend_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the department profile's lift in spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `department_profile_future_spend_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the department profile's lift in spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `department_profile_future_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the department profile's lift in spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `department_profile_future_store_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the department profile's lift in store spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `department_profile_future_store_spend_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the department profile's lift in store spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `department_profile_future_store_spend_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the department profile's lift in store spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `department_profile_future_store_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the department profile's lift in store spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `department_profile_stopped_buying_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the department profile's lift in stopping buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `department_profile_stopped_buying_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the department profile's lift in stopping buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `department_profile_stopped_buying_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the department profile's lift in stopping buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `department_profile_stopped_buying_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the department profile's lift in stopping buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `department_profile_new_department_count_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the department profile's lift in the number of new departments, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `department_profile_new_department_count_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the department profile's lift in the number of new departments, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `department_profile_new_department_count_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the department profile's lift in the number of new departments, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `department_profile_new_department_count_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the department profile's lift in the number of new departments, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `department_profile_online_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the department profile's lift in growth in online spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `department_profile_online_growth_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the department profile's lift in growth in online spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `department_profile_online_growth_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the department profile's lift in growth in online spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `department_profile_online_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the department profile's lift in growth in online spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `department_profile_premium_shift_up_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the department profile's lift in a shift up to premium items, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `department_profile_premium_shift_up_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the department profile's lift in a shift up to premium items, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `department_profile_premium_shift_up_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the department profile's lift in a shift up to premium items, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `department_profile_premium_shift_up_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the department profile's lift in a shift up to premium items, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `department_profile_spend_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the department profile's lift in growth in spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `department_profile_spend_growth_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the department profile's lift in growth in spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `department_profile_spend_growth_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the department profile's lift in growth in spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `department_profile_spend_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the department profile's lift in growth in spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `department_profile_moved_to_online_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the department profile's lift in moving to online buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `department_profile_moved_to_online_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the department profile's lift in moving to online buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `department_profile_moved_to_online_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the department profile's lift in moving to online buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `department_profile_moved_to_online_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the department profile's lift in moving to online buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `department_profile_moved_to_store_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the department profile's lift in moving to store buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `department_profile_moved_to_store_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the department profile's lift in moving to store buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `department_profile_moved_to_store_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the department profile's lift in moving to store buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `department_profile_moved_to_store_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the department profile's lift in moving to store buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `department_profile_trip_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the department profile's lift in growth in trips, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `department_profile_trip_growth_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the department profile's lift in growth in trips, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `department_profile_trip_growth_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the department profile's lift in growth in trips, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `department_profile_trip_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the department profile's lift in growth in trips, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `department_profile_log_buyer_count_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the department profile's log of the number of buyers | not profiled | not profiled | — | nullable |
| `department_low_buyer_count_spend_share` | FLOAT64 | The share of the customer's department-level spend associated with profile entities having fewer than 50 buyers. | not profiled | not profiled | — | nullable |
| `department_minimum_buyer_count` | INT64 | The minimum number of buyers recorded for the customer's department-level item profile. | not profiled | not profiled | — | nullable |
| `department_profile_penetration_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the department profile's buyers as a share of customers active in the buyer window | not profiled | not profiled | — | nullable |
| `department_profile_penetration_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the department profile's buyers as a share of customers active in the buyer window | not profiled | not profiled | — | nullable |
| `department_profile_penetration_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the department profile's buyers as a share of customers active in the buyer window | not profiled | not profiled | — | nullable |
| `department_profile_penetration_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the department profile's buyers as a share of customers active in the buyer window | not profiled | not profiled | — | nullable |
| `department_profile_price_index_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the department profile's paid unit price relative to the parent category | not profiled | not profiled | — | nullable |
| `department_profile_price_index_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the department profile's paid unit price relative to the parent category | not profiled | not profiled | — | nullable |
| `department_profile_price_index_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the department profile's paid unit price relative to the parent category | not profiled | not profiled | — | nullable |
| `department_profile_price_index_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the department profile's paid unit price relative to the parent category | not profiled | not profiled | — | nullable |
| `department_profile_entered_new_category_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the department profile's raw buyer mean of entering a new category | not profiled | not profiled | — | nullable |
| `department_profile_entered_new_category_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the department profile's raw buyer mean of entering a new category | not profiled | not profiled | — | nullable |
| `department_profile_entered_new_category_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the department profile's raw buyer mean of entering a new category | not profiled | not profiled | — | nullable |
| `department_profile_entered_new_category_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the department profile's raw buyer mean of entering a new category | not profiled | not profiled | — | nullable |
| `department_profile_entered_new_department_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the department profile's raw buyer mean of entering a new department | not profiled | not profiled | — | nullable |
| `department_profile_entered_new_department_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the department profile's raw buyer mean of entering a new department | not profiled | not profiled | — | nullable |
| `department_profile_entered_new_department_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the department profile's raw buyer mean of entering a new department | not profiled | not profiled | — | nullable |
| `department_profile_entered_new_department_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the department profile's raw buyer mean of entering a new department | not profiled | not profiled | — | nullable |
| `department_profile_future_online_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the department profile's raw buyer mean of online spend in the outcome window | not profiled | not profiled | — | nullable |
| `department_profile_future_online_spend_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the department profile's raw buyer mean of online spend in the outcome window | not profiled | not profiled | — | nullable |
| `department_profile_future_online_spend_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the department profile's raw buyer mean of online spend in the outcome window | not profiled | not profiled | — | nullable |
| `department_profile_future_online_spend_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the department profile's raw buyer mean of online spend in the outcome window | not profiled | not profiled | — | nullable |
| `department_profile_future_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the department profile's raw buyer mean of spend in the outcome window | not profiled | not profiled | — | nullable |
| `department_profile_future_spend_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the department profile's raw buyer mean of spend in the outcome window | not profiled | not profiled | — | nullable |
| `department_profile_future_spend_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the department profile's raw buyer mean of spend in the outcome window | not profiled | not profiled | — | nullable |
| `department_profile_future_spend_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the department profile's raw buyer mean of spend in the outcome window | not profiled | not profiled | — | nullable |
| `department_profile_future_store_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the department profile's raw buyer mean of store spend in the outcome window | not profiled | not profiled | — | nullable |
| `department_profile_future_store_spend_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the department profile's raw buyer mean of store spend in the outcome window | not profiled | not profiled | — | nullable |
| `department_profile_future_store_spend_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the department profile's raw buyer mean of store spend in the outcome window | not profiled | not profiled | — | nullable |
| `department_profile_future_store_spend_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the department profile's raw buyer mean of store spend in the outcome window | not profiled | not profiled | — | nullable |
| `department_profile_stopped_buying_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the department profile's raw buyer mean of stopping buying | not profiled | not profiled | — | nullable |
| `department_profile_stopped_buying_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the department profile's raw buyer mean of stopping buying | not profiled | not profiled | — | nullable |
| `department_profile_stopped_buying_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the department profile's raw buyer mean of stopping buying | not profiled | not profiled | — | nullable |
| `department_profile_stopped_buying_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the department profile's raw buyer mean of stopping buying | not profiled | not profiled | — | nullable |
| `department_profile_new_department_count_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the department profile's raw buyer mean of the number of new departments | not profiled | not profiled | — | nullable |
| `department_profile_new_department_count_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the department profile's raw buyer mean of the number of new departments | not profiled | not profiled | — | nullable |
| `department_profile_new_department_count_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the department profile's raw buyer mean of the number of new departments | not profiled | not profiled | — | nullable |
| `department_profile_new_department_count_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the department profile's raw buyer mean of the number of new departments | not profiled | not profiled | — | nullable |
| `department_profile_online_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the department profile's raw buyer mean of growth in online spend | not profiled | not profiled | — | nullable |
| `department_profile_online_growth_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the department profile's raw buyer mean of growth in online spend | not profiled | not profiled | — | nullable |
| `department_profile_online_growth_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the department profile's raw buyer mean of growth in online spend | not profiled | not profiled | — | nullable |
| `department_profile_online_growth_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the department profile's raw buyer mean of growth in online spend | not profiled | not profiled | — | nullable |
| `department_profile_premium_shift_up_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the department profile's raw buyer mean of a shift up to premium items | not profiled | not profiled | — | nullable |
| `department_profile_premium_shift_up_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the department profile's raw buyer mean of a shift up to premium items | not profiled | not profiled | — | nullable |
| `department_profile_premium_shift_up_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the department profile's raw buyer mean of a shift up to premium items | not profiled | not profiled | — | nullable |
| `department_profile_premium_shift_up_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the department profile's raw buyer mean of a shift up to premium items | not profiled | not profiled | — | nullable |
| `department_profile_spend_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the department profile's raw buyer mean of growth in spend | not profiled | not profiled | — | nullable |
| `department_profile_spend_growth_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the department profile's raw buyer mean of growth in spend | not profiled | not profiled | — | nullable |
| `department_profile_spend_growth_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the department profile's raw buyer mean of growth in spend | not profiled | not profiled | — | nullable |
| `department_profile_spend_growth_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the department profile's raw buyer mean of growth in spend | not profiled | not profiled | — | nullable |
| `department_profile_moved_to_online_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the department profile's raw buyer mean of moving to online buying | not profiled | not profiled | — | nullable |
| `department_profile_moved_to_online_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the department profile's raw buyer mean of moving to online buying | not profiled | not profiled | — | nullable |
| `department_profile_moved_to_online_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the department profile's raw buyer mean of moving to online buying | not profiled | not profiled | — | nullable |
| `department_profile_moved_to_online_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the department profile's raw buyer mean of moving to online buying | not profiled | not profiled | — | nullable |
| `department_profile_moved_to_store_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the department profile's raw buyer mean of moving to store buying | not profiled | not profiled | — | nullable |
| `department_profile_moved_to_store_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the department profile's raw buyer mean of moving to store buying | not profiled | not profiled | — | nullable |
| `department_profile_moved_to_store_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the department profile's raw buyer mean of moving to store buying | not profiled | not profiled | — | nullable |
| `department_profile_moved_to_store_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the department profile's raw buyer mean of moving to store buying | not profiled | not profiled | — | nullable |
| `department_profile_trip_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the department profile's raw buyer mean of growth in trips | not profiled | not profiled | — | nullable |
| `department_profile_trip_growth_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the department profile's raw buyer mean of growth in trips | not profiled | not profiled | — | nullable |
| `department_profile_trip_growth_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the department profile's raw buyer mean of growth in trips | not profiled | not profiled | — | nullable |
| `department_profile_trip_growth_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the department profile's raw buyer mean of growth in trips | not profiled | not profiled | — | nullable |
| `department_profile_rebuy_share_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the department profile's share of buyers who buy it again in the outcome window | not profiled | not profiled | — | nullable |
| `department_profile_rebuy_share_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the department profile's share of buyers who buy it again in the outcome window | not profiled | not profiled | — | nullable |
| `department_profile_rebuy_share_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the department profile's share of buyers who buy it again in the outcome window | not profiled | not profiled | — | nullable |
| `department_profile_rebuy_share_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the department profile's share of buyers who buy it again in the outcome window | not profiled | not profiled | — | nullable |
| `department_profile_profiled_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: the department profile's share of spend on entities that have a profile | not profiled | not profiled | — | nullable |
| `fineline_profile_purchase_gap_median_days_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the fineline profile's median days between purchase days | not profiled | not profiled | — | nullable |
| `fineline_profile_purchase_gap_median_days_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the fineline profile's median days between purchase days | not profiled | not profiled | — | nullable |
| `fineline_profile_purchase_gap_median_days_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the fineline profile's median days between purchase days | not profiled | not profiled | — | nullable |
| `fineline_profile_purchase_gap_median_days_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the fineline profile's median days between purchase days | not profiled | not profiled | — | nullable |
| `fineline_profile_entered_new_category_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the fineline profile's lift in entering a new category, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `fineline_profile_entered_new_category_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the fineline profile's lift in entering a new category, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `fineline_profile_entered_new_category_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the fineline profile's lift in entering a new category, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `fineline_profile_entered_new_category_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the fineline profile's lift in entering a new category, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `fineline_profile_entered_new_department_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the fineline profile's lift in entering a new department, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `fineline_profile_entered_new_department_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the fineline profile's lift in entering a new department, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `fineline_profile_entered_new_department_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the fineline profile's lift in entering a new department, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `fineline_profile_entered_new_department_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the fineline profile's lift in entering a new department, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `fineline_profile_future_online_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the fineline profile's lift in online spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `fineline_profile_future_online_spend_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the fineline profile's lift in online spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `fineline_profile_future_online_spend_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the fineline profile's lift in online spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `fineline_profile_future_online_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the fineline profile's lift in online spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `fineline_profile_future_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the fineline profile's lift in spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `fineline_profile_future_spend_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the fineline profile's lift in spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `fineline_profile_future_spend_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the fineline profile's lift in spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `fineline_profile_future_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the fineline profile's lift in spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `fineline_profile_future_store_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the fineline profile's lift in store spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `fineline_profile_future_store_spend_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the fineline profile's lift in store spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `fineline_profile_future_store_spend_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the fineline profile's lift in store spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `fineline_profile_future_store_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the fineline profile's lift in store spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `fineline_profile_stopped_buying_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the fineline profile's lift in stopping buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `fineline_profile_stopped_buying_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the fineline profile's lift in stopping buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `fineline_profile_stopped_buying_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the fineline profile's lift in stopping buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `fineline_profile_stopped_buying_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the fineline profile's lift in stopping buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `fineline_profile_new_department_count_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the fineline profile's lift in the number of new departments, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `fineline_profile_new_department_count_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the fineline profile's lift in the number of new departments, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `fineline_profile_new_department_count_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the fineline profile's lift in the number of new departments, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `fineline_profile_new_department_count_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the fineline profile's lift in the number of new departments, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `fineline_profile_online_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the fineline profile's lift in growth in online spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `fineline_profile_online_growth_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the fineline profile's lift in growth in online spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `fineline_profile_online_growth_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the fineline profile's lift in growth in online spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `fineline_profile_online_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the fineline profile's lift in growth in online spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `fineline_profile_premium_shift_up_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the fineline profile's lift in a shift up to premium items, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `fineline_profile_premium_shift_up_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the fineline profile's lift in a shift up to premium items, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `fineline_profile_premium_shift_up_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the fineline profile's lift in a shift up to premium items, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `fineline_profile_premium_shift_up_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the fineline profile's lift in a shift up to premium items, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `fineline_profile_spend_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the fineline profile's lift in growth in spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `fineline_profile_spend_growth_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the fineline profile's lift in growth in spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `fineline_profile_spend_growth_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the fineline profile's lift in growth in spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `fineline_profile_spend_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the fineline profile's lift in growth in spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `fineline_profile_moved_to_online_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the fineline profile's lift in moving to online buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `fineline_profile_moved_to_online_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the fineline profile's lift in moving to online buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `fineline_profile_moved_to_online_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the fineline profile's lift in moving to online buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `fineline_profile_moved_to_online_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the fineline profile's lift in moving to online buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `fineline_profile_moved_to_store_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the fineline profile's lift in moving to store buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `fineline_profile_moved_to_store_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the fineline profile's lift in moving to store buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `fineline_profile_moved_to_store_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the fineline profile's lift in moving to store buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `fineline_profile_moved_to_store_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the fineline profile's lift in moving to store buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `fineline_profile_trip_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the fineline profile's lift in growth in trips, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `fineline_profile_trip_growth_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the fineline profile's lift in growth in trips, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `fineline_profile_trip_growth_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the fineline profile's lift in growth in trips, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `fineline_profile_trip_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the fineline profile's lift in growth in trips, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `fineline_profile_log_buyer_count_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the fineline profile's log of the number of buyers | not profiled | not profiled | — | nullable |
| `fine_line_low_sample_count_spend_share` | FLOAT64 | This is the share of customer spend associated with fine-line profiles flagged for having fewer than 50 buyers. | not profiled | not profiled | — | nullable |
| `fine_line_minimum_buyer_count` | INT64 | This is the minimum number of buyers supporting a fine-line profile. | not profiled | not profiled | — | nullable |
| `fineline_profile_penetration_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the fineline profile's buyers as a share of customers active in the buyer window | not profiled | not profiled | — | nullable |
| `fineline_profile_penetration_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the fineline profile's buyers as a share of customers active in the buyer window | not profiled | not profiled | — | nullable |
| `fineline_profile_penetration_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the fineline profile's buyers as a share of customers active in the buyer window | not profiled | not profiled | — | nullable |
| `fineline_profile_penetration_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the fineline profile's buyers as a share of customers active in the buyer window | not profiled | not profiled | — | nullable |
| `fineline_profile_price_index_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the fineline profile's paid unit price relative to the parent category | not profiled | not profiled | — | nullable |
| `fineline_profile_price_index_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the fineline profile's paid unit price relative to the parent category | not profiled | not profiled | — | nullable |
| `fineline_profile_price_index_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the fineline profile's paid unit price relative to the parent category | not profiled | not profiled | — | nullable |
| `fineline_profile_price_index_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the fineline profile's paid unit price relative to the parent category | not profiled | not profiled | — | nullable |
| `fineline_profile_entered_new_category_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the fineline profile's raw buyer mean of entering a new category | not profiled | not profiled | — | nullable |
| `fineline_profile_entered_new_category_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the fineline profile's raw buyer mean of entering a new category | not profiled | not profiled | — | nullable |
| `fineline_profile_entered_new_category_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the fineline profile's raw buyer mean of entering a new category | not profiled | not profiled | — | nullable |
| `fineline_profile_entered_new_category_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the fineline profile's raw buyer mean of entering a new category | not profiled | not profiled | — | nullable |
| `fineline_profile_entered_new_department_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the fineline profile's raw buyer mean of entering a new department | not profiled | not profiled | — | nullable |
| `fineline_profile_entered_new_department_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the fineline profile's raw buyer mean of entering a new department | not profiled | not profiled | — | nullable |
| `fineline_profile_entered_new_department_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the fineline profile's raw buyer mean of entering a new department | not profiled | not profiled | — | nullable |
| `fineline_profile_entered_new_department_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the fineline profile's raw buyer mean of entering a new department | not profiled | not profiled | — | nullable |
| `fineline_profile_future_online_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the fineline profile's raw buyer mean of online spend in the outcome window | not profiled | not profiled | — | nullable |
| `fineline_profile_future_online_spend_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the fineline profile's raw buyer mean of online spend in the outcome window | not profiled | not profiled | — | nullable |
| `fineline_profile_future_online_spend_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the fineline profile's raw buyer mean of online spend in the outcome window | not profiled | not profiled | — | nullable |
| `fineline_profile_future_online_spend_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the fineline profile's raw buyer mean of online spend in the outcome window | not profiled | not profiled | — | nullable |
| `fineline_profile_future_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the fineline profile's raw buyer mean of spend in the outcome window | not profiled | not profiled | — | nullable |
| `fineline_profile_future_spend_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the fineline profile's raw buyer mean of spend in the outcome window | not profiled | not profiled | — | nullable |
| `fineline_profile_future_spend_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the fineline profile's raw buyer mean of spend in the outcome window | not profiled | not profiled | — | nullable |
| `fineline_profile_future_spend_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the fineline profile's raw buyer mean of spend in the outcome window | not profiled | not profiled | — | nullable |
| `fineline_profile_future_store_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the fineline profile's raw buyer mean of store spend in the outcome window | not profiled | not profiled | — | nullable |
| `fineline_profile_future_store_spend_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the fineline profile's raw buyer mean of store spend in the outcome window | not profiled | not profiled | — | nullable |
| `fineline_profile_future_store_spend_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the fineline profile's raw buyer mean of store spend in the outcome window | not profiled | not profiled | — | nullable |
| `fineline_profile_future_store_spend_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the fineline profile's raw buyer mean of store spend in the outcome window | not profiled | not profiled | — | nullable |
| `fineline_profile_stopped_buying_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the fineline profile's raw buyer mean of stopping buying | not profiled | not profiled | — | nullable |
| `fineline_profile_stopped_buying_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the fineline profile's raw buyer mean of stopping buying | not profiled | not profiled | — | nullable |
| `fineline_profile_stopped_buying_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the fineline profile's raw buyer mean of stopping buying | not profiled | not profiled | — | nullable |
| `fineline_profile_stopped_buying_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the fineline profile's raw buyer mean of stopping buying | not profiled | not profiled | — | nullable |
| `fineline_profile_new_department_count_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the fineline profile's raw buyer mean of the number of new departments | not profiled | not profiled | — | nullable |
| `fineline_profile_new_department_count_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the fineline profile's raw buyer mean of the number of new departments | not profiled | not profiled | — | nullable |
| `fineline_profile_new_department_count_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the fineline profile's raw buyer mean of the number of new departments | not profiled | not profiled | — | nullable |
| `fineline_profile_new_department_count_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the fineline profile's raw buyer mean of the number of new departments | not profiled | not profiled | — | nullable |
| `fineline_profile_online_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the fineline profile's raw buyer mean of growth in online spend | not profiled | not profiled | — | nullable |
| `fineline_profile_online_growth_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the fineline profile's raw buyer mean of growth in online spend | not profiled | not profiled | — | nullable |
| `fineline_profile_online_growth_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the fineline profile's raw buyer mean of growth in online spend | not profiled | not profiled | — | nullable |
| `fineline_profile_online_growth_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the fineline profile's raw buyer mean of growth in online spend | not profiled | not profiled | — | nullable |
| `fineline_profile_premium_shift_up_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the fineline profile's raw buyer mean of a shift up to premium items | not profiled | not profiled | — | nullable |
| `fineline_profile_premium_shift_up_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the fineline profile's raw buyer mean of a shift up to premium items | not profiled | not profiled | — | nullable |
| `fineline_profile_premium_shift_up_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the fineline profile's raw buyer mean of a shift up to premium items | not profiled | not profiled | — | nullable |
| `fineline_profile_premium_shift_up_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the fineline profile's raw buyer mean of a shift up to premium items | not profiled | not profiled | — | nullable |
| `fineline_profile_spend_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the fineline profile's raw buyer mean of growth in spend | not profiled | not profiled | — | nullable |
| `fineline_profile_spend_growth_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the fineline profile's raw buyer mean of growth in spend | not profiled | not profiled | — | nullable |
| `fineline_profile_spend_growth_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the fineline profile's raw buyer mean of growth in spend | not profiled | not profiled | — | nullable |
| `fineline_profile_spend_growth_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the fineline profile's raw buyer mean of growth in spend | not profiled | not profiled | — | nullable |
| `fineline_profile_moved_to_online_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the fineline profile's raw buyer mean of moving to online buying | not profiled | not profiled | — | nullable |
| `fineline_profile_moved_to_online_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the fineline profile's raw buyer mean of moving to online buying | not profiled | not profiled | — | nullable |
| `fineline_profile_moved_to_online_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the fineline profile's raw buyer mean of moving to online buying | not profiled | not profiled | — | nullable |
| `fineline_profile_moved_to_online_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the fineline profile's raw buyer mean of moving to online buying | not profiled | not profiled | — | nullable |
| `fineline_profile_moved_to_store_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the fineline profile's raw buyer mean of moving to store buying | not profiled | not profiled | — | nullable |
| `fineline_profile_moved_to_store_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the fineline profile's raw buyer mean of moving to store buying | not profiled | not profiled | — | nullable |
| `fineline_profile_moved_to_store_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the fineline profile's raw buyer mean of moving to store buying | not profiled | not profiled | — | nullable |
| `fineline_profile_moved_to_store_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the fineline profile's raw buyer mean of moving to store buying | not profiled | not profiled | — | nullable |
| `fineline_profile_trip_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the fineline profile's raw buyer mean of growth in trips | not profiled | not profiled | — | nullable |
| `fineline_profile_trip_growth_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the fineline profile's raw buyer mean of growth in trips | not profiled | not profiled | — | nullable |
| `fineline_profile_trip_growth_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the fineline profile's raw buyer mean of growth in trips | not profiled | not profiled | — | nullable |
| `fineline_profile_trip_growth_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the fineline profile's raw buyer mean of growth in trips | not profiled | not profiled | — | nullable |
| `fineline_profile_rebuy_share_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the fineline profile's share of buyers who buy it again in the outcome window | not profiled | not profiled | — | nullable |
| `fineline_profile_rebuy_share_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the fineline profile's share of buyers who buy it again in the outcome window | not profiled | not profiled | — | nullable |
| `fineline_profile_rebuy_share_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the fineline profile's share of buyers who buy it again in the outcome window | not profiled | not profiled | — | nullable |
| `fineline_profile_rebuy_share_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the fineline profile's share of buyers who buy it again in the outcome window | not profiled | not profiled | — | nullable |
| `fineline_profile_profiled_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: the fineline profile's share of spend on entities that have a profile | not profiled | not profiled | — | nullable |
| `customer_channel_mix_and_spend_group` | STRING | The customer’s shopping-channel and spending group based on the 91 days before the cutoff, with spending tiers set by thirds of spending in the profile pool. | not profiled | not profiled | — | nullable |
| `item_profile_purchase_gap_median_days_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item profile's median days between purchase days | not profiled | not profiled | — | nullable |
| `item_profile_purchase_gap_median_days_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item profile's median days between purchase days | not profiled | not profiled | — | nullable |
| `item_profile_purchase_gap_median_days_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item profile's median days between purchase days | not profiled | not profiled | — | nullable |
| `item_profile_purchase_gap_median_days_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item profile's median days between purchase days | not profiled | not profiled | — | nullable |
| `item_profile_entered_new_category_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item profile's lift in entering a new category, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_profile_entered_new_category_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item profile's lift in entering a new category, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_profile_entered_new_category_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item profile's lift in entering a new category, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_profile_entered_new_category_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item profile's lift in entering a new category, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_profile_entered_new_department_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item profile's lift in entering a new department, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_profile_entered_new_department_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item profile's lift in entering a new department, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_profile_entered_new_department_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item profile's lift in entering a new department, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_profile_entered_new_department_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item profile's lift in entering a new department, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_profile_future_online_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item profile's lift in online spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_profile_future_online_spend_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item profile's lift in online spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_profile_future_online_spend_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item profile's lift in online spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_profile_future_online_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item profile's lift in online spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_profile_future_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item profile's lift in spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_profile_future_spend_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item profile's lift in spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_profile_future_spend_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item profile's lift in spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_profile_future_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item profile's lift in spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_profile_future_store_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item profile's lift in store spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_profile_future_store_spend_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item profile's lift in store spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_profile_future_store_spend_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item profile's lift in store spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_profile_future_store_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item profile's lift in store spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_profile_stopped_buying_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item profile's lift in stopping buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_profile_stopped_buying_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item profile's lift in stopping buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_profile_stopped_buying_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item profile's lift in stopping buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_profile_stopped_buying_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item profile's lift in stopping buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_profile_new_department_count_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item profile's lift in the number of new departments, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_profile_new_department_count_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item profile's lift in the number of new departments, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_profile_new_department_count_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item profile's lift in the number of new departments, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_profile_new_department_count_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item profile's lift in the number of new departments, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_profile_online_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item profile's lift in growth in online spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_profile_online_growth_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item profile's lift in growth in online spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_profile_online_growth_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item profile's lift in growth in online spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_profile_online_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item profile's lift in growth in online spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_profile_premium_shift_up_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item profile's lift in a shift up to premium items, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_profile_premium_shift_up_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item profile's lift in a shift up to premium items, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_profile_premium_shift_up_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item profile's lift in a shift up to premium items, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_profile_premium_shift_up_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item profile's lift in a shift up to premium items, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_profile_spend_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item profile's lift in growth in spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_profile_spend_growth_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item profile's lift in growth in spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_profile_spend_growth_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item profile's lift in growth in spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_profile_spend_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item profile's lift in growth in spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_profile_moved_to_online_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item profile's lift in moving to online buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_profile_moved_to_online_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item profile's lift in moving to online buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_profile_moved_to_online_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item profile's lift in moving to online buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_profile_moved_to_online_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item profile's lift in moving to online buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_profile_moved_to_store_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item profile's lift in moving to store buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_profile_moved_to_store_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item profile's lift in moving to store buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_profile_moved_to_store_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item profile's lift in moving to store buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_profile_moved_to_store_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item profile's lift in moving to store buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_profile_trip_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item profile's lift in growth in trips, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_profile_trip_growth_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item profile's lift in growth in trips, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_profile_trip_growth_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item profile's lift in growth in trips, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_profile_trip_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item profile's lift in growth in trips, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_profile_log_buyer_count_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item profile's log of the number of buyers | not profiled | not profiled | — | nullable |
| `item_low_buyer_count_spend_share` | FLOAT64 | The share of customer spend on profiled items attributable to entities with fewer than 50 buyers. | not profiled | not profiled | — | nullable |
| `item_minimum_buyer_count` | INT64 | The smallest buyer count supporting an entity in the customer's item profile. | not profiled | not profiled | — | nullable |
| `item_profile_penetration_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item profile's buyers as a share of customers active in the buyer window | not profiled | not profiled | — | nullable |
| `item_profile_penetration_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item profile's buyers as a share of customers active in the buyer window | not profiled | not profiled | — | nullable |
| `item_profile_penetration_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item profile's buyers as a share of customers active in the buyer window | not profiled | not profiled | — | nullable |
| `item_profile_penetration_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item profile's buyers as a share of customers active in the buyer window | not profiled | not profiled | — | nullable |
| `item_profile_price_index_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item profile's paid unit price relative to the parent category | not profiled | not profiled | — | nullable |
| `item_profile_price_index_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item profile's paid unit price relative to the parent category | not profiled | not profiled | — | nullable |
| `item_profile_price_index_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item profile's paid unit price relative to the parent category | not profiled | not profiled | — | nullable |
| `item_profile_price_index_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item profile's paid unit price relative to the parent category | not profiled | not profiled | — | nullable |
| `item_profile_entered_new_category_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item profile's raw buyer mean of entering a new category | not profiled | not profiled | — | nullable |
| `item_profile_entered_new_category_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item profile's raw buyer mean of entering a new category | not profiled | not profiled | — | nullable |
| `item_profile_entered_new_category_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item profile's raw buyer mean of entering a new category | not profiled | not profiled | — | nullable |
| `item_profile_entered_new_category_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item profile's raw buyer mean of entering a new category | not profiled | not profiled | — | nullable |
| `item_profile_entered_new_department_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item profile's raw buyer mean of entering a new department | not profiled | not profiled | — | nullable |
| `item_profile_entered_new_department_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item profile's raw buyer mean of entering a new department | not profiled | not profiled | — | nullable |
| `item_profile_entered_new_department_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item profile's raw buyer mean of entering a new department | not profiled | not profiled | — | nullable |
| `item_profile_entered_new_department_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item profile's raw buyer mean of entering a new department | not profiled | not profiled | — | nullable |
| `item_profile_future_online_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item profile's raw buyer mean of online spend in the outcome window | not profiled | not profiled | — | nullable |
| `item_profile_future_online_spend_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item profile's raw buyer mean of online spend in the outcome window | not profiled | not profiled | — | nullable |
| `item_profile_future_online_spend_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item profile's raw buyer mean of online spend in the outcome window | not profiled | not profiled | — | nullable |
| `item_profile_future_online_spend_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item profile's raw buyer mean of online spend in the outcome window | not profiled | not profiled | — | nullable |
| `item_profile_future_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item profile's raw buyer mean of spend in the outcome window | not profiled | not profiled | — | nullable |
| `item_profile_future_spend_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item profile's raw buyer mean of spend in the outcome window | not profiled | not profiled | — | nullable |
| `item_profile_future_spend_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item profile's raw buyer mean of spend in the outcome window | not profiled | not profiled | — | nullable |
| `item_profile_future_spend_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item profile's raw buyer mean of spend in the outcome window | not profiled | not profiled | — | nullable |
| `item_profile_future_store_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item profile's raw buyer mean of store spend in the outcome window | not profiled | not profiled | — | nullable |
| `item_profile_future_store_spend_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item profile's raw buyer mean of store spend in the outcome window | not profiled | not profiled | — | nullable |
| `item_profile_future_store_spend_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item profile's raw buyer mean of store spend in the outcome window | not profiled | not profiled | — | nullable |
| `item_profile_future_store_spend_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item profile's raw buyer mean of store spend in the outcome window | not profiled | not profiled | — | nullable |
| `item_profile_stopped_buying_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item profile's raw buyer mean of stopping buying | not profiled | not profiled | — | nullable |
| `item_profile_stopped_buying_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item profile's raw buyer mean of stopping buying | not profiled | not profiled | — | nullable |
| `item_profile_stopped_buying_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item profile's raw buyer mean of stopping buying | not profiled | not profiled | — | nullable |
| `item_profile_stopped_buying_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item profile's raw buyer mean of stopping buying | not profiled | not profiled | — | nullable |
| `item_profile_new_department_count_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item profile's raw buyer mean of the number of new departments | not profiled | not profiled | — | nullable |
| `item_profile_new_department_count_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item profile's raw buyer mean of the number of new departments | not profiled | not profiled | — | nullable |
| `item_profile_new_department_count_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item profile's raw buyer mean of the number of new departments | not profiled | not profiled | — | nullable |
| `item_profile_new_department_count_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item profile's raw buyer mean of the number of new departments | not profiled | not profiled | — | nullable |
| `item_profile_online_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item profile's raw buyer mean of growth in online spend | not profiled | not profiled | — | nullable |
| `item_profile_online_growth_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item profile's raw buyer mean of growth in online spend | not profiled | not profiled | — | nullable |
| `item_profile_online_growth_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item profile's raw buyer mean of growth in online spend | not profiled | not profiled | — | nullable |
| `item_profile_online_growth_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item profile's raw buyer mean of growth in online spend | not profiled | not profiled | — | nullable |
| `item_profile_premium_shift_up_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item profile's raw buyer mean of a shift up to premium items | not profiled | not profiled | — | nullable |
| `item_profile_premium_shift_up_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item profile's raw buyer mean of a shift up to premium items | not profiled | not profiled | — | nullable |
| `item_profile_premium_shift_up_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item profile's raw buyer mean of a shift up to premium items | not profiled | not profiled | — | nullable |
| `item_profile_premium_shift_up_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item profile's raw buyer mean of a shift up to premium items | not profiled | not profiled | — | nullable |
| `item_profile_spend_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item profile's raw buyer mean of growth in spend | not profiled | not profiled | — | nullable |
| `item_profile_spend_growth_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item profile's raw buyer mean of growth in spend | not profiled | not profiled | — | nullable |
| `item_profile_spend_growth_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item profile's raw buyer mean of growth in spend | not profiled | not profiled | — | nullable |
| `item_profile_spend_growth_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item profile's raw buyer mean of growth in spend | not profiled | not profiled | — | nullable |
| `item_profile_moved_to_online_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item profile's raw buyer mean of moving to online buying | not profiled | not profiled | — | nullable |
| `item_profile_moved_to_online_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item profile's raw buyer mean of moving to online buying | not profiled | not profiled | — | nullable |
| `item_profile_moved_to_online_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item profile's raw buyer mean of moving to online buying | not profiled | not profiled | — | nullable |
| `item_profile_moved_to_online_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item profile's raw buyer mean of moving to online buying | not profiled | not profiled | — | nullable |
| `item_profile_moved_to_store_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item profile's raw buyer mean of moving to store buying | not profiled | not profiled | — | nullable |
| `item_profile_moved_to_store_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item profile's raw buyer mean of moving to store buying | not profiled | not profiled | — | nullable |
| `item_profile_moved_to_store_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item profile's raw buyer mean of moving to store buying | not profiled | not profiled | — | nullable |
| `item_profile_moved_to_store_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item profile's raw buyer mean of moving to store buying | not profiled | not profiled | — | nullable |
| `item_profile_trip_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item profile's raw buyer mean of growth in trips | not profiled | not profiled | — | nullable |
| `item_profile_trip_growth_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item profile's raw buyer mean of growth in trips | not profiled | not profiled | — | nullable |
| `item_profile_trip_growth_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item profile's raw buyer mean of growth in trips | not profiled | not profiled | — | nullable |
| `item_profile_trip_growth_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item profile's raw buyer mean of growth in trips | not profiled | not profiled | — | nullable |
| `item_profile_rebuy_share_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item profile's share of buyers who buy it again in the outcome window | not profiled | not profiled | — | nullable |
| `item_profile_rebuy_share_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item profile's share of buyers who buy it again in the outcome window | not profiled | not profiled | — | nullable |
| `item_profile_rebuy_share_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item profile's share of buyers who buy it again in the outcome window | not profiled | not profiled | — | nullable |
| `item_profile_rebuy_share_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item profile's share of buyers who buy it again in the outcome window | not profiled | not profiled | — | nullable |
| `item_profile_profiled_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: the item profile's share of spend on entities that have a profile | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_purchase_gap_median_days_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item own channel profile's median days between purchase days | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_purchase_gap_median_days_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item own channel profile's median days between purchase days | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_purchase_gap_median_days_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item own channel profile's median days between purchase days | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_purchase_gap_median_days_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item own channel profile's median days between purchase days | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_entered_new_category_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item own channel profile's lift in entering a new category, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_entered_new_category_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item own channel profile's lift in entering a new category, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_entered_new_category_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item own channel profile's lift in entering a new category, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_entered_new_category_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item own channel profile's lift in entering a new category, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_entered_new_department_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item own channel profile's lift in entering a new department, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_entered_new_department_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item own channel profile's lift in entering a new department, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_entered_new_department_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item own channel profile's lift in entering a new department, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_entered_new_department_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item own channel profile's lift in entering a new department, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_future_online_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item own channel profile's lift in online spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_future_online_spend_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item own channel profile's lift in online spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_future_online_spend_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item own channel profile's lift in online spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_future_online_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item own channel profile's lift in online spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_future_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item own channel profile's lift in spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_future_spend_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item own channel profile's lift in spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_future_spend_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item own channel profile's lift in spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_future_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item own channel profile's lift in spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_future_store_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item own channel profile's lift in store spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_future_store_spend_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item own channel profile's lift in store spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_future_store_spend_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item own channel profile's lift in store spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_future_store_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item own channel profile's lift in store spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_stopped_buying_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item own channel profile's lift in stopping buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_stopped_buying_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item own channel profile's lift in stopping buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_stopped_buying_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item own channel profile's lift in stopping buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_stopped_buying_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item own channel profile's lift in stopping buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_new_department_count_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item own channel profile's lift in the number of new departments, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_new_department_count_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item own channel profile's lift in the number of new departments, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_new_department_count_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item own channel profile's lift in the number of new departments, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_new_department_count_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item own channel profile's lift in the number of new departments, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_online_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item own channel profile's lift in growth in online spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_online_growth_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item own channel profile's lift in growth in online spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_online_growth_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item own channel profile's lift in growth in online spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_online_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item own channel profile's lift in growth in online spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_premium_shift_up_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item own channel profile's lift in a shift up to premium items, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_premium_shift_up_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item own channel profile's lift in a shift up to premium items, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_premium_shift_up_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item own channel profile's lift in a shift up to premium items, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_premium_shift_up_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item own channel profile's lift in a shift up to premium items, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_spend_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item own channel profile's lift in growth in spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_spend_growth_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item own channel profile's lift in growth in spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_spend_growth_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item own channel profile's lift in growth in spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_spend_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item own channel profile's lift in growth in spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_moved_to_online_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item own channel profile's lift in moving to online buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_moved_to_online_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item own channel profile's lift in moving to online buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_moved_to_online_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item own channel profile's lift in moving to online buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_moved_to_online_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item own channel profile's lift in moving to online buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_moved_to_store_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item own channel profile's lift in moving to store buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_moved_to_store_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item own channel profile's lift in moving to store buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_moved_to_store_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item own channel profile's lift in moving to store buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_moved_to_store_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item own channel profile's lift in moving to store buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_trip_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item own channel profile's lift in growth in trips, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_trip_growth_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item own channel profile's lift in growth in trips, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_trip_growth_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item own channel profile's lift in growth in trips, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_trip_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item own channel profile's lift in growth in trips, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_log_buyer_count_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item own channel profile's log of the number of buyers | not profiled | not profiled | — | nullable |
| `item_channel_low_buyer_count_spend_share` | FLOAT64 | The share of customer spend on channel-profiled items attributable to entities with fewer than 50 buyers. | not profiled | not profiled | — | nullable |
| `item_channel_minimum_buyer_count` | INT64 | The smallest buyer count supporting an entity in the customer's item profile for the channel. | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_penetration_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item own channel profile's buyers as a share of customers active in the buyer window | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_penetration_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item own channel profile's buyers as a share of customers active in the buyer window | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_penetration_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item own channel profile's buyers as a share of customers active in the buyer window | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_penetration_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item own channel profile's buyers as a share of customers active in the buyer window | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_price_index_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item own channel profile's paid unit price relative to the parent category | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_price_index_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item own channel profile's paid unit price relative to the parent category | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_price_index_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item own channel profile's paid unit price relative to the parent category | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_price_index_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item own channel profile's paid unit price relative to the parent category | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_entered_new_category_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item own channel profile's raw buyer mean of entering a new category | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_entered_new_category_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item own channel profile's raw buyer mean of entering a new category | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_entered_new_category_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item own channel profile's raw buyer mean of entering a new category | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_entered_new_category_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item own channel profile's raw buyer mean of entering a new category | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_entered_new_department_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item own channel profile's raw buyer mean of entering a new department | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_entered_new_department_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item own channel profile's raw buyer mean of entering a new department | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_entered_new_department_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item own channel profile's raw buyer mean of entering a new department | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_entered_new_department_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item own channel profile's raw buyer mean of entering a new department | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_future_online_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item own channel profile's raw buyer mean of online spend in the outcome window | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_future_online_spend_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item own channel profile's raw buyer mean of online spend in the outcome window | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_future_online_spend_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item own channel profile's raw buyer mean of online spend in the outcome window | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_future_online_spend_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item own channel profile's raw buyer mean of online spend in the outcome window | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_future_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item own channel profile's raw buyer mean of spend in the outcome window | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_future_spend_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item own channel profile's raw buyer mean of spend in the outcome window | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_future_spend_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item own channel profile's raw buyer mean of spend in the outcome window | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_future_spend_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item own channel profile's raw buyer mean of spend in the outcome window | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_future_store_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item own channel profile's raw buyer mean of store spend in the outcome window | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_future_store_spend_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item own channel profile's raw buyer mean of store spend in the outcome window | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_future_store_spend_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item own channel profile's raw buyer mean of store spend in the outcome window | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_future_store_spend_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item own channel profile's raw buyer mean of store spend in the outcome window | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_stopped_buying_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item own channel profile's raw buyer mean of stopping buying | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_stopped_buying_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item own channel profile's raw buyer mean of stopping buying | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_stopped_buying_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item own channel profile's raw buyer mean of stopping buying | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_stopped_buying_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item own channel profile's raw buyer mean of stopping buying | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_new_department_count_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item own channel profile's raw buyer mean of the number of new departments | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_new_department_count_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item own channel profile's raw buyer mean of the number of new departments | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_new_department_count_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item own channel profile's raw buyer mean of the number of new departments | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_new_department_count_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item own channel profile's raw buyer mean of the number of new departments | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_online_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item own channel profile's raw buyer mean of growth in online spend | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_online_growth_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item own channel profile's raw buyer mean of growth in online spend | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_online_growth_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item own channel profile's raw buyer mean of growth in online spend | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_online_growth_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item own channel profile's raw buyer mean of growth in online spend | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_premium_shift_up_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item own channel profile's raw buyer mean of a shift up to premium items | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_premium_shift_up_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item own channel profile's raw buyer mean of a shift up to premium items | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_premium_shift_up_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item own channel profile's raw buyer mean of a shift up to premium items | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_premium_shift_up_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item own channel profile's raw buyer mean of a shift up to premium items | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_spend_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item own channel profile's raw buyer mean of growth in spend | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_spend_growth_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item own channel profile's raw buyer mean of growth in spend | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_spend_growth_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item own channel profile's raw buyer mean of growth in spend | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_spend_growth_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item own channel profile's raw buyer mean of growth in spend | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_moved_to_online_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item own channel profile's raw buyer mean of moving to online buying | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_moved_to_online_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item own channel profile's raw buyer mean of moving to online buying | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_moved_to_online_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item own channel profile's raw buyer mean of moving to online buying | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_moved_to_online_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item own channel profile's raw buyer mean of moving to online buying | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_moved_to_store_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item own channel profile's raw buyer mean of moving to store buying | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_moved_to_store_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item own channel profile's raw buyer mean of moving to store buying | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_moved_to_store_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item own channel profile's raw buyer mean of moving to store buying | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_moved_to_store_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item own channel profile's raw buyer mean of moving to store buying | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_trip_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item own channel profile's raw buyer mean of growth in trips | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_trip_growth_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item own channel profile's raw buyer mean of growth in trips | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_trip_growth_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item own channel profile's raw buyer mean of growth in trips | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_trip_growth_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item own channel profile's raw buyer mean of growth in trips | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_rebuy_share_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the item own channel profile's share of buyers who buy it again in the outcome window | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_rebuy_share_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the item own channel profile's share of buyers who buy it again in the outcome window | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_rebuy_share_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the item own channel profile's share of buyers who buy it again in the outcome window | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_rebuy_share_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the item own channel profile's share of buyers who buy it again in the outcome window | not profiled | not profiled | — | nullable |
| `item_own_channel_profile_profiled_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: the item own channel profile's share of spend on entities that have a profile | not profiled | not profiled | — | nullable |
| `online_last_91d` | FLOAT64 | Online over the last 91 days | not profiled | not profiled | — | nullable |
| `price_tier_profile_purchase_gap_median_days_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the price tier profile's median days between purchase days | not profiled | not profiled | — | nullable |
| `price_tier_profile_purchase_gap_median_days_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the price tier profile's median days between purchase days | not profiled | not profiled | — | nullable |
| `price_tier_profile_purchase_gap_median_days_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the price tier profile's median days between purchase days | not profiled | not profiled | — | nullable |
| `price_tier_profile_purchase_gap_median_days_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the price tier profile's median days between purchase days | not profiled | not profiled | — | nullable |
| `price_tier_profile_entered_new_category_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the price tier profile's lift in entering a new category, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `price_tier_profile_entered_new_category_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the price tier profile's lift in entering a new category, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `price_tier_profile_entered_new_category_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the price tier profile's lift in entering a new category, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `price_tier_profile_entered_new_category_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the price tier profile's lift in entering a new category, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `price_tier_profile_entered_new_department_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the price tier profile's lift in entering a new department, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `price_tier_profile_entered_new_department_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the price tier profile's lift in entering a new department, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `price_tier_profile_entered_new_department_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the price tier profile's lift in entering a new department, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `price_tier_profile_entered_new_department_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the price tier profile's lift in entering a new department, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `price_tier_profile_future_online_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the price tier profile's lift in online spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `price_tier_profile_future_online_spend_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the price tier profile's lift in online spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `price_tier_profile_future_online_spend_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the price tier profile's lift in online spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `price_tier_profile_future_online_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the price tier profile's lift in online spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `price_tier_profile_future_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the price tier profile's lift in spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `price_tier_profile_future_spend_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the price tier profile's lift in spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `price_tier_profile_future_spend_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the price tier profile's lift in spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `price_tier_profile_future_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the price tier profile's lift in spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `price_tier_profile_future_store_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the price tier profile's lift in store spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `price_tier_profile_future_store_spend_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the price tier profile's lift in store spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `price_tier_profile_future_store_spend_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the price tier profile's lift in store spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `price_tier_profile_future_store_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the price tier profile's lift in store spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `price_tier_profile_stopped_buying_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the price tier profile's lift in stopping buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `price_tier_profile_stopped_buying_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the price tier profile's lift in stopping buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `price_tier_profile_stopped_buying_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the price tier profile's lift in stopping buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `price_tier_profile_stopped_buying_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the price tier profile's lift in stopping buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `price_tier_profile_new_department_count_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the price tier profile's lift in the number of new departments, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `price_tier_profile_new_department_count_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the price tier profile's lift in the number of new departments, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `price_tier_profile_new_department_count_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the price tier profile's lift in the number of new departments, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `price_tier_profile_new_department_count_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the price tier profile's lift in the number of new departments, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `price_tier_profile_online_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the price tier profile's lift in growth in online spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `price_tier_profile_online_growth_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the price tier profile's lift in growth in online spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `price_tier_profile_online_growth_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the price tier profile's lift in growth in online spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `price_tier_profile_online_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the price tier profile's lift in growth in online spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `price_tier_profile_premium_shift_up_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the price tier profile's lift in a shift up to premium items, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `price_tier_profile_premium_shift_up_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the price tier profile's lift in a shift up to premium items, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `price_tier_profile_premium_shift_up_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the price tier profile's lift in a shift up to premium items, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `price_tier_profile_premium_shift_up_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the price tier profile's lift in a shift up to premium items, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `price_tier_profile_spend_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the price tier profile's lift in growth in spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `price_tier_profile_spend_growth_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the price tier profile's lift in growth in spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `price_tier_profile_spend_growth_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the price tier profile's lift in growth in spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `price_tier_profile_spend_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the price tier profile's lift in growth in spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `price_tier_profile_moved_to_online_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the price tier profile's lift in moving to online buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `price_tier_profile_moved_to_online_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the price tier profile's lift in moving to online buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `price_tier_profile_moved_to_online_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the price tier profile's lift in moving to online buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `price_tier_profile_moved_to_online_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the price tier profile's lift in moving to online buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `price_tier_profile_moved_to_store_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the price tier profile's lift in moving to store buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `price_tier_profile_moved_to_store_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the price tier profile's lift in moving to store buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `price_tier_profile_moved_to_store_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the price tier profile's lift in moving to store buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `price_tier_profile_moved_to_store_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the price tier profile's lift in moving to store buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `price_tier_profile_trip_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the price tier profile's lift in growth in trips, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `price_tier_profile_trip_growth_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the price tier profile's lift in growth in trips, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `price_tier_profile_trip_growth_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the price tier profile's lift in growth in trips, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `price_tier_profile_trip_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the price tier profile's lift in growth in trips, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `price_tier_profile_log_buyer_count_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the price tier profile's log of the number of buyers | not profiled | not profiled | — | nullable |
| `price_tier_low_buyer_count_spend_share` | FLOAT64 | This is the share of customer spend associated with price-tier profiles supported by fewer than 50 buyers. | not profiled | not profiled | — | nullable |
| `price_tier_minimum_buyer_count` | INT64 | This is the smallest buyer count supporting the price-tier profiles used for the customer. | not profiled | not profiled | — | nullable |
| `price_tier_profile_penetration_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the price tier profile's buyers as a share of customers active in the buyer window | not profiled | not profiled | — | nullable |
| `price_tier_profile_penetration_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the price tier profile's buyers as a share of customers active in the buyer window | not profiled | not profiled | — | nullable |
| `price_tier_profile_penetration_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the price tier profile's buyers as a share of customers active in the buyer window | not profiled | not profiled | — | nullable |
| `price_tier_profile_penetration_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the price tier profile's buyers as a share of customers active in the buyer window | not profiled | not profiled | — | nullable |
| `price_tier_profile_price_index_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the price tier profile's paid unit price relative to the parent category | not profiled | not profiled | — | nullable |
| `price_tier_profile_price_index_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the price tier profile's paid unit price relative to the parent category | not profiled | not profiled | — | nullable |
| `price_tier_profile_price_index_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the price tier profile's paid unit price relative to the parent category | not profiled | not profiled | — | nullable |
| `price_tier_profile_price_index_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the price tier profile's paid unit price relative to the parent category | not profiled | not profiled | — | nullable |
| `price_tier_profile_entered_new_category_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the price tier profile's raw buyer mean of entering a new category | not profiled | not profiled | — | nullable |
| `price_tier_profile_entered_new_category_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the price tier profile's raw buyer mean of entering a new category | not profiled | not profiled | — | nullable |
| `price_tier_profile_entered_new_category_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the price tier profile's raw buyer mean of entering a new category | not profiled | not profiled | — | nullable |
| `price_tier_profile_entered_new_category_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the price tier profile's raw buyer mean of entering a new category | not profiled | not profiled | — | nullable |
| `price_tier_profile_entered_new_department_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the price tier profile's raw buyer mean of entering a new department | not profiled | not profiled | — | nullable |
| `price_tier_profile_entered_new_department_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the price tier profile's raw buyer mean of entering a new department | not profiled | not profiled | — | nullable |
| `price_tier_profile_entered_new_department_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the price tier profile's raw buyer mean of entering a new department | not profiled | not profiled | — | nullable |
| `price_tier_profile_entered_new_department_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the price tier profile's raw buyer mean of entering a new department | not profiled | not profiled | — | nullable |
| `price_tier_profile_future_online_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the price tier profile's raw buyer mean of online spend in the outcome window | not profiled | not profiled | — | nullable |
| `price_tier_profile_future_online_spend_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the price tier profile's raw buyer mean of online spend in the outcome window | not profiled | not profiled | — | nullable |
| `price_tier_profile_future_online_spend_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the price tier profile's raw buyer mean of online spend in the outcome window | not profiled | not profiled | — | nullable |
| `price_tier_profile_future_online_spend_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the price tier profile's raw buyer mean of online spend in the outcome window | not profiled | not profiled | — | nullable |
| `price_tier_profile_future_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the price tier profile's raw buyer mean of spend in the outcome window | not profiled | not profiled | — | nullable |
| `price_tier_profile_future_spend_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the price tier profile's raw buyer mean of spend in the outcome window | not profiled | not profiled | — | nullable |
| `price_tier_profile_future_spend_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the price tier profile's raw buyer mean of spend in the outcome window | not profiled | not profiled | — | nullable |
| `price_tier_profile_future_spend_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the price tier profile's raw buyer mean of spend in the outcome window | not profiled | not profiled | — | nullable |
| `price_tier_profile_future_store_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the price tier profile's raw buyer mean of store spend in the outcome window | not profiled | not profiled | — | nullable |
| `price_tier_profile_future_store_spend_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the price tier profile's raw buyer mean of store spend in the outcome window | not profiled | not profiled | — | nullable |
| `price_tier_profile_future_store_spend_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the price tier profile's raw buyer mean of store spend in the outcome window | not profiled | not profiled | — | nullable |
| `price_tier_profile_future_store_spend_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the price tier profile's raw buyer mean of store spend in the outcome window | not profiled | not profiled | — | nullable |
| `price_tier_profile_stopped_buying_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the price tier profile's raw buyer mean of stopping buying | not profiled | not profiled | — | nullable |
| `price_tier_profile_stopped_buying_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the price tier profile's raw buyer mean of stopping buying | not profiled | not profiled | — | nullable |
| `price_tier_profile_stopped_buying_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the price tier profile's raw buyer mean of stopping buying | not profiled | not profiled | — | nullable |
| `price_tier_profile_stopped_buying_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the price tier profile's raw buyer mean of stopping buying | not profiled | not profiled | — | nullable |
| `price_tier_profile_new_department_count_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the price tier profile's raw buyer mean of the number of new departments | not profiled | not profiled | — | nullable |
| `price_tier_profile_new_department_count_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the price tier profile's raw buyer mean of the number of new departments | not profiled | not profiled | — | nullable |
| `price_tier_profile_new_department_count_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the price tier profile's raw buyer mean of the number of new departments | not profiled | not profiled | — | nullable |
| `price_tier_profile_new_department_count_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the price tier profile's raw buyer mean of the number of new departments | not profiled | not profiled | — | nullable |
| `price_tier_profile_online_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the price tier profile's raw buyer mean of growth in online spend | not profiled | not profiled | — | nullable |
| `price_tier_profile_online_growth_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the price tier profile's raw buyer mean of growth in online spend | not profiled | not profiled | — | nullable |
| `price_tier_profile_online_growth_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the price tier profile's raw buyer mean of growth in online spend | not profiled | not profiled | — | nullable |
| `price_tier_profile_online_growth_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the price tier profile's raw buyer mean of growth in online spend | not profiled | not profiled | — | nullable |
| `price_tier_profile_premium_shift_up_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the price tier profile's raw buyer mean of a shift up to premium items | not profiled | not profiled | — | nullable |
| `price_tier_profile_premium_shift_up_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the price tier profile's raw buyer mean of a shift up to premium items | not profiled | not profiled | — | nullable |
| `price_tier_profile_premium_shift_up_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the price tier profile's raw buyer mean of a shift up to premium items | not profiled | not profiled | — | nullable |
| `price_tier_profile_premium_shift_up_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the price tier profile's raw buyer mean of a shift up to premium items | not profiled | not profiled | — | nullable |
| `price_tier_profile_spend_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the price tier profile's raw buyer mean of growth in spend | not profiled | not profiled | — | nullable |
| `price_tier_profile_spend_growth_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the price tier profile's raw buyer mean of growth in spend | not profiled | not profiled | — | nullable |
| `price_tier_profile_spend_growth_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the price tier profile's raw buyer mean of growth in spend | not profiled | not profiled | — | nullable |
| `price_tier_profile_spend_growth_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the price tier profile's raw buyer mean of growth in spend | not profiled | not profiled | — | nullable |
| `price_tier_profile_moved_to_online_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the price tier profile's raw buyer mean of moving to online buying | not profiled | not profiled | — | nullable |
| `price_tier_profile_moved_to_online_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the price tier profile's raw buyer mean of moving to online buying | not profiled | not profiled | — | nullable |
| `price_tier_profile_moved_to_online_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the price tier profile's raw buyer mean of moving to online buying | not profiled | not profiled | — | nullable |
| `price_tier_profile_moved_to_online_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the price tier profile's raw buyer mean of moving to online buying | not profiled | not profiled | — | nullable |
| `price_tier_profile_moved_to_store_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the price tier profile's raw buyer mean of moving to store buying | not profiled | not profiled | — | nullable |
| `price_tier_profile_moved_to_store_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the price tier profile's raw buyer mean of moving to store buying | not profiled | not profiled | — | nullable |
| `price_tier_profile_moved_to_store_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the price tier profile's raw buyer mean of moving to store buying | not profiled | not profiled | — | nullable |
| `price_tier_profile_moved_to_store_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the price tier profile's raw buyer mean of moving to store buying | not profiled | not profiled | — | nullable |
| `price_tier_profile_trip_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the price tier profile's raw buyer mean of growth in trips | not profiled | not profiled | — | nullable |
| `price_tier_profile_trip_growth_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the price tier profile's raw buyer mean of growth in trips | not profiled | not profiled | — | nullable |
| `price_tier_profile_trip_growth_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the price tier profile's raw buyer mean of growth in trips | not profiled | not profiled | — | nullable |
| `price_tier_profile_trip_growth_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the price tier profile's raw buyer mean of growth in trips | not profiled | not profiled | — | nullable |
| `price_tier_profile_rebuy_share_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the price tier profile's share of buyers who buy it again in the outcome window | not profiled | not profiled | — | nullable |
| `price_tier_profile_rebuy_share_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the price tier profile's share of buyers who buy it again in the outcome window | not profiled | not profiled | — | nullable |
| `price_tier_profile_rebuy_share_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the price tier profile's share of buyers who buy it again in the outcome window | not profiled | not profiled | — | nullable |
| `price_tier_profile_rebuy_share_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the price tier profile's share of buyers who buy it again in the outcome window | not profiled | not profiled | — | nullable |
| `price_tier_profile_profiled_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: the price tier profile's share of spend on entities that have a profile | not profiled | not profiled | — | nullable |
| `brand_profile_entered_new_category_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the brand profile's lift in entering a new category for the customer's own customer group | not profiled | not profiled | — | nullable |
| `brand_profile_entered_new_department_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the brand profile's lift in entering a new department for the customer's own customer group | not profiled | not profiled | — | nullable |
| `brand_profile_future_online_spend_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the brand profile's lift in online spend in the outcome window for the customer's own customer group | not profiled | not profiled | — | nullable |
| `brand_profile_future_spend_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the brand profile's lift in spend in the outcome window for the customer's own customer group | not profiled | not profiled | — | nullable |
| `brand_profile_future_store_spend_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the brand profile's lift in store spend in the outcome window for the customer's own customer group | not profiled | not profiled | — | nullable |
| `brand_profile_stopped_buying_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the brand profile's lift in stopping buying for the customer's own customer group | not profiled | not profiled | — | nullable |
| `brand_profile_new_department_count_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the brand profile's lift in the number of new departments for the customer's own customer group | not profiled | not profiled | — | nullable |
| `brand_profile_online_growth_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the brand profile's lift in growth in online spend for the customer's own customer group | not profiled | not profiled | — | nullable |
| `brand_profile_premium_shift_up_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the brand profile's lift in a shift up to premium items for the customer's own customer group | not profiled | not profiled | — | nullable |
| `brand_profile_spend_growth_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the brand profile's lift in growth in spend for the customer's own customer group | not profiled | not profiled | — | nullable |
| `brand_profile_moved_to_online_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the brand profile's lift in moving to online buying for the customer's own customer group | not profiled | not profiled | — | nullable |
| `brand_profile_moved_to_store_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the brand profile's lift in moving to store buying for the customer's own customer group | not profiled | not profiled | — | nullable |
| `brand_profile_trip_growth_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the brand profile's lift in growth in trips for the customer's own customer group | not profiled | not profiled | — | nullable |
| `category_profile_entered_new_category_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the category profile's lift in entering a new category for the customer's own customer group | not profiled | not profiled | — | nullable |
| `category_profile_entered_new_department_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the category profile's lift in entering a new department for the customer's own customer group | not profiled | not profiled | — | nullable |
| `category_profile_future_online_spend_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the category profile's lift in online spend in the outcome window for the customer's own customer group | not profiled | not profiled | — | nullable |
| `category_profile_future_spend_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the category profile's lift in spend in the outcome window for the customer's own customer group | not profiled | not profiled | — | nullable |
| `category_profile_future_store_spend_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the category profile's lift in store spend in the outcome window for the customer's own customer group | not profiled | not profiled | — | nullable |
| `category_profile_stopped_buying_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the category profile's lift in stopping buying for the customer's own customer group | not profiled | not profiled | — | nullable |
| `category_profile_new_department_count_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the category profile's lift in the number of new departments for the customer's own customer group | not profiled | not profiled | — | nullable |
| `category_profile_online_growth_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the category profile's lift in growth in online spend for the customer's own customer group | not profiled | not profiled | — | nullable |
| `category_profile_premium_shift_up_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the category profile's lift in a shift up to premium items for the customer's own customer group | not profiled | not profiled | — | nullable |
| `category_profile_spend_growth_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the category profile's lift in growth in spend for the customer's own customer group | not profiled | not profiled | — | nullable |
| `category_profile_moved_to_online_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the category profile's lift in moving to online buying for the customer's own customer group | not profiled | not profiled | — | nullable |
| `category_profile_moved_to_store_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the category profile's lift in moving to store buying for the customer's own customer group | not profiled | not profiled | — | nullable |
| `category_profile_trip_growth_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the category profile's lift in growth in trips for the customer's own customer group | not profiled | not profiled | — | nullable |
| `department_profile_entered_new_category_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the department profile's lift in entering a new category for the customer's own customer group | not profiled | not profiled | — | nullable |
| `department_profile_entered_new_department_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the department profile's lift in entering a new department for the customer's own customer group | not profiled | not profiled | — | nullable |
| `department_profile_future_online_spend_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the department profile's lift in online spend in the outcome window for the customer's own customer group | not profiled | not profiled | — | nullable |
| `department_profile_future_spend_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the department profile's lift in spend in the outcome window for the customer's own customer group | not profiled | not profiled | — | nullable |
| `department_profile_future_store_spend_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the department profile's lift in store spend in the outcome window for the customer's own customer group | not profiled | not profiled | — | nullable |
| `department_profile_stopped_buying_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the department profile's lift in stopping buying for the customer's own customer group | not profiled | not profiled | — | nullable |
| `department_profile_new_department_count_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the department profile's lift in the number of new departments for the customer's own customer group | not profiled | not profiled | — | nullable |
| `department_profile_online_growth_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the department profile's lift in growth in online spend for the customer's own customer group | not profiled | not profiled | — | nullable |
| `department_profile_premium_shift_up_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the department profile's lift in a shift up to premium items for the customer's own customer group | not profiled | not profiled | — | nullable |
| `department_profile_spend_growth_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the department profile's lift in growth in spend for the customer's own customer group | not profiled | not profiled | — | nullable |
| `department_profile_moved_to_online_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the department profile's lift in moving to online buying for the customer's own customer group | not profiled | not profiled | — | nullable |
| `department_profile_moved_to_store_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the department profile's lift in moving to store buying for the customer's own customer group | not profiled | not profiled | — | nullable |
| `department_profile_trip_growth_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the department profile's lift in growth in trips for the customer's own customer group | not profiled | not profiled | — | nullable |
| `price_tier_profile_entered_new_category_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the price tier profile's lift in entering a new category for the customer's own customer group | not profiled | not profiled | — | nullable |
| `price_tier_profile_entered_new_department_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the price tier profile's lift in entering a new department for the customer's own customer group | not profiled | not profiled | — | nullable |
| `price_tier_profile_future_online_spend_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the price tier profile's lift in online spend in the outcome window for the customer's own customer group | not profiled | not profiled | — | nullable |
| `price_tier_profile_future_spend_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the price tier profile's lift in spend in the outcome window for the customer's own customer group | not profiled | not profiled | — | nullable |
| `price_tier_profile_future_store_spend_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the price tier profile's lift in store spend in the outcome window for the customer's own customer group | not profiled | not profiled | — | nullable |
| `price_tier_profile_stopped_buying_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the price tier profile's lift in stopping buying for the customer's own customer group | not profiled | not profiled | — | nullable |
| `price_tier_profile_new_department_count_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the price tier profile's lift in the number of new departments for the customer's own customer group | not profiled | not profiled | — | nullable |
| `price_tier_profile_online_growth_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the price tier profile's lift in growth in online spend for the customer's own customer group | not profiled | not profiled | — | nullable |
| `price_tier_profile_premium_shift_up_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the price tier profile's lift in a shift up to premium items for the customer's own customer group | not profiled | not profiled | — | nullable |
| `price_tier_profile_spend_growth_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the price tier profile's lift in growth in spend for the customer's own customer group | not profiled | not profiled | — | nullable |
| `price_tier_profile_moved_to_online_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the price tier profile's lift in moving to online buying for the customer's own customer group | not profiled | not profiled | — | nullable |
| `price_tier_profile_moved_to_store_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the price tier profile's lift in moving to store buying for the customer's own customer group | not profiled | not profiled | — | nullable |
| `price_tier_profile_trip_growth_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the price tier profile's lift in growth in trips for the customer's own customer group | not profiled | not profiled | — | nullable |
| `super_department_profile_entered_new_category_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the super department profile's lift in entering a new category for the customer's own customer group | not profiled | not profiled | — | nullable |
| `super_department_profile_entered_new_department_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the super department profile's lift in entering a new department for the customer's own customer group | not profiled | not profiled | — | nullable |
| `super_department_profile_future_online_spend_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the super department profile's lift in online spend in the outcome window for the customer's own customer group | not profiled | not profiled | — | nullable |
| `super_department_profile_future_spend_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the super department profile's lift in spend in the outcome window for the customer's own customer group | not profiled | not profiled | — | nullable |
| `super_department_profile_future_store_spend_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the super department profile's lift in store spend in the outcome window for the customer's own customer group | not profiled | not profiled | — | nullable |
| `super_department_profile_stopped_buying_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the super department profile's lift in stopping buying for the customer's own customer group | not profiled | not profiled | — | nullable |
| `super_department_profile_new_department_count_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the super department profile's lift in the number of new departments for the customer's own customer group | not profiled | not profiled | — | nullable |
| `super_department_profile_online_growth_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the super department profile's lift in growth in online spend for the customer's own customer group | not profiled | not profiled | — | nullable |
| `super_department_profile_premium_shift_up_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the super department profile's lift in a shift up to premium items for the customer's own customer group | not profiled | not profiled | — | nullable |
| `super_department_profile_spend_growth_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the super department profile's lift in growth in spend for the customer's own customer group | not profiled | not profiled | — | nullable |
| `super_department_profile_moved_to_online_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the super department profile's lift in moving to online buying for the customer's own customer group | not profiled | not profiled | — | nullable |
| `super_department_profile_moved_to_store_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the super department profile's lift in moving to store buying for the customer's own customer group | not profiled | not profiled | — | nullable |
| `super_department_profile_trip_growth_lift_own_group_last_91d` | FLOAT64 | For each customer, over the last 91 days: the super department profile's lift in growth in trips for the customer's own customer group | not profiled | not profiled | — | nullable |
| `spend_last_91d` | FLOAT64 | Spend over the last 91 days | not profiled | not profiled | — | nullable |
| `store_last_91d` | FLOAT64 | Store over the last 91 days | not profiled | not profiled | — | nullable |
| `subcategory_profile_purchase_gap_median_days_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the subcategory profile's median days between purchase days | not profiled | not profiled | — | nullable |
| `subcategory_profile_purchase_gap_median_days_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the subcategory profile's median days between purchase days | not profiled | not profiled | — | nullable |
| `subcategory_profile_purchase_gap_median_days_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the subcategory profile's median days between purchase days | not profiled | not profiled | — | nullable |
| `subcategory_profile_purchase_gap_median_days_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the subcategory profile's median days between purchase days | not profiled | not profiled | — | nullable |
| `subcategory_profile_entered_new_category_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the subcategory profile's lift in entering a new category, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `subcategory_profile_entered_new_category_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the subcategory profile's lift in entering a new category, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `subcategory_profile_entered_new_category_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the subcategory profile's lift in entering a new category, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `subcategory_profile_entered_new_category_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the subcategory profile's lift in entering a new category, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `subcategory_profile_entered_new_department_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the subcategory profile's lift in entering a new department, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `subcategory_profile_entered_new_department_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the subcategory profile's lift in entering a new department, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `subcategory_profile_entered_new_department_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the subcategory profile's lift in entering a new department, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `subcategory_profile_entered_new_department_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the subcategory profile's lift in entering a new department, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `subcategory_profile_future_online_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the subcategory profile's lift in online spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `subcategory_profile_future_online_spend_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the subcategory profile's lift in online spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `subcategory_profile_future_online_spend_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the subcategory profile's lift in online spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `subcategory_profile_future_online_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the subcategory profile's lift in online spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `subcategory_profile_future_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the subcategory profile's lift in spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `subcategory_profile_future_spend_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the subcategory profile's lift in spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `subcategory_profile_future_spend_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the subcategory profile's lift in spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `subcategory_profile_future_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the subcategory profile's lift in spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `subcategory_profile_future_store_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the subcategory profile's lift in store spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `subcategory_profile_future_store_spend_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the subcategory profile's lift in store spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `subcategory_profile_future_store_spend_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the subcategory profile's lift in store spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `subcategory_profile_future_store_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the subcategory profile's lift in store spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `subcategory_profile_stopped_buying_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the subcategory profile's lift in stopping buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `subcategory_profile_stopped_buying_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the subcategory profile's lift in stopping buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `subcategory_profile_stopped_buying_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the subcategory profile's lift in stopping buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `subcategory_profile_stopped_buying_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the subcategory profile's lift in stopping buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `subcategory_profile_new_department_count_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the subcategory profile's lift in the number of new departments, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `subcategory_profile_new_department_count_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the subcategory profile's lift in the number of new departments, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `subcategory_profile_new_department_count_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the subcategory profile's lift in the number of new departments, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `subcategory_profile_new_department_count_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the subcategory profile's lift in the number of new departments, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `subcategory_profile_online_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the subcategory profile's lift in growth in online spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `subcategory_profile_online_growth_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the subcategory profile's lift in growth in online spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `subcategory_profile_online_growth_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the subcategory profile's lift in growth in online spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `subcategory_profile_online_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the subcategory profile's lift in growth in online spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `subcategory_profile_premium_shift_up_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the subcategory profile's lift in a shift up to premium items, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `subcategory_profile_premium_shift_up_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the subcategory profile's lift in a shift up to premium items, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `subcategory_profile_premium_shift_up_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the subcategory profile's lift in a shift up to premium items, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `subcategory_profile_premium_shift_up_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the subcategory profile's lift in a shift up to premium items, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `subcategory_profile_spend_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the subcategory profile's lift in growth in spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `subcategory_profile_spend_growth_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the subcategory profile's lift in growth in spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `subcategory_profile_spend_growth_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the subcategory profile's lift in growth in spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `subcategory_profile_spend_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the subcategory profile's lift in growth in spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `subcategory_profile_moved_to_online_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the subcategory profile's lift in moving to online buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `subcategory_profile_moved_to_online_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the subcategory profile's lift in moving to online buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `subcategory_profile_moved_to_online_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the subcategory profile's lift in moving to online buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `subcategory_profile_moved_to_online_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the subcategory profile's lift in moving to online buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `subcategory_profile_moved_to_store_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the subcategory profile's lift in moving to store buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `subcategory_profile_moved_to_store_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the subcategory profile's lift in moving to store buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `subcategory_profile_moved_to_store_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the subcategory profile's lift in moving to store buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `subcategory_profile_moved_to_store_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the subcategory profile's lift in moving to store buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `subcategory_profile_trip_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the subcategory profile's lift in growth in trips, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `subcategory_profile_trip_growth_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the subcategory profile's lift in growth in trips, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `subcategory_profile_trip_growth_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the subcategory profile's lift in growth in trips, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `subcategory_profile_trip_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the subcategory profile's lift in growth in trips, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `subcategory_profile_log_buyer_count_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the subcategory profile's log of the number of buyers | not profiled | not profiled | — | nullable |
| `subcategory_low_buyer_count_spend_share` | FLOAT64 | This is the share of profiled subcategory spend associated with entities that have fewer than 50 buyers. | not profiled | not profiled | — | nullable |
| `subcategory_minimum_buyer_count` | INT64 | This is the minimum buyer count among the entities used to build the subcategory profile. | not profiled | not profiled | — | nullable |
| `subcategory_profile_penetration_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the subcategory profile's buyers as a share of customers active in the buyer window | not profiled | not profiled | — | nullable |
| `subcategory_profile_penetration_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the subcategory profile's buyers as a share of customers active in the buyer window | not profiled | not profiled | — | nullable |
| `subcategory_profile_penetration_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the subcategory profile's buyers as a share of customers active in the buyer window | not profiled | not profiled | — | nullable |
| `subcategory_profile_penetration_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the subcategory profile's buyers as a share of customers active in the buyer window | not profiled | not profiled | — | nullable |
| `subcategory_profile_price_index_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the subcategory profile's paid unit price relative to the parent category | not profiled | not profiled | — | nullable |
| `subcategory_profile_price_index_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the subcategory profile's paid unit price relative to the parent category | not profiled | not profiled | — | nullable |
| `subcategory_profile_price_index_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the subcategory profile's paid unit price relative to the parent category | not profiled | not profiled | — | nullable |
| `subcategory_profile_price_index_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the subcategory profile's paid unit price relative to the parent category | not profiled | not profiled | — | nullable |
| `subcategory_profile_entered_new_category_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the subcategory profile's raw buyer mean of entering a new category | not profiled | not profiled | — | nullable |
| `subcategory_profile_entered_new_category_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the subcategory profile's raw buyer mean of entering a new category | not profiled | not profiled | — | nullable |
| `subcategory_profile_entered_new_category_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the subcategory profile's raw buyer mean of entering a new category | not profiled | not profiled | — | nullable |
| `subcategory_profile_entered_new_category_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the subcategory profile's raw buyer mean of entering a new category | not profiled | not profiled | — | nullable |
| `subcategory_profile_entered_new_department_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the subcategory profile's raw buyer mean of entering a new department | not profiled | not profiled | — | nullable |
| `subcategory_profile_entered_new_department_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the subcategory profile's raw buyer mean of entering a new department | not profiled | not profiled | — | nullable |
| `subcategory_profile_entered_new_department_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the subcategory profile's raw buyer mean of entering a new department | not profiled | not profiled | — | nullable |
| `subcategory_profile_entered_new_department_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the subcategory profile's raw buyer mean of entering a new department | not profiled | not profiled | — | nullable |
| `subcategory_profile_future_online_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the subcategory profile's raw buyer mean of online spend in the outcome window | not profiled | not profiled | — | nullable |
| `subcategory_profile_future_online_spend_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the subcategory profile's raw buyer mean of online spend in the outcome window | not profiled | not profiled | — | nullable |
| `subcategory_profile_future_online_spend_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the subcategory profile's raw buyer mean of online spend in the outcome window | not profiled | not profiled | — | nullable |
| `subcategory_profile_future_online_spend_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the subcategory profile's raw buyer mean of online spend in the outcome window | not profiled | not profiled | — | nullable |
| `subcategory_profile_future_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the subcategory profile's raw buyer mean of spend in the outcome window | not profiled | not profiled | — | nullable |
| `subcategory_profile_future_spend_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the subcategory profile's raw buyer mean of spend in the outcome window | not profiled | not profiled | — | nullable |
| `subcategory_profile_future_spend_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the subcategory profile's raw buyer mean of spend in the outcome window | not profiled | not profiled | — | nullable |
| `subcategory_profile_future_spend_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the subcategory profile's raw buyer mean of spend in the outcome window | not profiled | not profiled | — | nullable |
| `subcategory_profile_future_store_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the subcategory profile's raw buyer mean of store spend in the outcome window | not profiled | not profiled | — | nullable |
| `subcategory_profile_future_store_spend_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the subcategory profile's raw buyer mean of store spend in the outcome window | not profiled | not profiled | — | nullable |
| `subcategory_profile_future_store_spend_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the subcategory profile's raw buyer mean of store spend in the outcome window | not profiled | not profiled | — | nullable |
| `subcategory_profile_future_store_spend_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the subcategory profile's raw buyer mean of store spend in the outcome window | not profiled | not profiled | — | nullable |
| `subcategory_profile_stopped_buying_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the subcategory profile's raw buyer mean of stopping buying | not profiled | not profiled | — | nullable |
| `subcategory_profile_stopped_buying_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the subcategory profile's raw buyer mean of stopping buying | not profiled | not profiled | — | nullable |
| `subcategory_profile_stopped_buying_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the subcategory profile's raw buyer mean of stopping buying | not profiled | not profiled | — | nullable |
| `subcategory_profile_stopped_buying_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the subcategory profile's raw buyer mean of stopping buying | not profiled | not profiled | — | nullable |
| `subcategory_profile_new_department_count_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the subcategory profile's raw buyer mean of the number of new departments | not profiled | not profiled | — | nullable |
| `subcategory_profile_new_department_count_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the subcategory profile's raw buyer mean of the number of new departments | not profiled | not profiled | — | nullable |
| `subcategory_profile_new_department_count_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the subcategory profile's raw buyer mean of the number of new departments | not profiled | not profiled | — | nullable |
| `subcategory_profile_new_department_count_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the subcategory profile's raw buyer mean of the number of new departments | not profiled | not profiled | — | nullable |
| `subcategory_profile_online_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the subcategory profile's raw buyer mean of growth in online spend | not profiled | not profiled | — | nullable |
| `subcategory_profile_online_growth_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the subcategory profile's raw buyer mean of growth in online spend | not profiled | not profiled | — | nullable |
| `subcategory_profile_online_growth_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the subcategory profile's raw buyer mean of growth in online spend | not profiled | not profiled | — | nullable |
| `subcategory_profile_online_growth_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the subcategory profile's raw buyer mean of growth in online spend | not profiled | not profiled | — | nullable |
| `subcategory_profile_premium_shift_up_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the subcategory profile's raw buyer mean of a shift up to premium items | not profiled | not profiled | — | nullable |
| `subcategory_profile_premium_shift_up_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the subcategory profile's raw buyer mean of a shift up to premium items | not profiled | not profiled | — | nullable |
| `subcategory_profile_premium_shift_up_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the subcategory profile's raw buyer mean of a shift up to premium items | not profiled | not profiled | — | nullable |
| `subcategory_profile_premium_shift_up_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the subcategory profile's raw buyer mean of a shift up to premium items | not profiled | not profiled | — | nullable |
| `subcategory_profile_spend_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the subcategory profile's raw buyer mean of growth in spend | not profiled | not profiled | — | nullable |
| `subcategory_profile_spend_growth_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the subcategory profile's raw buyer mean of growth in spend | not profiled | not profiled | — | nullable |
| `subcategory_profile_spend_growth_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the subcategory profile's raw buyer mean of growth in spend | not profiled | not profiled | — | nullable |
| `subcategory_profile_spend_growth_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the subcategory profile's raw buyer mean of growth in spend | not profiled | not profiled | — | nullable |
| `subcategory_profile_moved_to_online_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the subcategory profile's raw buyer mean of moving to online buying | not profiled | not profiled | — | nullable |
| `subcategory_profile_moved_to_online_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the subcategory profile's raw buyer mean of moving to online buying | not profiled | not profiled | — | nullable |
| `subcategory_profile_moved_to_online_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the subcategory profile's raw buyer mean of moving to online buying | not profiled | not profiled | — | nullable |
| `subcategory_profile_moved_to_online_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the subcategory profile's raw buyer mean of moving to online buying | not profiled | not profiled | — | nullable |
| `subcategory_profile_moved_to_store_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the subcategory profile's raw buyer mean of moving to store buying | not profiled | not profiled | — | nullable |
| `subcategory_profile_moved_to_store_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the subcategory profile's raw buyer mean of moving to store buying | not profiled | not profiled | — | nullable |
| `subcategory_profile_moved_to_store_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the subcategory profile's raw buyer mean of moving to store buying | not profiled | not profiled | — | nullable |
| `subcategory_profile_moved_to_store_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the subcategory profile's raw buyer mean of moving to store buying | not profiled | not profiled | — | nullable |
| `subcategory_profile_trip_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the subcategory profile's raw buyer mean of growth in trips | not profiled | not profiled | — | nullable |
| `subcategory_profile_trip_growth_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the subcategory profile's raw buyer mean of growth in trips | not profiled | not profiled | — | nullable |
| `subcategory_profile_trip_growth_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the subcategory profile's raw buyer mean of growth in trips | not profiled | not profiled | — | nullable |
| `subcategory_profile_trip_growth_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the subcategory profile's raw buyer mean of growth in trips | not profiled | not profiled | — | nullable |
| `subcategory_profile_rebuy_share_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the subcategory profile's share of buyers who buy it again in the outcome window | not profiled | not profiled | — | nullable |
| `subcategory_profile_rebuy_share_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the subcategory profile's share of buyers who buy it again in the outcome window | not profiled | not profiled | — | nullable |
| `subcategory_profile_rebuy_share_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the subcategory profile's share of buyers who buy it again in the outcome window | not profiled | not profiled | — | nullable |
| `subcategory_profile_rebuy_share_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the subcategory profile's share of buyers who buy it again in the outcome window | not profiled | not profiled | — | nullable |
| `subcategory_profile_profiled_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: the subcategory profile's share of spend on entities that have a profile | not profiled | not profiled | — | nullable |
| `super_department_profile_purchase_gap_median_days_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the super department profile's median days between purchase days | not profiled | not profiled | — | nullable |
| `super_department_profile_purchase_gap_median_days_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the super department profile's median days between purchase days | not profiled | not profiled | — | nullable |
| `super_department_profile_purchase_gap_median_days_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the super department profile's median days between purchase days | not profiled | not profiled | — | nullable |
| `super_department_profile_purchase_gap_median_days_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the super department profile's median days between purchase days | not profiled | not profiled | — | nullable |
| `super_department_profile_entered_new_category_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the super department profile's lift in entering a new category, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `super_department_profile_entered_new_category_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the super department profile's lift in entering a new category, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `super_department_profile_entered_new_category_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the super department profile's lift in entering a new category, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `super_department_profile_entered_new_category_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the super department profile's lift in entering a new category, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `super_department_profile_entered_new_department_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the super department profile's lift in entering a new department, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `super_department_profile_entered_new_department_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the super department profile's lift in entering a new department, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `super_department_profile_entered_new_department_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the super department profile's lift in entering a new department, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `super_department_profile_entered_new_department_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the super department profile's lift in entering a new department, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `super_department_profile_future_online_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the super department profile's lift in online spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `super_department_profile_future_online_spend_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the super department profile's lift in online spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `super_department_profile_future_online_spend_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the super department profile's lift in online spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `super_department_profile_future_online_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the super department profile's lift in online spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `super_department_profile_future_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the super department profile's lift in spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `super_department_profile_future_spend_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the super department profile's lift in spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `super_department_profile_future_spend_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the super department profile's lift in spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `super_department_profile_future_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the super department profile's lift in spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `super_department_profile_future_store_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the super department profile's lift in store spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `super_department_profile_future_store_spend_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the super department profile's lift in store spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `super_department_profile_future_store_spend_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the super department profile's lift in store spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `super_department_profile_future_store_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the super department profile's lift in store spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `super_department_profile_stopped_buying_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the super department profile's lift in stopping buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `super_department_profile_stopped_buying_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the super department profile's lift in stopping buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `super_department_profile_stopped_buying_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the super department profile's lift in stopping buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `super_department_profile_stopped_buying_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the super department profile's lift in stopping buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `super_department_profile_new_department_count_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the super department profile's lift in the number of new departments, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `super_department_profile_new_department_count_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the super department profile's lift in the number of new departments, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `super_department_profile_new_department_count_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the super department profile's lift in the number of new departments, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `super_department_profile_new_department_count_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the super department profile's lift in the number of new departments, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `super_department_profile_online_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the super department profile's lift in growth in online spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `super_department_profile_online_growth_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the super department profile's lift in growth in online spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `super_department_profile_online_growth_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the super department profile's lift in growth in online spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `super_department_profile_online_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the super department profile's lift in growth in online spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `super_department_profile_premium_shift_up_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the super department profile's lift in a shift up to premium items, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `super_department_profile_premium_shift_up_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the super department profile's lift in a shift up to premium items, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `super_department_profile_premium_shift_up_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the super department profile's lift in a shift up to premium items, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `super_department_profile_premium_shift_up_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the super department profile's lift in a shift up to premium items, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `super_department_profile_spend_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the super department profile's lift in growth in spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `super_department_profile_spend_growth_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the super department profile's lift in growth in spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `super_department_profile_spend_growth_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the super department profile's lift in growth in spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `super_department_profile_spend_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the super department profile's lift in growth in spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `super_department_profile_moved_to_online_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the super department profile's lift in moving to online buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `super_department_profile_moved_to_online_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the super department profile's lift in moving to online buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `super_department_profile_moved_to_online_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the super department profile's lift in moving to online buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `super_department_profile_moved_to_online_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the super department profile's lift in moving to online buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `super_department_profile_moved_to_store_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the super department profile's lift in moving to store buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `super_department_profile_moved_to_store_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the super department profile's lift in moving to store buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `super_department_profile_moved_to_store_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the super department profile's lift in moving to store buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `super_department_profile_moved_to_store_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the super department profile's lift in moving to store buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `super_department_profile_trip_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the super department profile's lift in growth in trips, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `super_department_profile_trip_growth_lift_shrunk_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the super department profile's lift in growth in trips, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `super_department_profile_trip_growth_lift_shrunk_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the super department profile's lift in growth in trips, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `super_department_profile_trip_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the super department profile's lift in growth in trips, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `super_department_profile_log_buyer_count_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the super department profile's log of the number of buyers | not profiled | not profiled | — | nullable |
| `super_department_low_buyer_count_spend_share` | FLOAT64 | The share of the customer’s spending mapped to super-departments in the 91 days before the cutoff that went to super-departments with fewer than 50 profile buyers, including those without a profile. | not profiled | not profiled | — | nullable |
| `super_department_profile_minimum_buyer_count` | INT64 | The smallest profile buyer count among super-departments the customer bought from in the 91 days before the cutoff, treating a missing profile as zero buyers. | not profiled | not profiled | — | nullable |
| `super_department_profile_penetration_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the super department profile's buyers as a share of customers active in the buyer window | not profiled | not profiled | — | nullable |
| `super_department_profile_penetration_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the super department profile's buyers as a share of customers active in the buyer window | not profiled | not profiled | — | nullable |
| `super_department_profile_penetration_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the super department profile's buyers as a share of customers active in the buyer window | not profiled | not profiled | — | nullable |
| `super_department_profile_penetration_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the super department profile's buyers as a share of customers active in the buyer window | not profiled | not profiled | — | nullable |
| `super_department_profile_price_index_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the super department profile's paid unit price relative to the parent category | not profiled | not profiled | — | nullable |
| `super_department_profile_price_index_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the super department profile's paid unit price relative to the parent category | not profiled | not profiled | — | nullable |
| `super_department_profile_price_index_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the super department profile's paid unit price relative to the parent category | not profiled | not profiled | — | nullable |
| `super_department_profile_price_index_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the super department profile's paid unit price relative to the parent category | not profiled | not profiled | — | nullable |
| `super_department_profile_entered_new_category_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the super department profile's raw buyer mean of entering a new category | not profiled | not profiled | — | nullable |
| `super_department_profile_entered_new_category_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the super department profile's raw buyer mean of entering a new category | not profiled | not profiled | — | nullable |
| `super_department_profile_entered_new_category_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the super department profile's raw buyer mean of entering a new category | not profiled | not profiled | — | nullable |
| `super_department_profile_entered_new_category_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the super department profile's raw buyer mean of entering a new category | not profiled | not profiled | — | nullable |
| `super_department_profile_entered_new_department_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the super department profile's raw buyer mean of entering a new department | not profiled | not profiled | — | nullable |
| `super_department_profile_entered_new_department_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the super department profile's raw buyer mean of entering a new department | not profiled | not profiled | — | nullable |
| `super_department_profile_entered_new_department_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the super department profile's raw buyer mean of entering a new department | not profiled | not profiled | — | nullable |
| `super_department_profile_entered_new_department_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the super department profile's raw buyer mean of entering a new department | not profiled | not profiled | — | nullable |
| `super_department_profile_future_online_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the super department profile's raw buyer mean of online spend in the outcome window | not profiled | not profiled | — | nullable |
| `super_department_profile_future_online_spend_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the super department profile's raw buyer mean of online spend in the outcome window | not profiled | not profiled | — | nullable |
| `super_department_profile_future_online_spend_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the super department profile's raw buyer mean of online spend in the outcome window | not profiled | not profiled | — | nullable |
| `super_department_profile_future_online_spend_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the super department profile's raw buyer mean of online spend in the outcome window | not profiled | not profiled | — | nullable |
| `super_department_profile_future_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the super department profile's raw buyer mean of spend in the outcome window | not profiled | not profiled | — | nullable |
| `super_department_profile_future_spend_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the super department profile's raw buyer mean of spend in the outcome window | not profiled | not profiled | — | nullable |
| `super_department_profile_future_spend_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the super department profile's raw buyer mean of spend in the outcome window | not profiled | not profiled | — | nullable |
| `super_department_profile_future_spend_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the super department profile's raw buyer mean of spend in the outcome window | not profiled | not profiled | — | nullable |
| `super_department_profile_future_store_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the super department profile's raw buyer mean of store spend in the outcome window | not profiled | not profiled | — | nullable |
| `super_department_profile_future_store_spend_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the super department profile's raw buyer mean of store spend in the outcome window | not profiled | not profiled | — | nullable |
| `super_department_profile_future_store_spend_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the super department profile's raw buyer mean of store spend in the outcome window | not profiled | not profiled | — | nullable |
| `super_department_profile_future_store_spend_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the super department profile's raw buyer mean of store spend in the outcome window | not profiled | not profiled | — | nullable |
| `super_department_profile_stopped_buying_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the super department profile's raw buyer mean of stopping buying | not profiled | not profiled | — | nullable |
| `super_department_profile_stopped_buying_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the super department profile's raw buyer mean of stopping buying | not profiled | not profiled | — | nullable |
| `super_department_profile_stopped_buying_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the super department profile's raw buyer mean of stopping buying | not profiled | not profiled | — | nullable |
| `super_department_profile_stopped_buying_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the super department profile's raw buyer mean of stopping buying | not profiled | not profiled | — | nullable |
| `super_department_profile_new_department_count_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the super department profile's raw buyer mean of the number of new departments | not profiled | not profiled | — | nullable |
| `super_department_profile_new_department_count_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the super department profile's raw buyer mean of the number of new departments | not profiled | not profiled | — | nullable |
| `super_department_profile_new_department_count_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the super department profile's raw buyer mean of the number of new departments | not profiled | not profiled | — | nullable |
| `super_department_profile_new_department_count_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the super department profile's raw buyer mean of the number of new departments | not profiled | not profiled | — | nullable |
| `super_department_profile_online_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the super department profile's raw buyer mean of growth in online spend | not profiled | not profiled | — | nullable |
| `super_department_profile_online_growth_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the super department profile's raw buyer mean of growth in online spend | not profiled | not profiled | — | nullable |
| `super_department_profile_online_growth_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the super department profile's raw buyer mean of growth in online spend | not profiled | not profiled | — | nullable |
| `super_department_profile_online_growth_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the super department profile's raw buyer mean of growth in online spend | not profiled | not profiled | — | nullable |
| `super_department_profile_premium_shift_up_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the super department profile's raw buyer mean of a shift up to premium items | not profiled | not profiled | — | nullable |
| `super_department_profile_premium_shift_up_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the super department profile's raw buyer mean of a shift up to premium items | not profiled | not profiled | — | nullable |
| `super_department_profile_premium_shift_up_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the super department profile's raw buyer mean of a shift up to premium items | not profiled | not profiled | — | nullable |
| `super_department_profile_premium_shift_up_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the super department profile's raw buyer mean of a shift up to premium items | not profiled | not profiled | — | nullable |
| `super_department_profile_spend_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the super department profile's raw buyer mean of growth in spend | not profiled | not profiled | — | nullable |
| `super_department_profile_spend_growth_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the super department profile's raw buyer mean of growth in spend | not profiled | not profiled | — | nullable |
| `super_department_profile_spend_growth_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the super department profile's raw buyer mean of growth in spend | not profiled | not profiled | — | nullable |
| `super_department_profile_spend_growth_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the super department profile's raw buyer mean of growth in spend | not profiled | not profiled | — | nullable |
| `super_department_profile_moved_to_online_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the super department profile's raw buyer mean of moving to online buying | not profiled | not profiled | — | nullable |
| `super_department_profile_moved_to_online_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the super department profile's raw buyer mean of moving to online buying | not profiled | not profiled | — | nullable |
| `super_department_profile_moved_to_online_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the super department profile's raw buyer mean of moving to online buying | not profiled | not profiled | — | nullable |
| `super_department_profile_moved_to_online_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the super department profile's raw buyer mean of moving to online buying | not profiled | not profiled | — | nullable |
| `super_department_profile_moved_to_store_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the super department profile's raw buyer mean of moving to store buying | not profiled | not profiled | — | nullable |
| `super_department_profile_moved_to_store_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the super department profile's raw buyer mean of moving to store buying | not profiled | not profiled | — | nullable |
| `super_department_profile_moved_to_store_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the super department profile's raw buyer mean of moving to store buying | not profiled | not profiled | — | nullable |
| `super_department_profile_moved_to_store_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the super department profile's raw buyer mean of moving to store buying | not profiled | not profiled | — | nullable |
| `super_department_profile_trip_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the super department profile's raw buyer mean of growth in trips | not profiled | not profiled | — | nullable |
| `super_department_profile_trip_growth_raw_mean_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the super department profile's raw buyer mean of growth in trips | not profiled | not profiled | — | nullable |
| `super_department_profile_trip_growth_raw_mean_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the super department profile's raw buyer mean of growth in trips | not profiled | not profiled | — | nullable |
| `super_department_profile_trip_growth_raw_mean_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the super department profile's raw buyer mean of growth in trips | not profiled | not profiled | — | nullable |
| `super_department_profile_rebuy_share_bottom_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the bottom 10 percent of the super department profile's share of buyers who buy it again in the outcome window | not profiled | not profiled | — | nullable |
| `super_department_profile_rebuy_share_max_last_91d` | FLOAT64 | For each customer, over the last 91 days: maximum of the super department profile's share of buyers who buy it again in the outcome window | not profiled | not profiled | — | nullable |
| `super_department_profile_rebuy_share_spend_weighted_mean_last_91d` | FLOAT64 | For each customer, over the last 91 days: spend-weighted mean of the super department profile's share of buyers who buy it again in the outcome window | not profiled | not profiled | — | nullable |
| `super_department_profile_rebuy_share_top_10_percent_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: share of spend on entities in the top 10 percent of the super department profile's share of buyers who buy it again in the outcome window | not profiled | not profiled | — | nullable |
| `super_department_profile_profiled_spend_share_last_91d` | FLOAT64 | For each customer, over the last 91 days: the super department profile's share of spend on entities that have a profile | not profiled | not profiled | — | nullable |
| `cut_date` | DATE | Cut date | not profiled | not profiled | — | nullable, partition column |

## Quirks and traps

- Switched off (enabled: false): a copy-only table; the runner never writes it and the migrated table is not replaced.
- Both this table and `customer_own_item_history` have customer rows. Buckets 0-9 only; the locked buckets 10-19 and 160-179 are not read.
- The migrated table has 1311 columns. The old chain also built a version from shuffled twin profiles (`cust_shuf`), which is a noise control and has no folder.
- The two cuts (2026-05-31 and 2026-08-31) were merged into one migrated table and the old tables had no column that tells the cuts apart, so the key alone is not unique in it. Not checked in the migrated table. Until a cut column is confirmed, a reader cannot pick the right cut: a send before 2026-08-31 must not use rows learned from facts up to 2026-08-30.
- The old builders learn from the item profile pool (buckets 120-159) and write the cut and the dates into each generated SQL file, so a new cut needs a new file. The pipeline slice reads buckets 0-9 only and cannot rebuild a pool.
- The old tables carried a table expiry of 2027-05-31. The migrated table keeps whatever expiry it has; this folder does not change it.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `brand_profile_purchase_gap_median_days_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_purchase_gap_median_days_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_purchase_gap_median_days_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_purchase_gap_median_days_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_entered_new_category_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_entered_new_category_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_entered_new_category_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_entered_new_category_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_entered_new_department_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_entered_new_department_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_entered_new_department_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_entered_new_department_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_future_online_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_future_online_spend_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_future_online_spend_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_future_online_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_future_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_future_spend_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_future_spend_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_future_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_future_store_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_future_store_spend_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_future_store_spend_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_future_store_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_stopped_buying_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_stopped_buying_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_stopped_buying_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_stopped_buying_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_new_department_count_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_new_department_count_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_new_department_count_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_new_department_count_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_online_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_online_growth_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_online_growth_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_online_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_premium_shift_up_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_premium_shift_up_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_premium_shift_up_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_premium_shift_up_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_spend_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_spend_growth_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_spend_growth_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_spend_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_moved_to_online_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_moved_to_online_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_moved_to_online_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_moved_to_online_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_moved_to_store_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_moved_to_store_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_moved_to_store_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_moved_to_store_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_trip_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_trip_growth_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_trip_growth_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_trip_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_log_buyer_count_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_low_buyer_count_spend_share` | 12.48 | 3.97 | 0.0 |
| `brand_minimum_buyer_count` | 1 | 3 | 0 |
| `brand_profile_penetration_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_penetration_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_penetration_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_penetration_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_price_index_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_price_index_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_price_index_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_price_index_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_entered_new_category_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_entered_new_category_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_entered_new_category_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_entered_new_category_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_entered_new_department_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_entered_new_department_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_entered_new_department_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_entered_new_department_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_future_online_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_future_online_spend_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_future_online_spend_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_future_online_spend_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_future_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_future_spend_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_future_spend_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_future_spend_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_future_store_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_future_store_spend_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_future_store_spend_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_future_store_spend_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_stopped_buying_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_stopped_buying_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_stopped_buying_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_stopped_buying_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_new_department_count_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_new_department_count_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_new_department_count_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_new_department_count_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_online_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_online_growth_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_online_growth_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_online_growth_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_premium_shift_up_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_premium_shift_up_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_premium_shift_up_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_premium_shift_up_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_spend_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_spend_growth_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_spend_growth_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_spend_growth_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_moved_to_online_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_moved_to_online_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_moved_to_online_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_moved_to_online_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_moved_to_store_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_moved_to_store_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_moved_to_store_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_moved_to_store_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_trip_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_trip_growth_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_trip_growth_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_trip_growth_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_rebuy_share_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_rebuy_share_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_rebuy_share_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_rebuy_share_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_profiled_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_purchase_gap_median_days_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_purchase_gap_median_days_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_purchase_gap_median_days_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_purchase_gap_median_days_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_entered_new_category_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_entered_new_category_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_entered_new_category_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_entered_new_category_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_entered_new_department_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_entered_new_department_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_entered_new_department_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_entered_new_department_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_future_online_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_future_online_spend_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_future_online_spend_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_future_online_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_future_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_future_spend_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_future_spend_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_future_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_future_store_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_future_store_spend_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_future_store_spend_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_future_store_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_stopped_buying_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_stopped_buying_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_stopped_buying_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_stopped_buying_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_new_department_count_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_new_department_count_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_new_department_count_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_new_department_count_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_online_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_online_growth_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_online_growth_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_online_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_premium_shift_up_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_premium_shift_up_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_premium_shift_up_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_premium_shift_up_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_spend_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_spend_growth_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_spend_growth_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_spend_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_moved_to_online_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_moved_to_online_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_moved_to_online_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_moved_to_online_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_moved_to_store_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_moved_to_store_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_moved_to_store_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_moved_to_store_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_trip_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_trip_growth_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_trip_growth_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_trip_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_log_buyer_count_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_low_buyer_count_spend_share` | 12.48 | 3.97 | 0.0 |
| `brand_type_minimum_buyer_count` | 1 | 3 | 0 |
| `brand_type_profile_penetration_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_penetration_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_penetration_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_penetration_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_price_index_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_price_index_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_price_index_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_price_index_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_entered_new_category_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_entered_new_category_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_entered_new_category_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_entered_new_category_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_entered_new_department_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_entered_new_department_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_entered_new_department_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_entered_new_department_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_future_online_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_future_online_spend_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_future_online_spend_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_future_online_spend_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_future_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_future_spend_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_future_spend_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_future_spend_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_future_store_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_future_store_spend_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_future_store_spend_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_future_store_spend_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_stopped_buying_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_stopped_buying_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_stopped_buying_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_stopped_buying_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_new_department_count_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_new_department_count_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_new_department_count_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_new_department_count_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_online_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_online_growth_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_online_growth_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_online_growth_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_premium_shift_up_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_premium_shift_up_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_premium_shift_up_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_premium_shift_up_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_spend_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_spend_growth_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_spend_growth_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_spend_growth_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_moved_to_online_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_moved_to_online_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_moved_to_online_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_moved_to_online_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_moved_to_store_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_moved_to_store_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_moved_to_store_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_moved_to_store_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_trip_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_trip_growth_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_trip_growth_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_trip_growth_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_rebuy_share_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_rebuy_share_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_rebuy_share_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_rebuy_share_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_type_profile_profiled_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `customer_bucket` | 3 | 7 | 0 |
| `category_profile_purchase_gap_median_days_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_purchase_gap_median_days_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_purchase_gap_median_days_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_purchase_gap_median_days_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_entered_new_category_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_entered_new_category_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_entered_new_category_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_entered_new_category_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_entered_new_department_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_entered_new_department_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_entered_new_department_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_entered_new_department_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_future_online_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_future_online_spend_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_future_online_spend_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_future_online_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_future_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_future_spend_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_future_spend_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_future_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_future_store_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_future_store_spend_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_future_store_spend_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_future_store_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_stopped_buying_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_stopped_buying_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_stopped_buying_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_stopped_buying_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_new_department_count_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_new_department_count_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_new_department_count_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_new_department_count_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_online_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_online_growth_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_online_growth_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_online_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_premium_shift_up_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_premium_shift_up_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_premium_shift_up_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_premium_shift_up_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_spend_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_spend_growth_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_spend_growth_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_spend_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_moved_to_online_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_moved_to_online_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_moved_to_online_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_moved_to_online_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_moved_to_store_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_moved_to_store_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_moved_to_store_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_moved_to_store_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_trip_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_trip_growth_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_trip_growth_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_trip_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_log_buyer_count_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_low_buyer_count_spend_share` | 12.48 | 3.97 | 0.0 |
| `category_minimum_buyer_count` | 1 | 3 | 0 |
| `category_profile_penetration_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_penetration_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_penetration_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_penetration_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_price_index_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_price_index_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_price_index_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_price_index_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_entered_new_category_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_entered_new_category_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_entered_new_category_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_entered_new_category_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_entered_new_department_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_entered_new_department_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_entered_new_department_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_entered_new_department_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_future_online_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_future_online_spend_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_future_online_spend_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_future_online_spend_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_future_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_future_spend_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_future_spend_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_future_spend_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_future_store_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_future_store_spend_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_future_store_spend_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_future_store_spend_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_stopped_buying_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_stopped_buying_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_stopped_buying_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_stopped_buying_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_new_department_count_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_new_department_count_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_new_department_count_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_new_department_count_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_online_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_online_growth_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_online_growth_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_online_growth_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_premium_shift_up_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_premium_shift_up_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_premium_shift_up_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_premium_shift_up_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_spend_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_spend_growth_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_spend_growth_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_spend_growth_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_moved_to_online_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_moved_to_online_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_moved_to_online_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_moved_to_online_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_moved_to_store_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_moved_to_store_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_moved_to_store_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_moved_to_store_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_trip_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_trip_growth_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_trip_growth_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_trip_growth_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_rebuy_share_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_rebuy_share_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_rebuy_share_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_rebuy_share_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_profiled_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `department_profile_purchase_gap_median_days_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_purchase_gap_median_days_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_purchase_gap_median_days_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_purchase_gap_median_days_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_entered_new_category_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_entered_new_category_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_entered_new_category_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_entered_new_category_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_entered_new_department_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_entered_new_department_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_entered_new_department_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_entered_new_department_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_future_online_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_future_online_spend_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_future_online_spend_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_future_online_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_future_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_future_spend_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_future_spend_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_future_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_future_store_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_future_store_spend_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_future_store_spend_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_future_store_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_stopped_buying_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_stopped_buying_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_stopped_buying_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_stopped_buying_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_new_department_count_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_new_department_count_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_new_department_count_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_new_department_count_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_online_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_online_growth_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_online_growth_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_online_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_premium_shift_up_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_premium_shift_up_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_premium_shift_up_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_premium_shift_up_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_spend_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_spend_growth_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_spend_growth_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_spend_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_moved_to_online_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_moved_to_online_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_moved_to_online_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_moved_to_online_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_moved_to_store_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_moved_to_store_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_moved_to_store_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_moved_to_store_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_trip_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_trip_growth_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_trip_growth_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_trip_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_log_buyer_count_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_low_buyer_count_spend_share` | 12.48 | 3.97 | 0.0 |
| `department_minimum_buyer_count` | 1 | 3 | 0 |
| `department_profile_penetration_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_penetration_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_penetration_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_penetration_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_price_index_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_price_index_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_price_index_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_price_index_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_entered_new_category_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_entered_new_category_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_entered_new_category_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_entered_new_category_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_entered_new_department_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_entered_new_department_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_entered_new_department_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_entered_new_department_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_future_online_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_future_online_spend_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_future_online_spend_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_future_online_spend_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_future_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_future_spend_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_future_spend_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_future_spend_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_future_store_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_future_store_spend_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_future_store_spend_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_future_store_spend_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_stopped_buying_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_stopped_buying_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_stopped_buying_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_stopped_buying_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_new_department_count_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_new_department_count_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_new_department_count_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_new_department_count_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_online_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_online_growth_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_online_growth_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_online_growth_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_premium_shift_up_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_premium_shift_up_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_premium_shift_up_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_premium_shift_up_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_spend_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_spend_growth_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_spend_growth_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_spend_growth_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_moved_to_online_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_moved_to_online_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_moved_to_online_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_moved_to_online_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_moved_to_store_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_moved_to_store_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_moved_to_store_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_moved_to_store_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_trip_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_trip_growth_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_trip_growth_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_trip_growth_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_rebuy_share_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_rebuy_share_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_rebuy_share_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_rebuy_share_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_profiled_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_purchase_gap_median_days_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_purchase_gap_median_days_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_purchase_gap_median_days_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_purchase_gap_median_days_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_entered_new_category_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_entered_new_category_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_entered_new_category_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_entered_new_category_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_entered_new_department_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_entered_new_department_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_entered_new_department_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_entered_new_department_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_future_online_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_future_online_spend_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_future_online_spend_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_future_online_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_future_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_future_spend_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_future_spend_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_future_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_future_store_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_future_store_spend_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_future_store_spend_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_future_store_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_stopped_buying_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_stopped_buying_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_stopped_buying_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_stopped_buying_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_new_department_count_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_new_department_count_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_new_department_count_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_new_department_count_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_online_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_online_growth_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_online_growth_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_online_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_premium_shift_up_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_premium_shift_up_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_premium_shift_up_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_premium_shift_up_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_spend_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_spend_growth_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_spend_growth_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_spend_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_moved_to_online_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_moved_to_online_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_moved_to_online_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_moved_to_online_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_moved_to_store_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_moved_to_store_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_moved_to_store_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_moved_to_store_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_trip_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_trip_growth_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_trip_growth_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_trip_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_log_buyer_count_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `fine_line_low_sample_count_spend_share` | 12.48 | 3.97 | 0.0 |
| `fine_line_minimum_buyer_count` | 1 | 3 | 0 |
| `fineline_profile_penetration_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_penetration_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_penetration_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_penetration_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_price_index_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_price_index_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_price_index_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_price_index_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_entered_new_category_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_entered_new_category_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_entered_new_category_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_entered_new_category_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_entered_new_department_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_entered_new_department_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_entered_new_department_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_entered_new_department_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_future_online_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_future_online_spend_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_future_online_spend_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_future_online_spend_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_future_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_future_spend_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_future_spend_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_future_spend_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_future_store_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_future_store_spend_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_future_store_spend_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_future_store_spend_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_stopped_buying_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_stopped_buying_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_stopped_buying_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_stopped_buying_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_new_department_count_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_new_department_count_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_new_department_count_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_new_department_count_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_online_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_online_growth_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_online_growth_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_online_growth_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_premium_shift_up_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_premium_shift_up_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_premium_shift_up_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_premium_shift_up_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_spend_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_spend_growth_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_spend_growth_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_spend_growth_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_moved_to_online_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_moved_to_online_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_moved_to_online_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_moved_to_online_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_moved_to_store_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_moved_to_store_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_moved_to_store_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_moved_to_store_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_trip_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_trip_growth_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_trip_growth_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_trip_growth_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_rebuy_share_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_rebuy_share_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_rebuy_share_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_rebuy_share_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `fineline_profile_profiled_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `customer_channel_mix_and_spend_group` | syn_customer_cha_1 | syn_customer_cha_2 | syn_customer_cha_3 |
| `item_profile_purchase_gap_median_days_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_purchase_gap_median_days_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_purchase_gap_median_days_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_purchase_gap_median_days_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_entered_new_category_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_entered_new_category_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_entered_new_category_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_entered_new_category_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_entered_new_department_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_entered_new_department_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_entered_new_department_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_entered_new_department_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_future_online_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_future_online_spend_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_future_online_spend_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_future_online_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_future_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_future_spend_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_future_spend_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_future_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_future_store_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_future_store_spend_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_future_store_spend_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_future_store_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_stopped_buying_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_stopped_buying_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_stopped_buying_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_stopped_buying_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_new_department_count_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_new_department_count_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_new_department_count_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_new_department_count_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_online_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_online_growth_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_online_growth_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_online_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_premium_shift_up_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_premium_shift_up_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_premium_shift_up_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_premium_shift_up_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_spend_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_spend_growth_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_spend_growth_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_spend_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_moved_to_online_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_moved_to_online_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_moved_to_online_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_moved_to_online_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_moved_to_store_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_moved_to_store_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_moved_to_store_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_moved_to_store_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_trip_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_trip_growth_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_trip_growth_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_trip_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_log_buyer_count_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_low_buyer_count_spend_share` | 12.48 | 3.97 | 0.0 |
| `item_minimum_buyer_count` | 1 | 3 | 0 |
| `item_profile_penetration_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_penetration_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_penetration_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_penetration_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_price_index_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_price_index_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_price_index_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_price_index_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_entered_new_category_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_entered_new_category_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_entered_new_category_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_entered_new_category_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_entered_new_department_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_entered_new_department_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_entered_new_department_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_entered_new_department_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_future_online_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_future_online_spend_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_future_online_spend_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_future_online_spend_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_future_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_future_spend_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_future_spend_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_future_spend_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_future_store_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_future_store_spend_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_future_store_spend_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_future_store_spend_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_stopped_buying_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_stopped_buying_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_stopped_buying_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_stopped_buying_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_new_department_count_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_new_department_count_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_new_department_count_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_new_department_count_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_online_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_online_growth_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_online_growth_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_online_growth_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_premium_shift_up_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_premium_shift_up_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_premium_shift_up_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_premium_shift_up_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_spend_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_spend_growth_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_spend_growth_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_spend_growth_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_moved_to_online_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_moved_to_online_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_moved_to_online_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_moved_to_online_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_moved_to_store_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_moved_to_store_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_moved_to_store_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_moved_to_store_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_trip_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_trip_growth_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_trip_growth_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_trip_growth_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_rebuy_share_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_rebuy_share_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_rebuy_share_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_rebuy_share_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_profile_profiled_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_purchase_gap_median_days_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_purchase_gap_median_days_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_purchase_gap_median_days_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_purchase_gap_median_days_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_entered_new_category_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_entered_new_category_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_entered_new_category_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_entered_new_category_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_entered_new_department_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_entered_new_department_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_entered_new_department_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_entered_new_department_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_future_online_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_future_online_spend_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_future_online_spend_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_future_online_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_future_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_future_spend_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_future_spend_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_future_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_future_store_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_future_store_spend_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_future_store_spend_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_future_store_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_stopped_buying_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_stopped_buying_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_stopped_buying_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_stopped_buying_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_new_department_count_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_new_department_count_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_new_department_count_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_new_department_count_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_online_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_online_growth_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_online_growth_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_online_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_premium_shift_up_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_premium_shift_up_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_premium_shift_up_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_premium_shift_up_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_spend_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_spend_growth_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_spend_growth_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_spend_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_moved_to_online_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_moved_to_online_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_moved_to_online_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_moved_to_online_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_moved_to_store_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_moved_to_store_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_moved_to_store_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_moved_to_store_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_trip_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_trip_growth_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_trip_growth_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_trip_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_log_buyer_count_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_channel_low_buyer_count_spend_share` | 12.48 | 3.97 | 0.0 |
| `item_channel_minimum_buyer_count` | 1 | 3 | 0 |
| `item_own_channel_profile_penetration_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_penetration_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_penetration_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_penetration_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_price_index_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_price_index_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_price_index_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_price_index_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_entered_new_category_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_entered_new_category_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_entered_new_category_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_entered_new_category_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_entered_new_department_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_entered_new_department_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_entered_new_department_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_entered_new_department_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_future_online_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_future_online_spend_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_future_online_spend_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_future_online_spend_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_future_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_future_spend_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_future_spend_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_future_spend_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_future_store_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_future_store_spend_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_future_store_spend_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_future_store_spend_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_stopped_buying_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_stopped_buying_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_stopped_buying_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_stopped_buying_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_new_department_count_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_new_department_count_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_new_department_count_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_new_department_count_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_online_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_online_growth_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_online_growth_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_online_growth_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_premium_shift_up_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_premium_shift_up_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_premium_shift_up_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_premium_shift_up_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_spend_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_spend_growth_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_spend_growth_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_spend_growth_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_moved_to_online_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_moved_to_online_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_moved_to_online_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_moved_to_online_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_moved_to_store_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_moved_to_store_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_moved_to_store_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_moved_to_store_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_trip_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_trip_growth_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_trip_growth_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_trip_growth_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_rebuy_share_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_rebuy_share_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_rebuy_share_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_rebuy_share_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `item_own_channel_profile_profiled_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `online_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_purchase_gap_median_days_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_purchase_gap_median_days_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_purchase_gap_median_days_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_purchase_gap_median_days_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_entered_new_category_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_entered_new_category_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_entered_new_category_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_entered_new_category_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_entered_new_department_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_entered_new_department_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_entered_new_department_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_entered_new_department_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_future_online_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_future_online_spend_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_future_online_spend_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_future_online_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_future_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_future_spend_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_future_spend_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_future_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_future_store_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_future_store_spend_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_future_store_spend_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_future_store_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_stopped_buying_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_stopped_buying_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_stopped_buying_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_stopped_buying_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_new_department_count_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_new_department_count_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_new_department_count_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_new_department_count_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_online_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_online_growth_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_online_growth_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_online_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_premium_shift_up_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_premium_shift_up_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_premium_shift_up_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_premium_shift_up_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_spend_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_spend_growth_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_spend_growth_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_spend_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_moved_to_online_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_moved_to_online_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_moved_to_online_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_moved_to_online_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_moved_to_store_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_moved_to_store_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_moved_to_store_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_moved_to_store_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_trip_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_trip_growth_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_trip_growth_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_trip_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_log_buyer_count_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_low_buyer_count_spend_share` | 12.48 | 3.97 | 0.0 |
| `price_tier_minimum_buyer_count` | 1 | 3 | 0 |
| `price_tier_profile_penetration_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_penetration_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_penetration_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_penetration_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_price_index_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_price_index_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_price_index_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_price_index_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_entered_new_category_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_entered_new_category_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_entered_new_category_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_entered_new_category_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_entered_new_department_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_entered_new_department_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_entered_new_department_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_entered_new_department_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_future_online_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_future_online_spend_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_future_online_spend_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_future_online_spend_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_future_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_future_spend_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_future_spend_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_future_spend_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_future_store_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_future_store_spend_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_future_store_spend_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_future_store_spend_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_stopped_buying_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_stopped_buying_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_stopped_buying_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_stopped_buying_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_new_department_count_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_new_department_count_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_new_department_count_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_new_department_count_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_online_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_online_growth_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_online_growth_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_online_growth_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_premium_shift_up_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_premium_shift_up_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_premium_shift_up_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_premium_shift_up_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_spend_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_spend_growth_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_spend_growth_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_spend_growth_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_moved_to_online_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_moved_to_online_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_moved_to_online_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_moved_to_online_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_moved_to_store_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_moved_to_store_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_moved_to_store_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_moved_to_store_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_trip_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_trip_growth_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_trip_growth_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_trip_growth_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_rebuy_share_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_rebuy_share_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_rebuy_share_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_rebuy_share_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_profiled_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_entered_new_category_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_entered_new_department_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_future_online_spend_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_future_spend_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_future_store_spend_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_stopped_buying_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_new_department_count_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_online_growth_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_premium_shift_up_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_spend_growth_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_moved_to_online_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_moved_to_store_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `brand_profile_trip_growth_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_entered_new_category_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_entered_new_department_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_future_online_spend_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_future_spend_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_future_store_spend_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_stopped_buying_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_new_department_count_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_online_growth_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_premium_shift_up_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_spend_growth_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_moved_to_online_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_moved_to_store_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `category_profile_trip_growth_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_entered_new_category_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_entered_new_department_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_future_online_spend_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_future_spend_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_future_store_spend_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_stopped_buying_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_new_department_count_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_online_growth_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_premium_shift_up_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_spend_growth_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_moved_to_online_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_moved_to_store_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `department_profile_trip_growth_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_entered_new_category_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_entered_new_department_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_future_online_spend_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_future_spend_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_future_store_spend_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_stopped_buying_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_new_department_count_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_online_growth_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_premium_shift_up_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_spend_growth_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_moved_to_online_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_moved_to_store_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `price_tier_profile_trip_growth_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_entered_new_category_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_entered_new_department_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_future_online_spend_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_future_spend_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_future_store_spend_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_stopped_buying_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_new_department_count_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_online_growth_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_premium_shift_up_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_spend_growth_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_moved_to_online_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_moved_to_store_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_trip_growth_lift_own_group_last_91d` | 12.48 | 3.97 | 0.0 |
| `spend_last_91d` | 12.48 | 3.97 | 0.0 |
| `store_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_purchase_gap_median_days_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_purchase_gap_median_days_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_purchase_gap_median_days_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_purchase_gap_median_days_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_entered_new_category_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_entered_new_category_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_entered_new_category_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_entered_new_category_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_entered_new_department_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_entered_new_department_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_entered_new_department_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_entered_new_department_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_future_online_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_future_online_spend_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_future_online_spend_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_future_online_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_future_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_future_spend_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_future_spend_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_future_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_future_store_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_future_store_spend_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_future_store_spend_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_future_store_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_stopped_buying_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_stopped_buying_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_stopped_buying_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_stopped_buying_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_new_department_count_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_new_department_count_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_new_department_count_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_new_department_count_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_online_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_online_growth_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_online_growth_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_online_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_premium_shift_up_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_premium_shift_up_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_premium_shift_up_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_premium_shift_up_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_spend_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_spend_growth_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_spend_growth_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_spend_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_moved_to_online_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_moved_to_online_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_moved_to_online_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_moved_to_online_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_moved_to_store_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_moved_to_store_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_moved_to_store_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_moved_to_store_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_trip_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_trip_growth_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_trip_growth_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_trip_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_log_buyer_count_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_low_buyer_count_spend_share` | 12.48 | 3.97 | 0.0 |
| `subcategory_minimum_buyer_count` | 1 | 3 | 0 |
| `subcategory_profile_penetration_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_penetration_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_penetration_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_penetration_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_price_index_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_price_index_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_price_index_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_price_index_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_entered_new_category_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_entered_new_category_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_entered_new_category_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_entered_new_category_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_entered_new_department_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_entered_new_department_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_entered_new_department_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_entered_new_department_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_future_online_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_future_online_spend_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_future_online_spend_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_future_online_spend_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_future_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_future_spend_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_future_spend_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_future_spend_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_future_store_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_future_store_spend_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_future_store_spend_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_future_store_spend_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_stopped_buying_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_stopped_buying_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_stopped_buying_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_stopped_buying_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_new_department_count_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_new_department_count_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_new_department_count_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_new_department_count_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_online_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_online_growth_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_online_growth_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_online_growth_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_premium_shift_up_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_premium_shift_up_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_premium_shift_up_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_premium_shift_up_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_spend_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_spend_growth_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_spend_growth_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_spend_growth_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_moved_to_online_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_moved_to_online_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_moved_to_online_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_moved_to_online_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_moved_to_store_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_moved_to_store_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_moved_to_store_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_moved_to_store_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_trip_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_trip_growth_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_trip_growth_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_trip_growth_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_rebuy_share_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_rebuy_share_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_rebuy_share_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_rebuy_share_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `subcategory_profile_profiled_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_purchase_gap_median_days_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_purchase_gap_median_days_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_purchase_gap_median_days_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_purchase_gap_median_days_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_entered_new_category_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_entered_new_category_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_entered_new_category_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_entered_new_category_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_entered_new_department_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_entered_new_department_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_entered_new_department_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_entered_new_department_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_future_online_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_future_online_spend_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_future_online_spend_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_future_online_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_future_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_future_spend_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_future_spend_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_future_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_future_store_spend_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_future_store_spend_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_future_store_spend_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_future_store_spend_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_stopped_buying_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_stopped_buying_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_stopped_buying_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_stopped_buying_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_new_department_count_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_new_department_count_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_new_department_count_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_new_department_count_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_online_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_online_growth_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_online_growth_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_online_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_premium_shift_up_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_premium_shift_up_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_premium_shift_up_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_premium_shift_up_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_spend_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_spend_growth_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_spend_growth_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_spend_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_moved_to_online_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_moved_to_online_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_moved_to_online_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_moved_to_online_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_moved_to_store_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_moved_to_store_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_moved_to_store_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_moved_to_store_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_trip_growth_lift_shrunk_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_trip_growth_lift_shrunk_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_trip_growth_lift_shrunk_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_trip_growth_lift_shrunk_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_log_buyer_count_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_low_buyer_count_spend_share` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_minimum_buyer_count` | 1 | 3 | 0 |
| `super_department_profile_penetration_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_penetration_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_penetration_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_penetration_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_price_index_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_price_index_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_price_index_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_price_index_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_entered_new_category_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_entered_new_category_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_entered_new_category_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_entered_new_category_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_entered_new_department_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_entered_new_department_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_entered_new_department_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_entered_new_department_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_future_online_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_future_online_spend_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_future_online_spend_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_future_online_spend_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_future_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_future_spend_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_future_spend_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_future_spend_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_future_store_spend_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_future_store_spend_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_future_store_spend_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_future_store_spend_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_stopped_buying_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_stopped_buying_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_stopped_buying_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_stopped_buying_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_new_department_count_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_new_department_count_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_new_department_count_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_new_department_count_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_online_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_online_growth_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_online_growth_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_online_growth_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_premium_shift_up_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_premium_shift_up_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_premium_shift_up_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_premium_shift_up_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_spend_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_spend_growth_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_spend_growth_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_spend_growth_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_moved_to_online_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_moved_to_online_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_moved_to_online_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_moved_to_online_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_moved_to_store_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_moved_to_store_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_moved_to_store_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_moved_to_store_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_trip_growth_raw_mean_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_trip_growth_raw_mean_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_trip_growth_raw_mean_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_trip_growth_raw_mean_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_rebuy_share_bottom_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_rebuy_share_max_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_rebuy_share_spend_weighted_mean_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_rebuy_share_top_10_percent_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `super_department_profile_profiled_spend_share_last_91d` | 12.48 | 3.97 | 0.0 |
| `cut_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |

## Evidence

- TABLES: `f25fdd9c-3b3e-4055-b627-64772fd82835` (dataset metadata query).
- COLUMNS: `b8ce7dd1-4de6-418b-ba8f-eaafc96ba518` (dataset metadata query).
- COLUMN_FIELD_PATHS: `282a95a4-7d4f-4a9c-bbc8-2c763a21b491` (dataset metadata query).
- TABLE_OPTIONS: `851501d4-2bb7-4a37-9b83-bfa45ce54045` (dataset metadata query).
- PARTITIONS: `cf7ff785-fdee-4fba-b2f2-4a8003399f3c` (dataset metadata query).
- VIEWS: `50bc1010-bb2f-4cb5-b58f-12dace6e5651` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
