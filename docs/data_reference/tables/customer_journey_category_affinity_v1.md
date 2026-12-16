# wmt-rev-cdi-prod.campaign_features_level_2.customer_journey_category_affinity_v1

- **Logical names:** `customer_journey_category_affinity@1`, `features.level_2.customer_journey_category_affinity@1`
- **Layer/status:** features.level_2 / slice_versioned; BigQuery: **Not listed in current metadata**.
- **What a row means:** Journey family 6b. For each customer with a purchase row in a finished calendar month, as of the first day of the next month: how the customer's dollars spread over departments, categories and subcategories (distinct nodes, share of the biggest and the three biggest, entropy, share with no node, days since the biggest node was last bought). Super-department, brand, private label, browsing and business-unit spend are columns that stay NULL until their sources are bound (see known issues).
- **Declared grain:** customer_id, as_of_date, window_end, window_days, window_kind. This is not a uniqueness test.
- **Partition / cluster:** as_of_date (spec) / customer_bucket, customer_id (spec).
- **Coverage:** not built in BigQuery yet to not built in BigQuery yet, not built. Gaps: not applicable.
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** not in BigQuery yet (checked in `__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, 2026-12-16).
- **Spec:** `tables/features/level_2/customer_journey/category_affinity/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | not built in BigQuery yet (column `as_of_date`) |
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

- Spec input `features.level_1.daily_customer_category_activity@2`. Lookback 31 days; known_from not set.
- Upstream: [wmt-rev-cdi-prod.campaign_features_level_1.daily_customer_category_activity_v2](daily_customer_category_activity_v2.md).
- Downstream: [wmt-rev-cdi-prod.campaign_features_level_2.customer_journey_monthly_matrix_v1](customer_journey_monthly_matrix_v1.md).

## Columns

Schema source: final SELECT of `tables/features/level_2/customer_journey/category_affinity/build.sql` (table not in BigQuery yet; types guessed from the same column name elsewhere, else from the name). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable |
| `customer_bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable |
| `as_of_date` | DATE | From the name: as of date. | not profiled | not profiled | — | nullable |
| `window_end` | DATE | last day of the window read; the month end or the send-log end | not profiled | not profiled | — | nullable |
| `window_days` | INT64 | From the name: window days. | not profiled | not profiled | — | nullable |
| `window_kind` | STRING | From the name: window kind. | not profiled | not profiled | — | nullable |
| `coverage_status` | STRING | From the name: coverage status. | not profiled | not profiled | — | nullable |
| `coverage_reason` | STRING | From the name: coverage reason. | not profiled | not profiled | — | nullable |
| `covered_days` | INT64 | From the name: covered days. | not profiled | not profiled | — | nullable |
| `max_input_known_date` | DATE | From the name: max input known date. | not profiled | not profiled | — | nullable |
| `overall_spend_total` | FLOAT64 | From the name: overall spend total. | not profiled | not profiled | — | nullable |
| `overall_units_total` | FLOAT64 | From the name: overall units total. | not profiled | not profiled | — | nullable |
| `overall_orders_count` | INT64 | From the name: overall orders count. | not profiled | not profiled | — | nullable |
| `health_spend_share` | FLOAT64 | From the name: health spend share. | not profiled | not profiled | — | nullable |
| `department_nodes_distinct` | INT64 | From the name: department nodes distinct. | not profiled | not profiled | — | nullable |
| `department_top1_spend_share` | FLOAT64 | From the name: department top1 spend share. | not profiled | not profiled | — | nullable |
| `department_top3_spend_share` | FLOAT64 | From the name: department top3 spend share. | not profiled | not profiled | — | nullable |
| `department_spend_entropy` | FLOAT64 | From the name: department spend entropy. | not profiled | not profiled | — | nullable |
| `department_unmapped_spend_share` | FLOAT64 | From the name: department unmapped spend share. | not profiled | not profiled | — | nullable |
| `department_top_node_days_since_last_purchase` | INT64 | From the name: department top node days since last purchase. | not profiled | not profiled | — | nullable |
| `category_nodes_distinct` | INT64 | From the name: category nodes distinct. | not profiled | not profiled | — | nullable |
| `category_top1_spend_share` | FLOAT64 | From the name: category top1 spend share. | not profiled | not profiled | — | nullable |
| `category_top3_spend_share` | FLOAT64 | From the name: category top3 spend share. | not profiled | not profiled | — | nullable |
| `category_spend_entropy` | FLOAT64 | From the name: category spend entropy. | not profiled | not profiled | — | nullable |
| `category_unmapped_spend_share` | FLOAT64 | From the name: category unmapped spend share. | not profiled | not profiled | — | nullable |
| `category_top_node_days_since_last_purchase` | INT64 | From the name: category top node days since last purchase. | not profiled | not profiled | — | nullable |
| `subcategory_nodes_distinct` | INT64 | From the name: subcategory nodes distinct. | not profiled | not profiled | — | nullable |
| `subcategory_top1_spend_share` | FLOAT64 | From the name: subcategory top1 spend share. | not profiled | not profiled | — | nullable |
| `subcategory_top3_spend_share` | FLOAT64 | From the name: subcategory top3 spend share. | not profiled | not profiled | — | nullable |
| `subcategory_spend_entropy` | FLOAT64 | From the name: subcategory spend entropy. | not profiled | not profiled | — | nullable |
| `subcategory_unmapped_spend_share` | FLOAT64 | From the name: subcategory unmapped spend share. | not profiled | not profiled | — | nullable |
| `subcategory_top_node_days_since_last_purchase` | INT64 | From the name: subcategory top node days since last purchase. | not profiled | not profiled | — | nullable |
| `super_department_nodes_distinct` | INT64 | From the name: super department nodes distinct. | not profiled | not profiled | — | nullable |
| `super_department_top1_spend_share` | FLOAT64 | From the name: super department top1 spend share. | not profiled | not profiled | — | nullable |
| `super_department_top3_spend_share` | FLOAT64 | From the name: super department top3 spend share. | not profiled | not profiled | — | nullable |
| `super_department_spend_entropy` | FLOAT64 | From the name: super department spend entropy. | not profiled | not profiled | — | nullable |
| `super_department_unmapped_spend_share` | FLOAT64 | From the name: super department unmapped spend share. | not profiled | not profiled | — | nullable |
| `super_department_top_node_days_since_last_purchase` | INT64 | From the name: super department top node days since last purchase. | not profiled | not profiled | — | nullable |
| `private_label_spend_share` | FLOAT64 | From the name: private label spend share. | not profiled | not profiled | — | nullable |
| `brand_nodes_distinct` | INT64 | From the name: brand nodes distinct. | not profiled | not profiled | — | nullable |
| `department_top1_spend_share_trend` | FLOAT64 | From the name: department top1 spend share trend. | not profiled | not profiled | — | nullable |
| `browse_page_views_count` | INT64 | From the name: browse page views count. | not profiled | not profiled | — | nullable |
| `browse_searches_count` | INT64 | From the name: browse searches count. | not profiled | not profiled | — | nullable |
| `browse_cart_adds_count` | INT64 | From the name: browse cart adds count. | not profiled | not profiled | — | nullable |
| `browse_nodes_distinct` | INT64 | From the name: browse nodes distinct. | not profiled | not profiled | — | nullable |
| `browse_without_purchase_nodes_share` | FLOAT64 | From the name: browse without purchase nodes share. | not profiled | not profiled | — | nullable |
| `browse_id_map_pre_freeze` | BOOL | From the name: browse id map pre freeze. | not profiled | not profiled | — | nullable |
| `food_business_unit_spend_total` | FLOAT64 | From the name: food business unit spend total. | not profiled | not profiled | — | nullable |
| `consumables_business_unit_spend_total` | FLOAT64 | From the name: consumables business unit spend total. | not profiled | not profiled | — | nullable |
| `hardlines_business_unit_spend_total` | FLOAT64 | From the name: hardlines business unit spend total. | not profiled | not profiled | — | nullable |
| `style_business_unit_spend_total` | FLOAT64 | From the name: style business unit spend total. | not profiled | not profiled | — | nullable |
| `health_business_unit_spend_total` | FLOAT64 | From the name: health business unit spend total. | not profiled | not profiled | — | nullable |
| `other_business_unit_spend_total` | FLOAT64 | From the name: other business unit spend total. | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false): test builds only (`--test`, reading a same-tag test build of `features.level_1.daily_customer_category_activity@2`) until the journey graph is reviewed and the owner approves a backfill.
- Rows exist only for as-of dates that are the first day of a month and for customers with a row in the level 1 table in that month. There is no customer spine in the pipeline yet, so an inactive customer has no row here; the monthly matrix (M1) adds the spine and reads a missing row in a covered month as an observed zero. A month before 2024-06-01 has no rows at all.
- window_kind is `calendar_month` only; exact send-slot windows need the anchor plan and are not built in version 1.
- The level 1 table has four levels: all, department, category and subcategory. There is no super-department level (`department_super_department_map@2` is a cut-dated map that is not bound), so the `super_department_*` columns are NULL (2026-12-15).
- These are NULL for lack of a source (2026-12-15): brand and private label (`private_label_spend_share`, `brand_nodes_distinct`: the item bridge is not bound); `browse_*` (`daily_customer_browsing@4` carries `known_from: 2026-08-31`, so the runner refuses every earlier as-of date; `browse_id_map_pre_freeze` is the freeze flag and is always filled); the six `*_business_unit_spend_total` (`monthly_customer_spend_by_business_unit@1` has the same `known_from` and a 32-day load lag); `department_top1_spend_share_trend` (needs the months before the window, which version 1 does not read).
- Shares are over the spend of nodes the lines could name. `*_unmapped_spend_share` is the share of the level's positive spend with no node (`unknown`). Nodes with zero or negative net spend are not counted; returns never reduce spend.
- Measures are published only when every window day has a row somewhere in the level 1 table (`covered_days = window_days`) and the lines started on or before the window start; otherwise coverage_status is `short_history` (or `no_data` before 2024-06-01) and the measures are NULL, never partial totals.
- One node, one weight: each line counts once at each level with the department, category and subcategory ids it carries on the day it is bought; a category that sits under two departments is two nodes of two departments. No later hierarchy is applied.
- `overall_orders_count` here sums the level 1 trip counts of the `all` rows, which are split by health flag: a trip with health and other lines on one day counts twice, and zero-amount trips count. On the 2025-10 pilot it is 6,090,204 against 5,417,173 orders in `customer_journey_purchase_history` (the correct count). Use the 6a column; this one stays only for the share base and is to be dropped in version 2 (2026-12-15).
- Rows are buckets 0-9 only (the level 1 input holds nothing else).
- `id_map_freeze_day` 2026-02-01 is a placeholder for the February 2026 identity freeze and is not confirmed.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `customer_bucket` | 3 | 7 | 0 |
| `as_of_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `window_end` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `window_days` | 1 | 3 | 0 |
| `window_kind` | syn_window_kind_1 | syn_window_kind_2 | syn_window_kind_3 |
| `coverage_status` | syn_coverage_sta_1 | syn_coverage_sta_2 | syn_coverage_sta_3 |
| `coverage_reason` | syn_coverage_rea_1 | syn_coverage_rea_2 | syn_coverage_rea_3 |
| `covered_days` | 1 | 3 | 0 |
| `max_input_known_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `overall_spend_total` | 12.48 | 3.97 | 0.0 |
| `overall_units_total` | 12.48 | 3.97 | 0.0 |
| `overall_orders_count` | 1 | 3 | 0 |
| `health_spend_share` | 12.48 | 3.97 | 0.0 |
| `department_nodes_distinct` | 1 | 3 | 0 |
| `department_top1_spend_share` | 12.48 | 3.97 | 0.0 |
| `department_top3_spend_share` | 12.48 | 3.97 | 0.0 |
| `department_spend_entropy` | 12.48 | 3.97 | 0.0 |
| `department_unmapped_spend_share` | 12.48 | 3.97 | 0.0 |
| `department_top_node_days_since_last_purchase` | 1 | 3 | 0 |
| `category_nodes_distinct` | 1 | 3 | 0 |
| `category_top1_spend_share` | 12.48 | 3.97 | 0.0 |
| `category_top3_spend_share` | 12.48 | 3.97 | 0.0 |
| `category_spend_entropy` | 12.48 | 3.97 | 0.0 |
| `category_unmapped_spend_share` | 12.48 | 3.97 | 0.0 |
| `category_top_node_days_since_last_purchase` | 1 | 3 | 0 |
| `subcategory_nodes_distinct` | 1 | 3 | 0 |
| `subcategory_top1_spend_share` | 12.48 | 3.97 | 0.0 |
| `subcategory_top3_spend_share` | 12.48 | 3.97 | 0.0 |
| `subcategory_spend_entropy` | 12.48 | 3.97 | 0.0 |
| `subcategory_unmapped_spend_share` | 12.48 | 3.97 | 0.0 |
| `subcategory_top_node_days_since_last_purchase` | 1 | 3 | 0 |
| `super_department_nodes_distinct` | 1 | 3 | 0 |
| `super_department_top1_spend_share` | 12.48 | 3.97 | 0.0 |
| `super_department_top3_spend_share` | 12.48 | 3.97 | 0.0 |
| `super_department_spend_entropy` | 12.48 | 3.97 | 0.0 |
| `super_department_unmapped_spend_share` | 12.48 | 3.97 | 0.0 |
| `super_department_top_node_days_since_last_purchase` | 1 | 3 | 0 |
| `private_label_spend_share` | 12.48 | 3.97 | 0.0 |
| `brand_nodes_distinct` | 1 | 3 | 0 |
| `department_top1_spend_share_trend` | 12.48 | 3.97 | 0.0 |
| `browse_page_views_count` | 1 | 3 | 0 |
| `browse_searches_count` | 1 | 3 | 0 |
| `browse_cart_adds_count` | 1 | 3 | 0 |
| `browse_nodes_distinct` | 1 | 3 | 0 |
| `browse_without_purchase_nodes_share` | 12.48 | 3.97 | 0.0 |
| `browse_id_map_pre_freeze` | true | false | false |
| `food_business_unit_spend_total` | 12.48 | 3.97 | 0.0 |
| `consumables_business_unit_spend_total` | 12.48 | 3.97 | 0.0 |
| `hardlines_business_unit_spend_total` | 12.48 | 3.97 | 0.0 |
| `style_business_unit_spend_total` | 12.48 | 3.97 | 0.0 |
| `health_business_unit_spend_total` | 12.48 | 3.97 | 0.0 |
| `other_business_unit_spend_total` | 12.48 | 3.97 | 0.0 |

## Evidence

- TABLES: `f25fdd9c-3b3e-4055-b627-64772fd82835` (dataset metadata query).
- COLUMNS: `b8ce7dd1-4de6-418b-ba8f-eaafc96ba518` (dataset metadata query).
- COLUMN_FIELD_PATHS: `282a95a4-7d4f-4a9c-bbc8-2c763a21b491` (dataset metadata query).
- TABLE_OPTIONS: `851501d4-2bb7-4a37-9b83-bfa45ce54045` (dataset metadata query).
- PARTITIONS: `cf7ff785-fdee-4fba-b2f2-4a8003399f3c` (dataset metadata query).
- VIEWS: `50bc1010-bb2f-4cb5-b58f-12dace6e5651` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
