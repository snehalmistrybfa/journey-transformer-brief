# wmt-rev-cdi-prod.persona_labeling_campaign.campaign_cust_order_days_v3

- **Logical names:** `legacy.campaign_cust_order_days_v3`
- **Layer/status:** — / —; BigQuery: **BASE TABLE**.
- **What a row means:** "campaign_cust_order_days_v3: customer x day, 2024-12-01..2026-11-15. orders = DISTINCT group_order_nbr (online + store); order_lines = order x department lines (what v2 called orders); spend = SUM(gmv_order_amt) over lines (right: 19c). Lines per order about 2.5 (online about 5.3, store about 1.8). Matches v2 lines and spend to 2026-05-31 (19e). Jun-Nov 2026 read 2026-11-17: recent days may still change at the source. sql/90_campaign/19d"
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** d / cust_uniq_id.
- **Coverage:** 2024-12-01 to 2026-11-15, daily (partition IDs). Gaps: none (no missing day between first and last).
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 9,375,699,822 rows, 767.9 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2024-12-01 (column `d`) |
| Last date | 2026-11-15 |
| Cadence | daily (partition IDs) |
| Gaps | none (no missing day between first and last) |
| Size of the date range | 715 partitions |
| Other date columns | none |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-11-17 |
| Last changed in BigQuery | 2026-11-17 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 62a2e7e7-8ebc-4b5a-9733-70e69c6ef34d) |

## Lineage

BigQuery description: "campaign_cust_order_days_v3: customer x day, 2024-12-01..2026-11-15. orders = DISTINCT group_order_nbr (online + store); order_lines = order x department lines (what v2 called orders); spend = SUM(gmv_order_amt) over lines (right: 19c). Lines per order about 2.5 (online about 5.3, store about 1.8). Matches v2 lines and spend to 2026-05-31 (19e). Jun-Nov 2026 read 2026-11-17: recent days may still change at the source. sql/90_campaign/19d"

- Downstream: [wmt-rev-cdi-prod.campaign_features_level_1.daily_customer_order_days_v3](daily_customer_order_days_v3.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `cust_uniq_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 1 |
| `d` | DATE | This is the calendar date associated with the customer’s campaign activity, orders, or browsing activity. | not profiled | not profiled | — | nullable, partition column |
| `orders` | INT64 | distinct orders that day: online group_order_nbr + store group_order_nbr | not profiled | not profiled | — | nullable |
| `online_orders` | INT64 | From the name: online orders. | not profiled | not profiled | — | nullable |
| `store_orders` | INT64 | From the name: store orders. | not profiled | not profiled | — | nullable |
| `order_lines` | INT64 | order x department lines (what v2 called orders) | not profiled | not profiled | — | nullable |
| `online_lines` | INT64 | From the name: online lines. | not profiled | not profiled | — | nullable |
| `store_lines` | INT64 | From the name: store lines. | not profiled | not profiled | — | nullable |
| `spend` | FLOAT64 | SUM(gmv_order_amt) over lines, online + store | not profiled | not profiled | — | nullable |
| `online_spend` | FLOAT64 | From the name: online spend. | not profiled | not profiled | — | nullable |
| `store_spend` | FLOAT64 | From the name: store spend. | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `cust_uniq_id` | 1 | 3 | 0 |
| `d` | 2026-11-15 | 2026-11-06 | 2026-10-06 |
| `orders` | 1 | 3 | 0 |
| `online_orders` | 1 | 3 | 0 |
| `store_orders` | 1 | 3 | 0 |
| `order_lines` | 1 | 3 | 0 |
| `online_lines` | 1 | 3 | 0 |
| `store_lines` | 1 | 3 | 0 |
| `spend` | 12.48 | 3.97 | 0.0 |
| `online_spend` | 12.48 | 3.97 | 0.0 |
| `store_spend` | 12.48 | 3.97 | 0.0 |

## Evidence

- TABLES: `773b42e7-d16d-4516-8f60-ab1ab2ac089d` (dataset metadata query).
- COLUMNS: `6803b089-5f44-4930-9fc0-9d16f6553e18` (dataset metadata query).
- COLUMN_FIELD_PATHS: `5c8cb28c-f1fd-4a5f-a393-5cb5db1cf073` (dataset metadata query).
- TABLE_OPTIONS: `2ead557b-3918-4f32-8cf4-59276b76599e` (dataset metadata query).
- PARTITIONS: `1fbce3ed-5d49-49c9-be88-5331e9283eb5` (dataset metadata query).
- VIEWS: `73ef7705-e502-461b-858d-0e2dd8c2d81a` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
