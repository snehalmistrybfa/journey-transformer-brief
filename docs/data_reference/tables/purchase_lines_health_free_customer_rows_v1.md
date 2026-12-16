# wmt-rev-cdi-prod.campaign_raw.purchase_lines_health_free_customer_rows_v1

- **Logical names:** `purchase_lines_health_free_customer_rows@1`
- **Layer/status:** raw / migrated_copy_only; BigQuery: **VIEW**.
- **What a row means:** The health-free purchase lines of customers of buckets 0-9 (the model rows), once for each cut: the column `cut_date` says which cut a row belongs to, and the line is there only if `visit_date <= cut_date`.
- **Declared grain:** cut_date, customer_id, visit_date, visit_timestamp, item_number, line_source. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2024-06-01 to 2026-08-01, monthly (distinct values of `month`). Gaps: none (no missing month between first and last).
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** view (no stored rows) rows, 0 logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/purchase_lines_health_free_customer_rows/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2024-06-01 (column `month`) |
| Last date | 2026-08-01 |
| Cadence | monthly (distinct values of `month`) |
| Gaps | none (no missing month between first and last) |
| Size of the date range | 27 distinct dates; about 2,493,565,900 rows in buckets 0-9; NULL dates in 0 rows |
| Other date columns | none |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | aggregate query job e06f767a-d3dd-4ce7-b700-636c5e98fd45, buckets 0-9 only |

## Lineage


## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `amount` | FLOAT64 | Amount | not profiled | not profiled | — | nullable |
| `customer_bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable |
| `bucket_role` | STRING | Bucket role | not profiled | not profiled | — | nullable |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable |
| `fulfillment_method` | STRING | Fulfillment method | not profiled | not profiled | — | nullable |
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
| `cut_date` | DATE | Cut this row belongs to; filter on one cut_date in every query. | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false); the migrated view is the result and the runner never writes this name.
- EVERY QUERY MUST FILTER ON ONE cut_date. The view holds each line once per cut (visit_date <= cut_date), so without the filter a line before 2026-05-31 is counted twice and a reader for the 2026-05-31 cut would see lines up to 2026-08-31.
- A view holds no rows of its own: it reads campaign_raw.purchase_lines_health_free_v1 every time, so the reader pays for the read and a change in the lines table shows at once.
- The cut dates are written into the view (2026-05-31 and 2026-08-31). A new cut needs a new view version, not a pipeline run.
- This is a view. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `amount` | 12.48 | 3.97 | 0.0 |
| `customer_bucket` | 3 | 7 | 0 |
| `bucket_role` | 3 | 7 | 0 |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `fulfillment_method` | delivery | pickup | ship |
| `is_return` | true | false | false |
| `item_number` | SYN-ITEM-1 | SYN-ITEM-2 | SYN-ITEM-3 |
| `line_source` | syn_line_source_1 | syn_line_source_2 | syn_line_source_3 |
| `month` | 2026-08-01 | 2026-07-23 | 2026-06-22 |
| `merchandise_hierarchy_category_id` | 1 | 3 | 0 |
| `merchandise_hierarchy_department_id` | 1 | 3 | 0 |
| `merchandise_hierarchy_subcategory_id` | 1 | 3 | 0 |
| `quantity` | 12.48 | 3.97 | 0.0 |
| `service_name` | syn_service_name_1 | syn_service_name_2 | syn_service_name_3 |
| `trip_key` | syn_trip_key_1 | syn_trip_key_2 | syn_trip_key_3 |
| `visit_date` | 2026-08-01 | 2026-07-23 | 2026-06-22 |
| `visit_timestamp` | 2026-08-01 10:10:00 | 2026-07-23 10:11:00 | 2026-06-22 10:12:00 |
| `cut_date` | 2026-08-01 | 2026-07-23 | 2026-06-22 |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
