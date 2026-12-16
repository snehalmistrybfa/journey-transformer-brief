# wmt-ecommerce-operations.gpa_wplus_stg.v_message_metadata_cp_adhoc

- **Logical names:** `legacy.v_message_metadata_cp_adhoc`
- **Layer/status:** — / —; BigQuery: **BASE TABLE**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2020-04-25 to 2026-11-16, daily (distinct values of `wf_start_dt`). Gaps: days with no row: 106 gap(s): 2020-04-27 to 2020-04-28 missing; 2020-06-02 to 2020-06-05 missing; 2020-06-08 to 2020-06-15 missing; 2020-06-17 to 2020-06-17 missing; 2020-06-19 to 2020-06-19 missing; 2020-06-21 to 2020-06-21 missing; 2020-06-24 to 2020-06-24 missing; 2020-06-28 to 2020-06-28 missing; plus 98 more gaps (this is an event date in a small table, so a day with no row is normal, not missing data).
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** not readable from `__TABLES__` (other project); see the dates section.
- **Spec:** None matched.
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2020-04-25 (column `wf_start_dt`) |
| Last date | 2026-11-16 |
| Cadence | daily (distinct values of `wf_start_dt`) |
| Gaps | days with no row: 106 gap(s): 2020-04-27 to 2020-04-28 missing; 2020-06-02 to 2020-06-05 missing; 2020-06-08 to 2020-06-15 missing; 2020-06-17 to 2020-06-17 missing; 2020-06-19 to 2020-06-19 missing; 2020-06-21 to 2020-06-21 missing; 2020-06-24 to 2020-06-24 missing; 2020-06-28 to 2020-06-28 missing; plus 98 more gaps (this is an event date in a small table, so a day with no row is normal, not missing data) |
| Size of the date range | 2269 distinct dates; about 86,700 rows; NULL dates in about 64,400 rows |
| Other date columns | none |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | unknown |
| Last changed in BigQuery | unknown |
| Evidence | aggregate query job 12e04b79-a1a7-4eaa-bc80-97868a6a8bed |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_raw.segment_r_campaigns_v2](segment_r_campaigns_v2.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job c7243504-fd58-4844-afb7-7c7355d50046). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `id` | STRING | From the name: id. | not profiled | not profiled | — | nullable |
| `alert` | STRING | From the name: alert. | not profiled | not profiled | — | nullable |
| `source_id` | STRING | From the name: source id. | not profiled | not profiled | — | nullable |
| `name` | STRING | Name | not profiled | not profiled | — | nullable |
| `mailing_type` | STRING | Mailing type | not profiled | not profiled | — | nullable |
| `description` | STRING | From the name: description. | not profiled | not profiled | — | nullable |
| `channel` | STRING | vehicle: eml or push | not profiled | not profiled | — | nullable |
| `type` | STRING | Type | not profiled | not profiled | — | nullable |
| `archived` | BOOL | From the name: archived. | not profiled | not profiled | — | nullable |
| `draft` | BOOL | From the name: draft. | not profiled | not profiled | — | nullable |
| `is_inactive` | BOOL | From the name: is inactive. | not profiled | not profiled | — | nullable |
| `is_test` | BOOL | From the name: is test. | not profiled | not profiled | — | nullable |
| `inactive_date` | STRING | From the name: inactive date. | not profiled | not profiled | — | nullable |
| `created_at` | STRING | From the name: created at. | not profiled | not profiled | — | nullable |
| `updated_at` | STRING | From the name: updated at. | not profiled | not profiled | — | nullable |
| `first_sent` | STRING | From the name: first sent. | not profiled | not profiled | — | nullable |
| `last_sent` | STRING | From the name: last sent. | not profiled | not profiled | — | nullable |
| `first_entry` | STRING | From the name: first entry. | not profiled | not profiled | — | nullable |
| `last_entry` | STRING | From the name: last entry. | not profiled | not profiled | — | nullable |
| `variant_id` | STRING | From the name: variant id. | not profiled | not profiled | — | nullable |
| `variant_name` | STRING | From the name: variant name. | not profiled | not profiled | — | nullable |
| `step_id` | STRING | Step id | not profiled | not profiled | — | nullable |
| `step_name` | STRING | From the name: step name. | not profiled | not profiled | — | nullable |
| `tenant_id` | STRING | Tenant id | not profiled | not profiled | — | nullable |
| `wf_campaign_name` | STRING | From the name: wf campaign name. | not profiled | not profiled | — | nullable |
| `wf_campaign_type` | STRING | Stores the campaign type recorded in Workfront. | not profiled | not profiled | — | nullable |
| `wf_team` | STRING | From the name: wf team. | not profiled | not profiled | — | nullable |
| `wf_start_dt` | TIMESTAMP | From the name: wf start dt. | not profiled | not profiled | — | nullable |
| `wf_end_dt` | TIMESTAMP | From the name: wf end dt. | not profiled | not profiled | — | nullable |
| `wf_time_zone` | STRING | From the name: wf time zone. | not profiled | not profiled | — | nullable |
| `wf_channel` | STRING | From the name: wf channel. | not profiled | not profiled | — | nullable |
| `wf_l0` | STRING | Stores the level-zero Workfront classification for the campaign. | not profiled | not profiled | — | nullable |
| `wf_theme` | STRING | This holds the Workfront marketing theme associated with the campaign or message. | not profiled | not profiled | — | nullable |
| `wf_audience_segment` | STRING | Stores the audience segment recorded in Workfront for the campaign. | not profiled | not profiled | — | nullable |
| `wf_priority` | STRING | From the name: wf priority. | not profiled | not profiled | — | nullable |
| `wf_timing` | STRING | From the name: wf timing. | not profiled | not profiled | — | nullable |
| `wf_enterprise_tag` | STRING | From the name: wf enterprise tag. | not profiled | not profiled | — | nullable |
| `wf_story_name` | STRING | This holds the Workfront story name associated with the campaign. | not profiled | not profiled | — | nullable |
| `wf_tc` | STRING | From the name: wf tc. | not profiled | not profiled | — | nullable |
| `wf_device` | STRING | From the name: wf device. | not profiled | not profiled | — | nullable |
| `wf_perf_mktg` | STRING | From the name: wf perf mktg. | not profiled | not profiled | — | nullable |
| `wf_send_time` | STRING | From the name: wf send time. | not profiled | not profiled | — | nullable |
| `wf_marketing_tags` | STRING | Stores the marketing tags recorded in Workfront for the campaign. | not profiled | not profiled | — | nullable |
| `wf_decision_engine` | STRING | From the name: wf decision engine. | not profiled | not profiled | — | nullable |
| `load_date` | STRING | Original text value of the push preference load date. | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `id` | syn_id_1 | syn_id_2 | syn_id_3 |
| `alert` | syn_alert_1 | syn_alert_2 | syn_alert_3 |
| `source_id` | syn_source_id_1 | syn_source_id_2 | syn_source_id_3 |
| `name` | syn_name_1 | syn_name_2 | syn_name_3 |
| `mailing_type` | syn_mailing_type_1 | syn_mailing_type_2 | syn_mailing_type_3 |
| `description` | syn_description_1 | syn_description_2 | syn_description_3 |
| `channel` | OG | DOTCOM | STORE |
| `type` | syn_type_1 | syn_type_2 | syn_type_3 |
| `archived` | true | false | false |
| `draft` | true | false | false |
| `is_inactive` | true | false | false |
| `is_test` | true | false | false |
| `inactive_date` | syn_inactive_dat_1 | syn_inactive_dat_2 | syn_inactive_dat_3 |
| `created_at` | syn_created_at_1 | syn_created_at_2 | syn_created_at_3 |
| `updated_at` | syn_updated_at_1 | syn_updated_at_2 | syn_updated_at_3 |
| `first_sent` | syn_first_sent_1 | syn_first_sent_2 | syn_first_sent_3 |
| `last_sent` | syn_last_sent_1 | syn_last_sent_2 | syn_last_sent_3 |
| `first_entry` | syn_first_entry_1 | syn_first_entry_2 | syn_first_entry_3 |
| `last_entry` | syn_last_entry_1 | syn_last_entry_2 | syn_last_entry_3 |
| `variant_id` | syn_variant_id_1 | syn_variant_id_2 | syn_variant_id_3 |
| `variant_name` | syn_variant_name_1 | syn_variant_name_2 | syn_variant_name_3 |
| `step_id` | syn_step_id_1 | syn_step_id_2 | syn_step_id_3 |
| `step_name` | syn_step_name_1 | syn_step_name_2 | syn_step_name_3 |
| `tenant_id` | syn_tenant_id_1 | syn_tenant_id_2 | syn_tenant_id_3 |
| `wf_campaign_name` | syn_wf_campaign__1 | syn_wf_campaign__2 | syn_wf_campaign__3 |
| `wf_campaign_type` | syn_wf_campaign__1 | syn_wf_campaign__2 | syn_wf_campaign__3 |
| `wf_team` | syn_wf_team_1 | syn_wf_team_2 | syn_wf_team_3 |
| `wf_start_dt` | 2026-11-16 10:10:00 | 2026-11-07 10:11:00 | 2026-10-07 10:12:00 |
| `wf_end_dt` | 2026-11-16 10:10:00 | 2026-11-07 10:11:00 | 2026-10-07 10:12:00 |
| `wf_time_zone` | syn_wf_time_zone_1 | syn_wf_time_zone_2 | syn_wf_time_zone_3 |
| `wf_channel` | syn_wf_channel_1 | syn_wf_channel_2 | syn_wf_channel_3 |
| `wf_l0` | syn_wf_l0_1 | syn_wf_l0_2 | syn_wf_l0_3 |
| `wf_theme` | syn_wf_theme_1 | syn_wf_theme_2 | syn_wf_theme_3 |
| `wf_audience_segment` | syn_wf_audience__1 | syn_wf_audience__2 | syn_wf_audience__3 |
| `wf_priority` | syn_wf_priority_1 | syn_wf_priority_2 | syn_wf_priority_3 |
| `wf_timing` | syn_wf_timing_1 | syn_wf_timing_2 | syn_wf_timing_3 |
| `wf_enterprise_tag` | syn_wf_enterpris_1 | syn_wf_enterpris_2 | syn_wf_enterpris_3 |
| `wf_story_name` | syn_wf_story_nam_1 | syn_wf_story_nam_2 | syn_wf_story_nam_3 |
| `wf_tc` | syn_wf_tc_1 | syn_wf_tc_2 | syn_wf_tc_3 |
| `wf_device` | syn_wf_device_1 | syn_wf_device_2 | syn_wf_device_3 |
| `wf_perf_mktg` | syn_wf_perf_mktg_1 | syn_wf_perf_mktg_2 | syn_wf_perf_mktg_3 |
| `wf_send_time` | syn_wf_send_time_1 | syn_wf_send_time_2 | syn_wf_send_time_3 |
| `wf_marketing_tags` | syn_wf_marketing_1 | syn_wf_marketing_2 | syn_wf_marketing_3 |
| `wf_decision_engine` | syn_wf_decision__1 | syn_wf_decision__2 | syn_wf_decision__3 |
| `load_date` | syn_load_date_1 | syn_load_date_2 | syn_load_date_3 |

## Evidence

- TABLES: `c2bb8a85-932e-4282-8201-4850002a8d13` (dataset metadata query).
- COLUMNS: `4c5a5fdb-3d6e-4d1f-b140-7272fdb41c53` (dataset metadata query).
- COLUMN_FIELD_PATHS: `dbe67005-c6d3-455f-92ad-857306f79379` (dataset metadata query).
- TABLE_OPTIONS: `9b46c314-d3f8-4a71-aa1b-2251c7a17fc1` (dataset metadata query).
- PARTITIONS: `aedff14e-38ce-4ad2-8fcb-7465c28eb038` (dataset metadata query).
- VIEWS: `87439167-2089-4e54-9c58-3cccc696759c` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
