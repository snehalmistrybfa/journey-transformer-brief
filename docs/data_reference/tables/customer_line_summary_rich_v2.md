# wmt-rev-cdi-prod.campaign_features_level_2.customer_line_summary_rich_v2

- **Logical names:** `customer_line_summary_rich@2`
- **Layer/status:** features.level_2 / migrated_copy_only; BigQuery: **CLONE**.
- **What a row means:** Version 1 of the rich table with one 365-day rule for both halves and honest names for short-window online ratios.
- **Declared grain:** customer_bucket, customer_id, cut_date. This is not a uniqueness test.
- **Partition / cluster:** — / customer_bucket.
- **Coverage:** 2026-05-31 to 2026-08-31, irregular snapshots (2 dates, median 92 days apart) (distinct values of `cut_date`). Gaps: all dates: 2026-05-31, 2026-08-31.
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 35,113,050 rows, 33.6 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/features/level_2/customer_line_summary_rich_v2/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2026-05-31 (column `cut_date`) |
| Last date | 2026-08-31 |
| Cadence | irregular snapshots (2 dates, median 92 days apart) (distinct values of `cut_date`) |
| Gaps | all dates: 2026-05-31, 2026-08-31 |
| Size of the date range | 2 distinct dates; about 3,903,100 rows in buckets 0-9; NULL dates in 0 rows |
| Other date columns | none |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | aggregate query job 13273bfc-1921-44f8-a0ac-3d9b54ff198c, buckets 0-9 only |

## Lineage

BigQuery description: "Per-customer line summary. v1 superseded: frozen version."

- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.cce_f_l0_rich_v2](cce_f_l0_rich_v2.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable |
| `customer_bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable, cluster column 1 |
| `cut_date` | DATE | Cut date | not profiled | not profiled | — | nullable |
| `in_lines_sum` | BOOL | In lines sum | not profiled | not profiled | — | nullable |
| `has_return_and_cancellation_feature_row` | BOOL | Whether this customer and cutoff have a row in the return and cancellation feature source. | not profiled | not profiled | — | nullable |
| `store_spend_total_last_365d` | FLOAT64 | This is the customer's total spending in stores over the last 365 days. | not profiled | not profiled | — | nullable |
| `online_sales_amount_total_last_365d` | FLOAT64 | This is the customer's total online purchase amount during the last 365 days. | not profiled | not profiled | — | nullable |
| `store_known_tender_share_last_365d` | FLOAT64 | This is the share of the customer's in-store tender activity with a recognized payment method over the last 365 days. | not profiled | not profiled | — | nullable |
| `store_payment_rank_1_dollar_share_last_365d` | FLOAT64 | Share of the customer’s positive non-return store spend paid with tender rank 1 in the 365-day window. | not profiled | not profiled | — | nullable |
| `store_payment_rank_2_dollar_share_last_365d` | FLOAT64 | Share of the customer’s positive non-return store spend paid with tender rank 2 in the 365-day window. | not profiled | not profiled | — | nullable |
| `store_payment_rank_3_dollar_share_last_365d` | FLOAT64 | Share of the customer’s positive non-return store spend paid with tender rank 3 in the 365-day window. | not profiled | not profiled | — | nullable |
| `store_payment_rank_4_dollar_share_last_365d` | FLOAT64 | Share of the customer’s positive non-return store spend paid with tender rank 4 in the 365-day window. | not profiled | not profiled | — | nullable |
| `store_payment_rank_5_dollar_share_last_365d` | FLOAT64 | Share of the customer’s positive non-return store spend paid with tender rank 5 in the 365-day window. | not profiled | not profiled | — | nullable |
| `store_payment_rank_6_dollar_share_last_365d` | FLOAT64 | Share of the customer’s positive non-return store spend paid with tender rank 6 in the 365-day window. | not profiled | not profiled | — | nullable |
| `store_payment_rank_7_dollar_share_last_365d` | FLOAT64 | Share of the customer’s positive non-return store spend paid with tender rank 7 in the 365-day window. | not profiled | not profiled | — | nullable |
| `store_payment_rank_8_dollar_share_last_365d` | FLOAT64 | Share of the customer’s positive non-return store spend paid with tender rank 8 in the 365-day window. | not profiled | not profiled | — | nullable |
| `store_payment_rank_9_dollar_share_last_365d` | FLOAT64 | Share of the customer’s positive non-return store spend paid with tender rank 9 in the 365-day window. | not profiled | not profiled | — | nullable |
| `store_payment_rank_10_dollar_share_last_365d` | FLOAT64 | Share of the customer’s positive non-return store spend paid with tender rank 10 in the 365-day window. | not profiled | not profiled | — | nullable |
| `store_tender_other_dollar_share_last_365d` | FLOAT64 | The share of the customer's store tender dollars classified as other over the last 365 days. | not profiled | not profiled | — | nullable |
| `store_known_brand_type_sales_amount_share_last_365d` | FLOAT64 | This measures the share of the customer's in-store sales dollars associated with a known brand type over the last 365 days. | not profiled | not profiled | — | nullable |
| `store_private_label_sales_amount_share_last_365d` | FLOAT64 | This is the share of the customer's in-store purchase dollars spent on private-label items during the last 365 days. | not profiled | not profiled | — | nullable |
| `store_consumables_sales_amount_share_last_365d` | FLOAT64 | This is the share of the customer's in-store spending on consumable items during the last 365 days. | not profiled | not profiled | — | nullable |
| `online_known_tender_share_last_365d` | FLOAT64 | This is the share of the customer's online tender activity with a recognized payment method over the last 365 days. | not profiled | not profiled | — | nullable |
| `online_tender_rank_1_sales_amount_share_last_365d` | FLOAT64 | This is the share of the customer's online sales amount paid using the highest-ranked tender method over the last 365 days. | not profiled | not profiled | — | nullable |
| `online_tender_rank_2_sales_amount_share_last_365d` | FLOAT64 | This is the share of the customer's online sales amount paid using the tender method ranked second over the last 365 days. | not profiled | not profiled | — | nullable |
| `online_tender_rank_3_sales_amount_share_last_365d` | FLOAT64 | This is the share of the customer's online sales amount paid using the tender method ranked third over the last 365 days. | not profiled | not profiled | — | nullable |
| `online_tender_rank_4_sales_amount_share_last_365d` | FLOAT64 | This is the share of the customer's online sales amount paid using the tender method ranked fourth over the last 365 days. | not profiled | not profiled | — | nullable |
| `online_tender_rank_5_sales_amount_share_last_365d` | FLOAT64 | This is the share of the customer's online sales amount paid using the tender method ranked fifth over the last 365 days. | not profiled | not profiled | — | nullable |
| `online_tender_rank_6_sales_amount_share_last_365d` | FLOAT64 | This is the share of the customer's online sales amount paid using the tender method ranked sixth over the last 365 days. | not profiled | not profiled | — | nullable |
| `online_tender_rank_7_sales_amount_share_last_365d` | FLOAT64 | This is the share of the customer's online sales amount paid using the tender method ranked seventh over the last 365 days. | not profiled | not profiled | — | nullable |
| `online_tender_rank_8_sales_amount_share_last_365d` | FLOAT64 | This is the share of the customer's online sales amount paid using the tender method ranked eighth over the last 365 days. | not profiled | not profiled | — | nullable |
| `online_tender_rank_9_sales_amount_share_last_365d` | FLOAT64 | This is the share of the customer's online sales amount paid using the tender method ranked ninth over the last 365 days. | not profiled | not profiled | — | nullable |
| `online_tender_rank_10_sales_amount_share_last_365d` | FLOAT64 | This is the share of the customer's online sales amount paid using the tender method ranked tenth over the last 365 days. | not profiled | not profiled | — | nullable |
| `online_other_tender_sales_amount_share_last_365d` | FLOAT64 | This is the share of the customer's online sales amount paid using tender methods outside the ranked methods over the last 365 days. | not profiled | not profiled | — | nullable |
| `online_known_brand_type_sales_amount_share_last_365d` | FLOAT64 | This measures the share of the customer's online sales dollars associated with a known brand type over the last 365 days. | not profiled | not profiled | — | nullable |
| `online_private_label_sales_amount_share_last_365d` | FLOAT64 | This is the share of the customer's online purchase dollars spent on private-label items during the last 365 days. | not profiled | not profiled | — | nullable |
| `online_consumables_sales_amount_share_last_365d` | FLOAT64 | This is the share of the customer's online spending on consumable items during the last 365 days. | not profiled | not profiled | — | nullable |
| `tender_card_or_walmart_pay_share_last_365d` | FLOAT64 | This is the share of the customer's tender activity using a card or Walmart Pay over the last 365 days. | not profiled | not profiled | — | nullable |
| `store_backfilled_brand_type_sales_amount_share_last_365d` | FLOAT64 | This measures the share of the customer's in-store sales dollars associated with a backfilled brand type over the last 365 days. | not profiled | not profiled | — | nullable |
| `online_known_seller_share_last_365d` | FLOAT64 | This is the share of the customer's online purchases over the last 365 days associated with a known seller. | not profiled | not profiled | — | nullable |
| `online_third_party_sales_amount_share_last_365d` | FLOAT64 | This measures the share of the customer's online sales dollars from third-party items over the last 365 days. | not profiled | not profiled | — | nullable |
| `online_walmart_fulfilled_third_party_sales_amount_share_last_365d` | FLOAT64 | This measures the share of the customer's online sales dollars from third-party items fulfilled by Walmart over the last 365 days. | not profiled | not profiled | — | nullable |
| `online_seller_discount_amount_last_365d` | FLOAT64 | This is the amount of seller discounts associated with the customer's online purchases over the last 365 days. | not profiled | not profiled | — | nullable |
| `online_app_ordering_platform_sales_amount_share` | FLOAT64 | This measures the share of the customer's online sales dollars ordered through an app, with no defined lookback period. | not profiled | not profiled | — | nullable |
| `online_web_ordering_platform_sales_amount_share` | FLOAT64 | This measures the share of the customer's online sales dollars ordered through the web, with no defined lookback period. | not profiled | not profiled | — | nullable |
| `online_unknown_ordering_platform_sales_amount_share` | FLOAT64 | This measures the share of the customer's online sales dollars whose ordering platform is unknown, with no defined lookback period. | not profiled | not profiled | — | nullable |
| `marketing_vehicle_apps_online_dollar_share` | FLOAT64 | This is the share of the customer's online dollars attributed to app-based marketing. | not profiled | not profiled | — | nullable |
| `marketing_vehicle_search_engine_marketing_online_dollar_share` | FLOAT64 | This is the share of the customer's online dollars attributed to search engine marketing. | not profiled | not profiled | — | nullable |
| `marketing_vehicle_organic_online_dollar_share` | FLOAT64 | This is the share of the customer's online dollars attributed to organic marketing. | not profiled | not profiled | — | nullable |
| `online_display_advertising_dollar_spend_share` | FLOAT64 | The share of the customer's online spending attributed to display advertising. | not profiled | not profiled | — | nullable |
| `marketing_vehicle_affiliates_online_dollar_share` | FLOAT64 | This is the share of the customer's online dollars attributed to affiliate marketing. | not profiled | not profiled | — | nullable |
| `marketing_vehicle_search_engine_optimization_online_dollar_share` | FLOAT64 | This is the share of the customer's online dollars attributed to search engine optimization. | not profiled | not profiled | — | nullable |
| `marketing_vehicle_push_notifications_online_dollar_share` | FLOAT64 | This is the share of the customer's online dollars attributed to push notification marketing. | not profiled | not profiled | — | nullable |
| `marketing_vehicle_email_online_dollar_share` | FLOAT64 | This is the share of the customer's online dollars attributed to email marketing. | not profiled | not profiled | — | nullable |
| `marketing_vehicle_social_online_dollar_share` | FLOAT64 | This is the share of the customer's online dollars attributed to social media marketing. | not profiled | not profiled | — | nullable |
| `online_marketing_vehicle_aeo_dollar_share` | FLOAT64 | Share of positive non-return online purchase dollars attributed to marketing vehicle code AEO. | not profiled | not profiled | — | nullable |
| `marketing_vehicle_unknown_online_dollar_share` | FLOAT64 | This is the share of the customer's online dollars attributed to a marketing vehicle that was not identified. | not profiled | not profiled | — | nullable |
| `marketing_vehicle_other_online_dollar_share` | FLOAT64 | This is the share of the customer's online dollars attributed to other marketing vehicles. | not profiled | not profiled | — | nullable |
| `is_walmart_associate_last_365d` | INT64 | This indicates whether the customer was identified as a Walmart associate in the last 365 days. | not profiled | not profiled | — | nullable |
| `store_most_visited_trip_share_last_365d` | FLOAT64 | Share of the customer's store trips made to their most visited store in the 365-day window. | not profiled | not profiled | — | nullable |
| `overall_distinct_stores_visited_count_last_365d` | INT64 | This counts the distinct stores where the customer made purchases during the last 365 days. | not profiled | not profiled | — | nullable |
| `overall_bulk_units_per_trip_last_365d` | FLOAT64 | This measures the customer's average number of bulk units per trip over the last 365 days. | not profiled | not profiled | — | nullable |
| `observed_days_count` | INT64 | This counts the days on which customer activity was observed in the available history. | not profiled | not profiled | — | nullable |
| `is_customer_data_unavailable_last_365d` | BOOL | This indicates whether customer purchase data is unavailable for the last 365 days. | not profiled | not profiled | — | nullable |
| `overall_purchase_orders_count_last_30d` | INT64 | Overall purchase orders count over the last 30 days | not profiled | not profiled | — | nullable |
| `overall_purchase_units_total_last_30d` | FLOAT64 | Overall purchase units total over the last 30 days | not profiled | not profiled | — | nullable |
| `overall_purchase_amount_total_last_30d` | FLOAT64 | Overall purchase amount total over the last 30 days | not profiled | not profiled | — | nullable |
| `overall_purchase_orders_count_last_90d` | INT64 | Overall purchase orders count over the last 90 days | not profiled | not profiled | — | nullable |
| `overall_purchase_units_total_last_90d` | FLOAT64 | Overall purchase units total over the last 90 days | not profiled | not profiled | — | nullable |
| `overall_purchase_amount_total_last_90d` | FLOAT64 | Overall purchase amount total over the last 90 days | not profiled | not profiled | — | nullable |
| `overall_purchase_orders_count_last_180d` | INT64 | Overall purchase orders count over the last 180 days | not profiled | not profiled | — | nullable |
| `overall_purchase_units_total_last_180d` | FLOAT64 | Overall purchase units total over the last 180 days | not profiled | not profiled | — | nullable |
| `overall_purchase_amount_total_last_180d` | FLOAT64 | Overall purchase amount total over the last 180 days | not profiled | not profiled | — | nullable |
| `overall_purchase_orders_count_last_365d` | INT64 | Overall purchase orders count over the last 365 days | not profiled | not profiled | — | nullable |
| `overall_purchase_units_total_last_365d` | FLOAT64 | Overall purchase units total over the last 365 days | not profiled | not profiled | — | nullable |
| `overall_purchase_amount_total_last_365d` | FLOAT64 | Overall purchase amount total over the last 365 days | not profiled | not profiled | — | nullable |
| `overall_purchase_orders_count_to_date` | INT64 | Overall purchase orders count to date | not profiled | not profiled | — | nullable |
| `overall_purchase_units_total_to_date` | FLOAT64 | Overall purchase units total to date | not profiled | not profiled | — | nullable |
| `overall_purchase_amount_total_to_date` | FLOAT64 | Overall purchase amount total to date | not profiled | not profiled | — | nullable |
| `store_purchase_orders_count_last_30d` | INT64 | Store purchase orders count over the last 30 days | not profiled | not profiled | — | nullable |
| `store_purchase_units_total_last_30d` | FLOAT64 | Store purchase units total over the last 30 days | not profiled | not profiled | — | nullable |
| `store_purchase_amount_total_last_30d` | FLOAT64 | Store purchase amount total over the last 30 days | not profiled | not profiled | — | nullable |
| `store_purchase_orders_count_last_90d` | INT64 | Store purchase orders count over the last 90 days | not profiled | not profiled | — | nullable |
| `store_purchase_units_total_last_90d` | FLOAT64 | Store purchase units total over the last 90 days | not profiled | not profiled | — | nullable |
| `store_purchase_amount_total_last_90d` | FLOAT64 | Store purchase amount total over the last 90 days | not profiled | not profiled | — | nullable |
| `store_purchase_orders_count_last_180d` | INT64 | Store purchase orders count over the last 180 days | not profiled | not profiled | — | nullable |
| `store_purchase_units_total_last_180d` | FLOAT64 | Store purchase units total over the last 180 days | not profiled | not profiled | — | nullable |
| `store_purchase_amount_total_last_180d` | FLOAT64 | Store purchase amount total over the last 180 days | not profiled | not profiled | — | nullable |
| `store_purchase_orders_count_last_365d` | INT64 | Store purchase orders count over the last 365 days | not profiled | not profiled | — | nullable |
| `store_purchase_units_total_last_365d` | FLOAT64 | Store purchase units total over the last 365 days | not profiled | not profiled | — | nullable |
| `store_purchase_amount_total_last_365d` | FLOAT64 | Store purchase amount total over the last 365 days | not profiled | not profiled | — | nullable |
| `store_purchase_orders_count_to_date` | INT64 | Store purchase orders count to date | not profiled | not profiled | — | nullable |
| `store_purchase_units_total_to_date` | FLOAT64 | Store purchase units total to date | not profiled | not profiled | — | nullable |
| `store_purchase_amount_total_to_date` | FLOAT64 | Store purchase amount total to date | not profiled | not profiled | — | nullable |
| `online_purchase_orders_count_last_30d` | INT64 | Online purchase orders count over the last 30 days | not profiled | not profiled | — | nullable |
| `online_purchase_units_total_last_30d` | FLOAT64 | Online purchase units total over the last 30 days | not profiled | not profiled | — | nullable |
| `online_purchase_amount_total_last_30d` | FLOAT64 | Online purchase amount total over the last 30 days | not profiled | not profiled | — | nullable |
| `online_purchase_orders_count_last_90d` | INT64 | Online purchase orders count over the last 90 days | not profiled | not profiled | — | nullable |
| `online_purchase_units_total_last_90d` | FLOAT64 | Online purchase units total over the last 90 days | not profiled | not profiled | — | nullable |
| `online_purchase_amount_total_last_90d` | FLOAT64 | Online purchase amount total over the last 90 days | not profiled | not profiled | — | nullable |
| `online_purchase_orders_count_last_180d` | INT64 | Online purchase orders count over the last 180 days | not profiled | not profiled | — | nullable |
| `online_purchase_units_total_last_180d` | FLOAT64 | Online purchase units total over the last 180 days | not profiled | not profiled | — | nullable |
| `online_purchase_amount_total_last_180d` | FLOAT64 | Online purchase amount total over the last 180 days | not profiled | not profiled | — | nullable |
| `online_purchase_orders_count_last_365d` | INT64 | Online purchase orders count over the last 365 days | not profiled | not profiled | — | nullable |
| `online_purchase_units_total_last_365d` | FLOAT64 | Online purchase units total over the last 365 days | not profiled | not profiled | — | nullable |
| `online_purchase_amount_total_last_365d` | FLOAT64 | Online purchase amount total over the last 365 days | not profiled | not profiled | — | nullable |
| `online_purchase_orders_count_to_date` | INT64 | Online purchase orders count to date | not profiled | not profiled | — | nullable |
| `online_purchase_units_total_to_date` | FLOAT64 | Online purchase units total to date | not profiled | not profiled | — | nullable |
| `online_purchase_amount_total_to_date` | FLOAT64 | Online purchase amount total to date | not profiled | not profiled | — | nullable |
| `online_refund_line_count_last_30d` | INT64 | This counts the customer's online refund line events during the last 30 days. | not profiled | not profiled | — | nullable |
| `customer_online_refund_order_count_last_30d` | INT64 | This counts the customer's online orders with refunds during the last 30 days. | not profiled | not profiled | — | nullable |
| `online_order_refund_ratio_last_30d` | FLOAT64 | Distinct online orders with a refund divided by online purchase orders in the same 30-day window. | not profiled | not profiled | — | nullable |
| `overall_canceled_customer_line_count_last_30d` | INT64 | This counts the customer's canceled purchase lines over the last 30 days. | not profiled | not profiled | — | nullable |
| `cancel_customer_order_count_last_30d` | INT64 | This is the number of customer orders associated with cancellations in the last 30 days. | not profiled | not profiled | — | nullable |
| `online_order_customer_cancellation_ratio_last_30d` | FLOAT64 | Distinct online orders with a customer-reason cancellation divided by online purchase orders in the same 30-day window. | not profiled | not profiled | — | nullable |
| `online_operations_cancelled_line_count_last_30d` | INT64 | Number of distinct online order lines cancelled for reasons not classified as customer cancellations in the 30-day window. | not profiled | not profiled | — | nullable |
| `online_cancelled_order_count_last_30d` | INT64 | This counts the customer's online orders with a cancellation during the last 30 days. | not profiled | not profiled | — | nullable |
| `online_order_operations_cancellation_ratio_last_30d` | FLOAT64 | Distinct online orders with a cancellation not classified as a customer reason divided by online purchase orders in the same 30-day window. | not profiled | not profiled | — | nullable |
| `store_return_visit_count_last_30d` | INT64 | The number of store visits associated with the customer's returns in the last 30 days. | not profiled | not profiled | — | nullable |
| `store_return_units_last_30d` | FLOAT64 | The number of units associated with the customer's store returns in the last 30 days. | not profiled | not profiled | — | nullable |
| `store_return_amount_last_30d` | FLOAT64 | The monetary amount associated with the customer's store return events in the last 30 days. | not profiled | not profiled | — | nullable |
| `store_return_visit_concurrent_ratio_last_30d` | FLOAT64 | The concurrent ratio associated with the customer's store return visits over the last 30 days. | not profiled | not profiled | — | nullable |
| `customer_online_refund_line_count_last_90d` | INT64 | This counts the customer's online refund line events during the last 90 days. | not profiled | not profiled | — | nullable |
| `customer_online_refund_order_count_last_90d` | INT64 | This counts the customer's online orders with refunds during the last 90 days. | not profiled | not profiled | — | nullable |
| `online_order_refund_ratio_last_90d` | FLOAT64 | Distinct online orders with a refund divided by online purchase orders in the same 90-day window. | not profiled | not profiled | — | nullable |
| `overall_canceled_customer_line_count_last_90d` | INT64 | This counts the customer's canceled purchase lines over the last 90 days. | not profiled | not profiled | — | nullable |
| `cancel_customer_order_count_last_90d` | INT64 | This is the number of customer orders associated with cancellations in the last 90 days. | not profiled | not profiled | — | nullable |
| `online_order_customer_cancellation_ratio_last_90d` | FLOAT64 | Distinct online orders with a customer-reason cancellation divided by online purchase orders in the same 90-day window. | not profiled | not profiled | — | nullable |
| `online_cancelled_order_line_count_last_90d` | INT64 | This counts the customer's online order lines with a cancellation during the last 90 days. | not profiled | not profiled | — | nullable |
| `online_cancelled_order_count_last_90d` | INT64 | This counts the customer's online orders with a cancellation during the last 90 days. | not profiled | not profiled | — | nullable |
| `online_order_operations_cancellation_ratio_last_90d` | FLOAT64 | Distinct online orders with a cancellation not classified as a customer reason divided by online purchase orders in the same 90-day window. | not profiled | not profiled | — | nullable |
| `store_return_visit_count_last_90d` | INT64 | The number of store visits associated with the customer's returns in the last 90 days. | not profiled | not profiled | — | nullable |
| `store_return_units_last_90d` | FLOAT64 | The number of units associated with the customer's store returns in the last 90 days. | not profiled | not profiled | — | nullable |
| `store_return_amount_last_90d` | FLOAT64 | The monetary amount associated with the customer's store return events in the last 90 days. | not profiled | not profiled | — | nullable |
| `store_return_visit_ratio_concurrent_last_90d` | FLOAT64 | This is a ratio related to the customer's store return visits over the last 90 days, though the exact denominator is unclear. | not profiled | not profiled | — | nullable |
| `online_refund_line_count_last_180d` | INT64 | This counts the customer's online refund line events during the last 180 days. | not profiled | not profiled | — | nullable |
| `customer_online_refund_order_count_last_180d` | INT64 | This counts the customer's online orders with refunds during the last 180 days. | not profiled | not profiled | — | nullable |
| `online_order_refund_ratio_last_180d` | FLOAT64 | Distinct online orders with a refund divided by online purchase orders in the same 180-day window. | not profiled | not profiled | — | nullable |
| `overall_canceled_customer_line_count_last_180d` | INT64 | This counts the customer's canceled purchase lines over the last 180 days. | not profiled | not profiled | — | nullable |
| `cancel_customer_order_count_last_180d` | INT64 | This is the number of customer orders associated with cancellations in the last 180 days. | not profiled | not profiled | — | nullable |
| `online_order_customer_cancellation_ratio_last_180d` | FLOAT64 | Distinct online orders with a customer-reason cancellation divided by online purchase orders in the same 180-day window. | not profiled | not profiled | — | nullable |
| `online_operations_cancelled_line_count_last_180d` | INT64 | Number of distinct online order lines cancelled for reasons not classified as customer cancellations in the 180-day window. | not profiled | not profiled | — | nullable |
| `online_cancelled_order_count_last_180d` | INT64 | This counts the customer's online orders with a cancellation during the last 180 days. | not profiled | not profiled | — | nullable |
| `online_order_operations_cancellation_ratio_last_180d` | FLOAT64 | Distinct online orders with a cancellation not classified as a customer reason divided by online purchase orders in the same 180-day window. | not profiled | not profiled | — | nullable |
| `store_return_visit_count_last_180d` | INT64 | The number of store visits associated with the customer's returns in the last 180 days. | not profiled | not profiled | — | nullable |
| `store_return_units_last_180d` | FLOAT64 | The number of units associated with the customer's store returns in the last 180 days. | not profiled | not profiled | — | nullable |
| `customer_store_return_amount_last_180d` | FLOAT64 | This is the dollar amount associated with the customer's store returns during the last 180 days. | not profiled | not profiled | — | nullable |
| `store_return_visit_concurrent_ratio_last_180d` | FLOAT64 | The concurrent ratio associated with the customer's store return visits over the last 180 days. | not profiled | not profiled | — | nullable |
| `customer_online_refund_line_count_last_365d` | INT64 | This counts the customer's online refund line events during the last 365 days. | not profiled | not profiled | — | nullable |
| `customer_online_refund_order_count_last_365d` | INT64 | This counts the customer's online orders with refunds during the last 365 days. | not profiled | not profiled | — | nullable |
| `customer_online_refunded_order_rate_last_365d` | FLOAT64 | This is the share of the customer's online orders that had refunds during the last 365 days. | not profiled | not profiled | — | nullable |
| `overall_canceled_customer_line_count_last_365d` | INT64 | This counts the customer's canceled purchase lines over the last 365 days. | not profiled | not profiled | — | nullable |
| `cancel_customer_order_count_last_365d` | INT64 | This is the number of customer orders associated with cancellations in the last 365 days. | not profiled | not profiled | — | nullable |
| `cancel_customer_order_rate_last_365d` | FLOAT64 | This is the rate of customer orders associated with cancellations over the last 365 days. | not profiled | not profiled | — | nullable |
| `online_operations_cancelled_line_count_last_365d` | INT64 | Number of distinct online order lines cancelled for reasons not classified as customer cancellations in the 365-day window. | not profiled | not profiled | — | nullable |
| `online_cancelled_order_count_last_365d` | INT64 | This counts the customer's online orders with a cancellation during the last 365 days. | not profiled | not profiled | — | nullable |
| `online_cancelled_order_rate_last_365d` | FLOAT64 | This measures the rate of the customer's online orders with a cancellation during the last 365 days. | not profiled | not profiled | — | nullable |
| `store_return_visit_count_last_365d` | INT64 | The number of store visits associated with the customer's returns in the last 365 days. | not profiled | not profiled | — | nullable |
| `store_return_units_last_365d` | FLOAT64 | The number of units associated with the customer's store returns in the last 365 days. | not profiled | not profiled | — | nullable |
| `store_return_amount_last_365d` | FLOAT64 | The monetary amount associated with the customer's store return events in the last 365 days. | not profiled | not profiled | — | nullable |
| `store_return_visit_concurrent_ratio_last_365d` | FLOAT64 | The concurrent ratio associated with the customer's store return visits over the last 365 days. | not profiled | not profiled | — | nullable |
| `customer_online_refund_line_count_cumulative` | INT64 | This counts the customer's online refund line events cumulatively to date. | not profiled | not profiled | — | nullable |
| `customer_online_refund_order_count_cumulative` | INT64 | This counts the customer's online orders with refunds cumulatively to date. | not profiled | not profiled | — | nullable |
| `customer_online_refunded_order_rate_cumulative` | FLOAT64 | This is the cumulative share of the customer's online orders that had refunds to date. | not profiled | not profiled | — | nullable |
| `cumulative_cancel_customer_line_count` | INT64 | This is the cumulative number of customer order lines canceled up to the data cutoff. | not profiled | not profiled | — | nullable |
| `cumulative_cancel_customer_order_count` | INT64 | This is the cumulative number of customer orders associated with cancellations up to the data cutoff. | not profiled | not profiled | — | nullable |
| `cumulative_cancel_customer_order_rate` | FLOAT64 | This is the cumulative rate of customer orders associated with cancellations up to the data cutoff. | not profiled | not profiled | — | nullable |
| `online_cancelled_order_line_cumulative_count` | INT64 | This counts the customer's online order lines with a cancellation cumulatively to date. | not profiled | not profiled | — | nullable |
| `online_cancelled_order_cumulative_count` | INT64 | This counts the customer's online orders with a cancellation cumulatively to date. | not profiled | not profiled | — | nullable |
| `online_cancelled_order_cumulative_rate` | FLOAT64 | This measures the rate of the customer's online orders with a cancellation cumulatively to date. | not profiled | not profiled | — | nullable |
| `store_return_visit_count_cumulative` | INT64 | The cumulative number of store visits associated with the customer's returns to date. | not profiled | not profiled | — | nullable |
| `store_return_units_cumulative` | FLOAT64 | The cumulative number of units associated with the customer's store returns to date. | not profiled | not profiled | — | nullable |
| `store_return_amount_cumulative` | FLOAT64 | The cumulative monetary amount associated with the customer's store return events to date. | not profiled | not profiled | — | nullable |
| `store_return_visit_ratio_concurrent_cumulative` | FLOAT64 | This is a cumulative ratio related to the customer's store return visits, though the exact denominator is unclear. | not profiled | not profiled | — | nullable |
| `customer_online_refund_line_count_decay_half_life_30d` | FLOAT64 | This is a decayed count of the customer's online refund line events, using a 30-day half-life. | not profiled | not profiled | — | nullable |
| `cancel_customer_line_count_decay_30d` | FLOAT64 | This is the exponentially decayed count of customer order lines canceled, using a 30-day half-life. | not profiled | not profiled | — | nullable |
| `online_cancelled_order_lines_decayed_count_30d` | FLOAT64 | This is an exponentially decayed count of the customer's online order lines with a cancellation, using a 30-day half-life. | not profiled | not profiled | — | nullable |
| `store_return_visit_count_decay_30d` | FLOAT64 | The customer's store return visit count with a 30-day decay half-life. | not profiled | not profiled | — | nullable |
| `customer_online_refund_line_count_decay_half_life_60d` | FLOAT64 | This is a decayed count of the customer's online refund line events, using a 60-day half-life. | not profiled | not profiled | — | nullable |
| `cancel_customer_line_count_decay_60d` | FLOAT64 | This is the exponentially decayed count of customer order lines canceled, using a 60-day half-life. | not profiled | not profiled | — | nullable |
| `online_cancelled_order_lines_decayed_count_60d` | FLOAT64 | This is an exponentially decayed count of the customer's online order lines with a cancellation, using a 60-day half-life. | not profiled | not profiled | — | nullable |
| `store_return_visit_count_decay_60d` | FLOAT64 | The customer's store return visit count with a 60-day decay half-life. | not profiled | not profiled | — | nullable |
| `customer_online_refund_line_count_decay_half_life_90d` | FLOAT64 | This is a decayed count of the customer's online refund line events, using a 90-day half-life. | not profiled | not profiled | — | nullable |
| `cancel_customer_line_count_decay_90d` | FLOAT64 | This is the exponentially decayed count of customer order lines canceled, using a 90-day half-life. | not profiled | not profiled | — | nullable |
| `online_cancelled_order_lines_decayed_count_90d` | FLOAT64 | This is an exponentially decayed count of the customer's online order lines with a cancellation, using a 90-day half-life. | not profiled | not profiled | — | nullable |
| `store_return_visit_count_decay_90d` | FLOAT64 | The customer's store return visit count with a 90-day decay half-life. | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated table is not replaced.
- It inherits the notes of version 1 and of its inputs, including the COIM rewrite issue.
- When history is shorter than 365 days the 42 columns are NULL. The cut 2026-05-31 has 273 days of history (from 2025-09-01), so those columns are NULL for that cut.
- The old table holds buckets 0-9 and 20-99.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `customer_bucket` | 3 | 7 | 0 |
| `cut_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `in_lines_sum` | true | false | false |
| `has_return_and_cancellation_feature_row` | true | false | false |
| `store_spend_total_last_365d` | 12.48 | 3.97 | 0.0 |
| `online_sales_amount_total_last_365d` | 12.48 | 3.97 | 0.0 |
| `store_known_tender_share_last_365d` | 12.48 | 3.97 | 0.0 |
| `store_payment_rank_1_dollar_share_last_365d` | 12.48 | 3.97 | 0.0 |
| `store_payment_rank_2_dollar_share_last_365d` | 12.48 | 3.97 | 0.0 |
| `store_payment_rank_3_dollar_share_last_365d` | 12.48 | 3.97 | 0.0 |
| `store_payment_rank_4_dollar_share_last_365d` | 12.48 | 3.97 | 0.0 |
| `store_payment_rank_5_dollar_share_last_365d` | 12.48 | 3.97 | 0.0 |
| `store_payment_rank_6_dollar_share_last_365d` | 12.48 | 3.97 | 0.0 |
| `store_payment_rank_7_dollar_share_last_365d` | 12.48 | 3.97 | 0.0 |
| `store_payment_rank_8_dollar_share_last_365d` | 12.48 | 3.97 | 0.0 |
| `store_payment_rank_9_dollar_share_last_365d` | 12.48 | 3.97 | 0.0 |
| `store_payment_rank_10_dollar_share_last_365d` | 12.48 | 3.97 | 0.0 |
| `store_tender_other_dollar_share_last_365d` | 12.48 | 3.97 | 0.0 |
| `store_known_brand_type_sales_amount_share_last_365d` | 12.48 | 3.97 | 0.0 |
| `store_private_label_sales_amount_share_last_365d` | 12.48 | 3.97 | 0.0 |
| `store_consumables_sales_amount_share_last_365d` | 12.48 | 3.97 | 0.0 |
| `online_known_tender_share_last_365d` | 12.48 | 3.97 | 0.0 |
| `online_tender_rank_1_sales_amount_share_last_365d` | 12.48 | 3.97 | 0.0 |
| `online_tender_rank_2_sales_amount_share_last_365d` | 12.48 | 3.97 | 0.0 |
| `online_tender_rank_3_sales_amount_share_last_365d` | 12.48 | 3.97 | 0.0 |
| `online_tender_rank_4_sales_amount_share_last_365d` | 12.48 | 3.97 | 0.0 |
| `online_tender_rank_5_sales_amount_share_last_365d` | 12.48 | 3.97 | 0.0 |
| `online_tender_rank_6_sales_amount_share_last_365d` | 12.48 | 3.97 | 0.0 |
| `online_tender_rank_7_sales_amount_share_last_365d` | 12.48 | 3.97 | 0.0 |
| `online_tender_rank_8_sales_amount_share_last_365d` | 12.48 | 3.97 | 0.0 |
| `online_tender_rank_9_sales_amount_share_last_365d` | 12.48 | 3.97 | 0.0 |
| `online_tender_rank_10_sales_amount_share_last_365d` | 12.48 | 3.97 | 0.0 |
| `online_other_tender_sales_amount_share_last_365d` | 12.48 | 3.97 | 0.0 |
| `online_known_brand_type_sales_amount_share_last_365d` | 12.48 | 3.97 | 0.0 |
| `online_private_label_sales_amount_share_last_365d` | 12.48 | 3.97 | 0.0 |
| `online_consumables_sales_amount_share_last_365d` | 12.48 | 3.97 | 0.0 |
| `tender_card_or_walmart_pay_share_last_365d` | 12.48 | 3.97 | 0.0 |
| `store_backfilled_brand_type_sales_amount_share_last_365d` | 12.48 | 3.97 | 0.0 |
| `online_known_seller_share_last_365d` | 12.48 | 3.97 | 0.0 |
| `online_third_party_sales_amount_share_last_365d` | 12.48 | 3.97 | 0.0 |
| `online_walmart_fulfilled_third_party_sales_amount_share_last_365d` | 12.48 | 3.97 | 0.0 |
| `online_seller_discount_amount_last_365d` | 12.48 | 3.97 | 0.0 |
| `online_app_ordering_platform_sales_amount_share` | 12.48 | 3.97 | 0.0 |
| `online_web_ordering_platform_sales_amount_share` | 12.48 | 3.97 | 0.0 |
| `online_unknown_ordering_platform_sales_amount_share` | 12.48 | 3.97 | 0.0 |
| `marketing_vehicle_apps_online_dollar_share` | 12.48 | 3.97 | 0.0 |
| `marketing_vehicle_search_engine_marketing_online_dollar_share` | 12.48 | 3.97 | 0.0 |
| `marketing_vehicle_organic_online_dollar_share` | 12.48 | 3.97 | 0.0 |
| `online_display_advertising_dollar_spend_share` | 12.48 | 3.97 | 0.0 |
| `marketing_vehicle_affiliates_online_dollar_share` | 12.48 | 3.97 | 0.0 |
| `marketing_vehicle_search_engine_optimization_online_dollar_share` | 12.48 | 3.97 | 0.0 |
| `marketing_vehicle_push_notifications_online_dollar_share` | 12.48 | 3.97 | 0.0 |
| `marketing_vehicle_email_online_dollar_share` | 12.48 | 3.97 | 0.0 |
| `marketing_vehicle_social_online_dollar_share` | 12.48 | 3.97 | 0.0 |
| `online_marketing_vehicle_aeo_dollar_share` | 12.48 | 3.97 | 0.0 |
| `marketing_vehicle_unknown_online_dollar_share` | 12.48 | 3.97 | 0.0 |
| `marketing_vehicle_other_online_dollar_share` | 12.48 | 3.97 | 0.0 |
| `is_walmart_associate_last_365d` | 1 | 3 | 0 |
| `store_most_visited_trip_share_last_365d` | 12.48 | 3.97 | 0.0 |
| `overall_distinct_stores_visited_count_last_365d` | 1 | 3 | 0 |
| `overall_bulk_units_per_trip_last_365d` | 12.48 | 3.97 | 0.0 |
| `observed_days_count` | 1 | 3 | 0 |
| `is_customer_data_unavailable_last_365d` | true | false | false |
| `overall_purchase_orders_count_last_30d` | 1 | 3 | 0 |
| `overall_purchase_units_total_last_30d` | 12.48 | 3.97 | 0.0 |
| `overall_purchase_amount_total_last_30d` | 12.48 | 3.97 | 0.0 |
| `overall_purchase_orders_count_last_90d` | 1 | 3 | 0 |
| `overall_purchase_units_total_last_90d` | 12.48 | 3.97 | 0.0 |
| `overall_purchase_amount_total_last_90d` | 12.48 | 3.97 | 0.0 |
| `overall_purchase_orders_count_last_180d` | 1 | 3 | 0 |
| `overall_purchase_units_total_last_180d` | 12.48 | 3.97 | 0.0 |
| `overall_purchase_amount_total_last_180d` | 12.48 | 3.97 | 0.0 |
| `overall_purchase_orders_count_last_365d` | 1 | 3 | 0 |
| `overall_purchase_units_total_last_365d` | 12.48 | 3.97 | 0.0 |
| `overall_purchase_amount_total_last_365d` | 12.48 | 3.97 | 0.0 |
| `overall_purchase_orders_count_to_date` | 1 | 3 | 0 |
| `overall_purchase_units_total_to_date` | 12.48 | 3.97 | 0.0 |
| `overall_purchase_amount_total_to_date` | 12.48 | 3.97 | 0.0 |
| `store_purchase_orders_count_last_30d` | 1 | 3 | 0 |
| `store_purchase_units_total_last_30d` | 12.48 | 3.97 | 0.0 |
| `store_purchase_amount_total_last_30d` | 12.48 | 3.97 | 0.0 |
| `store_purchase_orders_count_last_90d` | 1 | 3 | 0 |
| `store_purchase_units_total_last_90d` | 12.48 | 3.97 | 0.0 |
| `store_purchase_amount_total_last_90d` | 12.48 | 3.97 | 0.0 |
| `store_purchase_orders_count_last_180d` | 1 | 3 | 0 |
| `store_purchase_units_total_last_180d` | 12.48 | 3.97 | 0.0 |
| `store_purchase_amount_total_last_180d` | 12.48 | 3.97 | 0.0 |
| `store_purchase_orders_count_last_365d` | 1 | 3 | 0 |
| `store_purchase_units_total_last_365d` | 12.48 | 3.97 | 0.0 |
| `store_purchase_amount_total_last_365d` | 12.48 | 3.97 | 0.0 |
| `store_purchase_orders_count_to_date` | 1 | 3 | 0 |
| `store_purchase_units_total_to_date` | 12.48 | 3.97 | 0.0 |
| `store_purchase_amount_total_to_date` | 12.48 | 3.97 | 0.0 |
| `online_purchase_orders_count_last_30d` | 1 | 3 | 0 |
| `online_purchase_units_total_last_30d` | 12.48 | 3.97 | 0.0 |
| `online_purchase_amount_total_last_30d` | 12.48 | 3.97 | 0.0 |
| `online_purchase_orders_count_last_90d` | 1 | 3 | 0 |
| `online_purchase_units_total_last_90d` | 12.48 | 3.97 | 0.0 |
| `online_purchase_amount_total_last_90d` | 12.48 | 3.97 | 0.0 |
| `online_purchase_orders_count_last_180d` | 1 | 3 | 0 |
| `online_purchase_units_total_last_180d` | 12.48 | 3.97 | 0.0 |
| `online_purchase_amount_total_last_180d` | 12.48 | 3.97 | 0.0 |
| `online_purchase_orders_count_last_365d` | 1 | 3 | 0 |
| `online_purchase_units_total_last_365d` | 12.48 | 3.97 | 0.0 |
| `online_purchase_amount_total_last_365d` | 12.48 | 3.97 | 0.0 |
| `online_purchase_orders_count_to_date` | 1 | 3 | 0 |
| `online_purchase_units_total_to_date` | 12.48 | 3.97 | 0.0 |
| `online_purchase_amount_total_to_date` | 12.48 | 3.97 | 0.0 |
| `online_refund_line_count_last_30d` | 1 | 3 | 0 |
| `customer_online_refund_order_count_last_30d` | 1 | 3 | 0 |
| `online_order_refund_ratio_last_30d` | 12.48 | 3.97 | 0.0 |
| `overall_canceled_customer_line_count_last_30d` | 1 | 3 | 0 |
| `cancel_customer_order_count_last_30d` | 1 | 3 | 0 |
| `online_order_customer_cancellation_ratio_last_30d` | 12.48 | 3.97 | 0.0 |
| `online_operations_cancelled_line_count_last_30d` | 1 | 3 | 0 |
| `online_cancelled_order_count_last_30d` | 1 | 3 | 0 |
| `online_order_operations_cancellation_ratio_last_30d` | 12.48 | 3.97 | 0.0 |
| `store_return_visit_count_last_30d` | 1 | 3 | 0 |
| `store_return_units_last_30d` | 12.48 | 3.97 | 0.0 |
| `store_return_amount_last_30d` | 12.48 | 3.97 | 0.0 |
| `store_return_visit_concurrent_ratio_last_30d` | 12.48 | 3.97 | 0.0 |
| `customer_online_refund_line_count_last_90d` | 1 | 3 | 0 |
| `customer_online_refund_order_count_last_90d` | 1 | 3 | 0 |
| `online_order_refund_ratio_last_90d` | 12.48 | 3.97 | 0.0 |
| `overall_canceled_customer_line_count_last_90d` | 1 | 3 | 0 |
| `cancel_customer_order_count_last_90d` | 1 | 3 | 0 |
| `online_order_customer_cancellation_ratio_last_90d` | 12.48 | 3.97 | 0.0 |
| `online_cancelled_order_line_count_last_90d` | 1 | 3 | 0 |
| `online_cancelled_order_count_last_90d` | 1 | 3 | 0 |
| `online_order_operations_cancellation_ratio_last_90d` | 12.48 | 3.97 | 0.0 |
| `store_return_visit_count_last_90d` | 1 | 3 | 0 |
| `store_return_units_last_90d` | 12.48 | 3.97 | 0.0 |
| `store_return_amount_last_90d` | 12.48 | 3.97 | 0.0 |
| `store_return_visit_ratio_concurrent_last_90d` | 12.48 | 3.97 | 0.0 |
| `online_refund_line_count_last_180d` | 1 | 3 | 0 |
| `customer_online_refund_order_count_last_180d` | 1 | 3 | 0 |
| `online_order_refund_ratio_last_180d` | 12.48 | 3.97 | 0.0 |
| `overall_canceled_customer_line_count_last_180d` | 1 | 3 | 0 |
| `cancel_customer_order_count_last_180d` | 1 | 3 | 0 |
| `online_order_customer_cancellation_ratio_last_180d` | 12.48 | 3.97 | 0.0 |
| `online_operations_cancelled_line_count_last_180d` | 1 | 3 | 0 |
| `online_cancelled_order_count_last_180d` | 1 | 3 | 0 |
| `online_order_operations_cancellation_ratio_last_180d` | 12.48 | 3.97 | 0.0 |
| `store_return_visit_count_last_180d` | 1 | 3 | 0 |
| `store_return_units_last_180d` | 12.48 | 3.97 | 0.0 |
| `customer_store_return_amount_last_180d` | 12.48 | 3.97 | 0.0 |
| `store_return_visit_concurrent_ratio_last_180d` | 12.48 | 3.97 | 0.0 |
| `customer_online_refund_line_count_last_365d` | 1 | 3 | 0 |
| `customer_online_refund_order_count_last_365d` | 1 | 3 | 0 |
| `customer_online_refunded_order_rate_last_365d` | 12.48 | 3.97 | 0.0 |
| `overall_canceled_customer_line_count_last_365d` | 1 | 3 | 0 |
| `cancel_customer_order_count_last_365d` | 1 | 3 | 0 |
| `cancel_customer_order_rate_last_365d` | 12.48 | 3.97 | 0.0 |
| `online_operations_cancelled_line_count_last_365d` | 1 | 3 | 0 |
| `online_cancelled_order_count_last_365d` | 1 | 3 | 0 |
| `online_cancelled_order_rate_last_365d` | 12.48 | 3.97 | 0.0 |
| `store_return_visit_count_last_365d` | 1 | 3 | 0 |
| `store_return_units_last_365d` | 12.48 | 3.97 | 0.0 |
| `store_return_amount_last_365d` | 12.48 | 3.97 | 0.0 |
| `store_return_visit_concurrent_ratio_last_365d` | 12.48 | 3.97 | 0.0 |
| `customer_online_refund_line_count_cumulative` | 1 | 3 | 0 |
| `customer_online_refund_order_count_cumulative` | 1 | 3 | 0 |
| `customer_online_refunded_order_rate_cumulative` | 12.48 | 3.97 | 0.0 |
| `cumulative_cancel_customer_line_count` | 1 | 3 | 0 |
| `cumulative_cancel_customer_order_count` | 1 | 3 | 0 |
| `cumulative_cancel_customer_order_rate` | 12.48 | 3.97 | 0.0 |
| `online_cancelled_order_line_cumulative_count` | 1 | 3 | 0 |
| `online_cancelled_order_cumulative_count` | 1 | 3 | 0 |
| `online_cancelled_order_cumulative_rate` | 12.48 | 3.97 | 0.0 |
| `store_return_visit_count_cumulative` | 1 | 3 | 0 |
| `store_return_units_cumulative` | 12.48 | 3.97 | 0.0 |
| `store_return_amount_cumulative` | 12.48 | 3.97 | 0.0 |
| `store_return_visit_ratio_concurrent_cumulative` | 12.48 | 3.97 | 0.0 |
| `customer_online_refund_line_count_decay_half_life_30d` | 12.48 | 3.97 | 0.0 |
| `cancel_customer_line_count_decay_30d` | 12.48 | 3.97 | 0.0 |
| `online_cancelled_order_lines_decayed_count_30d` | 12.48 | 3.97 | 0.0 |
| `store_return_visit_count_decay_30d` | 12.48 | 3.97 | 0.0 |
| `customer_online_refund_line_count_decay_half_life_60d` | 12.48 | 3.97 | 0.0 |
| `cancel_customer_line_count_decay_60d` | 12.48 | 3.97 | 0.0 |
| `online_cancelled_order_lines_decayed_count_60d` | 12.48 | 3.97 | 0.0 |
| `store_return_visit_count_decay_60d` | 12.48 | 3.97 | 0.0 |
| `customer_online_refund_line_count_decay_half_life_90d` | 12.48 | 3.97 | 0.0 |
| `cancel_customer_line_count_decay_90d` | 12.48 | 3.97 | 0.0 |
| `online_cancelled_order_lines_decayed_count_90d` | 12.48 | 3.97 | 0.0 |
| `store_return_visit_count_decay_90d` | 12.48 | 3.97 | 0.0 |

## Evidence

- TABLES: `f25fdd9c-3b3e-4055-b627-64772fd82835` (dataset metadata query).
- COLUMNS: `b8ce7dd1-4de6-418b-ba8f-eaafc96ba518` (dataset metadata query).
- COLUMN_FIELD_PATHS: `282a95a4-7d4f-4a9c-bbc8-2c763a21b491` (dataset metadata query).
- TABLE_OPTIONS: `851501d4-2bb7-4a37-9b83-bfa45ce54045` (dataset metadata query).
- PARTITIONS: `cf7ff785-fdee-4fba-b2f2-4a8003399f3c` (dataset metadata query).
- VIEWS: `50bc1010-bb2f-4cb5-b58f-12dace6e5651` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
