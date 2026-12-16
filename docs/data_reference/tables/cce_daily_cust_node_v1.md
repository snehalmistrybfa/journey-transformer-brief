# wmt-rev-cdi-prod.persona_labeling_campaign.cce_daily_cust_node_v1

- **Logical names:** `legacy.cce_daily_cust_node_v1`
- **Layer/status:** — / —; BigQuery: **BASE TABLE**.
- **What a row means:** "3.0a daily customer x node rollup of cce_l0_lines_ext2y_withhealth_v1 (2024-06-01..2026-11-30), buckets 0-9, 20-64, 120-159. includes health lines (OP-158); is_health_line in grain so health-free = filter. Levels all/dept/category/subcategory (no brand or super-dept in source). deal_spend and cncl_cnt NULL: source has no deal or cancel fields. max_source_date only on rows with a purchase line amount > 0, else NULL. NOTE: store data after 2026-08-31 waits on the open fall-2026 store ID check."
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** event_date / bucket_id, cust_uniq_id, hier_level.
- **Coverage:** 2024-06-01 to 2026-11-30, daily (partition IDs). Gaps: none (no missing day between first and last).
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 27,560,720,822 rows, 3.0 TB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2024-06-01 (column `event_date`) |
| Last date | 2026-11-30 |
| Cadence | daily (partition IDs) |
| Gaps | none (no missing day between first and last) |
| Size of the date range | 913 partitions |
| Other date columns | none |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-12-12 |
| Last changed in BigQuery | 2026-12-12 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 62a2e7e7-8ebc-4b5a-9733-70e69c6ef34d) |

## Lineage

BigQuery description: "3.0a daily customer x node rollup of cce_l0_lines_ext2y_withhealth_v1 (2024-06-01..2026-11-30), buckets 0-9, 20-64, 120-159. includes health lines (OP-158); is_health_line in grain so health-free = filter. Levels all/dept/category/subcategory (no brand or super-dept in source). deal_spend and cncl_cnt NULL: source has no deal or cancel fields. max_source_date only on rows with a purchase line amount > 0, else NULL. NOTE: store data after 2026-08-31 waits on the open fall-2026 store ID check."

- Downstream: [wmt-rev-cdi-prod.campaign_features_level_1.daily_customer_category_activity_v1](daily_customer_category_activity_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `cust_uniq_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 2 |
| `bucket_id` | INT64 | From the name: bucket id. | not profiled | not profiled | — | nullable, cluster column 1 |
| `event_date` | DATE | From the name: event date. | not profiled | not profiled | — | nullable, partition column |
| `hier_level` | STRING | Identifies the level of the hierarchy assigned to the campaign or category node. | not profiled | not profiled | — | nullable, cluster column 3 |
| `hier_node_id` | STRING | Holds the identifier for the hierarchy node assigned to the campaign or category. | not profiled | not profiled | — | nullable |
| `is_health_line` | BOOL | Is health line | not profiled | not profiled | — | nullable |
| `spend` | FLOAT64 | SUM(gmv_order_amt) over lines, online + store | not profiled | not profiled | — | nullable |
| `units` | FLOAT64 | sum plcd_units over order rows | not profiled | not profiled | — | nullable |
| `trips` | INT64 | From the name: trips. | not profiled | not profiled | — | nullable |
| `deal_spend` | FLOAT64 | Deal spend | not profiled | not profiled | — | nullable |
| `rtn_amt` | FLOAT64 | Return amount | not profiled | not profiled | — | nullable |
| `cncl_cnt` | INT64 | This is the number of cancellations for the customer and hierarchy node; the field is null in the source described by the inventory. | not profiled | not profiled | — | nullable |
| `online_flag` | INT64 | Online flag | not profiled | not profiled | — | nullable |
| `rx_flag` | INT64 | This indicates whether the customer purchase line is prescription-related. | not profiled | not profiled | — | nullable |
| `n_buy_lines` | INT64 | The value counts purchase lines for the customer on the hierarchy node and event date. | not profiled | not profiled | — | nullable |
| `n_rtn_lines` | INT64 | This is the count of return lines for the customer and hierarchy node on the event date. | not profiled | not profiled | — | nullable |
| `max_source_date` | DATE | Max source date | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `cust_uniq_id` | 1 | 3 | 0 |
| `bucket_id` | 3 | 7 | 0 |
| `event_date` | 2026-11-30 | 2026-11-21 | 2026-10-21 |
| `hier_level` | syn_hier_level_1 | syn_hier_level_2 | syn_hier_level_3 |
| `hier_node_id` | syn_hier_node_id_1 | syn_hier_node_id_2 | syn_hier_node_id_3 |
| `is_health_line` | true | false | false |
| `spend` | 12.48 | 3.97 | 0.0 |
| `units` | 12.48 | 3.97 | 0.0 |
| `trips` | 1 | 3 | 0 |
| `deal_spend` | 12.48 | 3.97 | 0.0 |
| `rtn_amt` | 12.48 | 3.97 | 0.0 |
| `cncl_cnt` | 1 | 3 | 0 |
| `online_flag` | 1 | 3 | 0 |
| `rx_flag` | 1 | 3 | 0 |
| `n_buy_lines` | 1 | 3 | 0 |
| `n_rtn_lines` | 1 | 3 | 0 |
| `max_source_date` | 2026-11-30 | 2026-11-21 | 2026-10-21 |

## Evidence

- TABLES: `773b42e7-d16d-4516-8f60-ab1ab2ac089d` (dataset metadata query).
- COLUMNS: `6803b089-5f44-4930-9fc0-9d16f6553e18` (dataset metadata query).
- COLUMN_FIELD_PATHS: `5c8cb28c-f1fd-4a5f-a393-5cb5db1cf073` (dataset metadata query).
- TABLE_OPTIONS: `2ead557b-3918-4f32-8cf4-59276b76599e` (dataset metadata query).
- PARTITIONS: `1fbce3ed-5d49-49c9-be88-5331e9283eb5` (dataset metadata query).
- VIEWS: `73ef7705-e502-461b-858d-0e2dd8c2d81a` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
