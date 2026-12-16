# wmt-rev-cdi-prod.persona_labeling_campaign.crm_order_cmpgn_map_session_copy_v1

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2024-02-01 to 2026-12-10, daily (partition IDs). Gaps: none (no missing day between first and last).
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 118,772,982 rows, 34.5 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2024-02-01 (column `dt`) |
| Last date | 2026-12-10 |
| Cadence | daily (partition IDs) |
| Gaps | none (no missing day between first and last) |
| Size of the date range | 1044 partitions |
| Other date columns | none |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-12-12 |
| Last changed in BigQuery | 2026-12-12 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 62a2e7e7-8ebc-4b5a-9733-70e69c6ef34d) |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_raw.crm_order_campaign_map_v1](crm_order_campaign_map_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `sales_order_num` | STRING | This identifies the sales order associated with the campaign mapping record. | not profiled | not profiled | — | nullable |
| `plcd_units` | INT64 | Number of units placed on the mapped order. | not profiled | not profiled | — | nullable |
| `gmv_order_amt` | FLOAT64 | This is the sales amount for the order. | not profiled | not profiled | — | nullable |
| `gmv_plcd_amt` | FLOAT64 | This is the sales amount for placed orders. | not profiled | not profiled | — | nullable |
| `cp_order_amt` | STRING | Order amount from the source's CP field; the source does not say what CP means. | not profiled | not profiled | — | nullable |
| `campaign_name` | STRING | Campaign name | not profiled | not profiled | — | nullable, cluster column 2 |
| `mailing_type` | STRING | Mailing type | not profiled | not profiled | — | nullable |
| `campaign_start_dt` | STRING | Campaign start date | not profiled | not profiled | — | nullable |
| `og_flag` | STRING | OG flag copied from the CRM campaign performance report; the report does not define OG or its values. | not profiled | not profiled | — | nullable |
| `clearance_flag` | STRING | Clearance flag | not profiled | not profiled | — | nullable |
| `division` | STRING | Division | not profiled | not profiled | — | nullable |
| `campaign_type` | STRING | Campaign type | not profiled | not profiled | — | nullable |
| `campaign_sub_type` | STRING | Campaign sub type | not profiled | not profiled | — | nullable |
| `stakeholder` | STRING | Stakeholder | not profiled | not profiled | — | nullable |
| `cmpgn_bu` | STRING | This identifies the business unit associated with the campaign. | not profiled | not profiled | — | nullable |
| `actvt_bu` | STRING | Business unit of the campaign activity; an order has one row for each business unit. | not profiled | not profiled | — | nullable |
| `tenant_suite` | STRING | Tenant suite | not profiled | not profiled | — | nullable |
| `cust_acct_map_id` | STRING | Customer account map id | not profiled | not profiled | — | nullable |
| `dt_ts` | STRING | Date timestamp | not profiled | not profiled | — | nullable |
| `hit_gmt_ts` | INT64 | Time of the mapped web hit, Greenwich Mean Time, as an integer timestamp. | not profiled | not profiled | — | nullable |
| `event_date` | STRING | From the name: event date. | not profiled | not profiled | — | nullable |
| `t360_mapping_ind` | STRING | Whether the source marks the order as mapped to the campaign by T360 (the source system's name). | not profiled | not profiled | — | nullable |
| `mv` | STRING | This identifies the marketing vehicle associated with the campaign mapping record. | not profiled | not profiled | — | nullable, cluster column 1 |
| `dt` | DATE | Date | not profiled | not profiled | — | nullable, partition column |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `sales_order_num` | syn_sales_order__1 | syn_sales_order__2 | syn_sales_order__3 |
| `plcd_units` | 1 | 3 | 0 |
| `gmv_order_amt` | 12.48 | 3.97 | 0.0 |
| `gmv_plcd_amt` | 12.48 | 3.97 | 0.0 |
| `cp_order_amt` | syn_cp_order_amt_1 | syn_cp_order_amt_2 | syn_cp_order_amt_3 |
| `campaign_name` | syn_campaign_nam_1 | syn_campaign_nam_2 | syn_campaign_nam_3 |
| `mailing_type` | syn_mailing_type_1 | syn_mailing_type_2 | syn_mailing_type_3 |
| `campaign_start_dt` | syn_campaign_sta_1 | syn_campaign_sta_2 | syn_campaign_sta_3 |
| `og_flag` | syn_og_flag_1 | syn_og_flag_2 | syn_og_flag_3 |
| `clearance_flag` | syn_clearance_fl_1 | syn_clearance_fl_2 | syn_clearance_fl_3 |
| `division` | syn_division_1 | syn_division_2 | syn_division_3 |
| `campaign_type` | department | deals_only | walmart_plus |
| `campaign_sub_type` | syn_campaign_sub_1 | syn_campaign_sub_2 | syn_campaign_sub_3 |
| `stakeholder` | syn_stakeholder_1 | syn_stakeholder_2 | syn_stakeholder_3 |
| `cmpgn_bu` | syn_cmpgn_bu_1 | syn_cmpgn_bu_2 | syn_cmpgn_bu_3 |
| `actvt_bu` | syn_actvt_bu_1 | syn_actvt_bu_2 | syn_actvt_bu_3 |
| `tenant_suite` | syn_tenant_suite_1 | syn_tenant_suite_2 | syn_tenant_suite_3 |
| `cust_acct_map_id` | syn_cust_acct_ma_1 | syn_cust_acct_ma_2 | syn_cust_acct_ma_3 |
| `dt_ts` | syn_dt_ts_1 | syn_dt_ts_2 | syn_dt_ts_3 |
| `hit_gmt_ts` | 1 | 3 | 0 |
| `event_date` | syn_event_date_1 | syn_event_date_2 | syn_event_date_3 |
| `t360_mapping_ind` | syn_t360_mapping_1 | syn_t360_mapping_2 | syn_t360_mapping_3 |
| `mv` | syn_mv_1 | syn_mv_2 | syn_mv_3 |
| `dt` | 2026-12-10 | 2026-12-01 | 2026-10-31 |

## Evidence

- TABLES: `773b42e7-d16d-4516-8f60-ab1ab2ac089d` (dataset metadata query).
- COLUMNS: `6803b089-5f44-4930-9fc0-9d16f6553e18` (dataset metadata query).
- COLUMN_FIELD_PATHS: `5c8cb28c-f1fd-4a5f-a393-5cb5db1cf073` (dataset metadata query).
- TABLE_OPTIONS: `2ead557b-3918-4f32-8cf4-59276b76599e` (dataset metadata query).
- PARTITIONS: `1fbce3ed-5d49-49c9-be88-5331e9283eb5` (dataset metadata query).
- VIEWS: `73ef7705-e502-461b-858d-0e2dd8c2d81a` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
