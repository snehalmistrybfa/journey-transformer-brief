# wmt-rev-cdi-prod.campaign_raw.online_order_lines_full_universe_v1

- **Logical names:** `online_order_lines_full_universe@1`, `raw.online_order_lines_full_universe@1`
- **Layer/status:** raw / slice_versioned; BigQuery: **Not listed in current metadata**.
- **What a row means:** One row per online order line of the source table csol_v4_online, with the item hierarchy, brand, fulfilment, amount and return flag.
- **Declared grain:** customer_id, visit_date, visit_timestamp, item_number, group_order_number. This is not a uniqueness test.
- **Partition / cluster:** visit_date (spec) / customer_bucket, customer_id (spec).
- **Coverage:** not built in BigQuery yet to not built in BigQuery yet, not built. Gaps: not applicable.
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** not in BigQuery yet (checked in `__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, 2026-12-16).
- **Spec:** `tables/raw/online_order_lines_full_universe/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | not built in BigQuery yet (column `visit_date`) |
| Last date | not built in BigQuery yet |
| Cadence | not built |
| Gaps | not applicable |
| Size of the date range | none |
| Other date columns | none |
| Known lag | 1 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | input `legacy.cce_u_universe_v0` known from 2026-08-31 |
| Created in BigQuery | not in BigQuery yet |
| Last changed in BigQuery | not in BigQuery yet |
| Evidence | `__TABLES__` and INFORMATION_SCHEMA.COLUMNS show no such table (2026-12-16) |

## Lineage

- Spec input `legacy.csol_v4_online`. Lookback 0 days; known_from not set.
- Spec input `legacy.cce_u_universe_v0`. Lookback 0 days; known_from 2026-08-31.
- Upstream: [wmt-marketing-gcia-prod.cai_core_tables.csol_v4_online](csol_v4_online.md).
- Upstream: [wmt-rev-cdi-prod.persona_labeling_scratch.cce_u_universe_v0](cce_u_universe_v0.md).
- Downstream: [wmt-rev-cdi-prod.campaign_raw.online_order_lines_with_health_v1](online_order_lines_with_health_v1.md).

## Columns

Schema source: final SELECT of `tables/raw/online_order_lines_full_universe/build.sql` (table not in BigQuery yet; types guessed from the same column name elsewhere, else from the name). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable |
| `customer_bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable |
| `in_universe` | BOOL | In universe | not profiled | not profiled | — | nullable |
| `household_id` | INT64 | Household id | not profiled | not profiled | — | nullable |
| `visit_date` | DATE | Visit date | not profiled | not profiled | — | nullable |
| `month` | DATE | Month | not profiled | not profiled | — | nullable |
| `period` | STRING | Period | not profiled | not profiled | — | nullable |
| `visit_timestamp` | DATETIME | Visit timestamp | not profiled | not profiled | — | nullable |
| `visit_hour` | INT64 | Visit hour | not profiled | not profiled | — | nullable |
| `group_order_number` | STRING | Group order number | not profiled | not profiled | — | nullable |
| `visit_number` | STRING | Visit number | not profiled | not profiled | — | nullable |
| `store_number` | STRING | Store number | not profiled | not profiled | — | nullable |
| `scan_type` | STRING | Scan type | not profiled | not profiled | — | nullable |
| `item_number` | INT64 | Item number | not profiled | not profiled | — | nullable |
| `item_key_type` | STRING | Item key type | not profiled | not profiled | — | nullable |
| `quantity` | FLOAT64 | Quantity | not profiled | not profiled | — | nullable |
| `amount` | INT64 | Amount | not profiled | not profiled | — | nullable |
| `is_return` | BOOL | Is return | not profiled | not profiled | — | nullable |
| `brand_id` | INT64 | Brand id | not profiled | not profiled | — | nullable |
| `brand_name` | STRING | Brand name | not profiled | not profiled | — | nullable |
| `brand_type` | STRING | Brand type | not profiled | not profiled | — | nullable |
| `merchandise_hierarchy_segment_id` | INT64 | Segment identifier assigned to the item in the source merchandise hierarchy. | not profiled | not profiled | — | nullable |
| `merchandise_hierarchy_subgroup_id` | INT64 | Subgroup identifier assigned to the item in the source merchandise hierarchy. | not profiled | not profiled | — | nullable |
| `merchandise_hierarchy_department_id` | INT64 | Department identifier assigned to the item in the source merchandise hierarchy. | not profiled | not profiled | — | nullable |
| `merchandise_hierarchy_category_group_id` | INT64 | Category group identifier assigned to the item in the source merchandise hierarchy. | not profiled | not profiled | — | nullable |
| `merchandise_hierarchy_category_id` | INT64 | Category identifier assigned to the item in the source merchandise hierarchy. | not profiled | not profiled | — | nullable |
| `merchandise_hierarchy_subcategory_id` | INT64 | Subcategory identifier assigned to the item in the source merchandise hierarchy. | not profiled | not profiled | — | nullable |
| `merchandise_hierarchy_fine_line_number` | INT64 | Fine line number assigned to the item in the source merchandise hierarchy. | not profiled | not profiled | — | nullable |
| `is_consumable` | INT64 | This indicates whether the item is classified as a consumable. | not profiled | not profiled | — | nullable |
| `channel` | STRING | vehicle: eml or push | not profiled | not profiled | — | nullable |
| `fulfillment_type_id` | INT64 | Fulfillment type id | not profiled | not profiled | — | nullable |
| `fulfillment_description` | STRING | Fulfillment description | not profiled | not profiled | — | nullable |
| `service_name` | STRING | Service name | not profiled | not profiled | — | nullable |
| `fulfillment_method` | STRING | Fulfillment method | not profiled | not profiled | — | nullable |
| `platform_type` | STRING | Platform type | not profiled | not profiled | — | nullable |
| `app_type` | STRING | App type | not profiled | not profiled | — | nullable |
| `marketing_vehicle` | STRING | This identifies the marketing vehicle associated with the online order or item record. | not profiled | not profiled | — | nullable |
| `tender_type` | STRING | Tender type | not profiled | not profiled | — | nullable |
| `associate_flag` | INT64 | Associate flag | not profiled | not profiled | — | nullable |
| `zip` | STRING | Zip | not profiled | not profiled | — | nullable |
| `ship_zip` | STRING | Ship zip | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated table is not replaced.
- NOT a rebuild of the migrated table: only customers of buckets 0-9 are read, while the old table also held other buckets. The migrated table stays the real one and this build must not fill it.
- OWNER DECISION: the customer universe (cce_u_universe_v0) was made at the 2026-08-31 cut (as_of 2026-08-31) and is applied to every date in the range. For an earlier date a customer can be in or out of it from facts known later. Kept as is; not for historical features before 2026-08-31. The input has `known_from: 2026-08-31`, so the runner refuses earlier dates.
- The universe keeps only customers who were active in the fit period (the old rule), which conflicts with AGENTS.md 1 (never filter rows by how active a customer is).
- The period letters H, F and O split the dates at 2025-08-31 and 2026-08-31 (history, fit, outcome). The two dates are written in the SQL (as in the old builder).
- The old table reached bucket 999; this slice stops at bucket 9.
- The migrated table is named `_v0`. The pipeline's first version is 1, so a real write would make a new table `_v1` and never touch the migrated `_v0`.
- Old rows with no customer id (in_universe false) are not in this slice: a missing id has no bucket.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `customer_bucket` | 3 | 7 | 0 |
| `in_universe` | true | false | false |
| `household_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `visit_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `month` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `period` | syn_period_1 | syn_period_2 | syn_period_3 |
| `visit_timestamp` | 2026-08-31 10:10:00 | 2026-08-22 10:11:00 | 2026-07-22 10:12:00 |
| `visit_hour` | 1 | 3 | 0 |
| `group_order_number` | SYN-GROU-1 | SYN-GROU-2 | SYN-GROU-3 |
| `visit_number` | SYN-VISI-1 | SYN-VISI-2 | SYN-VISI-3 |
| `store_number` | SYN-STOR-1 | SYN-STOR-2 | SYN-STOR-3 |
| `scan_type` | syn_scan_type_1 | syn_scan_type_2 | syn_scan_type_3 |
| `item_number` | SYN-ITEM-1 | SYN-ITEM-2 | SYN-ITEM-3 |
| `item_key_type` | syn_item_key_typ_1 | syn_item_key_typ_2 | syn_item_key_typ_3 |
| `quantity` | 12.48 | 3.97 | 0.0 |
| `amount` | 1 | 3 | 0 |
| `is_return` | true | false | false |
| `brand_id` | 1 | 3 | 0 |
| `brand_name` | syn_brand_name_1 | syn_brand_name_2 | syn_brand_name_3 |
| `brand_type` | syn_brand_type_1 | syn_brand_type_2 | syn_brand_type_3 |
| `merchandise_hierarchy_segment_id` | 1 | 3 | 0 |
| `merchandise_hierarchy_subgroup_id` | 1 | 3 | 0 |
| `merchandise_hierarchy_department_id` | 1 | 3 | 0 |
| `merchandise_hierarchy_category_group_id` | 1 | 3 | 0 |
| `merchandise_hierarchy_category_id` | 1 | 3 | 0 |
| `merchandise_hierarchy_subcategory_id` | 1 | 3 | 0 |
| `merchandise_hierarchy_fine_line_number` | SYN-MERC-1 | SYN-MERC-2 | SYN-MERC-3 |
| `is_consumable` | 1 | 3 | 0 |
| `channel` | OG | DOTCOM | STORE |
| `fulfillment_type_id` | 1 | 3 | 0 |
| `fulfillment_description` | syn_fulfillment__1 | syn_fulfillment__2 | syn_fulfillment__3 |
| `service_name` | syn_service_name_1 | syn_service_name_2 | syn_service_name_3 |
| `fulfillment_method` | delivery | pickup | ship |
| `platform_type` | APP | CORESITE | APP |
| `app_type` | IPHONE APP | ANDROID APP | CORESITE |
| `marketing_vehicle` | syn_marketing_ve_1 | syn_marketing_ve_2 | syn_marketing_ve_3 |
| `tender_type` | syn_tender_type_1 | syn_tender_type_2 | syn_tender_type_3 |
| `associate_flag` | 1 | 3 | 0 |
| `zip` | syn_zip_1 | syn_zip_2 | syn_zip_3 |
| `ship_zip` | syn_ship_zip_1 | syn_ship_zip_2 | syn_ship_zip_3 |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
