# wmt-rev-cdi-prod.campaign_raw.order_line_price_delivery_v1

- **Logical names:** `order_line_price_delivery@1`
- **Layer/status:** raw / migrated_copy_only; BigQuery: **CLONE**.
- **What a row means:** One row per customer and online order placed from 2025-09-01 to the cut: price and delivery measures (late, substituted, cancelled, fees, promotions), kept only for settled orders (placed at least 120 days before the cut).
- **Declared grain:** customer_id, order_number. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2026-05-31 to 2026-08-31, irregular snapshots (2 dates, median 92 days apart) (distinct values of `cut_date`). Gaps: all dates: 2026-05-31, 2026-08-31.
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 20,983,112 rows, 4.2 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/order_line_price_delivery/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2026-05-31 (column `cut_date`) |
| Last date | 2026-08-31 |
| Cadence | irregular snapshots (2 dates, median 92 days apart) (distinct values of `cut_date`) |
| Gaps | all dates: 2026-05-31, 2026-08-31 |
| Size of the date range | 2 distinct dates; about 20,983,100 rows in buckets 0-9; NULL dates in 0 rows |
| Other date columns | `order_date` runs 2025-09-01 to 2026-08-31 |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | aggregate query job 72181e4a-34c6-443a-aab3-f95c51497fb4, buckets 0-9 only |

## Lineage

BigQuery description: "Order-line price paid, promo and delivery fields. K3 (promo codes stop after April 2026). v1 superseded: frozen version."

- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.cce_l0_coim_price_dlvr_v1](cce_l0_coim_price_dlvr_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `cut_date` | DATE | Cut date | not profiled | not profiled | — | nullable |
| `customer_bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable |
| `order_number` | STRING | Order number | not profiled | not profiled | — | nullable |
| `order_date` | DATE | Order date | not profiled | not profiled | — | nullable |
| `settled_flag` | INT64 | Settled flag | not profiled | not profiled | — | nullable |
| `has_matching_fulfillment_order` | INT64 | Whether the settled order matched an order in the fulfillment source. | not profiled | not profiled | — | nullable |
| `late_flag` | INT64 | Late flag | not profiled | not profiled | — | nullable |
| `scheduled_delivery_flag` | INT64 | Scheduled delivery flag | not profiled | not profiled | — | nullable |
| `scheduled_pickup_flag` | INT64 | Scheduled pickup flag | not profiled | not profiled | — | nullable |
| `is_unscheduled_delivery` | INT64 | This indicates whether the delivery was unscheduled. | not profiled | not profiled | — | nullable |
| `is_unscheduled_pickup` | INT64 | Indicates whether the pickup was unscheduled. | not profiled | not profiled | — | nullable |
| `delivery_null_flag` | INT64 | Delivery null flag | not profiled | not profiled | — | nullable |
| `has_unfilled_pick` | INT64 | Whether an item was marked as not picked in the order fulfillment record. | not profiled | not profiled | — | nullable |
| `has_item_substitution` | INT64 | Whether the fulfillment source records an item substitution on the order. | not profiled | not profiled | — | nullable |
| `is_substitution_rejected` | INT64 | This indicates whether a substitution was rejected for the order. | not profiled | not profiled | — | nullable |
| `full_cancel_flag` | INT64 | Full cancel flag | not profiled | not profiled | — | nullable |
| `partial_cancel_flag` | INT64 | Partial cancel flag | not profiled | not profiled | — | nullable |
| `refund_pain_flag` | INT64 | Refund pain flag | not profiled | not profiled | — | nullable |
| `placed_list_amount` | NUMERIC | This gives the list-price amount for items in the placed order. | not profiled | not profiled | — | nullable |
| `unit_price_times_quantity_placed_amount` | NUMERIC | This is the placed amount calculated by multiplying unit price by quantity. | not profiled | not profiled | — | nullable |
| `is_paid_below_list_price` | INT64 | This indicates whether the recorded purchase was paid for below its list price. | not profiled | not profiled | — | nullable |
| `promotional_code_line_count` | INT64 | This is the number of order lines with a promotional code. | not profiled | not profiled | — | nullable |
| `has_promo_code` | INT64 | Indicates whether the order included a promotional code. | not profiled | not profiled | — | nullable |
| `discount_promotion_placed_amount` | NUMERIC | The amount of promotional discount recorded for a customer delivery order. | not profiled | not profiled | — | nullable |
| `slot_fee_amount` | NUMERIC | This is the amount associated with a delivery time-slot fee. | not profiled | not profiled | — | nullable |
| `express_fee_placed_amount` | NUMERIC | This holds the amount of the express delivery fee recorded when the order was placed. | not profiled | not profiled | — | nullable |
| `has_fee_flag` | INT64 | Has fee flag | not profiled | not profiled | — | nullable |
| `placed_order_sales_amount` | NUMERIC | This is the sales amount for placed orders. | not profiled | not profiled | — | nullable |
| `is_just_below_35_dollars` | INT64 | Whether the placed order amount was at least 30 dollars but less than 35 dollars. | not profiled | not profiled | — | nullable |
| `is_at_or_just_above_35_dollars` | INT64 | Whether the placed order amount was at least 35 dollars but less than 40 dollars. | not profiled | not profiled | — | nullable |
| `customer_order_item_line_count` | INT64 | Number of matching source item lines counted for the customer order. | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated table is not replaced.
- Two cuts (2026-05-31 and 2026-08-31) are two files; the migrated table holds the first cut.
- Orders newer than the cut minus 120 days keep their row with empty flags.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `cut_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `customer_bucket` | 3 | 7 | 0 |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `order_number` | SYN-ORDE-1 | SYN-ORDE-2 | SYN-ORDE-3 |
| `order_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `settled_flag` | 1 | 3 | 0 |
| `has_matching_fulfillment_order` | 1 | 3 | 0 |
| `late_flag` | 1 | 3 | 0 |
| `scheduled_delivery_flag` | 1 | 3 | 0 |
| `scheduled_pickup_flag` | 1 | 3 | 0 |
| `is_unscheduled_delivery` | 1 | 3 | 0 |
| `is_unscheduled_pickup` | 1 | 3 | 0 |
| `delivery_null_flag` | 1 | 3 | 0 |
| `has_unfilled_pick` | 1 | 3 | 0 |
| `has_item_substitution` | 1 | 3 | 0 |
| `is_substitution_rejected` | 1 | 3 | 0 |
| `full_cancel_flag` | 1 | 3 | 0 |
| `partial_cancel_flag` | 1 | 3 | 0 |
| `refund_pain_flag` | 1 | 3 | 0 |
| `placed_list_amount` | 12.48 | 3.97 | 0.0 |
| `unit_price_times_quantity_placed_amount` | 12.48 | 3.97 | 0.0 |
| `is_paid_below_list_price` | 1 | 3 | 0 |
| `promotional_code_line_count` | 1 | 3 | 0 |
| `has_promo_code` | 1 | 3 | 0 |
| `discount_promotion_placed_amount` | 12.48 | 3.97 | 0.0 |
| `slot_fee_amount` | 12.48 | 3.97 | 0.0 |
| `express_fee_placed_amount` | 12.48 | 3.97 | 0.0 |
| `has_fee_flag` | 1 | 3 | 0 |
| `placed_order_sales_amount` | 12.48 | 3.97 | 0.0 |
| `is_just_below_35_dollars` | 1 | 3 | 0 |
| `is_at_or_just_above_35_dollars` | 1 | 3 | 0 |
| `customer_order_item_line_count` | 1 | 3 | 0 |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
