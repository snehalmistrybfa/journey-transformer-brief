# wmt-rev-cdi-prod.persona_labeling_campaign.campaign_crm_message_v1

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** no date column to no date column, static table, written once (see Created date). Gaps: not applicable.
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 23,542 rows, 10.2 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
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
| Created in BigQuery | 2026-11-17 |
| Last changed in BigQuery | 2026-11-17 |
| Evidence | table metadata |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_raw.crm_messages_v1](crm_messages_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `campaign_name` | STRING | Campaign name | not profiled | not profiled | — | nullable |
| `tenant_id` | STRING | Tenant id | not profiled | not profiled | — | nullable |
| `message_id` | STRING | Braze message_id | not profiled | not profiled | — | nullable |
| `campaign_id` | STRING | This identifies the campaign associated with the record. | not profiled | not profiled | — | nullable |
| `canvas_id` | STRING | Canvas id | not profiled | not profiled | — | nullable |
| `step_id` | STRING | Step id | not profiled | not profiled | — | nullable |
| `variation_id` | STRING | Variation id | not profiled | not profiled | — | nullable |
| `workfront_id` | STRING | Workfront id | not profiled | not profiled | — | nullable |
| `braze_id` | STRING | Braze id | not profiled | not profiled | — | nullable |
| `state` | STRING | State | not profiled | not profiled | — | nullable |
| `campaign_type` | STRING | Campaign type | not profiled | not profiled | — | nullable |
| `team` | STRING | Team | not profiled | not profiled | — | nullable |
| `start_dt` | STRING | Start date | not profiled | not profiled | — | nullable |
| `end_dt` | STRING | End date | not profiled | not profiled | — | nullable |
| `time_zone` | STRING | Time zone | not profiled | not profiled | — | nullable |
| `channel` | STRING | vehicle: eml or push | not profiled | not profiled | — | nullable |
| `l0` | STRING | Top-level campaign classification carried through from the message planning source. | not profiled | not profiled | — | nullable |
| `theme` | STRING | Theme | not profiled | not profiled | — | nullable |
| `audience_segment` | STRING | Audience segment | not profiled | not profiled | — | nullable |
| `priority` | STRING | Priority | not profiled | not profiled | — | nullable |
| `timing` | STRING | Timing | not profiled | not profiled | — | nullable |
| `enterprise_tag` | STRING | Enterprise tag | not profiled | not profiled | — | nullable |
| `device` | STRING | Device | not profiled | not profiled | — | nullable |
| `copa` | STRING | COPA audience segment code the message targets (letters such as A1 to H in the CRM audience grid); the letters are not explained in our sources. | not profiled | not profiled | — | nullable |
| `send_time` | STRING | Send time | not profiled | not profiled | — | nullable |
| `segmentr_est` | STRING | Audience estimate recorded in the SegmentR field of the campaign plan. | not profiled | not profiled | — | nullable |
| `braze_est` | STRING | Audience estimate recorded in the Braze field of the campaign plan. | not profiled | not profiled | — | nullable |
| `campaign_theme` | STRING | Campaign theme | not profiled | not profiled | — | nullable |
| `campaign_category` | STRING | Campaign category | not profiled | not profiled | — | nullable |
| `campaign_goal` | STRING | Campaign goal | not profiled | not profiled | — | nullable |
| `membership_eligibility` | STRING | Membership eligibility | not profiled | not profiled | — | nullable |
| `eligibility_window_hours` | STRING | Eligibility window hours | not profiled | not profiled | — | nullable |
| `recycle_window_hours` | STRING | Recycle window hours | not profiled | not profiled | — | nullable |
| `recycle_count` | STRING | Recycle count | not profiled | not profiled | — | nullable |
| `decision_engine` | STRING | Decision engine | not profiled | not profiled | — | nullable |
| `segment_id` | STRING | Segment id | not profiled | not profiled | — | nullable |
| `campaign_send_frequency` | STRING | Campaign send frequency | not profiled | not profiled | — | nullable |
| `campaign_send_day` | STRING | Campaign send day | not profiled | not profiled | — | nullable |
| `re_eligibility_window` | STRING | Window specified in the campaign plan for checking audience eligibility again. | not profiled | not profiled | — | nullable |
| `re_eligibility_required` | STRING | Whether the campaign plan calls for checking audience eligibility again. | not profiled | not profiled | — | nullable |
| `purchase_suppression` | STRING | Purchase suppression | not profiled | not profiled | — | nullable |
| `date_created` | STRING | Date created | not profiled | not profiled | — | nullable |
| `date_updated` | STRING | Date updated | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `campaign_name` | syn_campaign_nam_1 | syn_campaign_nam_2 | syn_campaign_nam_3 |
| `tenant_id` | syn_tenant_id_1 | syn_tenant_id_2 | syn_tenant_id_3 |
| `message_id` | SYN-MESS-1 | SYN-MESS-2 | SYN-MESS-3 |
| `campaign_id` | SYN-CAMP-1 | SYN-CAMP-2 | SYN-CAMP-3 |
| `canvas_id` | syn_canvas_id_1 | syn_canvas_id_2 | syn_canvas_id_3 |
| `step_id` | syn_step_id_1 | syn_step_id_2 | syn_step_id_3 |
| `variation_id` | syn_variation_id_1 | syn_variation_id_2 | syn_variation_id_3 |
| `workfront_id` | syn_workfront_id_1 | syn_workfront_id_2 | syn_workfront_id_3 |
| `braze_id` | syn_braze_id_1 | syn_braze_id_2 | syn_braze_id_3 |
| `state` | syn_state_1 | syn_state_2 | syn_state_3 |
| `campaign_type` | department | deals_only | walmart_plus |
| `team` | syn_team_1 | syn_team_2 | syn_team_3 |
| `start_dt` | syn_start_dt_1 | syn_start_dt_2 | syn_start_dt_3 |
| `end_dt` | syn_end_dt_1 | syn_end_dt_2 | syn_end_dt_3 |
| `time_zone` | syn_time_zone_1 | syn_time_zone_2 | syn_time_zone_3 |
| `channel` | OG | DOTCOM | STORE |
| `l0` | syn_l0_1 | syn_l0_2 | syn_l0_3 |
| `theme` | syn_theme_1 | syn_theme_2 | syn_theme_3 |
| `audience_segment` | syn_audience_seg_1 | syn_audience_seg_2 | syn_audience_seg_3 |
| `priority` | syn_priority_1 | syn_priority_2 | syn_priority_3 |
| `timing` | syn_timing_1 | syn_timing_2 | syn_timing_3 |
| `enterprise_tag` | syn_enterprise_t_1 | syn_enterprise_t_2 | syn_enterprise_t_3 |
| `device` | syn_device_1 | syn_device_2 | syn_device_3 |
| `copa` | syn_copa_1 | syn_copa_2 | syn_copa_3 |
| `send_time` | syn_send_time_1 | syn_send_time_2 | syn_send_time_3 |
| `segmentr_est` | syn_segmentr_est_1 | syn_segmentr_est_2 | syn_segmentr_est_3 |
| `braze_est` | syn_braze_est_1 | syn_braze_est_2 | syn_braze_est_3 |
| `campaign_theme` | syn_campaign_the_1 | syn_campaign_the_2 | syn_campaign_the_3 |
| `campaign_category` | syn_campaign_cat_1 | syn_campaign_cat_2 | syn_campaign_cat_3 |
| `campaign_goal` | syn_campaign_goa_1 | syn_campaign_goa_2 | syn_campaign_goa_3 |
| `membership_eligibility` | syn_membership_e_1 | syn_membership_e_2 | syn_membership_e_3 |
| `eligibility_window_hours` | syn_eligibility__1 | syn_eligibility__2 | syn_eligibility__3 |
| `recycle_window_hours` | syn_recycle_wind_1 | syn_recycle_wind_2 | syn_recycle_wind_3 |
| `recycle_count` | syn_recycle_coun_1 | syn_recycle_coun_2 | syn_recycle_coun_3 |
| `decision_engine` | syn_decision_eng_1 | syn_decision_eng_2 | syn_decision_eng_3 |
| `segment_id` | syn_segment_id_1 | syn_segment_id_2 | syn_segment_id_3 |
| `campaign_send_frequency` | syn_campaign_sen_1 | syn_campaign_sen_2 | syn_campaign_sen_3 |
| `campaign_send_day` | syn_campaign_sen_1 | syn_campaign_sen_2 | syn_campaign_sen_3 |
| `re_eligibility_window` | syn_re_eligibili_1 | syn_re_eligibili_2 | syn_re_eligibili_3 |
| `re_eligibility_required` | syn_re_eligibili_1 | syn_re_eligibili_2 | syn_re_eligibili_3 |
| `purchase_suppression` | syn_purchase_sup_1 | syn_purchase_sup_2 | syn_purchase_sup_3 |
| `date_created` | syn_date_created_1 | syn_date_created_2 | syn_date_created_3 |
| `date_updated` | syn_date_updated_1 | syn_date_updated_2 | syn_date_updated_3 |

## Evidence

- TABLES: `773b42e7-d16d-4516-8f60-ab1ab2ac089d` (dataset metadata query).
- COLUMNS: `6803b089-5f44-4930-9fc0-9d16f6553e18` (dataset metadata query).
- COLUMN_FIELD_PATHS: `5c8cb28c-f1fd-4a5f-a393-5cb5db1cf073` (dataset metadata query).
- TABLE_OPTIONS: `2ead557b-3918-4f32-8cf4-59276b76599e` (dataset metadata query).
- PARTITIONS: `1fbce3ed-5d49-49c9-be88-5331e9283eb5` (dataset metadata query).
- VIEWS: `73ef7705-e502-461b-858d-0e2dd8c2d81a` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
