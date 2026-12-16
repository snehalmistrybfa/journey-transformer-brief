# wmt-rev-cdi-prod.campaign_raw.online_fulfilment_lines_with_health_v1

- **Logical names:** `online_fulfilment_lines_with_health@1`, `raw.online_fulfilment_lines_with_health@1`
- **Layer/status:** raw / migrated_copy_only; BigQuery: **CLONE**.
- **What a row means:** One row per online order, department and subgroup with health lines kept and the prescription flag as a column; buckets 0-9, 20-64 and 120-159 of the old table.
- **Declared grain:** customer_id, visit_date, group_order_number, financial_accounting_department_number, financial_subgroup_number. This is not a uniqueness test.
- **Partition / cluster:** visit_date / customer_bucket, customer_id, group_order_number.
- **Coverage:** 2025-09-01 to 2026-11-30, daily (distinct values of `visit_date`). Gaps: none (no missing day between first and last).
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 795,080,227 rows, 185.2 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/online_fulfilment_lines_with_health/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2025-09-01 (column `visit_date`) |
| Last date | 2026-11-30 |
| Cadence | daily (distinct values of `visit_date`) |
| Gaps | none (no missing day between first and last) |
| Size of the date range | 456 distinct dates; about 83,755,700 rows in buckets 0-9; NULL dates in 0 rows |
| Other date columns |  Table is partitioned by month (15 monthly partitions, 2025-09 to 2026-11); dates below are day values inside them. |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | aggregate query job 29102e98-5bdb-422e-b649-8551188abe79, buckets 0-9 only |

## Lineage

BigQuery description: "Task 2.4b (OP-158/OP-159, D109/D128): includes health lines. Copy of persona_labeling_scratch.cce_l0_fulfil_full_v0 for buckets 0-9, 20-64, 120-159; depts 38/40/49/50, rx_ind and PHARMACY rows kept; sql helpers/withhealth_2_4b_dims/sql/01_cce_l0_fulfil_withhealth_v1.sql"

- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.cce_l0_fulfil_withhealth_v1](cce_l0_fulfil_withhealth_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_features_level_2.customer_journey_membership_v1](customer_journey_membership_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_features_level_2.customer_journey_payment_household_v1](customer_journey_payment_household_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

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

## Checked on 2026-12-16: fulfilment and Walmart+ status values

One month (2026-10-01 to 2026-10-31), buckets 0-9, value groups with 50 or more customers. Job 13358932-4fa6-4bf3-847b-c389f7204d60 (0.8 GB). Results: `profile_data/checks_20261216/online_fulfilment_values_2026_10.tsv`.

- `walmart_plus_status` on the order: `PAID` 70.8 in 100 lines, NULL 27.9 (not a member, or unknown), `TRIAL` 1.3. No other values.
- `platform_type_bucketed`: `APP` 85.1, `WEB` 14.9, `OTHER` 0.1 (in 100 lines). This is the app flag in this table.
- `fulfillment_level_1` / `fulfillment_level_2` / `fulfillment_description`: SCHEDULED_DELIVERY / SCHEDULED_DELIVERY_EXCL_EXPRESS / SCHEDULED_DELIVERY 37.7; SCHEDULED_PICKUP / SCHEDULED_PICKUP_EXCL_EXPRESS / SCHEDULED_PICKUP 23.0; SCHEDULED_DELIVERY / EXPRESS_DELIVERY / EXPRESS_DELIVERY 21.8; UNSCHEDULED_DELIVERY (all three) 13.7; UNSCHEDULED_PICKUP 2.1; SCHEDULED_PICKUP / EXPRESS_PICKUP / EXPRESS_PICKUP 1.1; SCHEDULED_DELIVERY / SCHEDULED_DELIVERY_EXCL_EXPRESS / INHOME 0.6 (in 100 lines).
- `service_name`: SI 90.8, MP 5.1, S2H 3.6, PHARMACY 0.3, 1HRPHOTO 0.1 (in 100 lines).

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated table is not replaced.
- Health lines are kept on purpose (ruling OP-158).
- The old table held buckets 20-64 and 120-159, outside the pipeline slice.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `customer_bucket` | 3 | 7 | 0 |
| `visit_date` | 2026-11-30 | 2026-11-21 | 2026-10-21 |
| `month` | 2026-11-30 | 2026-11-21 | 2026-10-21 |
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
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
