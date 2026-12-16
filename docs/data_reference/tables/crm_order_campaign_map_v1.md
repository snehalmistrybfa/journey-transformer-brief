# wmt-rev-cdi-prod.campaign_raw.crm_order_campaign_map_v1

- **Logical names:** `crm_order_campaign_map@1`, `raw.crm_order_campaign_map@1`
- **Layer/status:** raw / migrated_copy_only; BigQuery: **CLONE**.
- **What a row means:** Orders that a CRM campaign gets credit for after a customer clicked a message (click-through credit): one row for each order, campaign and business unit, with the customer's send log id, order amounts and units.
- **Declared grain:** dt, sales_order_number, campaign_name, campaign_start_date, campaign_marketing_vehicle, actvt_bu. This is not a uniqueness test.
- **Partition / cluster:** dt / campaign_marketing_vehicle, campaign_name.
- **Coverage:** 2024-02-01 to 2026-12-10, daily (partition IDs). Gaps: none (no missing day between first and last).
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** 118,772,982 rows, 34.5 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/crm_order_campaign_map/spec.yaml` (see sibling README and SQL)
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
| Known lag | 1 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 1fe12f90-0dfb-4494-ab2a-0a59384357ab) |

## Lineage

BigQuery description: "Copy of the Hive order-to-campaign map (118 million rows). Covers about 3% of online orders and no store orders (K8). Source Hive table: see spark-hive-access skill."

- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.crm_order_cmpgn_map_session_copy_v1](crm_order_cmpgn_map_session_copy_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `sales_order_number` | STRING | This identifies the sales order associated with the campaign mapping record. | not profiled | not profiled | — | nullable |
| `plcd_units` | INT64 | Number of units placed on the mapped order. | not profiled | not profiled | — | nullable |
| `order_sales_amount` | FLOAT64 | This is the sales amount for the order. | not profiled | not profiled | — | nullable |
| `placed_order_sales_amount` | FLOAT64 | This is the sales amount for placed orders. | not profiled | not profiled | — | nullable |
| `cp_order_amt` | STRING | Order amount from the source's CP field; the source does not say what CP means. | not profiled | not profiled | — | nullable |
| `campaign_name` | STRING | Campaign name | not profiled | not profiled | — | nullable, cluster column 2 |
| `mailing_type` | STRING | Mailing type | not profiled | not profiled | — | nullable |
| `campaign_start_date` | STRING | Campaign start date | not profiled | not profiled | — | nullable |
| `og_flag` | STRING | OG flag copied from the CRM order-to-campaign map; the source does not define OG or its values. | not profiled | not profiled | — | nullable |
| `clearance_flag` | STRING | Clearance flag | not profiled | not profiled | — | nullable |
| `division` | STRING | Division | not profiled | not profiled | — | nullable |
| `campaign_type` | STRING | Campaign type | not profiled | not profiled | — | nullable |
| `campaign_sub_type` | STRING | Campaign sub type | not profiled | not profiled | — | nullable |
| `stakeholder` | STRING | Stakeholder | not profiled | not profiled | — | nullable |
| `campaign_business_unit` | STRING | This identifies the business unit associated with the campaign. | not profiled | not profiled | — | nullable |
| `actvt_bu` | STRING | Business unit of the campaign activity; an order has one row for each business unit. | not profiled | not profiled | — | nullable |
| `tenant_suite` | STRING | Tenant suite | not profiled | not profiled | — | nullable |
| `customer_account_map_id` | STRING | Customer account map id | not profiled | not profiled | — | nullable |
| `date_timestamp` | STRING | Date timestamp | not profiled | not profiled | — | nullable |
| `hit_timestamp_gmt` | INT64 | Time of the mapped web hit, Greenwich Mean Time, as an integer timestamp. | not profiled | not profiled | — | nullable |
| `event_date` | STRING | From the name: event date. | not profiled | not profiled | — | nullable |
| `is_t360_mapped` | STRING | Whether the source marks the order as mapped to the campaign by T360 (the source system's name). | not profiled | not profiled | — | nullable |
| `campaign_marketing_vehicle` | STRING | This identifies the marketing vehicle associated with the campaign mapping record. | not profiled | not profiled | — | nullable, cluster column 1 |
| `dt` | DATE | Date | not profiled | not profiled | — | nullable, partition column |

## Checked on 2026-12-16: where it came from

- This is a **one-time copy** of the Hive table `rpt_crm_target.crm_order_cmpgn_map_session`. The date the copy was made is **not recorded** anywhere we could find. Treat the last partition date as the end of the data, and do not assume it is refreshed.
- One row per order credited to a CRM campaign (`sales_order_number`, `campaign_name`, `campaign_marketing_vehicle`, amounts). `sales_order_number` is not the same key as `group_order_number` on our order lines; there is no proved bridge.
- Excluded from the model by owner decision (credit labels are built elsewhere).

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated v1 table is not replaced.
- OWNER DECISION: this is a copy of a Hive table made by a script outside the pipeline, not a daily history that the pipeline can rebuild. Its rows are known from the day the copy ran (not recorded here), not from the dates inside the rows. Not for historical features before that day.
- CRM click-through credit (orders after a click), NOT FOR USE AS OUTCOMES of effect designs.
- Covers about 3% of online orders and no store orders.
- About 3.7% of rows (old note: 96.3% filled) have no customer send log id.
- The table keeps the live Hive amounts: later refunds or changes are not applied.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `sales_order_number` | SYN-SALE-1 | SYN-SALE-2 | SYN-SALE-3 |
| `plcd_units` | 1 | 3 | 0 |
| `order_sales_amount` | 12.48 | 3.97 | 0.0 |
| `placed_order_sales_amount` | 12.48 | 3.97 | 0.0 |
| `cp_order_amt` | syn_cp_order_amt_1 | syn_cp_order_amt_2 | syn_cp_order_amt_3 |
| `campaign_name` | syn_campaign_nam_1 | syn_campaign_nam_2 | syn_campaign_nam_3 |
| `mailing_type` | syn_mailing_type_1 | syn_mailing_type_2 | syn_mailing_type_3 |
| `campaign_start_date` | syn_campaign_sta_1 | syn_campaign_sta_2 | syn_campaign_sta_3 |
| `og_flag` | syn_og_flag_1 | syn_og_flag_2 | syn_og_flag_3 |
| `clearance_flag` | syn_clearance_fl_1 | syn_clearance_fl_2 | syn_clearance_fl_3 |
| `division` | syn_division_1 | syn_division_2 | syn_division_3 |
| `campaign_type` | department | deals_only | walmart_plus |
| `campaign_sub_type` | syn_campaign_sub_1 | syn_campaign_sub_2 | syn_campaign_sub_3 |
| `stakeholder` | syn_stakeholder_1 | syn_stakeholder_2 | syn_stakeholder_3 |
| `campaign_business_unit` | syn_campaign_bus_1 | syn_campaign_bus_2 | syn_campaign_bus_3 |
| `actvt_bu` | syn_actvt_bu_1 | syn_actvt_bu_2 | syn_actvt_bu_3 |
| `tenant_suite` | syn_tenant_suite_1 | syn_tenant_suite_2 | syn_tenant_suite_3 |
| `customer_account_map_id` | syn_customer_acc_1 | syn_customer_acc_2 | syn_customer_acc_3 |
| `date_timestamp` | syn_date_timesta_1 | syn_date_timesta_2 | syn_date_timesta_3 |
| `hit_timestamp_gmt` | 1 | 3 | 0 |
| `event_date` | syn_event_date_1 | syn_event_date_2 | syn_event_date_3 |
| `is_t360_mapped` | syn_is_t360_mapp_1 | syn_is_t360_mapp_2 | syn_is_t360_mapp_3 |
| `campaign_marketing_vehicle` | syn_campaign_mar_1 | syn_campaign_mar_2 | syn_campaign_mar_3 |
| `dt` | 2026-12-10 | 2026-12-01 | 2026-10-31 |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
