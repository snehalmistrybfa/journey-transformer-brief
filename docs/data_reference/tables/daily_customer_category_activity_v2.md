# wmt-rev-cdi-prod.campaign_features_level_1.daily_customer_category_activity_v2

- **Logical names:** `daily_customer_category_activity@2`, `features.level_1.daily_customer_category_activity@2`
- **Layer/status:** features.level_1 / slice_versioned; BigQuery: **Not listed in current metadata**.
- **What a row means:** For each customer and each day with a purchase or return: what the customer bought and returned, at four levels of the product tree, counted from the purchase lines.
- **Declared grain:** customer_id, activity_date, hierarchy_level, node_id, is_health_line. This is not a uniqueness test.
- **Partition / cluster:** activity_date (spec) / customer_bucket, customer_id, hierarchy_level (spec).
- **Coverage:** not built in BigQuery yet to not built in BigQuery yet, not built. Gaps: not applicable.
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** not in BigQuery yet (checked in `__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, 2026-12-16).
- **Spec:** `tables/features/level_1/daily_customer_category_activity_v2/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | not built in BigQuery yet (column `activity_date`) |
| Last date | not built in BigQuery yet |
| Cadence | not built |
| Gaps | not applicable |
| Size of the date range | none |
| Other date columns | none |
| Known lag | 1 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | not in BigQuery yet |
| Last changed in BigQuery | not in BigQuery yet |
| Evidence | `__TABLES__` and INFORMATION_SCHEMA.COLUMNS show no such table (2026-12-16) |

## Lineage

- Spec input `raw.purchase_lines_with_health@1`. Lookback 0 days; known_from not set.
- Upstream: [wmt-rev-cdi-prod.campaign_raw.purchase_lines_with_health_v1](purchase_lines_with_health_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_features_level_2.customer_journey_category_affinity_v1](customer_journey_category_affinity_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_features_level_2.customer_journey_journey_behavior_v1](customer_journey_journey_behavior_v1.md).

## Columns

Schema source: final SELECT of `tables/features/level_1/daily_customer_category_activity_v2/build.sql` (table not in BigQuery yet; types guessed from the same column name elsewhere, else from the name). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable |
| `customer_bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable |
| `activity_date` | DATE | From the name: activity date. | not profiled | not profiled | — | nullable |
| `hierarchy_level` | STRING | Identifies the level of the hierarchy assigned to the campaign or category node. | not profiled | not profiled | — | nullable |
| `node_id` | STRING | Node id | not profiled | not profiled | — | nullable |
| `is_health_line` | BOOL | Is health line | not profiled | not profiled | — | nullable |
| `spend` | FLOAT64 | SUM(gmv_order_amt) over lines, online + store | not profiled | not profiled | — | nullable |
| `units` | FLOAT64 | sum plcd_units over order rows | not profiled | not profiled | — | nullable |
| `trips` | INT64 | From the name: trips. | not profiled | not profiled | — | nullable |
| `deal_spend` | FLOAT64 | Deal spend | not profiled | not profiled | — | nullable |
| `return_amount` | FLOAT64 | Return amount | not profiled | not profiled | — | nullable |
| `cancel_count` | INT64 | This is the number of cancellations for the customer and hierarchy node; the field is null in the source described by the inventory. | not profiled | not profiled | — | nullable |
| `any_online_line` | INT64 | From the name: any online line. | not profiled | not profiled | — | nullable |
| `any_pharmacy_line` | INT64 | From the name: any pharmacy line. | not profiled | not profiled | — | nullable |
| `purchase_line_count` | INT64 | The value counts purchase lines for the customer on the hierarchy node and event date. | not profiled | not profiled | — | nullable |
| `return_line_count` | INT64 | This is the count of return lines for the customer and hierarchy node on the event date. | not profiled | not profiled | — | nullable |
| `max_source_date` | DATE | Max source date | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false): test builds only (`--test`, reading a same-tag test build of the input) until a review. Its input `raw.purchase_lines_with_health@1` is switched off too. It replaces version 1, which copied the old table `cce_daily_cust_node_v1` (7c move M5).
- Built from the purchase lines, as the old builder was (its source `cce_l0_lines_ext2y_withhealth_v1` is what `raw.purchase_lines_with_health@1` rebuilds). The old builder is `builder_reference.sql` of version 1 (read only).
- NODE IDS (coordinator decision 2026-12-15): the node ids are the line ids (`<department>-<category>-<subcategory>`), kept on purpose for exact parity with the retired table; a level 1 table may not read another level 1 table, so it cannot join `item_category_map@3`. Canonical node ids (`D:10`, `C:100`, `S:1000`) belong to a level 2 reader that joins `item_category_map@3` (a future version, not part of the 7c move). With this version the table no longer reads `cce_daily_cust_node_v1` (7c move M5 counts as moved).
- Store data after 2026-08-31 waits on the open fall-2026 store ID check (note in the old builder). Rows after that day may miss store purchases. Labels that read this table inherit the problem; the old label did too.
- `deal_spend` and `cancel_count` are always NULL. Kept so the columns match version 1.
- DATES (coordinator decision 2026-12-15): the retired builder filled 2024-06-01..2026-11-30 once; that was its fill window, not a rule of the data. Version 2 has no date bound of its own: it builds any requested day, and the runner's input coverage and as-of checks on `raw.purchase_lines_with_health@1` decide whether that day can be built (a day the input does not hold stops the run). `test_build.py` builds a 2024-05-31 and a 2026-12-01 line when requested and shows that the coverage check refuses either day when the input lacks it. The parity compare stays inside the old window (the m5b1 week, 2026-03-02..2026-03-08); a day outside it has no old row to compare with.
- Only buckets 0-9 are read. The old table also held buckets 20-64 and 120-159 (buckets 10-19 and 160-179 are locked).
- Withheld

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `customer_bucket` | 3 | 7 | 0 |
| `activity_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `hierarchy_level` | site | site | site |
| `node_id` | syn_node_id_1 | syn_node_id_2 | syn_node_id_3 |
| `is_health_line` | true | false | false |
| `spend` | 12.48 | 3.97 | 0.0 |
| `units` | 12.48 | 3.97 | 0.0 |
| `trips` | 1 | 3 | 0 |
| `deal_spend` | 12.48 | 3.97 | 0.0 |
| `return_amount` | 12.48 | 3.97 | 0.0 |
| `cancel_count` | 1 | 3 | 0 |
| `any_online_line` | 1 | 3 | 0 |
| `any_pharmacy_line` | 1 | 3 | 0 |
| `purchase_line_count` | 1 | 3 | 0 |
| `return_line_count` | 1 | 3 | 0 |
| `max_source_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |

## Evidence

- TABLES: `4c9d50ad-e164-4cfb-842f-e001439ffab7` (dataset metadata query).
- COLUMNS: `3b09b2ef-a05f-43d7-ab5d-121ad657bf6f` (dataset metadata query).
- COLUMN_FIELD_PATHS: `7f93efb6-97db-4c65-9cad-bdc3ed80ee36` (dataset metadata query).
- TABLE_OPTIONS: `776804fe-79ec-42c8-95a4-8ac5c3a0f002` (dataset metadata query).
- PARTITIONS: `d9656a29-137a-4f55-a6ee-d3a45d05e13c` (dataset metadata query).
- VIEWS: `cb209182-63b2-4c23-bae2-b76d783fca57` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
