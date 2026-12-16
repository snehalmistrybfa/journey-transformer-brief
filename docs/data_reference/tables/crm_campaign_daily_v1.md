# wmt-rev-cdi-prod.campaign_raw.crm_campaign_daily_v1

- **Logical names:** `crm_campaign_daily@1`, `raw.crm_campaign_daily@1`
- **Layer/status:** raw / slice_versioned; BigQuery: **CLONE**.
- **What a row means:** One row for each CRM campaign name and day: how many messages were sent, delivered, opened, clicked, and how many visits, orders and sales the campaign got.
- **Declared grain:** campaign_name, campaign_date. This is not a uniqueness test.
- **Partition / cluster:** campaign_date / channel, campaign_name.
- **Coverage:** 2025-01-01 to 2026-11-15, daily (partition IDs). Gaps: none (no missing day between first and last).
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** 624,940 rows, 227.5 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/crm_campaign_daily/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2025-01-01 (column `campaign_date`) |
| Last date | 2026-11-15 |
| Cadence | daily (partition IDs) |
| Gaps | none (no missing day between first and last) |
| Size of the date range | 684 partitions |
| Other date columns | none |
| Known lag | 1 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 1fe12f90-0dfb-4494-ab2a-0a59384357ab) |

## Lineage

BigQuery description: "campaign_day_v1: campaign_name x campaign_date from crm_campaign_performance_overall. sql/90_campaign/10_campaign_day.sql"

- Spec input `legacy.crm_campaign_performance_overall`. Lookback 0 days; known_from not set.
- Upstream: [wmt-marketing-analytics-prod.RPT_CRM_TARGET.crm_campaign_performance_overall](crm_campaign_performance_overall.md).
- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.campaign_day_v1](campaign_day_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_raw.segment_r_campaign_profile_v1](segment_r_campaign_profile_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_raw.segment_r_campaigns_v2](segment_r_campaigns_v2.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `campaign_name` | STRING | Campaign name | not profiled | not profiled | — | nullable, cluster column 2 |
| `campaign_date` | DATE | Campaign date | not profiled | not profiled | — | nullable, partition column |
| `snapshot_date` | DATE | The date of the snapshot used for the customer score record. | not profiled | not profiled | — | nullable |
| `channel` | STRING | vehicle: eml or push | not profiled | not profiled | — | nullable, cluster column 1 |
| `mailing_type` | STRING | Mailing type | not profiled | not profiled | — | nullable |
| `campaign_type` | STRING | Campaign type | not profiled | not profiled | — | nullable |
| `campaign_sub_type` | STRING | Campaign sub type | not profiled | not profiled | — | nullable |
| `campaign_stakeholder` | STRING | Campaign stakeholder | not profiled | not profiled | — | nullable |
| `campaign_business_unit` | STRING | This identifies the business unit associated with the campaign. | not profiled | not profiled | — | nullable |
| `media_division` | STRING | Media division | not profiled | not profiled | — | nullable |
| `trigger_media_division` | STRING | Trigger media division | not profiled | not profiled | — | nullable |
| `audience_segment` | STRING | Audience segment | not profiled | not profiled | — | nullable |
| `device_type` | STRING | Device type | not profiled | not profiled | — | nullable |
| `theme` | STRING | Theme | not profiled | not profiled | — | nullable |
| `priority` | STRING | Priority | not profiled | not profiled | — | nullable |
| `enterprise` | STRING | Enterprise | not profiled | not profiled | — | nullable |
| `class` | STRING | Class | not profiled | not profiled | — | nullable |
| `og_flag` | STRING | OG flag copied from the CRM campaign performance report; the report does not define OG or its values. | not profiled | not profiled | — | nullable |
| `clearance_flag` | STRING | Clearance flag | not profiled | not profiled | — | nullable |
| `subject_line_or_push_copy` | STRING | Subject line or push copy | not profiled | not profiled | — | nullable |
| `sends` | INT64 | Sends | not profiled | not profiled | — | nullable |
| `delivered` | INT64 | Delivered | not profiled | not profiled | — | nullable |
| `bounce` | INT64 | Bounce | not profiled | not profiled | — | nullable |
| `opt_out_count` | INT64 | The number of campaign recipients who opted out. | not profiled | not profiled | — | nullable |
| `opens` | INT64 | Opens | not profiled | not profiled | — | nullable |
| `unique_opens` | INT64 | Unique opens | not profiled | not profiled | — | nullable |
| `clicks` | INT64 | Clicks | not profiled | not profiled | — | nullable |
| `unique_clicks` | INT64 | Unique clicks | not profiled | not profiled | — | nullable |
| `visits` | INT64 | Visits | not profiled | not profiled | — | nullable |
| `unique_visitors` | INT64 | Unique visitors | not profiled | not profiled | — | nullable |
| `orders` | INT64 | distinct orders that day: online group_order_nbr + store group_order_nbr | not profiled | not profiled | — | nullable |
| `online_pickup_delivery_order_count` | INT64 | The campaign's order count attributed to online pickup and delivery. | not profiled | not profiled | — | nullable |
| `us_general_merchandise_order_count` | INT64 | Number of campaign orders in the US general merchandise reporting group. | not profiled | not profiled | — | nullable |
| `campaign_order_sales_amount` | NUMERIC | This is the sales amount from orders associated with the campaign. | not profiled | not profiled | — | nullable |
| `placed_sales_amount` | NUMERIC | This is the sales amount for orders placed in the campaign reporting data. | not profiled | not profiled | — | nullable |
| `pickup_and_delivery_order_sales_amount` | NUMERIC | Sales amount from campaign orders in the online pickup and delivery reporting group. | not profiled | not profiled | — | nullable |
| `us_general_merchandise_order_sales_amount` | NUMERIC | Sales amount from campaign orders in the US general merchandise reporting group. | not profiled | not profiled | — | nullable |
| `duplicate_row_count` | INT64 | Counts duplicate campaign performance rows for the campaign date. | not profiled | not profiled | — | nullable |
| `impossible_counts` | BOOL | Impossible counts | not profiled | not profiled | — | nullable |
| `small_drop` | BOOL | Small drop | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated v1 table is not replaced.
- The report is a running total: a later snapshot_date can change the orders and sales of an old campaign_date. A row is as of its own snapshot_date, never refreshed inside version 1.
- The report held 648,567 rows on 2026-12-13; the migrated copy holds 624,940 (an earlier snapshot). A rebuild of the same days can differ from the copy.
- OWNER DECISION: the live report is read as it is today, not as of a pinned snapshot, as the old builder did. A later snapshot_date can change old days, so a November snapshot must not be used for an August cutoff.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `campaign_name` | syn_campaign_nam_1 | syn_campaign_nam_2 | syn_campaign_nam_3 |
| `campaign_date` | 2026-11-15 | 2026-11-06 | 2026-10-06 |
| `snapshot_date` | 2026-11-15 | 2026-11-06 | 2026-10-06 |
| `channel` | OG | DOTCOM | STORE |
| `mailing_type` | syn_mailing_type_1 | syn_mailing_type_2 | syn_mailing_type_3 |
| `campaign_type` | department | deals_only | walmart_plus |
| `campaign_sub_type` | syn_campaign_sub_1 | syn_campaign_sub_2 | syn_campaign_sub_3 |
| `campaign_stakeholder` | syn_campaign_sta_1 | syn_campaign_sta_2 | syn_campaign_sta_3 |
| `campaign_business_unit` | syn_campaign_bus_1 | syn_campaign_bus_2 | syn_campaign_bus_3 |
| `media_division` | syn_media_divisi_1 | syn_media_divisi_2 | syn_media_divisi_3 |
| `trigger_media_division` | syn_trigger_medi_1 | syn_trigger_medi_2 | syn_trigger_medi_3 |
| `audience_segment` | syn_audience_seg_1 | syn_audience_seg_2 | syn_audience_seg_3 |
| `device_type` | syn_device_type_1 | syn_device_type_2 | syn_device_type_3 |
| `theme` | syn_theme_1 | syn_theme_2 | syn_theme_3 |
| `priority` | syn_priority_1 | syn_priority_2 | syn_priority_3 |
| `enterprise` | syn_enterprise_1 | syn_enterprise_2 | syn_enterprise_3 |
| `class` | syn_class_1 | syn_class_2 | syn_class_3 |
| `og_flag` | syn_og_flag_1 | syn_og_flag_2 | syn_og_flag_3 |
| `clearance_flag` | syn_clearance_fl_1 | syn_clearance_fl_2 | syn_clearance_fl_3 |
| `subject_line_or_push_copy` | syn_subject_line_1 | syn_subject_line_2 | syn_subject_line_3 |
| `sends` | 1 | 3 | 0 |
| `delivered` | 1 | 3 | 0 |
| `bounce` | 1 | 3 | 0 |
| `opt_out_count` | 1 | 3 | 0 |
| `opens` | 1 | 3 | 0 |
| `unique_opens` | 1 | 3 | 0 |
| `clicks` | 1 | 3 | 0 |
| `unique_clicks` | 1 | 3 | 0 |
| `visits` | 1 | 3 | 0 |
| `unique_visitors` | 1 | 3 | 0 |
| `orders` | 1 | 3 | 0 |
| `online_pickup_delivery_order_count` | 1 | 3 | 0 |
| `us_general_merchandise_order_count` | 1 | 3 | 0 |
| `campaign_order_sales_amount` | 12.48 | 3.97 | 0.0 |
| `placed_sales_amount` | 12.48 | 3.97 | 0.0 |
| `pickup_and_delivery_order_sales_amount` | 12.48 | 3.97 | 0.0 |
| `us_general_merchandise_order_sales_amount` | 12.48 | 3.97 | 0.0 |
| `duplicate_row_count` | 1 | 3 | 0 |
| `impossible_counts` | true | false | false |
| `small_drop` | true | false | false |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
