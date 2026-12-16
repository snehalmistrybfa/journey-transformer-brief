# wmt-rev-cdi-prod.persona_labeling_campaign.cce_l0_coim_price_dlvr_v1

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2026-05-31 to 2026-08-31, irregular snapshots (2 dates, median 92 days apart) (distinct values of `cut_dt`). Gaps: all dates: 2026-05-31, 2026-08-31.
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 20,983,112 rows, 4.2 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2026-05-31 (column `cut_dt`) |
| Last date | 2026-08-31 |
| Cadence | irregular snapshots (2 dates, median 92 days apart) (distinct values of `cut_dt`) |
| Gaps | all dates: 2026-05-31, 2026-08-31 |
| Size of the date range | 2 distinct dates; about 20,983,100 rows in buckets 0-9; NULL dates in 0 rows |
| Other date columns | `order_dt` runs 2025-09-01 to 2026-08-31 |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-12-12 |
| Last changed in BigQuery | 2026-12-12 |
| Evidence | aggregate query job f7234333-bea0-46fc-84cc-262699ec8925, buckets 0-9 only |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_raw.order_line_price_delivery_v1](order_line_price_delivery_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `cut_dt` | DATE | Cut date | not profiled | not profiled | — | nullable |
| `bucket_id` | INT64 | From the name: bucket id. | not profiled | not profiled | — | nullable |
| `cust_uniq_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable |
| `order_nbr` | STRING | Order number | not profiled | not profiled | — | nullable |
| `order_dt` | DATE | Order date | not profiled | not profiled | — | nullable |
| `settled_flag` | INT64 | Settled flag | not profiled | not profiled | — | nullable |
| `po_match_flag` | INT64 | Whether the settled order matched an order in the fulfillment source. | not profiled | not profiled | — | nullable |
| `late_flag` | INT64 | Late flag | not profiled | not profiled | — | nullable |
| `sched_dlvr_flag` | INT64 | Scheduled delivery flag | not profiled | not profiled | — | nullable |
| `sched_pickup_flag` | INT64 | Scheduled pickup flag | not profiled | not profiled | — | nullable |
| `unsched_dlvr_flag` | INT64 | This indicates whether the delivery was unscheduled. | not profiled | not profiled | — | nullable |
| `unsched_pickup_flag` | INT64 | Indicates whether the pickup was unscheduled. | not profiled | not profiled | — | nullable |
| `dlvr_null_flag` | INT64 | Delivery null flag | not profiled | not profiled | — | nullable |
| `nilpick_flag` | INT64 | Whether an item was marked as not picked in the order fulfillment record. | not profiled | not profiled | — | nullable |
| `subs_flag` | INT64 | Whether the fulfillment source records an item substitution on the order. | not profiled | not profiled | — | nullable |
| `rej_subs_flag` | INT64 | This indicates whether a substitution was rejected for the order. | not profiled | not profiled | — | nullable |
| `full_cancel_flag` | INT64 | Full cancel flag | not profiled | not profiled | — | nullable |
| `partial_cancel_flag` | INT64 | Partial cancel flag | not profiled | not profiled | — | nullable |
| `refund_pain_flag` | INT64 | Refund pain flag | not profiled | not profiled | — | nullable |
| `list_plcd_amt` | NUMERIC | This gives the list-price amount for items in the placed order. | not profiled | not profiled | — | nullable |
| `unit_x_qty_plcd_amt` | NUMERIC | This is the placed amount calculated by multiplying unit price by quantity. | not profiled | not profiled | — | nullable |
| `paid_below_list_plcd_flag` | INT64 | This indicates whether the recorded purchase was paid for below its list price. | not profiled | not profiled | — | nullable |
| `n_lines_promo_cd` | INT64 | This is the number of order lines with a promotional code. | not profiled | not profiled | — | nullable |
| `has_promo_cd_flag` | INT64 | Indicates whether the order included a promotional code. | not profiled | not profiled | — | nullable |
| `disc_promo_plcd_amt` | NUMERIC | The amount of promotional discount recorded for a customer delivery order. | not profiled | not profiled | — | nullable |
| `slot_fee_plcd_amt` | NUMERIC | This is the amount associated with a delivery time-slot fee. | not profiled | not profiled | — | nullable |
| `xprs_fee_plcd_amt` | NUMERIC | This holds the amount of the express delivery fee recorded when the order was placed. | not profiled | not profiled | — | nullable |
| `has_fee_flag` | INT64 | Has fee flag | not profiled | not profiled | — | nullable |
| `gmv_plcd_amt` | NUMERIC | This is the sales amount for placed orders. | not profiled | not profiled | — | nullable |
| `near35_under_flag` | INT64 | Whether the placed order amount was at least 30 dollars but less than 35 dollars. | not profiled | not profiled | — | nullable |
| `near35_over_flag` | INT64 | Whether the placed order amount was at least 35 dollars but less than 40 dollars. | not profiled | not profiled | — | nullable |
| `n_lines_coim` | INT64 | Number of matching source item lines counted for the customer order. | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `cut_dt` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `bucket_id` | 3 | 7 | 0 |
| `cust_uniq_id` | 1 | 3 | 0 |
| `order_nbr` | SYN-ORDE-1 | SYN-ORDE-2 | SYN-ORDE-3 |
| `order_dt` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `settled_flag` | 1 | 3 | 0 |
| `po_match_flag` | 1 | 3 | 0 |
| `late_flag` | 1 | 3 | 0 |
| `sched_dlvr_flag` | 1 | 3 | 0 |
| `sched_pickup_flag` | 1 | 3 | 0 |
| `unsched_dlvr_flag` | 1 | 3 | 0 |
| `unsched_pickup_flag` | 1 | 3 | 0 |
| `dlvr_null_flag` | 1 | 3 | 0 |
| `nilpick_flag` | 1 | 3 | 0 |
| `subs_flag` | 1 | 3 | 0 |
| `rej_subs_flag` | 1 | 3 | 0 |
| `full_cancel_flag` | 1 | 3 | 0 |
| `partial_cancel_flag` | 1 | 3 | 0 |
| `refund_pain_flag` | 1 | 3 | 0 |
| `list_plcd_amt` | 12.48 | 3.97 | 0.0 |
| `unit_x_qty_plcd_amt` | 12.48 | 3.97 | 0.0 |
| `paid_below_list_plcd_flag` | 1 | 3 | 0 |
| `n_lines_promo_cd` | 1 | 3 | 0 |
| `has_promo_cd_flag` | 1 | 3 | 0 |
| `disc_promo_plcd_amt` | 12.48 | 3.97 | 0.0 |
| `slot_fee_plcd_amt` | 12.48 | 3.97 | 0.0 |
| `xprs_fee_plcd_amt` | 12.48 | 3.97 | 0.0 |
| `has_fee_flag` | 1 | 3 | 0 |
| `gmv_plcd_amt` | 12.48 | 3.97 | 0.0 |
| `near35_under_flag` | 1 | 3 | 0 |
| `near35_over_flag` | 1 | 3 | 0 |
| `n_lines_coim` | 1 | 3 | 0 |

## Evidence

- TABLES: `773b42e7-d16d-4516-8f60-ab1ab2ac089d` (dataset metadata query).
- COLUMNS: `6803b089-5f44-4930-9fc0-9d16f6553e18` (dataset metadata query).
- COLUMN_FIELD_PATHS: `5c8cb28c-f1fd-4a5f-a393-5cb5db1cf073` (dataset metadata query).
- TABLE_OPTIONS: `2ead557b-3918-4f32-8cf4-59276b76599e` (dataset metadata query).
- PARTITIONS: `1fbce3ed-5d49-49c9-be88-5331e9283eb5` (dataset metadata query).
- VIEWS: `73ef7705-e502-461b-858d-0e2dd8c2d81a` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
