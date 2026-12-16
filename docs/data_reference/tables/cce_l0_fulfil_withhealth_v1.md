# wmt-rev-cdi-prod.persona_labeling_campaign.cce_l0_fulfil_withhealth_v1

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2025-09-01 to 2026-11-01, monthly partitions (partition IDs). Gaps: none (no missing month between first and last).
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 795,080,227 rows, 185.2 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2025-09-01 (column `visit_date`) |
| Last date | 2026-11-01 |
| Cadence | monthly partitions (partition IDs) |
| Gaps | none (no missing month between first and last) |
| Size of the date range | 15 partitions |
| Other date columns | none |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-12-12 |
| Last changed in BigQuery | 2026-12-12 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 62a2e7e7-8ebc-4b5a-9733-70e69c6ef34d) |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_raw.online_fulfilment_lines_with_health_v1](online_fulfilment_lines_with_health_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `cust_uniq_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 2 |
| `bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable, cluster column 1 |
| `visit_date` | DATE | Visit date | not profiled | not profiled | — | nullable, partition column |
| `month` | DATE | Month | not profiled | not profiled | — | nullable |
| `period` | STRING | Period | not profiled | not profiled | — | nullable |
| `group_order_nbr` | STRING | Group order number | not profiled | not profiled | — | nullable, cluster column 3 |
| `fin_acctg_dept_nbr` | INT64 | This is the financial accounting department number associated with the fulfillment record. | not profiled | not profiled | — | nullable |
| `fin_subgroup_nbr` | INT64 | This is the financial subgroup number associated with the fulfillment record. | not profiled | not profiled | — | nullable |
| `sbu_desc` | STRING | This describes the strategic business unit associated with the fulfillment record. | not profiled | not profiled | — | nullable |
| `fulfmt_desc` | STRING | Fulfillment description | not profiled | not profiled | — | nullable |
| `fulfillment_l1` | STRING | This is the level-one fulfillment category assigned to the order. | not profiled | not profiled | — | nullable |
| `fulfillment_l2` | STRING | This is the level-two fulfillment category assigned to the order. | not profiled | not profiled | — | nullable |
| `svc_nm` | STRING | Service name | not profiled | not profiled | — | nullable |
| `channel` | STRING | vehicle: eml or push | not profiled | not profiled | — | nullable |
| `platform_type_bucketed` | STRING | Platform type bucketed | not profiled | not profiled | — | nullable |
| `inventory_type` | STRING | Inventory type | not profiled | not profiled | — | nullable |
| `wplus_status` | STRING | Walmart plus status | not profiled | not profiled | — | nullable |
| `ebt_order` | STRING | Identifies the electronic benefit transfer designation associated with the order. | not profiled | not profiled | — | nullable |
| `rx_ind` | INT64 | This indicates whether the fulfillment record is prescription-related. | not profiled | not profiled | — | nullable |
| `associate_flag` | INT64 | Associate flag | not profiled | not profiled | — | nullable |
| `gmv_order_amt` | NUMERIC | This is the sales amount for the order. | not profiled | not profiled | — | nullable |
| `gmv_cncl_amt` | NUMERIC | This is the sales amount associated with cancelled orders. | not profiled | not profiled | — | nullable |
| `gmv_rfnd_amt` | NUMERIC | This is the sales amount refunded for the order. | not profiled | not profiled | — | nullable |
| `qty` | INT64 | Quantity | not profiled | not profiled | — | nullable |
| `cncl_qty` | INT64 | This is the quantity of items canceled in the order or fulfillment record. | not profiled | not profiled | — | nullable |
| `rtn_qty` | INT64 | Return quantity | not profiled | not profiled | — | nullable |
| `rtn_store_qty` | INT64 | Return store quantity | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `cust_uniq_id` | 1 | 3 | 0 |
| `bucket` | 3 | 7 | 0 |
| `visit_date` | 2026-11-01 | 2026-10-23 | 2026-09-22 |
| `month` | 2026-11-01 | 2026-10-23 | 2026-09-22 |
| `period` | syn_period_1 | syn_period_2 | syn_period_3 |
| `group_order_nbr` | SYN-GROU-1 | SYN-GROU-2 | SYN-GROU-3 |
| `fin_acctg_dept_nbr` | SYN-FIN-1 | SYN-FIN-2 | SYN-FIN-3 |
| `fin_subgroup_nbr` | SYN-FIN-1 | SYN-FIN-2 | SYN-FIN-3 |
| `sbu_desc` | syn_sbu_desc_1 | syn_sbu_desc_2 | syn_sbu_desc_3 |
| `fulfmt_desc` | syn_fulfmt_desc_1 | syn_fulfmt_desc_2 | syn_fulfmt_desc_3 |
| `fulfillment_l1` | syn_fulfillment__1 | syn_fulfillment__2 | syn_fulfillment__3 |
| `fulfillment_l2` | syn_fulfillment__1 | syn_fulfillment__2 | syn_fulfillment__3 |
| `svc_nm` | syn_svc_nm_1 | syn_svc_nm_2 | syn_svc_nm_3 |
| `channel` | OG | DOTCOM | STORE |
| `platform_type_bucketed` | 3 | 7 | 0 |
| `inventory_type` | syn_inventory_ty_1 | syn_inventory_ty_2 | syn_inventory_ty_3 |
| `wplus_status` | syn_wplus_status_1 | syn_wplus_status_2 | syn_wplus_status_3 |
| `ebt_order` | syn_ebt_order_1 | syn_ebt_order_2 | syn_ebt_order_3 |
| `rx_ind` | 1 | 3 | 0 |
| `associate_flag` | 1 | 3 | 0 |
| `gmv_order_amt` | 12.48 | 3.97 | 0.0 |
| `gmv_cncl_amt` | 12.48 | 3.97 | 0.0 |
| `gmv_rfnd_amt` | 12.48 | 3.97 | 0.0 |
| `qty` | 1 | 3 | 0 |
| `cncl_qty` | 1 | 3 | 0 |
| `rtn_qty` | 1 | 3 | 0 |
| `rtn_store_qty` | 1 | 3 | 0 |

## Evidence

- TABLES: `773b42e7-d16d-4516-8f60-ab1ab2ac089d` (dataset metadata query).
- COLUMNS: `6803b089-5f44-4930-9fc0-9d16f6553e18` (dataset metadata query).
- COLUMN_FIELD_PATHS: `5c8cb28c-f1fd-4a5f-a393-5cb5db1cf073` (dataset metadata query).
- TABLE_OPTIONS: `2ead557b-3918-4f32-8cf4-59276b76599e` (dataset metadata query).
- PARTITIONS: `1fbce3ed-5d49-49c9-be88-5331e9283eb5` (dataset metadata query).
- VIEWS: `73ef7705-e502-461b-858d-0e2dd8c2d81a` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
