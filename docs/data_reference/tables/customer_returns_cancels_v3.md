# wmt-rev-cdi-prod.campaign_features_level_2.customer_returns_cancels_v3

- **Logical names:** `customer_returns_cancels@3`
- **Layer/status:** features.level_2 / migrated_copy_only; BigQuery: **BASE TABLE**.
- **What a row means:** Everything in `customer_returns_cancels_v2` (purchase counts, units and amounts by channel and window) plus online refund events, customer cancels against operational cancels, store returns dated by the return visit, and 30, 60 and 90 day decay sums.
- **Declared grain:** customer_bucket, customer_id, cut_date. This is not a uniqueness test.
- **Partition / cluster:** cut_date / customer_bucket, customer_id.
- **Coverage:** 2026-05-31 to 2026-08-31, irregular snapshots (2 dates, median 92 days apart) (partition IDs). Gaps: all dates: 2026-05-31, 2026-08-31.
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 35,110,046 rows, 27.6 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/features/level_2/customer_returns_cancels_v3/spec.yaml` (see sibling README and SQL)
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
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 5d87fdeb-8577-4f1a-afde-dc23a7849832) |

## Lineage

BigQuery description: "task 2.1.2 r4 per (cust_uniq_id, bucket, cut_date); cut 2026-05-31; buckets 0-9 and 20-99; health-free; refund and cancel event counts gated order_date and event date <= cut; no refund dollars, no returned units; store returns window-dated by return visit, not linked to purchases"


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
| `overall_canceled_customer_line_count_last_180d` | INT64 | This counts the customer's canceled purchase lines over the last 180 days. | not profiled | not profiled | — | nullable |
| `overall_canceled_customer_line_count_last_30d` | INT64 | This counts the customer's canceled purchase lines over the last 30 days. | not profiled | not profiled | — | nullable |
| `overall_canceled_customer_line_count_last_365d` | INT64 | This counts the customer's canceled purchase lines over the last 365 days. | not profiled | not profiled | — | nullable |
| `overall_canceled_customer_line_count_last_90d` | INT64 | This counts the customer's canceled purchase lines over the last 90 days. | not profiled | not profiled | — | nullable |
| `cumulative_cancel_customer_line_count` | INT64 | This is the cumulative number of customer order lines canceled up to the data cutoff. | not profiled | not profiled | — | nullable |
| `cancel_customer_line_count_decay_30d` | FLOAT64 | This is the exponentially decayed count of customer order lines canceled, using a 30-day half-life. | not profiled | not profiled | — | nullable |
| `cancel_customer_line_count_decay_60d` | FLOAT64 | This is the exponentially decayed count of customer order lines canceled, using a 60-day half-life. | not profiled | not profiled | — | nullable |
| `cancel_customer_line_count_decay_90d` | FLOAT64 | This is the exponentially decayed count of customer order lines canceled, using a 90-day half-life. | not profiled | not profiled | — | nullable |
| `cancel_customer_order_count_last_180d` | INT64 | This is the number of customer orders associated with cancellations in the last 180 days. | not profiled | not profiled | — | nullable |
| `cancel_customer_order_count_last_30d` | INT64 | This is the number of customer orders associated with cancellations in the last 30 days. | not profiled | not profiled | — | nullable |
| `cancel_customer_order_count_last_365d` | INT64 | This is the number of customer orders associated with cancellations in the last 365 days. | not profiled | not profiled | — | nullable |
| `cancel_customer_order_count_last_90d` | INT64 | This is the number of customer orders associated with cancellations in the last 90 days. | not profiled | not profiled | — | nullable |
| `cumulative_cancel_customer_order_count` | INT64 | This is the cumulative number of customer orders associated with cancellations up to the data cutoff. | not profiled | not profiled | — | nullable |
| `cancel_customer_order_rate_last_180d` | FLOAT64 | This is the rate of customer orders associated with cancellations over the last 180 days. | not profiled | not profiled | — | nullable |
| `cancel_customer_order_rate_last_30d` | FLOAT64 | This is the rate of customer orders associated with cancellations over the last 30 days. | not profiled | not profiled | — | nullable |
| `cancel_customer_order_rate_last_365d` | FLOAT64 | This is the rate of customer orders associated with cancellations over the last 365 days. | not profiled | not profiled | — | nullable |
| `cancel_customer_order_rate_last_90d` | FLOAT64 | This is the rate of customer orders associated with cancellations over the last 90 days. | not profiled | not profiled | — | nullable |
| `cumulative_cancel_customer_order_rate` | FLOAT64 | This is the cumulative rate of customer orders associated with cancellations up to the data cutoff. | not profiled | not profiled | — | nullable |
| `online_operations_cancelled_line_count_last_180d` | INT64 | Number of distinct online order lines cancelled for reasons not classified as customer cancellations in the 180-day window. | not profiled | not profiled | — | nullable |
| `online_operations_cancelled_line_count_last_30d` | INT64 | Number of distinct online order lines cancelled for reasons not classified as customer cancellations in the 30-day window. | not profiled | not profiled | — | nullable |
| `online_operations_cancelled_line_count_last_365d` | INT64 | Number of distinct online order lines cancelled for reasons not classified as customer cancellations in the 365-day window. | not profiled | not profiled | — | nullable |
| `online_cancelled_order_line_count_last_90d` | INT64 | This counts the customer's online order lines with a cancellation during the last 90 days. | not profiled | not profiled | — | nullable |
| `online_cancelled_order_line_cumulative_count` | INT64 | This counts the customer's online order lines with a cancellation cumulatively to date. | not profiled | not profiled | — | nullable |
| `online_cancelled_order_lines_decayed_count_30d` | FLOAT64 | This is an exponentially decayed count of the customer's online order lines with a cancellation, using a 30-day half-life. | not profiled | not profiled | — | nullable |
| `online_cancelled_order_lines_decayed_count_60d` | FLOAT64 | This is an exponentially decayed count of the customer's online order lines with a cancellation, using a 60-day half-life. | not profiled | not profiled | — | nullable |
| `online_cancelled_order_lines_decayed_count_90d` | FLOAT64 | This is an exponentially decayed count of the customer's online order lines with a cancellation, using a 90-day half-life. | not profiled | not profiled | — | nullable |
| `online_cancelled_order_count_last_180d` | INT64 | This counts the customer's online orders with a cancellation during the last 180 days. | not profiled | not profiled | — | nullable |
| `online_cancelled_order_count_last_30d` | INT64 | This counts the customer's online orders with a cancellation during the last 30 days. | not profiled | not profiled | — | nullable |
| `online_cancelled_order_count_last_365d` | INT64 | This counts the customer's online orders with a cancellation during the last 365 days. | not profiled | not profiled | — | nullable |
| `online_cancelled_order_count_last_90d` | INT64 | This counts the customer's online orders with a cancellation during the last 90 days. | not profiled | not profiled | — | nullable |
| `online_cancelled_order_cumulative_count` | INT64 | This counts the customer's online orders with a cancellation cumulatively to date. | not profiled | not profiled | — | nullable |
| `online_cancelled_order_rate_last_180d` | FLOAT64 | This measures the rate of the customer's online orders with a cancellation during the last 180 days. | not profiled | not profiled | — | nullable |
| `online_cancelled_order_rate_last_30d` | FLOAT64 | This measures the rate of the customer's online orders with a cancellation during the last 30 days. | not profiled | not profiled | — | nullable |
| `online_cancelled_order_rate_last_365d` | FLOAT64 | This measures the rate of the customer's online orders with a cancellation during the last 365 days. | not profiled | not profiled | — | nullable |
| `online_cancelled_order_rate_last_90d` | FLOAT64 | This measures the rate of the customer's online orders with a cancellation during the last 90 days. | not profiled | not profiled | — | nullable |
| `online_cancelled_order_cumulative_rate` | FLOAT64 | This measures the rate of the customer's online orders with a cancellation cumulatively to date. | not profiled | not profiled | — | nullable |
| `is_customer_data_unavailable_last_365d` | BOOL | This indicates whether customer purchase data is unavailable for the last 365 days. | not profiled | not profiled | — | nullable |
| `observed_days_count` | INT64 | This counts the days on which customer activity was observed in the available history. | not profiled | not profiled | — | nullable |
| `online_refund_line_count_last_180d` | INT64 | This counts the customer's online refund line events during the last 180 days. | not profiled | not profiled | — | nullable |
| `online_refund_line_count_last_30d` | INT64 | This counts the customer's online refund line events during the last 30 days. | not profiled | not profiled | — | nullable |
| `customer_online_refund_line_count_last_365d` | INT64 | This counts the customer's online refund line events during the last 365 days. | not profiled | not profiled | — | nullable |
| `customer_online_refund_line_count_last_90d` | INT64 | This counts the customer's online refund line events during the last 90 days. | not profiled | not profiled | — | nullable |
| `customer_online_refund_line_count_cumulative` | INT64 | This counts the customer's online refund line events cumulatively to date. | not profiled | not profiled | — | nullable |
| `customer_online_refund_line_count_decay_half_life_30d` | FLOAT64 | This is a decayed count of the customer's online refund line events, using a 30-day half-life. | not profiled | not profiled | — | nullable |
| `customer_online_refund_line_count_decay_half_life_60d` | FLOAT64 | This is a decayed count of the customer's online refund line events, using a 60-day half-life. | not profiled | not profiled | — | nullable |
| `customer_online_refund_line_count_decay_half_life_90d` | FLOAT64 | This is a decayed count of the customer's online refund line events, using a 90-day half-life. | not profiled | not profiled | — | nullable |
| `customer_online_refund_order_count_last_180d` | INT64 | This counts the customer's online orders with refunds during the last 180 days. | not profiled | not profiled | — | nullable |
| `customer_online_refund_order_count_last_30d` | INT64 | This counts the customer's online orders with refunds during the last 30 days. | not profiled | not profiled | — | nullable |
| `customer_online_refund_order_count_last_365d` | INT64 | This counts the customer's online orders with refunds during the last 365 days. | not profiled | not profiled | — | nullable |
| `customer_online_refund_order_count_last_90d` | INT64 | This counts the customer's online orders with refunds during the last 90 days. | not profiled | not profiled | — | nullable |
| `customer_online_refund_order_count_cumulative` | INT64 | This counts the customer's online orders with refunds cumulatively to date. | not profiled | not profiled | — | nullable |
| `customer_online_refunded_order_rate_last_180d` | FLOAT64 | This is the share of the customer's online orders that had refunds during the last 180 days. | not profiled | not profiled | — | nullable |
| `customer_online_refunded_order_rate_last_30d` | FLOAT64 | This is the share of the customer's online orders that had refunds during the last 30 days. | not profiled | not profiled | — | nullable |
| `customer_online_refunded_order_rate_last_365d` | FLOAT64 | This is the share of the customer's online orders that had refunds during the last 365 days. | not profiled | not profiled | — | nullable |
| `customer_online_refunded_order_rate_last_90d` | FLOAT64 | This is the share of the customer's online orders that had refunds during the last 90 days. | not profiled | not profiled | — | nullable |
| `customer_online_refunded_order_rate_cumulative` | FLOAT64 | This is the cumulative share of the customer's online orders that had refunds to date. | not profiled | not profiled | — | nullable |
| `customer_store_return_amount_last_180d` | FLOAT64 | This is the dollar amount associated with the customer's store returns during the last 180 days. | not profiled | not profiled | — | nullable |
| `store_return_amount_last_30d` | FLOAT64 | The monetary amount associated with the customer's store return events in the last 30 days. | not profiled | not profiled | — | nullable |
| `store_return_amount_last_365d` | FLOAT64 | The monetary amount associated with the customer's store return events in the last 365 days. | not profiled | not profiled | — | nullable |
| `store_return_amount_last_90d` | FLOAT64 | The monetary amount associated with the customer's store return events in the last 90 days. | not profiled | not profiled | — | nullable |
| `store_return_amount_cumulative` | FLOAT64 | The cumulative monetary amount associated with the customer's store return events to date. | not profiled | not profiled | — | nullable |
| `store_return_units_last_180d` | FLOAT64 | The number of units associated with the customer's store returns in the last 180 days. | not profiled | not profiled | — | nullable |
| `store_return_units_last_30d` | FLOAT64 | The number of units associated with the customer's store returns in the last 30 days. | not profiled | not profiled | — | nullable |
| `store_return_units_last_365d` | FLOAT64 | The number of units associated with the customer's store returns in the last 365 days. | not profiled | not profiled | — | nullable |
| `store_return_units_last_90d` | FLOAT64 | The number of units associated with the customer's store returns in the last 90 days. | not profiled | not profiled | — | nullable |
| `store_return_units_cumulative` | FLOAT64 | The cumulative number of units associated with the customer's store returns to date. | not profiled | not profiled | — | nullable |
| `store_return_visit_count_last_180d` | INT64 | The number of store visits associated with the customer's returns in the last 180 days. | not profiled | not profiled | — | nullable |
| `store_return_visit_count_last_30d` | INT64 | The number of store visits associated with the customer's returns in the last 30 days. | not profiled | not profiled | — | nullable |
| `store_return_visit_count_last_365d` | INT64 | The number of store visits associated with the customer's returns in the last 365 days. | not profiled | not profiled | — | nullable |
| `store_return_visit_count_last_90d` | INT64 | The number of store visits associated with the customer's returns in the last 90 days. | not profiled | not profiled | — | nullable |
| `store_return_visit_count_cumulative` | INT64 | The cumulative number of store visits associated with the customer's returns to date. | not profiled | not profiled | — | nullable |
| `store_return_visit_count_decay_30d` | FLOAT64 | The customer's store return visit count with a 30-day decay half-life. | not profiled | not profiled | — | nullable |
| `store_return_visit_count_decay_60d` | FLOAT64 | The customer's store return visit count with a 60-day decay half-life. | not profiled | not profiled | — | nullable |
| `store_return_visit_count_decay_90d` | FLOAT64 | The customer's store return visit count with a 90-day decay half-life. | not profiled | not profiled | — | nullable |
| `store_return_visit_concurrent_ratio_last_180d` | FLOAT64 | The concurrent ratio associated with the customer's store return visits over the last 180 days. | not profiled | not profiled | — | nullable |
| `store_return_visit_concurrent_ratio_last_30d` | FLOAT64 | The concurrent ratio associated with the customer's store return visits over the last 30 days. | not profiled | not profiled | — | nullable |
| `store_return_visit_concurrent_ratio_last_365d` | FLOAT64 | The concurrent ratio associated with the customer's store return visits over the last 365 days. | not profiled | not profiled | — | nullable |
| `store_return_visit_ratio_concurrent_last_90d` | FLOAT64 | This is a ratio related to the customer's store return visits over the last 90 days, though the exact denominator is unclear. | not profiled | not profiled | — | nullable |
| `store_return_visit_ratio_concurrent_cumulative` | FLOAT64 | This is a cumulative ratio related to the customer's store return visits, though the exact denominator is unclear. | not profiled | not profiled | — | nullable |
| `cut_date` | DATE | Cut date | not profiled | not profiled | — | nullable, partition column |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated table is not replaced.
- `GENAI_COIM_DISTILLED` rows are rewritten up to about 120 days after the order is placed, and the whole table was rewritten on 2026-09-02, after both cuts; no pre-cut copy exists (leak guard note). The builder only gates on order date and event date up to the cut and does not apply the 120-day settling rule, so refund and cancel counts for recent orders may hold facts from after the cut. Do not use these columns as features before this is settled.
- The days observed (`observed_days_count`) are written into the SQL as a number: 273 for cut 2026-05-31 and 365 for cut 2026-08-31 (days since the hard-coded start of line history, 2025-09-01). The `cumulative` columns start on that day.
- Store returns are dated by the return visit and are not linked to the original purchase.
- The old table holds buckets 0-9 and 20-99; a slice build would hold 0-9 only.
- Version 2 of the purchase part has its own folder with a build (`customer_returns_cancels_v2`).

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
| `overall_canceled_customer_line_count_last_180d` | 1 | 3 | 0 |
| `overall_canceled_customer_line_count_last_30d` | 1 | 3 | 0 |
| `overall_canceled_customer_line_count_last_365d` | 1 | 3 | 0 |
| `overall_canceled_customer_line_count_last_90d` | 1 | 3 | 0 |
| `cumulative_cancel_customer_line_count` | 1 | 3 | 0 |
| `cancel_customer_line_count_decay_30d` | 12.48 | 3.97 | 0.0 |
| `cancel_customer_line_count_decay_60d` | 12.48 | 3.97 | 0.0 |
| `cancel_customer_line_count_decay_90d` | 12.48 | 3.97 | 0.0 |
| `cancel_customer_order_count_last_180d` | 1 | 3 | 0 |
| `cancel_customer_order_count_last_30d` | 1 | 3 | 0 |
| `cancel_customer_order_count_last_365d` | 1 | 3 | 0 |
| `cancel_customer_order_count_last_90d` | 1 | 3 | 0 |
| `cumulative_cancel_customer_order_count` | 1 | 3 | 0 |
| `cancel_customer_order_rate_last_180d` | 12.48 | 3.97 | 0.0 |
| `cancel_customer_order_rate_last_30d` | 12.48 | 3.97 | 0.0 |
| `cancel_customer_order_rate_last_365d` | 12.48 | 3.97 | 0.0 |
| `cancel_customer_order_rate_last_90d` | 12.48 | 3.97 | 0.0 |
| `cumulative_cancel_customer_order_rate` | 12.48 | 3.97 | 0.0 |
| `online_operations_cancelled_line_count_last_180d` | 1 | 3 | 0 |
| `online_operations_cancelled_line_count_last_30d` | 1 | 3 | 0 |
| `online_operations_cancelled_line_count_last_365d` | 1 | 3 | 0 |
| `online_cancelled_order_line_count_last_90d` | 1 | 3 | 0 |
| `online_cancelled_order_line_cumulative_count` | 1 | 3 | 0 |
| `online_cancelled_order_lines_decayed_count_30d` | 12.48 | 3.97 | 0.0 |
| `online_cancelled_order_lines_decayed_count_60d` | 12.48 | 3.97 | 0.0 |
| `online_cancelled_order_lines_decayed_count_90d` | 12.48 | 3.97 | 0.0 |
| `online_cancelled_order_count_last_180d` | 1 | 3 | 0 |
| `online_cancelled_order_count_last_30d` | 1 | 3 | 0 |
| `online_cancelled_order_count_last_365d` | 1 | 3 | 0 |
| `online_cancelled_order_count_last_90d` | 1 | 3 | 0 |
| `online_cancelled_order_cumulative_count` | 1 | 3 | 0 |
| `online_cancelled_order_rate_last_180d` | 12.48 | 3.97 | 0.0 |
| `online_cancelled_order_rate_last_30d` | 12.48 | 3.97 | 0.0 |
| `online_cancelled_order_rate_last_365d` | 12.48 | 3.97 | 0.0 |
| `online_cancelled_order_rate_last_90d` | 12.48 | 3.97 | 0.0 |
| `online_cancelled_order_cumulative_rate` | 12.48 | 3.97 | 0.0 |
| `is_customer_data_unavailable_last_365d` | true | false | false |
| `observed_days_count` | 1 | 3 | 0 |
| `online_refund_line_count_last_180d` | 1 | 3 | 0 |
| `online_refund_line_count_last_30d` | 1 | 3 | 0 |
| `customer_online_refund_line_count_last_365d` | 1 | 3 | 0 |
| `customer_online_refund_line_count_last_90d` | 1 | 3 | 0 |
| `customer_online_refund_line_count_cumulative` | 1 | 3 | 0 |
| `customer_online_refund_line_count_decay_half_life_30d` | 12.48 | 3.97 | 0.0 |
| `customer_online_refund_line_count_decay_half_life_60d` | 12.48 | 3.97 | 0.0 |
| `customer_online_refund_line_count_decay_half_life_90d` | 12.48 | 3.97 | 0.0 |
| `customer_online_refund_order_count_last_180d` | 1 | 3 | 0 |
| `customer_online_refund_order_count_last_30d` | 1 | 3 | 0 |
| `customer_online_refund_order_count_last_365d` | 1 | 3 | 0 |
| `customer_online_refund_order_count_last_90d` | 1 | 3 | 0 |
| `customer_online_refund_order_count_cumulative` | 1 | 3 | 0 |
| `customer_online_refunded_order_rate_last_180d` | 12.48 | 3.97 | 0.0 |
| `customer_online_refunded_order_rate_last_30d` | 12.48 | 3.97 | 0.0 |
| `customer_online_refunded_order_rate_last_365d` | 12.48 | 3.97 | 0.0 |
| `customer_online_refunded_order_rate_last_90d` | 12.48 | 3.97 | 0.0 |
| `customer_online_refunded_order_rate_cumulative` | 12.48 | 3.97 | 0.0 |
| `customer_store_return_amount_last_180d` | 12.48 | 3.97 | 0.0 |
| `store_return_amount_last_30d` | 12.48 | 3.97 | 0.0 |
| `store_return_amount_last_365d` | 12.48 | 3.97 | 0.0 |
| `store_return_amount_last_90d` | 12.48 | 3.97 | 0.0 |
| `store_return_amount_cumulative` | 12.48 | 3.97 | 0.0 |
| `store_return_units_last_180d` | 12.48 | 3.97 | 0.0 |
| `store_return_units_last_30d` | 12.48 | 3.97 | 0.0 |
| `store_return_units_last_365d` | 12.48 | 3.97 | 0.0 |
| `store_return_units_last_90d` | 12.48 | 3.97 | 0.0 |
| `store_return_units_cumulative` | 12.48 | 3.97 | 0.0 |
| `store_return_visit_count_last_180d` | 1 | 3 | 0 |
| `store_return_visit_count_last_30d` | 1 | 3 | 0 |
| `store_return_visit_count_last_365d` | 1 | 3 | 0 |
| `store_return_visit_count_last_90d` | 1 | 3 | 0 |
| `store_return_visit_count_cumulative` | 1 | 3 | 0 |
| `store_return_visit_count_decay_30d` | 12.48 | 3.97 | 0.0 |
| `store_return_visit_count_decay_60d` | 12.48 | 3.97 | 0.0 |
| `store_return_visit_count_decay_90d` | 12.48 | 3.97 | 0.0 |
| `store_return_visit_concurrent_ratio_last_180d` | 12.48 | 3.97 | 0.0 |
| `store_return_visit_concurrent_ratio_last_30d` | 12.48 | 3.97 | 0.0 |
| `store_return_visit_concurrent_ratio_last_365d` | 12.48 | 3.97 | 0.0 |
| `store_return_visit_ratio_concurrent_last_90d` | 12.48 | 3.97 | 0.0 |
| `store_return_visit_ratio_concurrent_cumulative` | 12.48 | 3.97 | 0.0 |
| `cut_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |

## Evidence

- TABLES: `f25fdd9c-3b3e-4055-b627-64772fd82835` (dataset metadata query).
- COLUMNS: `b8ce7dd1-4de6-418b-ba8f-eaafc96ba518` (dataset metadata query).
- COLUMN_FIELD_PATHS: `282a95a4-7d4f-4a9c-bbc8-2c763a21b491` (dataset metadata query).
- TABLE_OPTIONS: `851501d4-2bb7-4a37-9b83-bfa45ce54045` (dataset metadata query).
- PARTITIONS: `cf7ff785-fdee-4fba-b2f2-4a8003399f3c` (dataset metadata query).
- VIEWS: `50bc1010-bb2f-4cb5-b58f-12dace6e5651` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
