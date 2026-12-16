# wmt-marketing-analytics-prod.RPT_CRM_TARGET.crm_campaign_performance_overall

- **Logical names:** `legacy.crm_campaign_performance_overall`
- **Layer/status:** — / —; BigQuery: **BASE TABLE**.
- **What a row means:** "CRM Campaign Performance Overall — CDB (campaign-date-based) path. Merges engagement metrics (sends, opens, clicks) with conversion metrics (visits, orders, GMV) pivoted by activity BU. One row per campaign per mailing_type per mv."
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** no date column to no date column, static table, written once (see Created date). Gaps: not applicable.
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** not readable from `__TABLES__` (other project); see the dates section.
- **Spec:** None matched.
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | no date column (column `none`) |
| Last date | no date column |
| Cadence | static table, written once (see Created date) |
| Gaps | not applicable |
| Size of the date range | none |
| Other date columns | none |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | unknown |
| Last changed in BigQuery | unknown |
| Evidence | table metadata |

## Lineage

BigQuery description: "CRM Campaign Performance Overall — CDB (campaign-date-based) path. Merges engagement metrics (sends, opens, clicks) with conversion metrics (visits, orders, GMV) pivoted by activity BU. One row per campaign per mailing_type per mv."

- Downstream: [wmt-rev-cdi-prod.campaign_raw.crm_campaign_daily_v1](crm_campaign_daily_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job ddc30591-f34b-4836-9ea4-ccc7844ad456). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `campaign_name` | STRING | CRM campaign name. COALESCE of engagement campaign_name and conversion cm_campaign_name | not profiled | not profiled | — | nullable |
| `campaign_date` | STRING | Campaign send/start date (YYYY-MM-DD). COALESCE of engagement campaign_date and conversion campaign_start_dt. Sentinel value 1990-12-31 for unknown dates | not profiled | not profiled | — | nullable |
| `wm_year_wk_nbr` | INT64 | Walmart fiscal year-week number based on campaign_date (e.g. 202525). Derived from calendar dimension | not profiled | not profiled | — | nullable |
| `mtx_date` | STRING | Metrics reporting date (YYYY-MM-DD). For CDB, mtx_date = d-1 | not profiled | not profiled | — | nullable |
| `cmpgn_bu` | STRING | Campaign business unit — OPD or USGM. Derived from campaign_name parsing rules in engagement path; direct from conversion path | not profiled | not profiled | — | nullable |
| `mv` | STRING | Media vehicle — email or push. COALESCE of engagement mv and conversion cm_mv | not profiled | not profiled | — | nullable |
| `media_division` | STRING | Media division. COALESCE of engagement division and conversion cm_division. WMB rows excluded | not profiled | not profiled | — | nullable |
| `trigger_media_division` | STRING | Trigger-level media division (trig_l0 from campaign_attributes_view). Applies to trigger campaigns; NULL for batch | not profiled | not profiled | — | nullable |
| `audience_segment` | STRING | Target audience segment parsed from campaign naming convention | not profiled | not profiled | — | nullable |
| `device_type` | STRING | Target device type (e.g. Desktop, Mobile, App). Parsed from campaign naming convention | not profiled | not profiled | — | nullable |
| `theme` | STRING | Campaign theme/content category parsed from campaign naming convention | not profiled | not profiled | — | nullable |
| `priority` | STRING | Campaign priority level parsed from campaign naming convention | not profiled | not profiled | — | nullable |
| `time` | STRING | Campaign send time slot parsed from campaign naming convention | not profiled | not profiled | — | nullable |
| `enterprise` | STRING | Enterprise designation parsed from campaign naming convention | not profiled | not profiled | — | nullable |
| `class` | STRING | Campaign class parsed from campaign naming convention | not profiled | not profiled | — | nullable |
| `mailing_type` | STRING | Mailing type — BATCH, TRIGGER, or UNKNOWN. COALESCE of engagement mailing_type and conversion cm_mailing_type | not profiled | not profiled | — | nullable |
| `campaign_type` | STRING | Campaign type — PROMOTIONAL, TRANSACTIONAL, etc. COALESCE of engagement campaign_type and conversion cm_campaign_type | not profiled | not profiled | — | nullable |
| `campaign_sub_type` | STRING | Campaign sub-type granularity. COALESCE of engagement campaign_sub_type and conversion cm_campaign_sub_type | not profiled | not profiled | — | nullable |
| `campaign_stakeholder` | STRING | Campaign stakeholder/owner. COALESCE of engagement campaign_stakeholder and conversion cm_stakeholder | not profiled | not profiled | — | nullable |
| `og_flag` | STRING | Online Grocery flag — Y/N. COALESCE of engagement og_flag and conversion cm_og_flag | not profiled | not profiled | — | nullable |
| `clearance_flag` | STRING | Clearance flag — Y/N. COALESCE of engagement clearance_flag and conversion cm_clearance_flag | not profiled | not profiled | — | nullable |
| `details` | STRING | Additional campaign details from campaign_attributes_view | not profiled | not profiled | — | nullable |
| `sends` | INT64 | Total number of sends for the campaign. MAX aggregated from final_mtx_3 (identical across actvt_bu values) | not profiled | not profiled | — | nullable |
| `delivered` | INT64 | Total number of delivered messages. MAX aggregated from final_mtx_3 | not profiled | not profiled | — | nullable |
| `delivered_pct` | NUMERIC | Delivery rate = ROUND(delivered / sends * 100, 1). Returns 0.0 when sends is 0 or NULL | not profiled | not profiled | — | nullable |
| `bounce` | INT64 | Total number of bounced messages. MAX aggregated from final_mtx_3 | not profiled | not profiled | — | nullable |
| `bounce_pct` | NUMERIC | Bounce rate = ROUND(bounce / sends * 100, 1). Returns 0.0 when sends is 0 or NULL | not profiled | not profiled | — | nullable |
| `total_optouts` | INT64 | Total number of opt-outs/unsubscribes. MAX aggregated from final_mtx_3 | not profiled | not profiled | — | nullable |
| `clicks` | INT64 | Total number of clicks (all clicks, not unique). MAX aggregated from final_mtx_3 | not profiled | not profiled | — | nullable |
| `clicks_pct` | NUMERIC | Click-through rate = ROUND(total_unique_clicks / delivered * 100, 1). Returns 0.0 when delivered is 0 or NULL | not profiled | not profiled | — | nullable |
| `opens` | INT64 | Total number of opens (all opens, not unique). MAX aggregated from final_mtx_3 | not profiled | not profiled | — | nullable |
| `open_rate` | NUMERIC | Open rate = ROUND(total_unique_opens / delivered * 100, 1). Returns 0.0 when delivered is 0 or NULL | not profiled | not profiled | — | nullable |
| `total_unique_opens` | INT64 | Total unique opens (deduplicated per recipient). MAX aggregated from final_mtx_3 | not profiled | not profiled | — | nullable |
| `total_unique_clicks` | INT64 | Total unique clicks (deduplicated per recipient). MAX aggregated from final_mtx_3 | not profiled | not profiled | — | nullable |
| `click_to_open_pct` | NUMERIC | Click-to-open rate. MV-dependent: PUSH = clicks/opens*100; EMAIL = total_unique_clicks/total_unique_opens*100. Returns 0.0 when denominator is 0 or NULL | not profiled | not profiled | — | nullable |
| `visits` | INT64 | Total visit count. SUM aggregated from crm_conv_mtx_gls for actvt_bu=ALL across tenant_suites | not profiled | not profiled | — | nullable |
| `visits_pct` | NUMERIC | Visit rate = ROUND(visits / delivered * 100, 1). Returns 0.0 when delivered is 0 or NULL | not profiled | not profiled | — | nullable |
| `unique_visitors` | INT64 | Unique visitor count. SUM aggregated from crm_conv_mtx_gls for actvt_bu=ALL across tenant_suites | not profiled | not profiled | — | nullable |
| `orders_all` | INT64 | Order count for ALL business units combined. SUM of orders_count WHERE actvt_bu=ALL from crm_conv_mtx_gls | not profiled | not profiled | — | nullable |
| `orders_opd` | INT64 | Order count for OPD (Online Pickup & Delivery) business unit. SUM of orders_count WHERE actvt_bu=OPD from crm_conv_mtx_gls | not profiled | not profiled | — | nullable |
| `orders_usgm` | INT64 | Order count for USGM (US General Merchandise) business unit. SUM of orders_count WHERE actvt_bu=USGM from crm_conv_mtx_gls | not profiled | not profiled | — | nullable |
| `conversion_rate` | NUMERIC | Conversion rate = ROUND(orders_all / visits * 100, 1). Returns 0.0 when visits is 0 or NULL | not profiled | not profiled | — | nullable |
| `gmv_plcd_amt_all` | NUMERIC | Gross Merchandise Value placed amount for ALL business units. SUM of gmv_plcd_amt WHERE actvt_bu=ALL from crm_conv_mtx_gls | not profiled | not profiled | — | nullable |
| `gmv_plcd_amt_opd` | NUMERIC | Gross Merchandise Value placed amount for OPD business unit. SUM of gmv_plcd_amt WHERE actvt_bu=OPD from crm_conv_mtx_gls | not profiled | not profiled | — | nullable |
| `gmv_plcd_amt_usgm` | NUMERIC | Gross Merchandise Value placed amount for USGM business unit. SUM of gmv_plcd_amt WHERE actvt_bu=USGM from crm_conv_mtx_gls | not profiled | not profiled | — | nullable |
| `gmv_order_amt_all` | NUMERIC | Gross Merchandise Value order amount for ALL business units. SUM of gmv_order_amt WHERE actvt_bu=ALL from crm_conv_mtx_gls | not profiled | not profiled | — | nullable |
| `gmv_order_amt_opd` | NUMERIC | Gross Merchandise Value order amount for OPD business unit. SUM of gmv_order_amt WHERE actvt_bu=OPD from crm_conv_mtx_gls | not profiled | not profiled | — | nullable |
| `gmv_order_amt_usgm` | NUMERIC | Gross Merchandise Value order amount for USGM business unit. SUM of gmv_order_amt WHERE actvt_bu=USGM from crm_conv_mtx_gls | not profiled | not profiled | — | nullable |
| `gmv_order_amt_all_sty` | NUMERIC | GMV Order Amount - STYLE (includes APPAREL + FASHION + Home) | not profiled | not profiled | — | nullable |
| `gmv_order_amt_all_etshdl` | NUMERIC | GMV Order Amount - ETS and Hardlines | not profiled | not profiled | — | nullable |
| `gmv_order_amt_all_fsn` | NUMERIC | GMV Order Amount - Fashion (includes APPAREL + FASHION during OFH migration) | not profiled | not profiled | — | nullable |
| `gmv_order_amt_all_cns` | NUMERIC | GMV Order Amount - Consumables | not profiled | not profiled | — | nullable |
| `gmv_order_amt_all_ets` | NUMERIC | GMV Order Amount - Entertainment Toys and Seasonal | not profiled | not profiled | — | nullable |
| `gmv_order_amt_all_fod` | NUMERIC | GMV Order Amount - Food | not profiled | not profiled | — | nullable |
| `gmv_order_amt_all_hdl` | NUMERIC | GMV Order Amount - Hardlines | not profiled | not profiled | — | nullable |
| `gmv_order_amt_all_haw` | NUMERIC | GMV Order Amount - Health and Wellness | not profiled | not profiled | — | nullable |
| `gmv_order_amt_all_hom` | NUMERIC | GMV Order Amount - Home | not profiled | not profiled | — | nullable |
| `gmv_order_amt_all_oth` | NUMERIC | GMV Order Amount - Other (includes UNASSIGNED, WALMART SERVICES) | not profiled | not profiled | — | nullable |
| `rpm` | NUMERIC | Revenue Per Mille (per 1000). MV-dependent: PUSH = gmv_order_amt_all/sends*1000; EMAIL = gmv_order_amt_all/delivered*1000. Returns 0.0 when denominator is 0 or NULL | not profiled | not profiled | — | nullable |
| `subject_line_or_push_copy` | STRING | Email subject line or push notification copy (title \ | alert). Source: targeting_crm_reports.v_message_metadata. BATCH only; NULL for TRIGGER campaigns | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `campaign_name` | syn_campaign_nam_1 | syn_campaign_nam_2 | syn_campaign_nam_3 |
| `campaign_date` | syn_campaign_dat_1 | syn_campaign_dat_2 | syn_campaign_dat_3 |
| `wm_year_wk_nbr` | SYN-WM-1 | SYN-WM-2 | SYN-WM-3 |
| `mtx_date` | syn_mtx_date_1 | syn_mtx_date_2 | syn_mtx_date_3 |
| `cmpgn_bu` | syn_cmpgn_bu_1 | syn_cmpgn_bu_2 | syn_cmpgn_bu_3 |
| `mv` | syn_mv_1 | syn_mv_2 | syn_mv_3 |
| `media_division` | syn_media_divisi_1 | syn_media_divisi_2 | syn_media_divisi_3 |
| `trigger_media_division` | syn_trigger_medi_1 | syn_trigger_medi_2 | syn_trigger_medi_3 |
| `audience_segment` | syn_audience_seg_1 | syn_audience_seg_2 | syn_audience_seg_3 |
| `device_type` | syn_device_type_1 | syn_device_type_2 | syn_device_type_3 |
| `theme` | syn_theme_1 | syn_theme_2 | syn_theme_3 |
| `priority` | syn_priority_1 | syn_priority_2 | syn_priority_3 |
| `time` | syn_time_1 | syn_time_2 | syn_time_3 |
| `enterprise` | syn_enterprise_1 | syn_enterprise_2 | syn_enterprise_3 |
| `class` | syn_class_1 | syn_class_2 | syn_class_3 |
| `mailing_type` | syn_mailing_type_1 | syn_mailing_type_2 | syn_mailing_type_3 |
| `campaign_type` | department | deals_only | walmart_plus |
| `campaign_sub_type` | syn_campaign_sub_1 | syn_campaign_sub_2 | syn_campaign_sub_3 |
| `campaign_stakeholder` | syn_campaign_sta_1 | syn_campaign_sta_2 | syn_campaign_sta_3 |
| `og_flag` | syn_og_flag_1 | syn_og_flag_2 | syn_og_flag_3 |
| `clearance_flag` | syn_clearance_fl_1 | syn_clearance_fl_2 | syn_clearance_fl_3 |
| `details` | syn_details_1 | syn_details_2 | syn_details_3 |
| `sends` | 1 | 3 | 0 |
| `delivered` | 1 | 3 | 0 |
| `delivered_pct` | 12.48 | 3.97 | 0.0 |
| `bounce` | 1 | 3 | 0 |
| `bounce_pct` | 12.48 | 3.97 | 0.0 |
| `total_optouts` | 1 | 3 | 0 |
| `clicks` | 1 | 3 | 0 |
| `clicks_pct` | 12.48 | 3.97 | 0.0 |
| `opens` | 1 | 3 | 0 |
| `open_rate` | 12.48 | 3.97 | 0.0 |
| `total_unique_opens` | 1 | 3 | 0 |
| `total_unique_clicks` | 1 | 3 | 0 |
| `click_to_open_pct` | 12.48 | 3.97 | 0.0 |
| `visits` | 1 | 3 | 0 |
| `visits_pct` | 12.48 | 3.97 | 0.0 |
| `unique_visitors` | 1 | 3 | 0 |
| `orders_all` | 1 | 3 | 0 |
| `orders_opd` | 1 | 3 | 0 |
| `orders_usgm` | 1 | 3 | 0 |
| `conversion_rate` | 12.48 | 3.97 | 0.0 |
| `gmv_plcd_amt_all` | 12.48 | 3.97 | 0.0 |
| `gmv_plcd_amt_opd` | 12.48 | 3.97 | 0.0 |
| `gmv_plcd_amt_usgm` | 12.48 | 3.97 | 0.0 |
| `gmv_order_amt_all` | 12.48 | 3.97 | 0.0 |
| `gmv_order_amt_opd` | 12.48 | 3.97 | 0.0 |
| `gmv_order_amt_usgm` | 12.48 | 3.97 | 0.0 |
| `gmv_order_amt_all_sty` | 12.48 | 3.97 | 0.0 |
| `gmv_order_amt_all_etshdl` | 12.48 | 3.97 | 0.0 |
| `gmv_order_amt_all_fsn` | 12.48 | 3.97 | 0.0 |
| `gmv_order_amt_all_cns` | 12.48 | 3.97 | 0.0 |
| `gmv_order_amt_all_ets` | 12.48 | 3.97 | 0.0 |
| `gmv_order_amt_all_fod` | 12.48 | 3.97 | 0.0 |
| `gmv_order_amt_all_hdl` | 12.48 | 3.97 | 0.0 |
| `gmv_order_amt_all_haw` | 12.48 | 3.97 | 0.0 |
| `gmv_order_amt_all_hom` | 12.48 | 3.97 | 0.0 |
| `gmv_order_amt_all_oth` | 12.48 | 3.97 | 0.0 |
| `rpm` | 12.48 | 3.97 | 0.0 |
| `subject_line_or_push_copy` | syn_subject_line_1 | syn_subject_line_2 | syn_subject_line_3 |

## Evidence

- TABLES: `74ef2173-d76a-4b99-b391-e43348b9ad3f` (dataset metadata query).
- COLUMNS: `3b6f96f1-9a03-4c1c-803d-7efd0804d27d` (dataset metadata query).
- COLUMN_FIELD_PATHS: `ab68f52d-0758-48a8-b91b-5a850196da56` (dataset metadata query).
- TABLE_OPTIONS: `cf7818a7-6ac5-41ec-ab2c-a56555e10360` (dataset metadata query).
- PARTITIONS: `2dd66f04-b271-4cf9-b353-4b28eca3b7b6` (dataset metadata query).
- VIEWS: `a26affe1-4aa5-4075-ae6b-a6f20081c975` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
