# wmt-marketing-gcia-prod.cai_core_tables.csol_v4_online

- **Logical names:** `legacy.csol_v4_online`
- **Layer/status:** — / —; BigQuery: **BASE TABLE**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** visit_date / —.
- **Coverage:** 2023-08-01 to 2026-12-14, daily (partition IDs). Gaps: none (no missing day between first and last).
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** not readable from `__TABLES__` (other project); see the dates section.
- **Spec:** None matched.
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2023-08-01 (column `visit_date`) |
| Last date | 2026-12-14 |
| Cadence | daily (partition IDs) |
| Gaps | none (no missing day between first and last) |
| Size of the date range | 1232 partitions |
| Other date columns | none |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | unknown |
| Last changed in BigQuery | unknown |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job prior run, see profile_data/partitions.tsv) |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_raw.online_order_lines_full_universe_v1](online_order_lines_full_universe_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_raw.online_order_lines_universe_v1](online_order_lines_universe_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_raw.purchase_lines_health_free_v1](purchase_lines_health_free_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_raw.purchase_lines_older_with_health_v1](purchase_lines_older_with_health_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 0be1eb69-d8f2-4a62-b84b-6a187629316d). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `email` | STRING | From the name: email. | not profiled | not profiled | — | nullable |
| `household_id` | INT64 | Household id | not profiled | not profiled | — | nullable |
| `individual_id` | INT64 | From the name: individual id. | not profiled | not profiled | — | nullable |
| `cbbid` | INT64 | From the name: cbbid. | not profiled | not profiled | — | nullable |
| `cust_decode_cbbid` | INT64 | From the name: cust decode cbbid. | not profiled | not profiled | — | nullable |
| `src_sys_id` | STRING | From the name: src sys id. | not profiled | not profiled | — | nullable |
| `store_nbr` | STRING | Store number | not profiled | not profiled | — | nullable |
| `visit_nbr` | STRING | Visit number | not profiled | not profiled | — | nullable |
| `group_order_nbr` | STRING | Group order number | not profiled | not profiled | — | nullable |
| `scan_type` | STRING | Scan type | not profiled | not profiled | — | nullable |
| `service_id` | INT64 | From the name: service id. | not profiled | not profiled | — | nullable |
| `wm_year_wk_nbr` | INT64 | From the name: wm year wk nbr. | not profiled | not profiled | — | nullable |
| `wm_year_nbr` | INT64 | From the name: wm year nbr. | not profiled | not profiled | — | nullable |
| `wm_week_nbr` | INT64 | From the name: wm week nbr. | not profiled | not profiled | — | nullable |
| `fiscal_year_nbr` | INT64 | From the name: fiscal year nbr. | not profiled | not profiled | — | nullable |
| `fiscal_qtr_nbr` | INT64 | From the name: fiscal qtr nbr. | not profiled | not profiled | — | nullable |
| `billing_zip` | STRING | From the name: billing zip. | not profiled | not profiled | — | nullable |
| `visit_time` | INT64 | From the name: visit time. | not profiled | not profiled | — | nullable |
| `super_dept` | STRING | Super department | not profiled | not profiled | — | nullable |
| `dept` | STRING | From the name: dept. | not profiled | not profiled | — | nullable |
| `cat` | STRING | From the name: cat. | not profiled | not profiled | — | nullable |
| `subcat` | STRING | From the name: subcat. | not profiled | not profiled | — | nullable |
| `Platform_type` | STRING | Platform type | not profiled | not profiled | — | nullable |
| `App_type` | STRING | App type | not profiled | not profiled | — | nullable |
| `mkt_veh` | STRING | This identifies the marketing vehicle associated with the online order or item record. | not profiled | not profiled | — | nullable |
| `mdse_l0` | INT64 | From the name: mdse l0. | not profiled | not profiled | — | nullable |
| `div_nm` | STRING | From the name: div nm. | not profiled | not profiled | — | nullable |
| `super_dept_nm` | STRING | From the name: super dept nm. | not profiled | not profiled | — | nullable |
| `dept_nm` | STRING | From the name: dept nm. | not profiled | not profiled | — | nullable |
| `categ_nm` | STRING | From the name: categ nm. | not profiled | not profiled | — | nullable |
| `sub_categ_nm` | STRING | From the name: sub categ nm. | not profiled | not profiled | — | nullable |
| `brand` | INT64 | Brand | not profiled | not profiled | — | nullable |
| `brand_nm` | STRING | Brand name | not profiled | not profiled | — | nullable |
| `brand_type` | STRING | Brand type | not profiled | not profiled | — | nullable |
| `sbu` | STRING | From the name: sbu. | not profiled | not profiled | — | nullable |
| `portfolio` | STRING | From the name: portfolio. | not profiled | not profiled | — | nullable |
| `item_nbr` | INT64 | Item number | not profiled | not profiled | — | nullable |
| `item_desc` | STRING | From the name: item desc. | not profiled | not profiled | — | nullable |
| `total_auth_amount` | NUMERIC | From the name: total auth amount. | not profiled | not profiled | — | nullable |
| `qty` | INT64 | Quantity | not profiled | not profiled | — | nullable |
| `seg_nm` | STRING | From the name: seg nm. | not profiled | not profiled | — | nullable |
| `fulfmt_type_id` | INT64 | Fulfillment type id | not profiled | not profiled | — | nullable |
| `fulfmt_desc` | STRING | Fulfillment description | not profiled | not profiled | — | nullable |
| `svc_nm` | STRING | Service name | not profiled | not profiled | — | nullable |
| `cnsmbl_ind` | INT64 | This indicates whether the item is classified as a consumable. | not profiled | not profiled | — | nullable |
| `ozark_qty` | INT64 | From the name: ozark qty. | not profiled | not profiled | — | nullable |
| `visit_date` | DATE | Visit date | not profiled | not profiled | — | nullable, partition column |
| `channel` | STRING | vehicle: eml or push | not profiled | not profiled | — | nullable |
| `visit_ts` | DATETIME | Visit timestamp | not profiled | not profiled | — | nullable |
| `individual_id_ov` | INT64 | From the name: individual id ov. | not profiled | not profiled | — | nullable |
| `household_id_ov` | INT64 | From the name: household id ov. | not profiled | not profiled | — | nullable |
| `household_id_ov_ts` | INT64 | From the name: household id ov ts. | not profiled | not profiled | — | nullable |
| `tender_type_array` | STRING | From the name: tender type array. | not profiled | not profiled | — | nullable |
| `associate_flag` | INT64 | Associate flag | not profiled | not profiled | — | nullable |
| `household_id_tv` | STRING | From the name: household id tv. | not profiled | not profiled | — | nullable |
| `individual_id_tv` | STRING | From the name: individual id tv. | not profiled | not profiled | — | nullable |
| `ofh_mdse_seg_node_id` | INT64 | From the name: ofh mdse seg node id. | not profiled | not profiled | — | nullable |
| `ofh_mdse_subgroup_node_id` | INT64 | From the name: ofh mdse subgroup node id. | not profiled | not profiled | — | nullable |
| `ofh_acctg_dept_node_id` | INT64 | From the name: ofh acctg dept node id. | not profiled | not profiled | — | nullable |
| `ofh_dept_catg_grp_node_id` | INT64 | From the name: ofh dept catg grp node id. | not profiled | not profiled | — | nullable |
| `ofh_dept_catg_node_id` | INT64 | From the name: ofh dept catg node id. | not profiled | not profiled | — | nullable |
| `ofh_dept_subcatg_node_id` | INT64 | From the name: ofh dept subcatg node id. | not profiled | not profiled | — | nullable |
| `ofh_fineline_nbr` | INT64 | Fine line number assigned to the item in the source merchandise hierarchy. | not profiled | not profiled | — | nullable |
| `ofh_mdse_seg_desc` | STRING | From the name: ofh mdse seg desc. | not profiled | not profiled | — | nullable |
| `ofh_mdse_subgroup_desc` | STRING | From the name: ofh mdse subgroup desc. | not profiled | not profiled | — | nullable |
| `ofh_acctg_dept_desc` | STRING | From the name: ofh acctg dept desc. | not profiled | not profiled | — | nullable |
| `ofh_dept_catg_grp_desc` | STRING | From the name: ofh dept catg grp desc. | not profiled | not profiled | — | nullable |
| `ofh_dept_catg_desc` | STRING | From the name: ofh dept catg desc. | not profiled | not profiled | — | nullable |
| `ofh_dept_subcatg_desc` | STRING | From the name: ofh dept subcatg desc. | not profiled | not profiled | — | nullable |
| `ofh_fineline_desc` | STRING | From the name: ofh fineline desc. | not profiled | not profiled | — | nullable |
| `fin_seg_desc` | STRING | From the name: fin seg desc. | not profiled | not profiled | — | nullable |
| `fin_subgroup_desc` | STRING | From the name: fin subgroup desc. | not profiled | not profiled | — | nullable |
| `fin_acctg_dept_desc` | STRING | From the name: fin acctg dept desc. | not profiled | not profiled | — | nullable |
| `cdl_item_nbr` | STRING | From the name: cdl item nbr. | not profiled | not profiled | — | nullable |
| `shpg_zip_cd` | STRING | From the name: shpg zip cd. | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `email` | syn_email_1 | syn_email_2 | syn_email_3 |
| `household_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `individual_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `cbbid` | SYN-C001 | SYN-C002 | SYN-C003 |
| `cust_decode_cbbid` | SYN-C001 | SYN-C002 | SYN-C003 |
| `src_sys_id` | syn_src_sys_id_1 | syn_src_sys_id_2 | syn_src_sys_id_3 |
| `store_nbr` | SYN-STOR-1 | SYN-STOR-2 | SYN-STOR-3 |
| `visit_nbr` | SYN-VISI-1 | SYN-VISI-2 | SYN-VISI-3 |
| `group_order_nbr` | SYN-GROU-1 | SYN-GROU-2 | SYN-GROU-3 |
| `scan_type` | syn_scan_type_1 | syn_scan_type_2 | syn_scan_type_3 |
| `service_id` | 1 | 3 | 0 |
| `wm_year_wk_nbr` | SYN-WM-1 | SYN-WM-2 | SYN-WM-3 |
| `wm_year_nbr` | SYN-WM-1 | SYN-WM-2 | SYN-WM-3 |
| `wm_week_nbr` | SYN-WM-1 | SYN-WM-2 | SYN-WM-3 |
| `fiscal_year_nbr` | SYN-FISC-1 | SYN-FISC-2 | SYN-FISC-3 |
| `fiscal_qtr_nbr` | SYN-FISC-1 | SYN-FISC-2 | SYN-FISC-3 |
| `billing_zip` | syn_billing_zip_1 | syn_billing_zip_2 | syn_billing_zip_3 |
| `visit_time` | 1 | 3 | 0 |
| `super_dept` | syn_super_dept_1 | syn_super_dept_2 | syn_super_dept_3 |
| `dept` | syn_dept_1 | syn_dept_2 | syn_dept_3 |
| `cat` | syn_cat_1 | syn_cat_2 | syn_cat_3 |
| `subcat` | syn_subcat_1 | syn_subcat_2 | syn_subcat_3 |
| `Platform_type` | APP | CORESITE | APP |
| `App_type` | IPHONE APP | ANDROID APP | CORESITE |
| `mkt_veh` | syn_mkt_veh_1 | syn_mkt_veh_2 | syn_mkt_veh_3 |
| `mdse_l0` | 1 | 3 | 0 |
| `div_nm` | syn_div_nm_1 | syn_div_nm_2 | syn_div_nm_3 |
| `super_dept_nm` | syn_super_dept_n_1 | syn_super_dept_n_2 | syn_super_dept_n_3 |
| `dept_nm` | syn_dept_nm_1 | syn_dept_nm_2 | syn_dept_nm_3 |
| `categ_nm` | syn_categ_nm_1 | syn_categ_nm_2 | syn_categ_nm_3 |
| `sub_categ_nm` | syn_sub_categ_nm_1 | syn_sub_categ_nm_2 | syn_sub_categ_nm_3 |
| `brand` | 1 | 3 | 0 |
| `brand_nm` | syn_brand_nm_1 | syn_brand_nm_2 | syn_brand_nm_3 |
| `brand_type` | syn_brand_type_1 | syn_brand_type_2 | syn_brand_type_3 |
| `sbu` | syn_sbu_1 | syn_sbu_2 | syn_sbu_3 |
| `portfolio` | syn_portfolio_1 | syn_portfolio_2 | syn_portfolio_3 |
| `item_nbr` | SYN-ITEM-1 | SYN-ITEM-2 | SYN-ITEM-3 |
| `item_desc` | syn_item_desc_1 | syn_item_desc_2 | syn_item_desc_3 |
| `total_auth_amount` | 12.48 | 3.97 | 0.0 |
| `qty` | 1 | 3 | 0 |
| `seg_nm` | syn_seg_nm_1 | syn_seg_nm_2 | syn_seg_nm_3 |
| `fulfmt_type_id` | 1 | 3 | 0 |
| `fulfmt_desc` | syn_fulfmt_desc_1 | syn_fulfmt_desc_2 | syn_fulfmt_desc_3 |
| `svc_nm` | syn_svc_nm_1 | syn_svc_nm_2 | syn_svc_nm_3 |
| `cnsmbl_ind` | 1 | 3 | 0 |
| `ozark_qty` | 1 | 3 | 0 |
| `visit_date` | 2026-12-14 | 2026-12-05 | 2026-11-04 |
| `channel` | OG | DOTCOM | STORE |
| `visit_ts` | 2026-12-14 10:10:00 | 2026-12-05 10:11:00 | 2026-11-04 10:12:00 |
| `individual_id_ov` | 1 | 3 | 0 |
| `household_id_ov` | 1 | 3 | 0 |
| `household_id_ov_ts` | 1 | 3 | 0 |
| `tender_type_array` | syn_tender_type__1 | syn_tender_type__2 | syn_tender_type__3 |
| `associate_flag` | 1 | 3 | 0 |
| `household_id_tv` | syn_household_id_1 | syn_household_id_2 | syn_household_id_3 |
| `individual_id_tv` | syn_individual_i_1 | syn_individual_i_2 | syn_individual_i_3 |
| `ofh_mdse_seg_node_id` | 1 | 3 | 0 |
| `ofh_mdse_subgroup_node_id` | 1 | 3 | 0 |
| `ofh_acctg_dept_node_id` | 1 | 3 | 0 |
| `ofh_dept_catg_grp_node_id` | 1 | 3 | 0 |
| `ofh_dept_catg_node_id` | 1 | 3 | 0 |
| `ofh_dept_subcatg_node_id` | 1 | 3 | 0 |
| `ofh_fineline_nbr` | SYN-OFH-1 | SYN-OFH-2 | SYN-OFH-3 |
| `ofh_mdse_seg_desc` | syn_ofh_mdse_seg_1 | syn_ofh_mdse_seg_2 | syn_ofh_mdse_seg_3 |
| `ofh_mdse_subgroup_desc` | syn_ofh_mdse_sub_1 | syn_ofh_mdse_sub_2 | syn_ofh_mdse_sub_3 |
| `ofh_acctg_dept_desc` | syn_ofh_acctg_de_1 | syn_ofh_acctg_de_2 | syn_ofh_acctg_de_3 |
| `ofh_dept_catg_grp_desc` | syn_ofh_dept_cat_1 | syn_ofh_dept_cat_2 | syn_ofh_dept_cat_3 |
| `ofh_dept_catg_desc` | syn_ofh_dept_cat_1 | syn_ofh_dept_cat_2 | syn_ofh_dept_cat_3 |
| `ofh_dept_subcatg_desc` | syn_ofh_dept_sub_1 | syn_ofh_dept_sub_2 | syn_ofh_dept_sub_3 |
| `ofh_fineline_desc` | syn_ofh_fineline_1 | syn_ofh_fineline_2 | syn_ofh_fineline_3 |
| `fin_seg_desc` | syn_fin_seg_desc_1 | syn_fin_seg_desc_2 | syn_fin_seg_desc_3 |
| `fin_subgroup_desc` | syn_fin_subgroup_1 | syn_fin_subgroup_2 | syn_fin_subgroup_3 |
| `fin_acctg_dept_desc` | syn_fin_acctg_de_1 | syn_fin_acctg_de_2 | syn_fin_acctg_de_3 |
| `cdl_item_nbr` | SYN-CDL-1 | SYN-CDL-2 | SYN-CDL-3 |
| `shpg_zip_cd` | syn_shpg_zip_cd_1 | syn_shpg_zip_cd_2 | syn_shpg_zip_cd_3 |

## Evidence

- TABLES: `47e72776-242e-4914-af7a-d36a618082df` (dataset metadata query).
- COLUMNS: `81866793-0c83-4731-864a-9596c36a152a` (dataset metadata query).
- COLUMN_FIELD_PATHS: `9663f66f-359e-49b8-ae2e-0819728db129` (dataset metadata query).
- TABLE_OPTIONS: `9f279c01-6093-4736-8c64-549162916e77` (dataset metadata query).
- PARTITIONS: `3b5197c7-a13e-41fe-83c8-dc5ce6ad8f9c` (dataset metadata query).
- VIEWS: `187196ee-78b0-49a4-9bfb-33f21b17c33e` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
