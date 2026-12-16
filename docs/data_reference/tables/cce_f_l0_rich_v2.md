# wmt-rev-cdi-prod.persona_labeling_campaign.cce_f_l0_rich_v2

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2026-05-31 to 2026-08-31, irregular snapshots (2 dates, median 92 days apart) (distinct values of `cut_date`). Gaps: all dates: 2026-05-31, 2026-08-31.
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 35,113,050 rows, 33.6 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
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
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-12-12 |
| Last changed in BigQuery | 2026-12-12 |
| Evidence | aggregate query job da35d476-3818-4503-9e7a-0db3b2b64f87, buckets 0-9 only |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_features_level_2.customer_line_summary_rich_v2](customer_line_summary_rich_v2.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `cust_uniq_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable |
| `bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable, cluster column 1 |
| `cut_date` | DATE | Cut date | not profiled | not profiled | — | nullable |
| `in_lines_sum` | BOOL | In lines sum | not profiled | not profiled | — | nullable |
| `in_rtn_cncl` | BOOL | Whether this customer and cutoff have a row in the return and cancellation feature source. | not profiled | not profiled | — | nullable |
| `g_store_spend_365d` | FLOAT64 | This is the customer's total spending in stores over the last 365 days. | not profiled | not profiled | — | nullable |
| `g_online_spend_365d` | FLOAT64 | This is the customer's total online purchase amount during the last 365 days. | not profiled | not profiled | — | nullable |
| `g_tender_known_share_store_365d` | FLOAT64 | This is the share of the customer's in-store tender activity with a recognized payment method over the last 365 days. | not profiled | not profiled | — | nullable |
| `g_tender_store_r1_dlr_share_365d` | FLOAT64 | Share of the customer’s positive non-return store spend paid with tender rank 1 in the 365-day window. | not profiled | not profiled | — | nullable |
| `g_tender_store_r2_dlr_share_365d` | FLOAT64 | Share of the customer’s positive non-return store spend paid with tender rank 2 in the 365-day window. | not profiled | not profiled | — | nullable |
| `g_tender_store_r3_dlr_share_365d` | FLOAT64 | Share of the customer’s positive non-return store spend paid with tender rank 3 in the 365-day window. | not profiled | not profiled | — | nullable |
| `g_tender_store_r4_dlr_share_365d` | FLOAT64 | Share of the customer’s positive non-return store spend paid with tender rank 4 in the 365-day window. | not profiled | not profiled | — | nullable |
| `g_tender_store_r5_dlr_share_365d` | FLOAT64 | Share of the customer’s positive non-return store spend paid with tender rank 5 in the 365-day window. | not profiled | not profiled | — | nullable |
| `g_tender_store_r6_dlr_share_365d` | FLOAT64 | Share of the customer’s positive non-return store spend paid with tender rank 6 in the 365-day window. | not profiled | not profiled | — | nullable |
| `g_tender_store_r7_dlr_share_365d` | FLOAT64 | Share of the customer’s positive non-return store spend paid with tender rank 7 in the 365-day window. | not profiled | not profiled | — | nullable |
| `g_tender_store_r8_dlr_share_365d` | FLOAT64 | Share of the customer’s positive non-return store spend paid with tender rank 8 in the 365-day window. | not profiled | not profiled | — | nullable |
| `g_tender_store_r9_dlr_share_365d` | FLOAT64 | Share of the customer’s positive non-return store spend paid with tender rank 9 in the 365-day window. | not profiled | not profiled | — | nullable |
| `g_tender_store_r10_dlr_share_365d` | FLOAT64 | Share of the customer’s positive non-return store spend paid with tender rank 10 in the 365-day window. | not profiled | not profiled | — | nullable |
| `g_tender_store_other_dlr_share_365d` | FLOAT64 | The share of the customer's store tender dollars classified as other over the last 365 days. | not profiled | not profiled | — | nullable |
| `g_brand_type_known_share_store_365d` | FLOAT64 | This measures the share of the customer's in-store sales dollars associated with a known brand type over the last 365 days. | not profiled | not profiled | — | nullable |
| `g_pl_dlr_share_store_365d` | FLOAT64 | This is the share of the customer's in-store purchase dollars spent on private-label items during the last 365 days. | not profiled | not profiled | — | nullable |
| `g_cnsmbl_dlr_share_store_365d` | FLOAT64 | This is the share of the customer's in-store spending on consumable items during the last 365 days. | not profiled | not profiled | — | nullable |
| `g_tender_known_share_online_365d` | FLOAT64 | This is the share of the customer's online tender activity with a recognized payment method over the last 365 days. | not profiled | not profiled | — | nullable |
| `g_tender_online_r1_dlr_share_365d` | FLOAT64 | This is the share of the customer's online sales amount paid using the highest-ranked tender method over the last 365 days. | not profiled | not profiled | — | nullable |
| `g_tender_online_r2_dlr_share_365d` | FLOAT64 | This is the share of the customer's online sales amount paid using the tender method ranked second over the last 365 days. | not profiled | not profiled | — | nullable |
| `g_tender_online_r3_dlr_share_365d` | FLOAT64 | This is the share of the customer's online sales amount paid using the tender method ranked third over the last 365 days. | not profiled | not profiled | — | nullable |
| `g_tender_online_r4_dlr_share_365d` | FLOAT64 | This is the share of the customer's online sales amount paid using the tender method ranked fourth over the last 365 days. | not profiled | not profiled | — | nullable |
| `g_tender_online_r5_dlr_share_365d` | FLOAT64 | This is the share of the customer's online sales amount paid using the tender method ranked fifth over the last 365 days. | not profiled | not profiled | — | nullable |
| `g_tender_online_r6_dlr_share_365d` | FLOAT64 | This is the share of the customer's online sales amount paid using the tender method ranked sixth over the last 365 days. | not profiled | not profiled | — | nullable |
| `g_tender_online_r7_dlr_share_365d` | FLOAT64 | This is the share of the customer's online sales amount paid using the tender method ranked seventh over the last 365 days. | not profiled | not profiled | — | nullable |
| `g_tender_online_r8_dlr_share_365d` | FLOAT64 | This is the share of the customer's online sales amount paid using the tender method ranked eighth over the last 365 days. | not profiled | not profiled | — | nullable |
| `g_tender_online_r9_dlr_share_365d` | FLOAT64 | This is the share of the customer's online sales amount paid using the tender method ranked ninth over the last 365 days. | not profiled | not profiled | — | nullable |
| `g_tender_online_r10_dlr_share_365d` | FLOAT64 | This is the share of the customer's online sales amount paid using the tender method ranked tenth over the last 365 days. | not profiled | not profiled | — | nullable |
| `g_tender_online_other_dlr_share_365d` | FLOAT64 | This is the share of the customer's online sales amount paid using tender methods outside the ranked methods over the last 365 days. | not profiled | not profiled | — | nullable |
| `g_brand_type_known_share_online_365d` | FLOAT64 | This measures the share of the customer's online sales dollars associated with a known brand type over the last 365 days. | not profiled | not profiled | — | nullable |
| `g_pl_dlr_share_online_365d` | FLOAT64 | This is the share of the customer's online purchase dollars spent on private-label items during the last 365 days. | not profiled | not profiled | — | nullable |
| `g_cnsmbl_dlr_share_online_365d` | FLOAT64 | This is the share of the customer's online spending on consumable items during the last 365 days. | not profiled | not profiled | — | nullable |
| `g_tender_card_or_wpay_share_365d` | FLOAT64 | This is the share of the customer's tender activity using a card or Walmart Pay over the last 365 days. | not profiled | not profiled | — | nullable |
| `g_brand_type_backfilled_share_store_365d` | FLOAT64 | This measures the share of the customer's in-store sales dollars associated with a backfilled brand type over the last 365 days. | not profiled | not profiled | — | nullable |
| `g_seller_known_share_online_365d` | FLOAT64 | This is the share of the customer's online purchases over the last 365 days associated with a known seller. | not profiled | not profiled | — | nullable |
| `g_3p_dlr_share_online_365d` | FLOAT64 | This measures the share of the customer's online sales dollars from third-party items over the last 365 days. | not profiled | not profiled | — | nullable |
| `g_3p_wfs_dlr_share_online_365d` | FLOAT64 | This measures the share of the customer's online sales dollars from third-party items fulfilled by Walmart over the last 365 days. | not profiled | not profiled | — | nullable |
| `g_seller_disc_amt_online_365d` | FLOAT64 | This is the amount of seller discounts associated with the customer's online purchases over the last 365 days. | not profiled | not profiled | — | nullable |
| `g_app_app_dlr_share_online` | FLOAT64 | This measures the share of the customer's online sales dollars ordered through an app, with no defined lookback period. | not profiled | not profiled | — | nullable |
| `g_app_web_dlr_share_online` | FLOAT64 | This measures the share of the customer's online sales dollars ordered through the web, with no defined lookback period. | not profiled | not profiled | — | nullable |
| `g_app_unknown_dlr_share_online` | FLOAT64 | This measures the share of the customer's online sales dollars whose ordering platform is unknown, with no defined lookback period. | not profiled | not profiled | — | nullable |
| `g_mktveh_apps_dlr_share_online` | FLOAT64 | This is the share of the customer's online dollars attributed to app-based marketing. | not profiled | not profiled | — | nullable |
| `g_mktveh_sem_dlr_share_online` | FLOAT64 | This is the share of the customer's online dollars attributed to search engine marketing. | not profiled | not profiled | — | nullable |
| `g_mktveh_organic_dlr_share_online` | FLOAT64 | This is the share of the customer's online dollars attributed to organic marketing. | not profiled | not profiled | — | nullable |
| `g_mktveh_displayads_dlr_share_online` | FLOAT64 | The share of the customer's online spending attributed to display advertising. | not profiled | not profiled | — | nullable |
| `g_mktveh_affiliates_dlr_share_online` | FLOAT64 | This is the share of the customer's online dollars attributed to affiliate marketing. | not profiled | not profiled | — | nullable |
| `g_mktveh_seo_dlr_share_online` | FLOAT64 | This is the share of the customer's online dollars attributed to search engine optimization. | not profiled | not profiled | — | nullable |
| `g_mktveh_push_dlr_share_online` | FLOAT64 | This is the share of the customer's online dollars attributed to push notification marketing. | not profiled | not profiled | — | nullable |
| `g_mktveh_email_dlr_share_online` | FLOAT64 | This is the share of the customer's online dollars attributed to email marketing. | not profiled | not profiled | — | nullable |
| `g_mktveh_social_dlr_share_online` | FLOAT64 | This is the share of the customer's online dollars attributed to social media marketing. | not profiled | not profiled | — | nullable |
| `g_mktveh_aeo_dlr_share_online` | FLOAT64 | Share of positive non-return online purchase dollars attributed to marketing vehicle code AEO. | not profiled | not profiled | — | nullable |
| `g_mktveh_unknown_dlr_share_online` | FLOAT64 | This is the share of the customer's online dollars attributed to a marketing vehicle that was not identified. | not profiled | not profiled | — | nullable |
| `g_mktveh_other_dlr_share_online` | FLOAT64 | This is the share of the customer's online dollars attributed to other marketing vehicles. | not profiled | not profiled | — | nullable |
| `g_associate_flag_365d` | INT64 | This indicates whether the customer was identified as a Walmart associate in the last 365 days. | not profiled | not profiled | — | nullable |
| `g_store_id_consistency_365d` | FLOAT64 | Share of the customer's store trips made to their most visited store in the 365-day window. | not profiled | not profiled | — | nullable |
| `g_n_stores_365d` | INT64 | This counts the distinct stores where the customer made purchases during the last 365 days. | not profiled | not profiled | — | nullable |
| `g_bulk_units_per_trip_365d` | FLOAT64 | This measures the customer's average number of bulk units per trip over the last 365 days. | not profiled | not profiled | — | nullable |
| `g_obs_days` | INT64 | This counts the days on which customer activity was observed in the available history. | not profiled | not profiled | — | nullable |
| `g_nodata_365d` | BOOL | This indicates whether customer purchase data is unavailable for the last 365 days. | not profiled | not profiled | — | nullable |
| `g_buy_order_cnt_all_30d` | INT64 | Overall purchase orders count over the last 30 days | not profiled | not profiled | — | nullable |
| `g_buy_units_all_30d` | FLOAT64 | Overall purchase units total over the last 30 days | not profiled | not profiled | — | nullable |
| `g_buy_amt_all_30d` | FLOAT64 | Overall purchase amount total over the last 30 days | not profiled | not profiled | — | nullable |
| `g_buy_order_cnt_all_90d` | INT64 | Overall purchase orders count over the last 90 days | not profiled | not profiled | — | nullable |
| `g_buy_units_all_90d` | FLOAT64 | Overall purchase units total over the last 90 days | not profiled | not profiled | — | nullable |
| `g_buy_amt_all_90d` | FLOAT64 | Overall purchase amount total over the last 90 days | not profiled | not profiled | — | nullable |
| `g_buy_order_cnt_all_180d` | INT64 | Overall purchase orders count over the last 180 days | not profiled | not profiled | — | nullable |
| `g_buy_units_all_180d` | FLOAT64 | Overall purchase units total over the last 180 days | not profiled | not profiled | — | nullable |
| `g_buy_amt_all_180d` | FLOAT64 | Overall purchase amount total over the last 180 days | not profiled | not profiled | — | nullable |
| `g_buy_order_cnt_all_365d` | INT64 | Overall purchase orders count over the last 365 days | not profiled | not profiled | — | nullable |
| `g_buy_units_all_365d` | FLOAT64 | Overall purchase units total over the last 365 days | not profiled | not profiled | — | nullable |
| `g_buy_amt_all_365d` | FLOAT64 | Overall purchase amount total over the last 365 days | not profiled | not profiled | — | nullable |
| `g_buy_order_cnt_all_cum` | INT64 | Overall purchase orders count to date | not profiled | not profiled | — | nullable |
| `g_buy_units_all_cum` | FLOAT64 | Overall purchase units total to date | not profiled | not profiled | — | nullable |
| `g_buy_amt_all_cum` | FLOAT64 | Overall purchase amount total to date | not profiled | not profiled | — | nullable |
| `g_buy_order_cnt_store_30d` | INT64 | Store purchase orders count over the last 30 days | not profiled | not profiled | — | nullable |
| `g_buy_units_store_30d` | FLOAT64 | Store purchase units total over the last 30 days | not profiled | not profiled | — | nullable |
| `g_buy_amt_store_30d` | FLOAT64 | Store purchase amount total over the last 30 days | not profiled | not profiled | — | nullable |
| `g_buy_order_cnt_store_90d` | INT64 | Store purchase orders count over the last 90 days | not profiled | not profiled | — | nullable |
| `g_buy_units_store_90d` | FLOAT64 | Store purchase units total over the last 90 days | not profiled | not profiled | — | nullable |
| `g_buy_amt_store_90d` | FLOAT64 | Store purchase amount total over the last 90 days | not profiled | not profiled | — | nullable |
| `g_buy_order_cnt_store_180d` | INT64 | Store purchase orders count over the last 180 days | not profiled | not profiled | — | nullable |
| `g_buy_units_store_180d` | FLOAT64 | Store purchase units total over the last 180 days | not profiled | not profiled | — | nullable |
| `g_buy_amt_store_180d` | FLOAT64 | Store purchase amount total over the last 180 days | not profiled | not profiled | — | nullable |
| `g_buy_order_cnt_store_365d` | INT64 | Store purchase orders count over the last 365 days | not profiled | not profiled | — | nullable |
| `g_buy_units_store_365d` | FLOAT64 | Store purchase units total over the last 365 days | not profiled | not profiled | — | nullable |
| `g_buy_amt_store_365d` | FLOAT64 | Store purchase amount total over the last 365 days | not profiled | not profiled | — | nullable |
| `g_buy_order_cnt_store_cum` | INT64 | Store purchase orders count to date | not profiled | not profiled | — | nullable |
| `g_buy_units_store_cum` | FLOAT64 | Store purchase units total to date | not profiled | not profiled | — | nullable |
| `g_buy_amt_store_cum` | FLOAT64 | Store purchase amount total to date | not profiled | not profiled | — | nullable |
| `g_buy_order_cnt_online_30d` | INT64 | Online purchase orders count over the last 30 days | not profiled | not profiled | — | nullable |
| `g_buy_units_online_30d` | FLOAT64 | Online purchase units total over the last 30 days | not profiled | not profiled | — | nullable |
| `g_buy_amt_online_30d` | FLOAT64 | Online purchase amount total over the last 30 days | not profiled | not profiled | — | nullable |
| `g_buy_order_cnt_online_90d` | INT64 | Online purchase orders count over the last 90 days | not profiled | not profiled | — | nullable |
| `g_buy_units_online_90d` | FLOAT64 | Online purchase units total over the last 90 days | not profiled | not profiled | — | nullable |
| `g_buy_amt_online_90d` | FLOAT64 | Online purchase amount total over the last 90 days | not profiled | not profiled | — | nullable |
| `g_buy_order_cnt_online_180d` | INT64 | Online purchase orders count over the last 180 days | not profiled | not profiled | — | nullable |
| `g_buy_units_online_180d` | FLOAT64 | Online purchase units total over the last 180 days | not profiled | not profiled | — | nullable |
| `g_buy_amt_online_180d` | FLOAT64 | Online purchase amount total over the last 180 days | not profiled | not profiled | — | nullable |
| `g_buy_order_cnt_online_365d` | INT64 | Online purchase orders count over the last 365 days | not profiled | not profiled | — | nullable |
| `g_buy_units_online_365d` | FLOAT64 | Online purchase units total over the last 365 days | not profiled | not profiled | — | nullable |
| `g_buy_amt_online_365d` | FLOAT64 | Online purchase amount total over the last 365 days | not profiled | not profiled | — | nullable |
| `g_buy_order_cnt_online_cum` | INT64 | Online purchase orders count to date | not profiled | not profiled | — | nullable |
| `g_buy_units_online_cum` | FLOAT64 | Online purchase units total to date | not profiled | not profiled | — | nullable |
| `g_buy_amt_online_cum` | FLOAT64 | Online purchase amount total to date | not profiled | not profiled | — | nullable |
| `g_rtn_online_refund_line_cnt_30d` | INT64 | This counts the customer's online refund line events during the last 30 days. | not profiled | not profiled | — | nullable |
| `g_rtn_online_refund_order_cnt_30d` | INT64 | This counts the customer's online orders with refunds during the last 30 days. | not profiled | not profiled | — | nullable |
| `g_rtn_online_refund_ratio_concurrent_30d` | FLOAT64 | Distinct online orders with a refund divided by online purchase orders in the same 30-day window. | not profiled | not profiled | — | nullable |
| `g_cncl_cust_line_cnt_30d` | INT64 | This counts the customer's canceled purchase lines over the last 30 days. | not profiled | not profiled | — | nullable |
| `g_cncl_cust_order_cnt_30d` | INT64 | This is the number of customer orders associated with cancellations in the last 30 days. | not profiled | not profiled | — | nullable |
| `g_cncl_cust_ratio_concurrent_30d` | FLOAT64 | Distinct online orders with a customer-reason cancellation divided by online purchase orders in the same 30-day window. | not profiled | not profiled | — | nullable |
| `g_cncl_op_line_cnt_30d` | INT64 | Number of distinct online order lines cancelled for reasons not classified as customer cancellations in the 30-day window. | not profiled | not profiled | — | nullable |
| `g_cncl_op_order_cnt_30d` | INT64 | This counts the customer's online orders with a cancellation during the last 30 days. | not profiled | not profiled | — | nullable |
| `g_cncl_op_ratio_concurrent_30d` | FLOAT64 | Distinct online orders with a cancellation not classified as a customer reason divided by online purchase orders in the same 30-day window. | not profiled | not profiled | — | nullable |
| `g_rtn_store_visit_cnt_30d` | INT64 | The number of store visits associated with the customer's returns in the last 30 days. | not profiled | not profiled | — | nullable |
| `g_rtn_store_units_30d` | FLOAT64 | The number of units associated with the customer's store returns in the last 30 days. | not profiled | not profiled | — | nullable |
| `g_rtn_store_amt_30d` | FLOAT64 | The monetary amount associated with the customer's store return events in the last 30 days. | not profiled | not profiled | — | nullable |
| `g_rtn_store_visit_ratio_concurrent_30d` | FLOAT64 | The concurrent ratio associated with the customer's store return visits over the last 30 days. | not profiled | not profiled | — | nullable |
| `g_rtn_online_refund_line_cnt_90d` | INT64 | This counts the customer's online refund line events during the last 90 days. | not profiled | not profiled | — | nullable |
| `g_rtn_online_refund_order_cnt_90d` | INT64 | This counts the customer's online orders with refunds during the last 90 days. | not profiled | not profiled | — | nullable |
| `g_rtn_online_refund_ratio_concurrent_90d` | FLOAT64 | Distinct online orders with a refund divided by online purchase orders in the same 90-day window. | not profiled | not profiled | — | nullable |
| `g_cncl_cust_line_cnt_90d` | INT64 | This counts the customer's canceled purchase lines over the last 90 days. | not profiled | not profiled | — | nullable |
| `g_cncl_cust_order_cnt_90d` | INT64 | This is the number of customer orders associated with cancellations in the last 90 days. | not profiled | not profiled | — | nullable |
| `g_cncl_cust_ratio_concurrent_90d` | FLOAT64 | Distinct online orders with a customer-reason cancellation divided by online purchase orders in the same 90-day window. | not profiled | not profiled | — | nullable |
| `g_cncl_op_line_cnt_90d` | INT64 | This counts the customer's online order lines with a cancellation during the last 90 days. | not profiled | not profiled | — | nullable |
| `g_cncl_op_order_cnt_90d` | INT64 | This counts the customer's online orders with a cancellation during the last 90 days. | not profiled | not profiled | — | nullable |
| `g_cncl_op_ratio_concurrent_90d` | FLOAT64 | Distinct online orders with a cancellation not classified as a customer reason divided by online purchase orders in the same 90-day window. | not profiled | not profiled | — | nullable |
| `g_rtn_store_visit_cnt_90d` | INT64 | The number of store visits associated with the customer's returns in the last 90 days. | not profiled | not profiled | — | nullable |
| `g_rtn_store_units_90d` | FLOAT64 | The number of units associated with the customer's store returns in the last 90 days. | not profiled | not profiled | — | nullable |
| `g_rtn_store_amt_90d` | FLOAT64 | The monetary amount associated with the customer's store return events in the last 90 days. | not profiled | not profiled | — | nullable |
| `g_rtn_store_visit_ratio_concurrent_90d` | FLOAT64 | This is a ratio related to the customer's store return visits over the last 90 days, though the exact denominator is unclear. | not profiled | not profiled | — | nullable |
| `g_rtn_online_refund_line_cnt_180d` | INT64 | This counts the customer's online refund line events during the last 180 days. | not profiled | not profiled | — | nullable |
| `g_rtn_online_refund_order_cnt_180d` | INT64 | This counts the customer's online orders with refunds during the last 180 days. | not profiled | not profiled | — | nullable |
| `g_rtn_online_refund_ratio_concurrent_180d` | FLOAT64 | Distinct online orders with a refund divided by online purchase orders in the same 180-day window. | not profiled | not profiled | — | nullable |
| `g_cncl_cust_line_cnt_180d` | INT64 | This counts the customer's canceled purchase lines over the last 180 days. | not profiled | not profiled | — | nullable |
| `g_cncl_cust_order_cnt_180d` | INT64 | This is the number of customer orders associated with cancellations in the last 180 days. | not profiled | not profiled | — | nullable |
| `g_cncl_cust_ratio_concurrent_180d` | FLOAT64 | Distinct online orders with a customer-reason cancellation divided by online purchase orders in the same 180-day window. | not profiled | not profiled | — | nullable |
| `g_cncl_op_line_cnt_180d` | INT64 | Number of distinct online order lines cancelled for reasons not classified as customer cancellations in the 180-day window. | not profiled | not profiled | — | nullable |
| `g_cncl_op_order_cnt_180d` | INT64 | This counts the customer's online orders with a cancellation during the last 180 days. | not profiled | not profiled | — | nullable |
| `g_cncl_op_ratio_concurrent_180d` | FLOAT64 | Distinct online orders with a cancellation not classified as a customer reason divided by online purchase orders in the same 180-day window. | not profiled | not profiled | — | nullable |
| `g_rtn_store_visit_cnt_180d` | INT64 | The number of store visits associated with the customer's returns in the last 180 days. | not profiled | not profiled | — | nullable |
| `g_rtn_store_units_180d` | FLOAT64 | The number of units associated with the customer's store returns in the last 180 days. | not profiled | not profiled | — | nullable |
| `g_rtn_store_amt_180d` | FLOAT64 | This is the dollar amount associated with the customer's store returns during the last 180 days. | not profiled | not profiled | — | nullable |
| `g_rtn_store_visit_ratio_concurrent_180d` | FLOAT64 | The concurrent ratio associated with the customer's store return visits over the last 180 days. | not profiled | not profiled | — | nullable |
| `g_rtn_online_refund_line_cnt_365d` | INT64 | This counts the customer's online refund line events during the last 365 days. | not profiled | not profiled | — | nullable |
| `g_rtn_online_refund_order_cnt_365d` | INT64 | This counts the customer's online orders with refunds during the last 365 days. | not profiled | not profiled | — | nullable |
| `g_rtn_online_refund_rate_orders_365d` | FLOAT64 | This is the share of the customer's online orders that had refunds during the last 365 days. | not profiled | not profiled | — | nullable |
| `g_cncl_cust_line_cnt_365d` | INT64 | This counts the customer's canceled purchase lines over the last 365 days. | not profiled | not profiled | — | nullable |
| `g_cncl_cust_order_cnt_365d` | INT64 | This is the number of customer orders associated with cancellations in the last 365 days. | not profiled | not profiled | — | nullable |
| `g_cncl_cust_rate_orders_365d` | FLOAT64 | This is the rate of customer orders associated with cancellations over the last 365 days. | not profiled | not profiled | — | nullable |
| `g_cncl_op_line_cnt_365d` | INT64 | Number of distinct online order lines cancelled for reasons not classified as customer cancellations in the 365-day window. | not profiled | not profiled | — | nullable |
| `g_cncl_op_order_cnt_365d` | INT64 | This counts the customer's online orders with a cancellation during the last 365 days. | not profiled | not profiled | — | nullable |
| `g_cncl_op_rate_orders_365d` | FLOAT64 | This measures the rate of the customer's online orders with a cancellation during the last 365 days. | not profiled | not profiled | — | nullable |
| `g_rtn_store_visit_cnt_365d` | INT64 | The number of store visits associated with the customer's returns in the last 365 days. | not profiled | not profiled | — | nullable |
| `g_rtn_store_units_365d` | FLOAT64 | The number of units associated with the customer's store returns in the last 365 days. | not profiled | not profiled | — | nullable |
| `g_rtn_store_amt_365d` | FLOAT64 | The monetary amount associated with the customer's store return events in the last 365 days. | not profiled | not profiled | — | nullable |
| `g_rtn_store_visit_ratio_concurrent_365d` | FLOAT64 | The concurrent ratio associated with the customer's store return visits over the last 365 days. | not profiled | not profiled | — | nullable |
| `g_rtn_online_refund_line_cnt_cum` | INT64 | This counts the customer's online refund line events cumulatively to date. | not profiled | not profiled | — | nullable |
| `g_rtn_online_refund_order_cnt_cum` | INT64 | This counts the customer's online orders with refunds cumulatively to date. | not profiled | not profiled | — | nullable |
| `g_rtn_online_refund_rate_orders_cum` | FLOAT64 | This is the cumulative share of the customer's online orders that had refunds to date. | not profiled | not profiled | — | nullable |
| `g_cncl_cust_line_cnt_cum` | INT64 | This is the cumulative number of customer order lines canceled up to the data cutoff. | not profiled | not profiled | — | nullable |
| `g_cncl_cust_order_cnt_cum` | INT64 | This is the cumulative number of customer orders associated with cancellations up to the data cutoff. | not profiled | not profiled | — | nullable |
| `g_cncl_cust_rate_orders_cum` | FLOAT64 | This is the cumulative rate of customer orders associated with cancellations up to the data cutoff. | not profiled | not profiled | — | nullable |
| `g_cncl_op_line_cnt_cum` | INT64 | This counts the customer's online order lines with a cancellation cumulatively to date. | not profiled | not profiled | — | nullable |
| `g_cncl_op_order_cnt_cum` | INT64 | This counts the customer's online orders with a cancellation cumulatively to date. | not profiled | not profiled | — | nullable |
| `g_cncl_op_rate_orders_cum` | FLOAT64 | This measures the rate of the customer's online orders with a cancellation cumulatively to date. | not profiled | not profiled | — | nullable |
| `g_rtn_store_visit_cnt_cum` | INT64 | The cumulative number of store visits associated with the customer's returns to date. | not profiled | not profiled | — | nullable |
| `g_rtn_store_units_cum` | FLOAT64 | The cumulative number of units associated with the customer's store returns to date. | not profiled | not profiled | — | nullable |
| `g_rtn_store_amt_cum` | FLOAT64 | The cumulative monetary amount associated with the customer's store return events to date. | not profiled | not profiled | — | nullable |
| `g_rtn_store_visit_ratio_concurrent_cum` | FLOAT64 | This is a cumulative ratio related to the customer's store return visits, though the exact denominator is unclear. | not profiled | not profiled | — | nullable |
| `g_rtn_online_refund_line_dcy30d` | FLOAT64 | This is a decayed count of the customer's online refund line events, using a 30-day half-life. | not profiled | not profiled | — | nullable |
| `g_cncl_cust_line_dcy30d` | FLOAT64 | This is the exponentially decayed count of customer order lines canceled, using a 30-day half-life. | not profiled | not profiled | — | nullable |
| `g_cncl_op_line_dcy30d` | FLOAT64 | This is an exponentially decayed count of the customer's online order lines with a cancellation, using a 30-day half-life. | not profiled | not profiled | — | nullable |
| `g_rtn_store_visit_dcy30d` | FLOAT64 | The customer's store return visit count with a 30-day decay half-life. | not profiled | not profiled | — | nullable |
| `g_rtn_online_refund_line_dcy60d` | FLOAT64 | This is a decayed count of the customer's online refund line events, using a 60-day half-life. | not profiled | not profiled | — | nullable |
| `g_cncl_cust_line_dcy60d` | FLOAT64 | This is the exponentially decayed count of customer order lines canceled, using a 60-day half-life. | not profiled | not profiled | — | nullable |
| `g_cncl_op_line_dcy60d` | FLOAT64 | This is an exponentially decayed count of the customer's online order lines with a cancellation, using a 60-day half-life. | not profiled | not profiled | — | nullable |
| `g_rtn_store_visit_dcy60d` | FLOAT64 | The customer's store return visit count with a 60-day decay half-life. | not profiled | not profiled | — | nullable |
| `g_rtn_online_refund_line_dcy90d` | FLOAT64 | This is a decayed count of the customer's online refund line events, using a 90-day half-life. | not profiled | not profiled | — | nullable |
| `g_cncl_cust_line_dcy90d` | FLOAT64 | This is the exponentially decayed count of customer order lines canceled, using a 90-day half-life. | not profiled | not profiled | — | nullable |
| `g_cncl_op_line_dcy90d` | FLOAT64 | This is an exponentially decayed count of the customer's online order lines with a cancellation, using a 90-day half-life. | not profiled | not profiled | — | nullable |
| `g_rtn_store_visit_dcy90d` | FLOAT64 | The customer's store return visit count with a 90-day decay half-life. | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `cust_uniq_id` | 1 | 3 | 0 |
| `bucket` | 3 | 7 | 0 |
| `cut_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `in_lines_sum` | true | false | false |
| `in_rtn_cncl` | true | false | false |
| `g_store_spend_365d` | 12.48 | 3.97 | 0.0 |
| `g_online_spend_365d` | 12.48 | 3.97 | 0.0 |
| `g_tender_known_share_store_365d` | 12.48 | 3.97 | 0.0 |
| `g_tender_store_r1_dlr_share_365d` | 12.48 | 3.97 | 0.0 |
| `g_tender_store_r2_dlr_share_365d` | 12.48 | 3.97 | 0.0 |
| `g_tender_store_r3_dlr_share_365d` | 12.48 | 3.97 | 0.0 |
| `g_tender_store_r4_dlr_share_365d` | 12.48 | 3.97 | 0.0 |
| `g_tender_store_r5_dlr_share_365d` | 12.48 | 3.97 | 0.0 |
| `g_tender_store_r6_dlr_share_365d` | 12.48 | 3.97 | 0.0 |
| `g_tender_store_r7_dlr_share_365d` | 12.48 | 3.97 | 0.0 |
| `g_tender_store_r8_dlr_share_365d` | 12.48 | 3.97 | 0.0 |
| `g_tender_store_r9_dlr_share_365d` | 12.48 | 3.97 | 0.0 |
| `g_tender_store_r10_dlr_share_365d` | 12.48 | 3.97 | 0.0 |
| `g_tender_store_other_dlr_share_365d` | 12.48 | 3.97 | 0.0 |
| `g_brand_type_known_share_store_365d` | 12.48 | 3.97 | 0.0 |
| `g_pl_dlr_share_store_365d` | 12.48 | 3.97 | 0.0 |
| `g_cnsmbl_dlr_share_store_365d` | 12.48 | 3.97 | 0.0 |
| `g_tender_known_share_online_365d` | 12.48 | 3.97 | 0.0 |
| `g_tender_online_r1_dlr_share_365d` | 12.48 | 3.97 | 0.0 |
| `g_tender_online_r2_dlr_share_365d` | 12.48 | 3.97 | 0.0 |
| `g_tender_online_r3_dlr_share_365d` | 12.48 | 3.97 | 0.0 |
| `g_tender_online_r4_dlr_share_365d` | 12.48 | 3.97 | 0.0 |
| `g_tender_online_r5_dlr_share_365d` | 12.48 | 3.97 | 0.0 |
| `g_tender_online_r6_dlr_share_365d` | 12.48 | 3.97 | 0.0 |
| `g_tender_online_r7_dlr_share_365d` | 12.48 | 3.97 | 0.0 |
| `g_tender_online_r8_dlr_share_365d` | 12.48 | 3.97 | 0.0 |
| `g_tender_online_r9_dlr_share_365d` | 12.48 | 3.97 | 0.0 |
| `g_tender_online_r10_dlr_share_365d` | 12.48 | 3.97 | 0.0 |
| `g_tender_online_other_dlr_share_365d` | 12.48 | 3.97 | 0.0 |
| `g_brand_type_known_share_online_365d` | 12.48 | 3.97 | 0.0 |
| `g_pl_dlr_share_online_365d` | 12.48 | 3.97 | 0.0 |
| `g_cnsmbl_dlr_share_online_365d` | 12.48 | 3.97 | 0.0 |
| `g_tender_card_or_wpay_share_365d` | 12.48 | 3.97 | 0.0 |
| `g_brand_type_backfilled_share_store_365d` | 12.48 | 3.97 | 0.0 |
| `g_seller_known_share_online_365d` | 12.48 | 3.97 | 0.0 |
| `g_3p_dlr_share_online_365d` | 12.48 | 3.97 | 0.0 |
| `g_3p_wfs_dlr_share_online_365d` | 12.48 | 3.97 | 0.0 |
| `g_seller_disc_amt_online_365d` | 12.48 | 3.97 | 0.0 |
| `g_app_app_dlr_share_online` | 12.48 | 3.97 | 0.0 |
| `g_app_web_dlr_share_online` | 12.48 | 3.97 | 0.0 |
| `g_app_unknown_dlr_share_online` | 12.48 | 3.97 | 0.0 |
| `g_mktveh_apps_dlr_share_online` | 12.48 | 3.97 | 0.0 |
| `g_mktveh_sem_dlr_share_online` | 12.48 | 3.97 | 0.0 |
| `g_mktveh_organic_dlr_share_online` | 12.48 | 3.97 | 0.0 |
| `g_mktveh_displayads_dlr_share_online` | 12.48 | 3.97 | 0.0 |
| `g_mktveh_affiliates_dlr_share_online` | 12.48 | 3.97 | 0.0 |
| `g_mktveh_seo_dlr_share_online` | 12.48 | 3.97 | 0.0 |
| `g_mktveh_push_dlr_share_online` | 12.48 | 3.97 | 0.0 |
| `g_mktveh_email_dlr_share_online` | 12.48 | 3.97 | 0.0 |
| `g_mktveh_social_dlr_share_online` | 12.48 | 3.97 | 0.0 |
| `g_mktveh_aeo_dlr_share_online` | 12.48 | 3.97 | 0.0 |
| `g_mktveh_unknown_dlr_share_online` | 12.48 | 3.97 | 0.0 |
| `g_mktveh_other_dlr_share_online` | 12.48 | 3.97 | 0.0 |
| `g_associate_flag_365d` | 1 | 3 | 0 |
| `g_store_id_consistency_365d` | 12.48 | 3.97 | 0.0 |
| `g_n_stores_365d` | 1 | 3 | 0 |
| `g_bulk_units_per_trip_365d` | 12.48 | 3.97 | 0.0 |
| `g_obs_days` | 1 | 3 | 0 |
| `g_nodata_365d` | true | false | false |
| `g_buy_order_cnt_all_30d` | 1 | 3 | 0 |
| `g_buy_units_all_30d` | 12.48 | 3.97 | 0.0 |
| `g_buy_amt_all_30d` | 12.48 | 3.97 | 0.0 |
| `g_buy_order_cnt_all_90d` | 1 | 3 | 0 |
| `g_buy_units_all_90d` | 12.48 | 3.97 | 0.0 |
| `g_buy_amt_all_90d` | 12.48 | 3.97 | 0.0 |
| `g_buy_order_cnt_all_180d` | 1 | 3 | 0 |
| `g_buy_units_all_180d` | 12.48 | 3.97 | 0.0 |
| `g_buy_amt_all_180d` | 12.48 | 3.97 | 0.0 |
| `g_buy_order_cnt_all_365d` | 1 | 3 | 0 |
| `g_buy_units_all_365d` | 12.48 | 3.97 | 0.0 |
| `g_buy_amt_all_365d` | 12.48 | 3.97 | 0.0 |
| `g_buy_order_cnt_all_cum` | 1 | 3 | 0 |
| `g_buy_units_all_cum` | 12.48 | 3.97 | 0.0 |
| `g_buy_amt_all_cum` | 12.48 | 3.97 | 0.0 |
| `g_buy_order_cnt_store_30d` | 1 | 3 | 0 |
| `g_buy_units_store_30d` | 12.48 | 3.97 | 0.0 |
| `g_buy_amt_store_30d` | 12.48 | 3.97 | 0.0 |
| `g_buy_order_cnt_store_90d` | 1 | 3 | 0 |
| `g_buy_units_store_90d` | 12.48 | 3.97 | 0.0 |
| `g_buy_amt_store_90d` | 12.48 | 3.97 | 0.0 |
| `g_buy_order_cnt_store_180d` | 1 | 3 | 0 |
| `g_buy_units_store_180d` | 12.48 | 3.97 | 0.0 |
| `g_buy_amt_store_180d` | 12.48 | 3.97 | 0.0 |
| `g_buy_order_cnt_store_365d` | 1 | 3 | 0 |
| `g_buy_units_store_365d` | 12.48 | 3.97 | 0.0 |
| `g_buy_amt_store_365d` | 12.48 | 3.97 | 0.0 |
| `g_buy_order_cnt_store_cum` | 1 | 3 | 0 |
| `g_buy_units_store_cum` | 12.48 | 3.97 | 0.0 |
| `g_buy_amt_store_cum` | 12.48 | 3.97 | 0.0 |
| `g_buy_order_cnt_online_30d` | 1 | 3 | 0 |
| `g_buy_units_online_30d` | 12.48 | 3.97 | 0.0 |
| `g_buy_amt_online_30d` | 12.48 | 3.97 | 0.0 |
| `g_buy_order_cnt_online_90d` | 1 | 3 | 0 |
| `g_buy_units_online_90d` | 12.48 | 3.97 | 0.0 |
| `g_buy_amt_online_90d` | 12.48 | 3.97 | 0.0 |
| `g_buy_order_cnt_online_180d` | 1 | 3 | 0 |
| `g_buy_units_online_180d` | 12.48 | 3.97 | 0.0 |
| `g_buy_amt_online_180d` | 12.48 | 3.97 | 0.0 |
| `g_buy_order_cnt_online_365d` | 1 | 3 | 0 |
| `g_buy_units_online_365d` | 12.48 | 3.97 | 0.0 |
| `g_buy_amt_online_365d` | 12.48 | 3.97 | 0.0 |
| `g_buy_order_cnt_online_cum` | 1 | 3 | 0 |
| `g_buy_units_online_cum` | 12.48 | 3.97 | 0.0 |
| `g_buy_amt_online_cum` | 12.48 | 3.97 | 0.0 |
| `g_rtn_online_refund_line_cnt_30d` | 1 | 3 | 0 |
| `g_rtn_online_refund_order_cnt_30d` | 1 | 3 | 0 |
| `g_rtn_online_refund_ratio_concurrent_30d` | 12.48 | 3.97 | 0.0 |
| `g_cncl_cust_line_cnt_30d` | 1 | 3 | 0 |
| `g_cncl_cust_order_cnt_30d` | 1 | 3 | 0 |
| `g_cncl_cust_ratio_concurrent_30d` | 12.48 | 3.97 | 0.0 |
| `g_cncl_op_line_cnt_30d` | 1 | 3 | 0 |
| `g_cncl_op_order_cnt_30d` | 1 | 3 | 0 |
| `g_cncl_op_ratio_concurrent_30d` | 12.48 | 3.97 | 0.0 |
| `g_rtn_store_visit_cnt_30d` | 1 | 3 | 0 |
| `g_rtn_store_units_30d` | 12.48 | 3.97 | 0.0 |
| `g_rtn_store_amt_30d` | 12.48 | 3.97 | 0.0 |
| `g_rtn_store_visit_ratio_concurrent_30d` | 12.48 | 3.97 | 0.0 |
| `g_rtn_online_refund_line_cnt_90d` | 1 | 3 | 0 |
| `g_rtn_online_refund_order_cnt_90d` | 1 | 3 | 0 |
| `g_rtn_online_refund_ratio_concurrent_90d` | 12.48 | 3.97 | 0.0 |
| `g_cncl_cust_line_cnt_90d` | 1 | 3 | 0 |
| `g_cncl_cust_order_cnt_90d` | 1 | 3 | 0 |
| `g_cncl_cust_ratio_concurrent_90d` | 12.48 | 3.97 | 0.0 |
| `g_cncl_op_line_cnt_90d` | 1 | 3 | 0 |
| `g_cncl_op_order_cnt_90d` | 1 | 3 | 0 |
| `g_cncl_op_ratio_concurrent_90d` | 12.48 | 3.97 | 0.0 |
| `g_rtn_store_visit_cnt_90d` | 1 | 3 | 0 |
| `g_rtn_store_units_90d` | 12.48 | 3.97 | 0.0 |
| `g_rtn_store_amt_90d` | 12.48 | 3.97 | 0.0 |
| `g_rtn_store_visit_ratio_concurrent_90d` | 12.48 | 3.97 | 0.0 |
| `g_rtn_online_refund_line_cnt_180d` | 1 | 3 | 0 |
| `g_rtn_online_refund_order_cnt_180d` | 1 | 3 | 0 |
| `g_rtn_online_refund_ratio_concurrent_180d` | 12.48 | 3.97 | 0.0 |
| `g_cncl_cust_line_cnt_180d` | 1 | 3 | 0 |
| `g_cncl_cust_order_cnt_180d` | 1 | 3 | 0 |
| `g_cncl_cust_ratio_concurrent_180d` | 12.48 | 3.97 | 0.0 |
| `g_cncl_op_line_cnt_180d` | 1 | 3 | 0 |
| `g_cncl_op_order_cnt_180d` | 1 | 3 | 0 |
| `g_cncl_op_ratio_concurrent_180d` | 12.48 | 3.97 | 0.0 |
| `g_rtn_store_visit_cnt_180d` | 1 | 3 | 0 |
| `g_rtn_store_units_180d` | 12.48 | 3.97 | 0.0 |
| `g_rtn_store_amt_180d` | 12.48 | 3.97 | 0.0 |
| `g_rtn_store_visit_ratio_concurrent_180d` | 12.48 | 3.97 | 0.0 |
| `g_rtn_online_refund_line_cnt_365d` | 1 | 3 | 0 |
| `g_rtn_online_refund_order_cnt_365d` | 1 | 3 | 0 |
| `g_rtn_online_refund_rate_orders_365d` | 12.48 | 3.97 | 0.0 |
| `g_cncl_cust_line_cnt_365d` | 1 | 3 | 0 |
| `g_cncl_cust_order_cnt_365d` | 1 | 3 | 0 |
| `g_cncl_cust_rate_orders_365d` | 12.48 | 3.97 | 0.0 |
| `g_cncl_op_line_cnt_365d` | 1 | 3 | 0 |
| `g_cncl_op_order_cnt_365d` | 1 | 3 | 0 |
| `g_cncl_op_rate_orders_365d` | 12.48 | 3.97 | 0.0 |
| `g_rtn_store_visit_cnt_365d` | 1 | 3 | 0 |
| `g_rtn_store_units_365d` | 12.48 | 3.97 | 0.0 |
| `g_rtn_store_amt_365d` | 12.48 | 3.97 | 0.0 |
| `g_rtn_store_visit_ratio_concurrent_365d` | 12.48 | 3.97 | 0.0 |
| `g_rtn_online_refund_line_cnt_cum` | 1 | 3 | 0 |
| `g_rtn_online_refund_order_cnt_cum` | 1 | 3 | 0 |
| `g_rtn_online_refund_rate_orders_cum` | 12.48 | 3.97 | 0.0 |
| `g_cncl_cust_line_cnt_cum` | 1 | 3 | 0 |
| `g_cncl_cust_order_cnt_cum` | 1 | 3 | 0 |
| `g_cncl_cust_rate_orders_cum` | 12.48 | 3.97 | 0.0 |
| `g_cncl_op_line_cnt_cum` | 1 | 3 | 0 |
| `g_cncl_op_order_cnt_cum` | 1 | 3 | 0 |
| `g_cncl_op_rate_orders_cum` | 12.48 | 3.97 | 0.0 |
| `g_rtn_store_visit_cnt_cum` | 1 | 3 | 0 |
| `g_rtn_store_units_cum` | 12.48 | 3.97 | 0.0 |
| `g_rtn_store_amt_cum` | 12.48 | 3.97 | 0.0 |
| `g_rtn_store_visit_ratio_concurrent_cum` | 12.48 | 3.97 | 0.0 |
| `g_rtn_online_refund_line_dcy30d` | 12.48 | 3.97 | 0.0 |
| `g_cncl_cust_line_dcy30d` | 12.48 | 3.97 | 0.0 |
| `g_cncl_op_line_dcy30d` | 12.48 | 3.97 | 0.0 |
| `g_rtn_store_visit_dcy30d` | 12.48 | 3.97 | 0.0 |
| `g_rtn_online_refund_line_dcy60d` | 12.48 | 3.97 | 0.0 |
| `g_cncl_cust_line_dcy60d` | 12.48 | 3.97 | 0.0 |
| `g_cncl_op_line_dcy60d` | 12.48 | 3.97 | 0.0 |
| `g_rtn_store_visit_dcy60d` | 12.48 | 3.97 | 0.0 |
| `g_rtn_online_refund_line_dcy90d` | 12.48 | 3.97 | 0.0 |
| `g_cncl_cust_line_dcy90d` | 12.48 | 3.97 | 0.0 |
| `g_cncl_op_line_dcy90d` | 12.48 | 3.97 | 0.0 |
| `g_rtn_store_visit_dcy90d` | 12.48 | 3.97 | 0.0 |

## Evidence

- TABLES: `773b42e7-d16d-4516-8f60-ab1ab2ac089d` (dataset metadata query).
- COLUMNS: `6803b089-5f44-4930-9fc0-9d16f6553e18` (dataset metadata query).
- COLUMN_FIELD_PATHS: `5c8cb28c-f1fd-4a5f-a393-5cb5db1cf073` (dataset metadata query).
- TABLE_OPTIONS: `2ead557b-3918-4f32-8cf4-59276b76599e` (dataset metadata query).
- PARTITIONS: `1fbce3ed-5d49-49c9-be88-5331e9283eb5` (dataset metadata query).
- VIEWS: `73ef7705-e502-461b-858d-0e2dd8c2d81a` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
