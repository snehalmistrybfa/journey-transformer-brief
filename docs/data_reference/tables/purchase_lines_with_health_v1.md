# wmt-rev-cdi-prod.campaign_raw.purchase_lines_with_health_v1

- **Logical names:** `purchase_lines_with_health@1`, `raw.purchase_lines_with_health@1`
- **Layer/status:** raw / slice_versioned; BigQuery: **VIEW**.
- **What a row means:** Every store and online purchase line, health lines included, for customers of buckets 0-9: up to 2025-08-31 the health-free lines and the health lines, from 2025-09-01 the recent with-health tables.
- **Declared grain:** customer_id, visit_date, visit_timestamp, item_number, line_source. This is not a uniqueness test.
- **Partition / cluster:** visit_date (spec) / customer_bucket, customer_id (spec).
- **Coverage:** 2024-06-01 to 2026-11-30, view over 4 base table(s); daily (distinct values of `visit_date`). Gaps: `online_order_lines_with_health_v1` 2025-09-01 to 2026-11-30 (gaps: none (no missing day between first and last)); `purchase_lines_health_free_v1` 2024-06-01 to 2026-08-31 (gaps: none (no missing day between first and last)); `purchase_lines_older_with_health_v1` 2024-06-01 to 2025-08-31 (gaps: none (no missing day between first and last)); `store_order_lines_with_health_v1` 2025-09-01 to 2026-11-30 (gaps: none (no missing day between first and last)).
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** view (no stored rows) rows, 0 logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/purchase_lines_with_health/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2024-06-01 (column `visit_date`) |
| Last date | 2026-11-30 |
| Cadence | view over 4 base table(s); daily (distinct values of `visit_date`) |
| Gaps | `online_order_lines_with_health_v1` 2025-09-01 to 2026-11-30 (gaps: none (no missing day between first and last)); `purchase_lines_health_free_v1` 2024-06-01 to 2026-08-31 (gaps: none (no missing day between first and last)); `purchase_lines_older_with_health_v1` 2024-06-01 to 2025-08-31 (gaps: none (no missing day between first and last)); `store_order_lines_with_health_v1` 2025-09-01 to 2026-11-30 (gaps: none (no missing day between first and last)) |
| Size of the date range | none |
| Other date columns | none |
| Known lag | 1 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | view: dates follow its base tables `wmt-rev-cdi-prod.campaign_raw.online_order_lines_with_health_v1`, `wmt-rev-cdi-prod.campaign_raw.purchase_lines_health_free_v1`, `wmt-rev-cdi-prod.campaign_raw.purchase_lines_older_with_health_v1`, `wmt-rev-cdi-prod.campaign_raw.store_order_lines_with_health_v1` |

## Lineage

BigQuery description: "task 2.4b (D128): with-health lines, buckets 0-9, 20-64, 120-159. 2024-06..2025-08 = norx ext2y + health delta (0-9, 120-159) and all lines (20-64); 2025-09..2026-11 = cce_l0_store_lines_withhealth_v1 + cce_l0_online_lines_withhealth_v1. includes health lines (OP-158). Purchase-date filtered only; no ingestion timestamp. View inputs with customer buckets are restricted to buckets 0–9, 20–119, and 120–159; any narrower view filters still apply."

- Spec input `raw.purchase_lines_health_free@1`. Lookback 0 days; known_from not set.
- Spec input `raw.purchase_lines_older_with_health@1`. Lookback 0 days; known_from not set.
- Spec input `raw.store_order_lines_with_health@1`. Lookback 0 days; known_from not set.
- Spec input `raw.online_order_lines_with_health@1`. Lookback 0 days; known_from not set.
- Upstream: [wmt-rev-cdi-prod.campaign_raw.online_order_lines_with_health_v1](online_order_lines_with_health_v1.md).
- Upstream: [wmt-rev-cdi-prod.campaign_raw.purchase_lines_health_free_v1](purchase_lines_health_free_v1.md).
- Upstream: [wmt-rev-cdi-prod.campaign_raw.purchase_lines_older_with_health_v1](purchase_lines_older_with_health_v1.md).
- Upstream: [wmt-rev-cdi-prod.campaign_raw.store_order_lines_with_health_v1](store_order_lines_with_health_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_features_level_1.daily_customer_category_activity_v2](daily_customer_category_activity_v2.md).
- Downstream: [wmt-rev-cdi-prod.campaign_features_level_1.daily_customer_order_days_v4](daily_customer_order_days_v4.md).
- Downstream: [wmt-rev-cdi-prod.campaign_features_level_1.daily_customer_trips_v2](daily_customer_trips_v2.md).
- Downstream: [wmt-rev-cdi-prod.campaign_features_level_2.customer_journey_journey_behavior_v1](customer_journey_journey_behavior_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_features_level_2.customer_journey_payment_household_v1](customer_journey_payment_household_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_features_level_2.customer_journey_purchase_history_v1](customer_journey_purchase_history_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `amount` | FLOAT64 | Amount | not profiled | not profiled | — | nullable |
| `customer_bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable |
| `bucket_role` | STRING | Bucket role | not profiled | not profiled | — | nullable |
| `channel` | STRING | vehicle: eml or push | not profiled | not profiled | — | nullable |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable |
| `fulfillment_method` | STRING | Fulfillment method | not profiled | not profiled | — | nullable |
| `is_health_line` | BOOL | Is health line | not profiled | not profiled | — | nullable |
| `is_return` | BOOL | Is return | not profiled | not profiled | — | nullable |
| `item_number` | INT64 | Item number | not profiled | not profiled | — | nullable |
| `line_source` | STRING | Line source | not profiled | not profiled | — | nullable |
| `month` | DATE | Month | not profiled | not profiled | — | nullable |
| `merchandise_hierarchy_category_id` | INT64 | Category identifier assigned to the item in the source merchandise hierarchy. | not profiled | not profiled | — | nullable |
| `merchandise_hierarchy_department_id` | INT64 | Department identifier assigned to the item in the source merchandise hierarchy. | not profiled | not profiled | — | nullable |
| `merchandise_hierarchy_subcategory_id` | INT64 | Subcategory identifier assigned to the item in the source merchandise hierarchy. | not profiled | not profiled | — | nullable |
| `quantity` | FLOAT64 | Quantity | not profiled | not profiled | — | nullable |
| `service_name` | STRING | Service name | not profiled | not profiled | — | nullable |
| `trip_key` | STRING | Trip key | not profiled | not profiled | — | nullable |
| `visit_date` | DATE | Visit date | not profiled | not profiled | — | nullable |
| `visit_timestamp` | DATETIME | Visit timestamp | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated table is not replaced.
- NOT a rebuild of the migrated table: only customers of buckets 0-9 are read, while the old table also held other buckets. The migrated table stays the real one and this build must not fill it.
- The old view also reached buckets 20-64 and 120-159; this table reads 0-9.
- The split date between the older and the recent parts is written in the SQL.
- The old view started at 2024-06-01; this build has no lower date of its own (the inputs start there).
- Health lines are allowed model inputs (ruling OP-158, `infra/leak_guard/rules.yaml` `health_inputs`: the old health-free rule is retired as an input ban). The health-free tables stay so that old health-free labels stay true.
- The old view was a view; the pipeline builds a table.
- No unique grain exists: its inputs repeat lines (`raw.online_order_lines_with_health@1` and `raw.purchase_lines_older_with_health@1` have no line id and use `duplicate_rows: multiset` for the same reason). The first test fill (`--test --inputs migrated --run-tag dr1`, 2026-03-02..2026-03-08) stopped on 2026-03-02 with 1,444 repeated keys. Following DECISION 2026-12-14 (d2_decide_opus5) for those inputs, this folder uses the multiset row check too: repeated keys pass the output check, and compare counts every full row on each side. Readers that add up lines (`daily_customer_order_days@4`, `daily_customer_trips@2`) count every repeated line, as the old builders did.
- This is a view. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `amount` | 12.48 | 3.97 | 0.0 |
| `customer_bucket` | 3 | 7 | 0 |
| `bucket_role` | 3 | 7 | 0 |
| `channel` | OG | DOTCOM | STORE |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `fulfillment_method` | delivery | pickup | ship |
| `is_health_line` | true | false | false |
| `is_return` | true | false | false |
| `item_number` | SYN-ITEM-1 | SYN-ITEM-2 | SYN-ITEM-3 |
| `line_source` | syn_line_source_1 | syn_line_source_2 | syn_line_source_3 |
| `month` | 2026-11-30 | 2026-11-21 | 2026-10-21 |
| `merchandise_hierarchy_category_id` | 1 | 3 | 0 |
| `merchandise_hierarchy_department_id` | 1 | 3 | 0 |
| `merchandise_hierarchy_subcategory_id` | 1 | 3 | 0 |
| `quantity` | 12.48 | 3.97 | 0.0 |
| `service_name` | syn_service_name_1 | syn_service_name_2 | syn_service_name_3 |
| `trip_key` | syn_trip_key_1 | syn_trip_key_2 | syn_trip_key_3 |
| `visit_date` | 2026-11-30 | 2026-11-21 | 2026-10-21 |
| `visit_timestamp` | 2026-11-30 10:10:00 | 2026-11-21 10:11:00 | 2026-10-21 10:12:00 |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
