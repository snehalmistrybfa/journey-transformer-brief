# wmt-rev-cdi-prod.persona_labeling_campaign.segr_campaign_info_v1

- **Logical names:** `legacy.segr_campaign_info_v1`
- **Layer/status:** — / —; BigQuery: **BASE TABLE**.
- **What a row means:** "One row = one Segment R campaign (880, from segx_campaign_v1). What (name, channel, goal, dates, results), text (subject or push copy, push alert, email subject and body text), why (Workfront theme, story, tags, Braze description, CRM goal), who targeted (Segment R rule), audience segment, actual receivers (counts; list in segx_receiver_v1). Built by helpers/campaign_info_20261211/build_segr_campaign_info_v1.sql (customer-clustering-eval). Text sources: campaign_day_v1 (performance, daily), cds_core.message_meta_data1 (load 2026-05-21), gpa_wplus_stg.v_message_metadata_cp_adhoc (load 2026-11-05)."
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2025-11-04 to 2026-11-23, daily (distinct values of `campaign_start`). Gaps: days with no row: 81 gap(s): 2025-11-05 to 2025-11-12 missing; 2025-11-14 to 2025-11-15 missing; 2025-11-19 to 2025-11-23 missing; 2025-11-25 to 2025-11-27 missing; 2025-11-29 to 2025-11-29 missing; 2025-12-03 to 2025-12-03 missing; 2025-12-19 to 2025-12-19 missing; 2025-12-24 to 2025-12-25 missing; plus 73 more gaps (this is an event date in a small table, so a day with no row is normal, not missing data).
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 880 rows, 7.6 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2025-11-04 (column `campaign_start`) |
| Last date | 2026-11-23 |
| Cadence | daily (distinct values of `campaign_start`) |
| Gaps | days with no row: 81 gap(s): 2025-11-05 to 2025-11-12 missing; 2025-11-14 to 2025-11-15 missing; 2025-11-19 to 2025-11-23 missing; 2025-11-25 to 2025-11-27 missing; 2025-11-29 to 2025-11-29 missing; 2025-12-03 to 2025-12-03 missing; 2025-12-19 to 2025-12-19 missing; 2025-12-24 to 2025-12-25 missing; plus 73 more gaps (this is an event date in a small table, so a day with no row is normal, not missing data) |
| Size of the date range | 243 distinct dates; about 900 rows; NULL dates in 0 rows |
| Other date columns | `real_first_send` runs 2025-11-16 to 2026-11-16; `result_first_date` runs 2025-11-13 to 2026-11-15 |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-12-11 |
| Last changed in BigQuery | 2026-12-11 |
| Evidence | aggregate query job fb2b3761-54cd-4567-bc06-60362e348197 |

## Lineage

BigQuery description: "One row = one Segment R campaign (880, from segx_campaign_v1). What (name, channel, goal, dates, results), text (subject or push copy, push alert, email subject and body text), why (Workfront theme, story, tags, Braze description, CRM goal), who targeted (Segment R rule), audience segment, actual receivers (counts; list in segx_receiver_v1). Built by helpers/campaign_info_20261211/build_segr_campaign_info_v1.sql (customer-clustering-eval). Text sources: campaign_day_v1 (performance, daily), cds_core.message_meta_data1 (load 2026-05-21), gpa_wplus_stg.v_message_metadata_cp_adhoc (load 2026-11-05)."

- Downstream: [wmt-rev-cdi-prod.campaign_raw.campaign_send_history_v3](campaign_send_history_v3.md).
- Downstream: [wmt-rev-cdi-prod.campaign_raw.campaign_setup_text_v1](campaign_setup_text_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_raw.segment_r_campaigns_v1](segment_r_campaigns_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `campaign_id` | INT64 | This identifies the campaign associated with the record. | not profiled | not profiled | — | nullable |
| `campaign_name` | STRING | Campaign name | not profiled | not profiled | — | nullable |
| `campaign_key` | STRING | Campaign key | not profiled | not profiled | — | nullable |
| `channel` | STRING | vehicle: eml or push | not profiled | not profiled | — | nullable |
| `business_unit` | STRING | Business unit | not profiled | not profiled | — | nullable |
| `name_goal` | STRING | Name goal | not profiled | not profiled | — | nullable |
| `series` | STRING | Series | not profiled | not profiled | — | nullable |
| `name_word` | STRING | Name word | not profiled | not profiled | — | nullable |
| `campaign_start` | DATE | Campaign start | not profiled | not profiled | — | nullable |
| `real_first_send` | DATE | Real first send | not profiled | not profiled | — | nullable |
| `result_first_date` | DATE | Result first date | not profiled | not profiled | — | nullable |
| `result_last_date` | DATE | Result last date | not profiled | not profiled | — | nullable |
| `result_names` | ARRAY<STRING> | Result names | not profiled | not profiled | — | not null |
| `result_found` | BOOL | Result found | not profiled | not profiled | — | nullable |
| `result_missing_reason` | STRING | Result missing reason | not profiled | not profiled | — | nullable |
| `message_ids` | ARRAY<STRING> | Message ids | not profiled | not profiled | — | not null |
| `sends` | INT64 | Sends | not profiled | not profiled | — | nullable |
| `delivered` | INT64 | Delivered | not profiled | not profiled | — | nullable |
| `opens` | INT64 | Braze open rows (machine opens excluded) | not profiled | not profiled | — | nullable |
| `clicks` | INT64 | Braze click rows | not profiled | not profiled | — | nullable |
| `optouts` | INT64 | The number of campaign recipients who opted out. | not profiled | not profiled | — | nullable |
| `visits` | INT64 | Visits | not profiled | not profiled | — | nullable |
| `orders` | INT64 | distinct orders that day: online group_order_nbr + store group_order_nbr | not profiled | not profiled | — | nullable |
| `gmv` | NUMERIC | The sales amount reported for the campaign or matched campaign. | not profiled | not profiled | — | nullable |
| `main_text` | STRING | Main text | not profiled | not profiled | — | nullable |
| `main_text_source` | STRING | Main text source | not profiled | not profiled | — | nullable |
| `perf_copy_text` | STRING | This holds campaign message text, such as email or push copy, recorded for performance reporting. | not profiled | not profiled | — | nullable |
| `perf_copy_last_date` | DATE | Latest date recorded for the campaign's message copy in the performance source. | not profiled | not profiled | — | nullable |
| `n_copy_versions` | INT64 | The value counts copy versions associated with the campaign. | not profiled | not profiled | — | nullable |
| `push_alert` | STRING | Push alert | not profiled | not profiled | — | nullable |
| `email_subject` | STRING | Email subject | not profiled | not profiled | — | nullable |
| `email_preheader` | STRING | Email preheader | not profiled | not profiled | — | nullable |
| `email_body_text` | STRING | Email body text | not profiled | not profiled | — | nullable |
| `hero_l0` | STRING | Holds the campaign's value at the top level of its hero hierarchy. | not profiled | not profiled | — | nullable |
| `hero_l1` | STRING | Holds the campaign's value at the next level of its hero hierarchy. | not profiled | not profiled | — | nullable |
| `hero_brand` | STRING | Hero brand | not profiled | not profiled | — | nullable |
| `story1_l0` | STRING | Top-level classification assigned to the first story in the campaign planning record. | not profiled | not profiled | — | nullable |
| `story1_l1` | STRING | This holds the level 1 story value associated with the campaign. | not profiled | not profiled | — | nullable |
| `story1_brand` | STRING | Brand named for the first story in the campaign planning record. | not profiled | not profiled | — | nullable |
| `wf_theme` | STRING | This holds the Workfront marketing theme associated with the campaign or message. | not profiled | not profiled | — | nullable |
| `wf_story_name` | STRING | This holds the Workfront story name associated with the campaign. | not profiled | not profiled | — | nullable |
| `wf_l0` | STRING | Stores the level-zero Workfront classification for the campaign. | not profiled | not profiled | — | nullable |
| `wf_marketing_tags` | STRING | Stores the marketing tags recorded in Workfront for the campaign. | not profiled | not profiled | — | nullable |
| `wf_campaign_type` | STRING | Stores the campaign type recorded in Workfront. | not profiled | not profiled | — | nullable |
| `braze_description` | STRING | Braze description | not profiled | not profiled | — | nullable |
| `crm_goal` | STRING | Crm goal | not profiled | not profiled | — | nullable |
| `crm_category` | STRING | Crm category | not profiled | not profiled | — | nullable |
| `crm_campaign_theme` | STRING | Crm campaign theme | not profiled | not profiled | — | nullable |
| `crm_theme` | STRING | Crm theme | not profiled | not profiled | — | nullable |
| `decision_engine` | STRING | Decision engine | not profiled | not profiled | — | nullable |
| `rule_groups` | ARRAY<STRUCT<axis STRING, `group` STRING, rule_version STRING>> | Rule groups | not profiled | not profiled | — | not null |
| `campaign_types` | ARRAY<STRUCT<campaign_type STRING, type_label STRING, types_version STRING>> | Campaign types | not profiled | not profiled | — | not null |
| `draft_llm_labels` | ARRAY<STRUCT<product_category STRING, purpose STRING, status STRING>> | This holds draft language-model classifications of a campaign's product category, purpose, and status. | not profiled | not profiled | — | not null |
| `segment_id` | STRING | Segment id | not profiled | not profiled | — | nullable |
| `segment_name` | STRING | Segment name | not profiled | not profiled | — | nullable |
| `segment_status` | STRING | Segment status | not profiled | not profiled | — | nullable |
| `segment_created_date` | DATE | Segment created date | not profiled | not profiled | — | nullable |
| `segment_definition_json` | STRING | Segment definition json | not profiled | not profiled | — | nullable |
| `n_segments` | INT64 | This is the count of campaign or audience segments represented by the record. | not profiled | not profiled | — | nullable |
| `segment_match_level` | STRING | Segment match level | not profiled | not profiled | — | nullable |
| `confident_match` | BOOL | Confident match | not profiled | not profiled | — | nullable |
| `families_used` | ARRAY<STRING> | Families used | not profiled | not profiled | — | not null |
| `segment_reuse` | STRING | Segment reuse | not profiled | not profiled | — | nullable |
| `name_audience_code` | STRING | Name audience code | not profiled | not profiled | — | nullable |
| `wf_audience_segment` | STRING | Stores the audience segment recorded in Workfront for the campaign. | not profiled | not profiled | — | nullable |
| `crm_audience_segment` | STRING | Crm audience segment | not profiled | not profiled | — | nullable |
| `n_receiver_rows` | INT64 | This counts receiver records associated with the campaign. | not profiled | not profiled | — | nullable |
| `n_receivers_with_customer_id` | INT64 | This counts campaign receivers whose records include a customer identifier. | not profiled | not profiled | — | nullable |
| `receiver_first_send` | DATE | Receiver first send | not profiled | not profiled | — | nullable |
| `receiver_last_first_send` | DATE | Receiver last first send | not profiled | not profiled | — | nullable |
| `receiver_list_table` | STRING | Receiver list table | not profiled | not profiled | — | nullable |
| `may_load_date` | STRING | May load date | not profiled | not profiled | — | nullable |
| `nov_load_date` | STRING | Load date recorded for the November campaign planning snapshot. | not profiled | not profiled | — | nullable |
| `built_at` | TIMESTAMP | Built at | not profiled | not profiled | — | nullable |
| `code_version` | STRING | Code version | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `campaign_id` | SYN-CAMP-1 | SYN-CAMP-2 | SYN-CAMP-3 |
| `campaign_name` | syn_campaign_nam_1 | syn_campaign_nam_2 | syn_campaign_nam_3 |
| `campaign_key` | syn_campaign_key_1 | syn_campaign_key_2 | syn_campaign_key_3 |
| `channel` | OG | DOTCOM | STORE |
| `business_unit` | syn_business_uni_1 | syn_business_uni_2 | syn_business_uni_3 |
| `name_goal` | syn_name_goal_1 | syn_name_goal_2 | syn_name_goal_3 |
| `series` | syn_series_1 | syn_series_2 | syn_series_3 |
| `name_word` | syn_name_word_1 | syn_name_word_2 | syn_name_word_3 |
| `campaign_start` | 2026-11-23 | 2026-11-14 | 2026-10-14 |
| `real_first_send` | 2026-11-23 | 2026-11-14 | 2026-10-14 |
| `result_first_date` | 2026-11-23 | 2026-11-14 | 2026-10-14 |
| `result_last_date` | 2026-11-23 | 2026-11-14 | 2026-10-14 |
| `result_names` | [] | [] | [] |
| `result_found` | true | false | false |
| `result_missing_reason` | syn_result_missi_1 | syn_result_missi_2 | syn_result_missi_3 |
| `message_ids` | [] | [] | [] |
| `sends` | 1 | 3 | 0 |
| `delivered` | 1 | 3 | 0 |
| `opens` | 1 | 3 | 0 |
| `clicks` | 1 | 3 | 0 |
| `optouts` | 1 | 3 | 0 |
| `visits` | 1 | 3 | 0 |
| `orders` | 1 | 3 | 0 |
| `gmv` | 12.48 | 3.97 | 0.0 |
| `main_text` | syn_main_text_1 | syn_main_text_2 | syn_main_text_3 |
| `main_text_source` | syn_main_text_so_1 | syn_main_text_so_2 | syn_main_text_so_3 |
| `perf_copy_text` | syn_perf_copy_te_1 | syn_perf_copy_te_2 | syn_perf_copy_te_3 |
| `perf_copy_last_date` | 2026-11-23 | 2026-11-14 | 2026-10-14 |
| `n_copy_versions` | 1 | 3 | 0 |
| `push_alert` | syn_push_alert_1 | syn_push_alert_2 | syn_push_alert_3 |
| `email_subject` | syn_email_subjec_1 | syn_email_subjec_2 | syn_email_subjec_3 |
| `email_preheader` | syn_email_prehea_1 | syn_email_prehea_2 | syn_email_prehea_3 |
| `email_body_text` | syn_email_body_t_1 | syn_email_body_t_2 | syn_email_body_t_3 |
| `hero_l0` | syn_hero_l0_1 | syn_hero_l0_2 | syn_hero_l0_3 |
| `hero_l1` | syn_hero_l1_1 | syn_hero_l1_2 | syn_hero_l1_3 |
| `hero_brand` | syn_hero_brand_1 | syn_hero_brand_2 | syn_hero_brand_3 |
| `story1_l0` | syn_story1_l0_1 | syn_story1_l0_2 | syn_story1_l0_3 |
| `story1_l1` | syn_story1_l1_1 | syn_story1_l1_2 | syn_story1_l1_3 |
| `story1_brand` | syn_story1_brand_1 | syn_story1_brand_2 | syn_story1_brand_3 |
| `wf_theme` | syn_wf_theme_1 | syn_wf_theme_2 | syn_wf_theme_3 |
| `wf_story_name` | syn_wf_story_nam_1 | syn_wf_story_nam_2 | syn_wf_story_nam_3 |
| `wf_l0` | syn_wf_l0_1 | syn_wf_l0_2 | syn_wf_l0_3 |
| `wf_marketing_tags` | syn_wf_marketing_1 | syn_wf_marketing_2 | syn_wf_marketing_3 |
| `wf_campaign_type` | syn_wf_campaign__1 | syn_wf_campaign__2 | syn_wf_campaign__3 |
| `braze_description` | syn_braze_descri_1 | syn_braze_descri_2 | syn_braze_descri_3 |
| `crm_goal` | syn_crm_goal_1 | syn_crm_goal_2 | syn_crm_goal_3 |
| `crm_category` | syn_crm_category_1 | syn_crm_category_2 | syn_crm_category_3 |
| `crm_campaign_theme` | syn_crm_campaign_1 | syn_crm_campaign_2 | syn_crm_campaign_3 |
| `crm_theme` | syn_crm_theme_1 | syn_crm_theme_2 | syn_crm_theme_3 |
| `decision_engine` | syn_decision_eng_1 | syn_decision_eng_2 | syn_decision_eng_3 |
| `rule_groups` | [] | [] | [] |
| `campaign_types` | [] | [] | [] |
| `draft_llm_labels` | [] | [] | [] |
| `segment_id` | syn_segment_id_1 | syn_segment_id_2 | syn_segment_id_3 |
| `segment_name` | syn_segment_name_1 | syn_segment_name_2 | syn_segment_name_3 |
| `segment_status` | syn_segment_stat_1 | syn_segment_stat_2 | syn_segment_stat_3 |
| `segment_created_date` | 2026-11-23 | 2026-11-14 | 2026-10-14 |
| `segment_definition_json` | syn_segment_defi_1 | syn_segment_defi_2 | syn_segment_defi_3 |
| `n_segments` | 1 | 3 | 0 |
| `segment_match_level` | syn_segment_matc_1 | syn_segment_matc_2 | syn_segment_matc_3 |
| `confident_match` | true | false | false |
| `families_used` | [] | [] | [] |
| `segment_reuse` | syn_segment_reus_1 | syn_segment_reus_2 | syn_segment_reus_3 |
| `name_audience_code` | syn_name_audienc_1 | syn_name_audienc_2 | syn_name_audienc_3 |
| `wf_audience_segment` | syn_wf_audience__1 | syn_wf_audience__2 | syn_wf_audience__3 |
| `crm_audience_segment` | syn_crm_audience_1 | syn_crm_audience_2 | syn_crm_audience_3 |
| `n_receiver_rows` | 1 | 3 | 0 |
| `n_receivers_with_customer_id` | 1 | 3 | 0 |
| `receiver_first_send` | 2026-11-23 | 2026-11-14 | 2026-10-14 |
| `receiver_last_first_send` | 2026-11-23 | 2026-11-14 | 2026-10-14 |
| `receiver_list_table` | syn_receiver_lis_1 | syn_receiver_lis_2 | syn_receiver_lis_3 |
| `may_load_date` | syn_may_load_dat_1 | syn_may_load_dat_2 | syn_may_load_dat_3 |
| `nov_load_date` | syn_nov_load_dat_1 | syn_nov_load_dat_2 | syn_nov_load_dat_3 |
| `built_at` | 2026-11-23 10:10:00 | 2026-11-14 10:11:00 | 2026-10-14 10:12:00 |
| `code_version` | syn_code_version_1 | syn_code_version_2 | syn_code_version_3 |

## Evidence

- TABLES: `773b42e7-d16d-4516-8f60-ab1ab2ac089d` (dataset metadata query).
- COLUMNS: `6803b089-5f44-4930-9fc0-9d16f6553e18` (dataset metadata query).
- COLUMN_FIELD_PATHS: `5c8cb28c-f1fd-4a5f-a393-5cb5db1cf073` (dataset metadata query).
- TABLE_OPTIONS: `2ead557b-3918-4f32-8cf4-59276b76599e` (dataset metadata query).
- PARTITIONS: `1fbce3ed-5d49-49c9-be88-5331e9283eb5` (dataset metadata query).
- VIEWS: `73ef7705-e502-461b-858d-0e2dd8c2d81a` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
