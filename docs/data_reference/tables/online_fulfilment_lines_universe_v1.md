# wmt-rev-cdi-prod.campaign_raw.online_fulfilment_lines_universe_v1

- **Logical names:** `online_fulfilment_lines_universe@1`, `raw.online_fulfilment_lines_universe@1`
- **Layer/status:** raw / migrated_copy_only; BigQuery: **Not listed in current metadata**.
- **What a row means:** One row per online order, department and subgroup on one visit date, with sales, cancelled, refunded and returned amounts and quantities, the fulfilment type, the platform and the Walmart+ status.
- **Declared grain:** customer_id, visit_date, group_order_number, financial_accounting_department_number, financial_subgroup_number. This is not a uniqueness test.
- **Partition / cluster:** visit_date (spec) / —.
- **Coverage:** not built in BigQuery yet to not built in BigQuery yet, not built. Gaps: not applicable.
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** not in BigQuery yet (checked in `__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, 2026-12-16).
- **Spec:** `tables/raw/online_fulfilment_lines_universe/spec.yaml` (see sibling README and SQL)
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
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | not in BigQuery yet |
| Last changed in BigQuery | not in BigQuery yet |
| Evidence | `__TABLES__` and INFORMATION_SCHEMA.COLUMNS show no such table (2026-12-16) |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_raw.online_fulfilment_lines_health_free_v1](online_fulfilment_lines_health_free_v1.md).

## Columns

Schema source: columns of the migrated copy `campaign_raw.online_fulfilment_lines_universe_v0` in BigQuery (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410); this version is not in BigQuery yet. Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 2 |
| `customer_bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable, cluster column 1 |
| `visit_date` | DATE | Visit date | not profiled | not profiled | — | nullable, partition column |
| `month` | DATE | Month | not profiled | not profiled | — | nullable |
| `period` | STRING | Period | not profiled | not profiled | — | nullable |
| `group_order_number` | STRING | Group order number | not profiled | not profiled | — | nullable, cluster column 3 |
| `financial_accounting_department_number` | INT64 | This is the financial accounting department number associated with the fulfillment record. | not profiled | not profiled | — | nullable |
| `financial_subgroup_number` | INT64 | This is the financial subgroup number associated with the fulfillment record. | not profiled | not profiled | — | nullable |
| `strategic_business_unit_description` | STRING | This describes the strategic business unit associated with the fulfillment record. | not profiled | not profiled | — | nullable |
| `fulfillment_description` | STRING | Fulfillment description | not profiled | not profiled | — | nullable |
| `fulfillment_level_1` | STRING | This is the level-one fulfillment category assigned to the order. | not profiled | not profiled | — | nullable |
| `fulfillment_level_2` | STRING | This is the level-two fulfillment category assigned to the order. | not profiled | not profiled | — | nullable |
| `service_name` | STRING | Service name | not profiled | not profiled | — | nullable |
| `channel` | STRING | vehicle: eml or push | not profiled | not profiled | — | nullable |
| `platform_type_bucketed` | STRING | Platform type bucketed | not profiled | not profiled | — | nullable |
| `inventory_type` | STRING | Inventory type | not profiled | not profiled | — | nullable |
| `walmart_plus_status` | STRING | Walmart plus status | not profiled | not profiled | — | nullable |
| `electronic_benefit_transfer_order_type` | STRING | Identifies the electronic benefit transfer designation associated with the order. | not profiled | not profiled | — | nullable |
| `is_prescription` | INT64 | This indicates whether the fulfillment record is prescription-related. | not profiled | not profiled | — | nullable |
| `associate_flag` | INT64 | Associate flag | not profiled | not profiled | — | nullable |
| `order_sales_amount` | NUMERIC | This is the sales amount for the order. | not profiled | not profiled | — | nullable |
| `cancelled_sales_amount` | NUMERIC | This is the sales amount associated with cancelled orders. | not profiled | not profiled | — | nullable |
| `refunded_sales_amount` | NUMERIC | This is the sales amount refunded for the order. | not profiled | not profiled | — | nullable |
| `quantity` | INT64 | Quantity | not profiled | not profiled | — | nullable |
| `cancel_quantity` | INT64 | This is the quantity of items canceled in the order or fulfillment record. | not profiled | not profiled | — | nullable |
| `return_quantity` | INT64 | Return quantity | not profiled | not profiled | — | nullable |
| `return_store_quantity` | INT64 | Return store quantity | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated table is not replaced.
- No builder exists on disk: the rows cannot be reproduced.
- The migrated table is named `_v0`. The pipeline's first version is 1, so a real write would make a new table `_v1` and never touch the migrated `_v0`.
- The old table was built from the customer universe, a customer filter based on activity (conflicts with AGENTS.md 1).

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `customer_bucket` | 3 | 7 | 0 |
| `visit_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `month` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `period` | syn_period_1 | syn_period_2 | syn_period_3 |
| `group_order_number` | SYN-GROU-1 | SYN-GROU-2 | SYN-GROU-3 |
| `financial_accounting_department_number` | SYN-FINA-1 | SYN-FINA-2 | SYN-FINA-3 |
| `financial_subgroup_number` | SYN-FINA-1 | SYN-FINA-2 | SYN-FINA-3 |
| `strategic_business_unit_description` | syn_strategic_bu_1 | syn_strategic_bu_2 | syn_strategic_bu_3 |
| `fulfillment_description` | syn_fulfillment__1 | syn_fulfillment__2 | syn_fulfillment__3 |
| `fulfillment_level_1` | syn_fulfillment__1 | syn_fulfillment__2 | syn_fulfillment__3 |
| `fulfillment_level_2` | syn_fulfillment__1 | syn_fulfillment__2 | syn_fulfillment__3 |
| `service_name` | syn_service_name_1 | syn_service_name_2 | syn_service_name_3 |
| `channel` | OG | DOTCOM | STORE |
| `platform_type_bucketed` | 3 | 7 | 0 |
| `inventory_type` | syn_inventory_ty_1 | syn_inventory_ty_2 | syn_inventory_ty_3 |
| `walmart_plus_status` | PAID | TRIAL | None |
| `electronic_benefit_transfer_order_type` | syn_electronic_b_1 | syn_electronic_b_2 | syn_electronic_b_3 |
| `is_prescription` | 1 | 3 | 0 |
| `associate_flag` | 1 | 3 | 0 |
| `order_sales_amount` | 12.48 | 3.97 | 0.0 |
| `cancelled_sales_amount` | 12.48 | 3.97 | 0.0 |
| `refunded_sales_amount` | 12.48 | 3.97 | 0.0 |
| `quantity` | 1 | 3 | 0 |
| `cancel_quantity` | 1 | 3 | 0 |
| `return_quantity` | 1 | 3 | 0 |
| `return_store_quantity` | 1 | 3 | 0 |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
