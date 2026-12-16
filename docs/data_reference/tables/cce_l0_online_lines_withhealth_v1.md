# wmt-rev-cdi-prod.persona_labeling_campaign.cce_l0_online_lines_withhealth_v1

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **BASE TABLE**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** visit_date / bucket, cust_uniq_id.
- **Coverage:** 2025-09-01 to 2026-11-01, monthly partitions (partition IDs). Gaps: none (no missing month between first and last).
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 1,760,299,776 rows, 524.8 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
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

- Downstream: [wmt-rev-cdi-prod.campaign_raw.online_order_lines_with_health_v1](online_order_lines_with_health_v1.md).
- Downstream: [wmt-rev-cdi-prod.persona_labeling_campaign.cce_l0_lines_ext2y_withhealth_v1](cce_l0_lines_ext2y_withhealth_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `cust_uniq_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 2 |
| `bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable, cluster column 1 |
| `in_universe` | BOOL | In universe | not profiled | not profiled | — | nullable |
| `household_id` | INT64 | Household id | not profiled | not profiled | — | nullable |
| `visit_date` | DATE | Visit date | not profiled | not profiled | — | nullable, partition column |
| `month` | DATE | Month | not profiled | not profiled | — | nullable |
| `period` | STRING | Period | not profiled | not profiled | — | nullable |
| `visit_ts` | DATETIME | Visit timestamp | not profiled | not profiled | — | nullable |
| `visit_hour` | INT64 | Visit hour | not profiled | not profiled | — | nullable |
| `group_order_nbr` | STRING | Group order number | not profiled | not profiled | — | nullable |
| `visit_nbr` | STRING | Visit number | not profiled | not profiled | — | nullable |
| `store_nbr` | STRING | Store number | not profiled | not profiled | — | nullable |
| `scan_type` | STRING | Scan type | not profiled | not profiled | — | nullable |
| `item_nbr` | INT64 | Item number | not profiled | not profiled | — | nullable |
| `item_key_type` | STRING | Item key type | not profiled | not profiled | — | nullable |
| `qty` | FLOAT64 | Quantity | not profiled | not profiled | — | nullable |
| `amount` | FLOAT64 | Amount | not profiled | not profiled | — | nullable |
| `is_return` | BOOL | Is return | not profiled | not profiled | — | nullable |
| `brand_id` | INT64 | Brand id | not profiled | not profiled | — | nullable |
| `brand_nm` | STRING | Brand name | not profiled | not profiled | — | nullable |
| `brand_type` | STRING | Brand type | not profiled | not profiled | — | nullable |
| `ofh_seg_id` | INT64 | Segment identifier assigned to the item in the source merchandise hierarchy. | not profiled | not profiled | — | nullable |
| `ofh_subgroup_id` | INT64 | Subgroup identifier assigned to the item in the source merchandise hierarchy. | not profiled | not profiled | — | nullable |
| `ofh_dept_id` | INT64 | Department identifier assigned to the item in the source merchandise hierarchy. | not profiled | not profiled | — | nullable |
| `ofh_catg_grp_id` | INT64 | Category group identifier assigned to the item in the source merchandise hierarchy. | not profiled | not profiled | — | nullable |
| `ofh_catg_id` | INT64 | Category identifier assigned to the item in the source merchandise hierarchy. | not profiled | not profiled | — | nullable |
| `ofh_subcatg_id` | INT64 | Subcategory identifier assigned to the item in the source merchandise hierarchy. | not profiled | not profiled | — | nullable |
| `ofh_fineline_nbr` | INT64 | Fine line number assigned to the item in the source merchandise hierarchy. | not profiled | not profiled | — | nullable |
| `cnsmbl_ind` | INT64 | This indicates whether the item is classified as a consumable. | not profiled | not profiled | — | nullable |
| `channel` | STRING | vehicle: eml or push | not profiled | not profiled | — | nullable |
| `fulfmt_type_id` | INT64 | Fulfillment type id | not profiled | not profiled | — | nullable |
| `fulfmt_desc` | STRING | Fulfillment description | not profiled | not profiled | — | nullable |
| `svc_nm` | STRING | Service name | not profiled | not profiled | — | nullable |
| `fulfil_method` | STRING | Fulfillment method | not profiled | not profiled | — | nullable |
| `platform_type` | STRING | Platform type | not profiled | not profiled | — | nullable |
| `app_type` | STRING | App type | not profiled | not profiled | — | nullable |
| `mkt_veh` | STRING | This identifies the marketing vehicle associated with the online order or item record. | not profiled | not profiled | — | nullable |
| `tender_type` | STRING | Tender type | not profiled | not profiled | — | nullable |
| `associate_flag` | INT64 | Associate flag | not profiled | not profiled | — | nullable |
| `zip` | STRING | Zip | not profiled | not profiled | — | nullable |
| `ship_zip` | STRING | Ship zip | not profiled | not profiled | — | nullable |
| `is_health_line` | BOOL | Is health line | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `cust_uniq_id` | 1 | 3 | 0 |
| `bucket` | 3 | 7 | 0 |
| `in_universe` | true | false | false |
| `household_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `visit_date` | 2026-11-01 | 2026-10-23 | 2026-09-22 |
| `month` | 2026-11-01 | 2026-10-23 | 2026-09-22 |
| `period` | syn_period_1 | syn_period_2 | syn_period_3 |
| `visit_ts` | 2026-11-01 10:10:00 | 2026-10-23 10:11:00 | 2026-09-22 10:12:00 |
| `visit_hour` | 1 | 3 | 0 |
| `group_order_nbr` | SYN-GROU-1 | SYN-GROU-2 | SYN-GROU-3 |
| `visit_nbr` | SYN-VISI-1 | SYN-VISI-2 | SYN-VISI-3 |
| `store_nbr` | SYN-STOR-1 | SYN-STOR-2 | SYN-STOR-3 |
| `scan_type` | syn_scan_type_1 | syn_scan_type_2 | syn_scan_type_3 |
| `item_nbr` | SYN-ITEM-1 | SYN-ITEM-2 | SYN-ITEM-3 |
| `item_key_type` | syn_item_key_typ_1 | syn_item_key_typ_2 | syn_item_key_typ_3 |
| `qty` | 12.48 | 3.97 | 0.0 |
| `amount` | 12.48 | 3.97 | 0.0 |
| `is_return` | true | false | false |
| `brand_id` | 1 | 3 | 0 |
| `brand_nm` | syn_brand_nm_1 | syn_brand_nm_2 | syn_brand_nm_3 |
| `brand_type` | syn_brand_type_1 | syn_brand_type_2 | syn_brand_type_3 |
| `ofh_seg_id` | 1 | 3 | 0 |
| `ofh_subgroup_id` | 1 | 3 | 0 |
| `ofh_dept_id` | 1 | 3 | 0 |
| `ofh_catg_grp_id` | 1 | 3 | 0 |
| `ofh_catg_id` | 1 | 3 | 0 |
| `ofh_subcatg_id` | 1 | 3 | 0 |
| `ofh_fineline_nbr` | SYN-OFH-1 | SYN-OFH-2 | SYN-OFH-3 |
| `cnsmbl_ind` | 1 | 3 | 0 |
| `channel` | OG | DOTCOM | STORE |
| `fulfmt_type_id` | 1 | 3 | 0 |
| `fulfmt_desc` | syn_fulfmt_desc_1 | syn_fulfmt_desc_2 | syn_fulfmt_desc_3 |
| `svc_nm` | syn_svc_nm_1 | syn_svc_nm_2 | syn_svc_nm_3 |
| `fulfil_method` | syn_fulfil_metho_1 | syn_fulfil_metho_2 | syn_fulfil_metho_3 |
| `platform_type` | APP | CORESITE | APP |
| `app_type` | IPHONE APP | ANDROID APP | CORESITE |
| `mkt_veh` | syn_mkt_veh_1 | syn_mkt_veh_2 | syn_mkt_veh_3 |
| `tender_type` | syn_tender_type_1 | syn_tender_type_2 | syn_tender_type_3 |
| `associate_flag` | 1 | 3 | 0 |
| `zip` | syn_zip_1 | syn_zip_2 | syn_zip_3 |
| `ship_zip` | syn_ship_zip_1 | syn_ship_zip_2 | syn_ship_zip_3 |
| `is_health_line` | true | false | false |

## Evidence

- TABLES: `773b42e7-d16d-4516-8f60-ab1ab2ac089d` (dataset metadata query).
- COLUMNS: `6803b089-5f44-4930-9fc0-9d16f6553e18` (dataset metadata query).
- COLUMN_FIELD_PATHS: `5c8cb28c-f1fd-4a5f-a393-5cb5db1cf073` (dataset metadata query).
- TABLE_OPTIONS: `2ead557b-3918-4f32-8cf4-59276b76599e` (dataset metadata query).
- PARTITIONS: `1fbce3ed-5d49-49c9-be88-5331e9283eb5` (dataset metadata query).
- VIEWS: `73ef7705-e502-461b-858d-0e2dd8c2d81a` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
