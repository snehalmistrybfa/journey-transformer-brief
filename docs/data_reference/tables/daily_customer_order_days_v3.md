# wmt-rev-cdi-prod.campaign_features_level_1.daily_customer_order_days_v3

- **Logical names:** `daily_customer_order_days@3`, `features.level_1.daily_customer_order_days@3`
- **Layer/status:** features.level_1 / slice_versioned; BigQuery: **CLONE**.
- **What a row means:** One row for each customer and each day on which the customer had an order.
- **Declared grain:** customer_id, activity_date. This is not a uniqueness test.
- **Partition / cluster:** d / customer_id.
- **Coverage:** 2024-12-01 to 2026-11-15, daily (partition IDs). Gaps: none (no missing day between first and last).
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** 9,375,699,822 rows, 767.9 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/features/level_1/daily_customer_order_days/spec.yaml` (see sibling README and SQL)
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
| Known lag | 1 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | input `legacy.cce_camp_send_mapstatus_c0831_v3` known from 2026-08-31 |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 2fb1a33a-6e47-40b3-ba3a-f03fc42948e7) |

## Lineage

BigQuery description: "campaign_cust_order_days_v3: customer x day, 2024-12-01..2026-11-15. orders = DISTINCT group_order_nbr (online + store); order_lines = order x department lines (what v2 called orders); spend = SUM(gmv_order_amt) over lines (right: 19c). Lines per order about 2.5 (online about 5.3, store about 1.8). Matches v2 lines and spend to 2026-05-31 (19e). Jun-Nov 2026 read 2026-11-17: recent days may still change at the source. sql/90_campaign/19d"

- Spec input `legacy.campaign_cust_order_days_v3`. Lookback 0 days; known_from not set.
- Spec input `legacy.cce_camp_send_mapstatus_c0831_v3`. Lookback 0 days; known_from 2026-08-31.
- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.campaign_cust_order_days_v3](campaign_cust_order_days_v3.md).
- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.cce_camp_send_mapstatus_c0831_v3](cce_camp_send_mapstatus_c0831_v3.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 1 |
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

- The last day of data is 2026-11-15, not 2026-11-30 as in `configs/cuts.yaml`. Labels that use this table must stop at 2026-11-15.
- Because the old table has no bucket column, BigQuery cannot skip customers: the join limits the rows but not the bytes. A dry run of one day reads 1.14 GB either way. The new table is clustered by bucket, so every later step reads only about 1% of it.
- Not carried over: the old daily any-order flag. The old label takes it per source row (trips > 0 and spend > 0 on any row of the day) before rows are added up; this source only has the added-up day, so the label built from `order_count > 0 AND spend_total > 0` can differ on a day with several source rows (a purchase offset by a return). The old source rows are not available here, so the difference is measured in `parity/compare_campaign_outcomes.sql` instead (`new_0_old_1`).
- Days with no order have no row, so this table alone cannot tell "no orders" from "day not built". The spend history uses the days that have any row at all as the proof that a day was built.
- Not checked yet: one row per customer per day in the old table (the check `unique_grain` does it on the run). The old table may overlap with `daily_customer_trips`; the migration map says step 2 decides.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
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

- TABLES: `4c9d50ad-e164-4cfb-842f-e001439ffab7` (dataset metadata query).
- COLUMNS: `3b09b2ef-a05f-43d7-ab5d-121ad657bf6f` (dataset metadata query).
- COLUMN_FIELD_PATHS: `7f93efb6-97db-4c65-9cad-bdc3ed80ee36` (dataset metadata query).
- TABLE_OPTIONS: `776804fe-79ec-42c8-95a4-8ac5c3a0f002` (dataset metadata query).
- PARTITIONS: `d9656a29-137a-4f55-a6ee-d3a45d05e13c` (dataset metadata query).
- VIEWS: `cb209182-63b2-4c23-bae2-b76d783fca57` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
