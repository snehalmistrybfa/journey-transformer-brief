# wmt-rev-cdi-prod.campaign_features_level_1.daily_customer_category_activity_v1

- **Logical names:** `daily_customer_category_activity@1`, `features.level_1.daily_customer_category_activity@1`
- **Layer/status:** features.level_1 / slice_versioned; BigQuery: **CLONE**.
- **What a row means:** For each customer and each day with a purchase or return: what the customer bought and returned, at four levels of the product tree.
- **Declared grain:** customer_id, activity_date, hierarchy_level, node_id, is_health_line. This is not a uniqueness test.
- **Partition / cluster:** event_date / customer_bucket, customer_id, hierarchy_level.
- **Coverage:** 2024-06-01 to 2026-11-30, daily (partition IDs). Gaps: none (no missing day between first and last).
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** 27,560,720,822 rows, 3.0 TB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/features/level_1/daily_customer_category_activity/spec.yaml` (see sibling README and SQL)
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
| Known lag | 1 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 2fb1a33a-6e47-40b3-ba3a-f03fc42948e7) |

## Lineage

BigQuery description: "3.0a daily customer x node rollup of cce_l0_lines_ext2y_withhealth_v1 (2024-06-01..2026-11-30), buckets 0-9, 20-64, 120-159. includes health lines (OP-158); is_health_line in grain so health-free = filter. Levels all/dept/category/subcategory (no brand or super-dept in source). deal_spend and cncl_cnt NULL: source has no deal or cancel fields. max_source_date only on rows with a purchase line amount > 0, else NULL. NOTE: store data after 2026-08-31 waits on the open fall-2026 store ID check."

- Spec input `legacy.cce_daily_cust_node_v1`. Lookback 0 days; known_from not set.
- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.cce_daily_cust_node_v1](cce_daily_cust_node_v1.md).
- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.cce_l0_lines_ext2y_withhealth_v1](cce_l0_lines_ext2y_withhealth_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 2 |
| `customer_bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable, cluster column 1 |
| `event_date` | DATE | From the name: event date. | not profiled | not profiled | — | nullable, partition column |
| `hierarchy_level` | STRING | Identifies the level of the hierarchy assigned to the campaign or category node. | not profiled | not profiled | — | nullable, cluster column 3 |
| `hierarchy_node_id` | STRING | Holds the identifier for the hierarchy node assigned to the campaign or category. | not profiled | not profiled | — | nullable |
| `is_health_line` | BOOL | Is health line | not profiled | not profiled | — | nullable |
| `spend` | FLOAT64 | SUM(gmv_order_amt) over lines, online + store | not profiled | not profiled | — | nullable |
| `units` | FLOAT64 | sum plcd_units over order rows | not profiled | not profiled | — | nullable |
| `trips` | INT64 | From the name: trips. | not profiled | not profiled | — | nullable |
| `deal_spend` | FLOAT64 | Deal spend | not profiled | not profiled | — | nullable |
| `return_amount` | FLOAT64 | Return amount | not profiled | not profiled | — | nullable |
| `cancel_count` | INT64 | This is the number of cancellations for the customer and hierarchy node; the field is null in the source described by the inventory. | not profiled | not profiled | — | nullable |
| `online_flag` | INT64 | Online flag | not profiled | not profiled | — | nullable |
| `is_prescription` | INT64 | This indicates whether the customer purchase line is prescription-related. | not profiled | not profiled | — | nullable |
| `purchase_line_count` | INT64 | The value counts purchase lines for the customer on the hierarchy node and event date. | not profiled | not profiled | — | nullable |
| `return_line_count` | INT64 | This is the count of return lines for the customer and hierarchy node on the event date. | not profiled | not profiled | — | nullable |
| `max_source_date` | DATE | Max source date | not profiled | not profiled | — | nullable |

## Quirks and traps

- Store data after 2026-08-31 waits on the open fall-2026 store ID check (note in the old builder). Rows after that day may miss store purchases. Labels that read this table inherit the problem; the old label did too.
- `deal_spend` and `cancel_count` are always NULL. Kept so the columns match the old table.
- The old table ends on 2026-11-30.
- The old table covers buckets 0-9, 20-64 and 120-159 only. Only 0-9 is read here (buckets 10-19 and 160-179 are locked).
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `customer_bucket` | 3 | 7 | 0 |
| `event_date` | 2026-11-30 | 2026-11-21 | 2026-10-21 |
| `hierarchy_level` | site | site | site |
| `hierarchy_node_id` | all | all | all |
| `is_health_line` | true | false | false |
| `spend` | 12.48 | 3.97 | 0.0 |
| `units` | 12.48 | 3.97 | 0.0 |
| `trips` | 1 | 3 | 0 |
| `deal_spend` | 12.48 | 3.97 | 0.0 |
| `return_amount` | 12.48 | 3.97 | 0.0 |
| `cancel_count` | 1 | 3 | 0 |
| `online_flag` | 1 | 3 | 0 |
| `is_prescription` | 1 | 3 | 0 |
| `purchase_line_count` | 1 | 3 | 0 |
| `return_line_count` | 1 | 3 | 0 |
| `max_source_date` | 2026-11-30 | 2026-11-21 | 2026-10-21 |

## Evidence

- TABLES: `4c9d50ad-e164-4cfb-842f-e001439ffab7` (dataset metadata query).
- COLUMNS: `3b09b2ef-a05f-43d7-ab5d-121ad657bf6f` (dataset metadata query).
- COLUMN_FIELD_PATHS: `7f93efb6-97db-4c65-9cad-bdc3ed80ee36` (dataset metadata query).
- TABLE_OPTIONS: `776804fe-79ec-42c8-95a4-8ac5c3a0f002` (dataset metadata query).
- PARTITIONS: `d9656a29-137a-4f55-a6ee-d3a45d05e13c` (dataset metadata query).
- VIEWS: `cb209182-63b2-4c23-bae2-b76d783fca57` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
