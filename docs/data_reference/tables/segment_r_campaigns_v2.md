# wmt-rev-cdi-prod.campaign_raw.segment_r_campaigns_v2

- **Logical names:** `raw.segment_r_campaigns@2`, `segment_r_campaigns@2`
- **Layer/status:** raw / slice_versioned; BigQuery: **Not listed in current metadata**.
- **What a row means:** One row for each Segment R campaign (about 880): what it was (name, channel, goal, dates, results), its text (subject line, push text, email text), why it was sent (Workfront and CRM setup fields), who it was aimed at (the Segment R rule) and its audience segment.
- **Declared grain:** text_cut_date, campaign_id. This is not a uniqueness test.
- **Partition / cluster:** text_cut_date (spec) / campaign_id (spec).
- **Coverage:** 2025-01-01 to 2026-08-31, planned window in spec.yaml; not built in BigQuery. Gaps: unknown (not built).
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** not in BigQuery yet (checked in `__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, 2026-12-16).
- **Spec:** `tables/raw/segment_r_campaigns/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2025-01-01 (column `text_cut_date`) |
| Last date | 2026-08-31 |
| Cadence | planned window in spec.yaml; not built in BigQuery |
| Gaps | unknown (not built) |
| Size of the date range | none |
| Other date columns | none |
| Known lag | 1 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | input `legacy.v_message_metadata_cp_adhoc` known from 2026-11-05; input `legacy.message_meta_data1` known from 2026-05-21 |
| Created in BigQuery | not in BigQuery yet |
| Last changed in BigQuery | not in BigQuery yet |
| Evidence | spec.yaml window |

## Lineage

- Spec input `raw.segment_r_campaign_profile@1`. Lookback 0 days; known_from not set.
- Spec input `raw.crm_campaign_daily@1`. Lookback 0 days; known_from not set.
- Spec input `raw.crm_messages@1`. Lookback 0 days; known_from not set.
- Spec input `raw.segment_r_segments@1`. Lookback 0 days; known_from not set.
- Spec input `legacy.v_message_metadata_cp_adhoc`. Lookback 0 days; known_from 2026-11-05.
- Spec input `legacy.message_meta_data1`. Lookback 0 days; known_from 2026-05-21.
- Upstream: [wmt-ecommerce-operations.gpa_wplus_stg.v_message_metadata_cp_adhoc](v_message_metadata_cp_adhoc.md).
- Upstream: [wmt-mnm-core-intel.cds_core.message_meta_data1](message_meta_data1.md).
- Upstream: [wmt-rev-cdi-prod.campaign_raw.crm_campaign_daily_v1](crm_campaign_daily_v1.md).
- Upstream: [wmt-rev-cdi-prod.campaign_raw.crm_messages_v1](crm_messages_v1.md).
- Upstream: [wmt-rev-cdi-prod.campaign_raw.segment_r_campaign_profile_v1](segment_r_campaign_profile_v1.md).
- Upstream: [wmt-rev-cdi-prod.campaign_raw.segment_r_segments_v1](segment_r_segments_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_features_level_1.campaign_sends_v6](campaign_sends_v6.md).

## Columns

Schema source: columns of the migrated copy `campaign_raw.segment_r_campaigns_v1` in BigQuery (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410); this version is not in BigQuery yet. Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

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
| `opens` | INT64 | Opens | not profiled | not profiled | — | nullable |
| `clicks` | INT64 | Clicks | not profiled | not profiled | — | nullable |
| `opt_out_count` | INT64 | The number of campaign recipients who opted out. | not profiled | not profiled | — | nullable |
| `visits` | INT64 | Visits | not profiled | not profiled | — | nullable |
| `orders` | INT64 | distinct orders that day: online group_order_nbr + store group_order_nbr | not profiled | not profiled | — | nullable |
| `sales_amount` | NUMERIC | The sales amount reported for the campaign or matched campaign. | not profiled | not profiled | — | nullable |
| `main_text` | STRING | Main text | not profiled | not profiled | — | nullable |
| `main_text_source` | STRING | Main text source | not profiled | not profiled | — | nullable |
| `performance_copy_text` | STRING | This holds campaign message text, such as email or push copy, recorded for performance reporting. | not profiled | not profiled | — | nullable |
| `last_performance_message_copy_date` | DATE | Latest date recorded for the campaign's message copy in the performance source. | not profiled | not profiled | — | nullable |
| `copy_version_count` | INT64 | The value counts copy versions associated with the campaign. | not profiled | not profiled | — | nullable |
| `push_alert` | STRING | Push alert | not profiled | not profiled | — | nullable |
| `email_subject` | STRING | Email subject | not profiled | not profiled | — | nullable |
| `email_preheader` | STRING | Email preheader | not profiled | not profiled | — | nullable |
| `email_body_text` | STRING | Email body text | not profiled | not profiled | — | nullable |
| `hero_hierarchy_level_0` | STRING | Holds the campaign's value at the top level of its hero hierarchy. | not profiled | not profiled | — | nullable |
| `hero_hierarchy_level_1` | STRING | Holds the campaign's value at the next level of its hero hierarchy. | not profiled | not profiled | — | nullable |
| `hero_brand` | STRING | Hero brand | not profiled | not profiled | — | nullable |
| `story_1_level_0` | STRING | Top-level classification assigned to the first story in the campaign planning record. | not profiled | not profiled | — | nullable |
| `campaign_story_level_1` | STRING | This holds the level 1 story value associated with the campaign. | not profiled | not profiled | — | nullable |
| `story_1_brand` | STRING | Brand named for the first story in the campaign planning record. | not profiled | not profiled | — | nullable |
| `workfront_theme` | STRING | This holds the Workfront marketing theme associated with the campaign or message. | not profiled | not profiled | — | nullable |
| `workfront_story_name` | STRING | This holds the Workfront story name associated with the campaign. | not profiled | not profiled | — | nullable |
| `workfront_level_zero` | STRING | Stores the level-zero Workfront classification for the campaign. | not profiled | not profiled | — | nullable |
| `workfront_marketing_tags` | STRING | Stores the marketing tags recorded in Workfront for the campaign. | not profiled | not profiled | — | nullable |
| `workfront_campaign_type` | STRING | Stores the campaign type recorded in Workfront. | not profiled | not profiled | — | nullable |
| `braze_description` | STRING | Braze description | not profiled | not profiled | — | nullable |
| `crm_goal` | STRING | Crm goal | not profiled | not profiled | — | nullable |
| `crm_category` | STRING | Crm category | not profiled | not profiled | — | nullable |
| `crm_campaign_theme` | STRING | Crm campaign theme | not profiled | not profiled | — | nullable |
| `crm_theme` | STRING | Crm theme | not profiled | not profiled | — | nullable |
| `decision_engine` | STRING | Decision engine | not profiled | not profiled | — | nullable |
| `rule_groups` | ARRAY<STRUCT<axis STRING, `group` STRING, rule_version STRING>> | Rule groups | not profiled | not profiled | — | not null |
| `campaign_types` | ARRAY<STRUCT<campaign_type STRING, type_label STRING, types_version STRING>> | Campaign types | not profiled | not profiled | — | not null |
| `draft_language_model_labels` | ARRAY<STRUCT<product_category STRING, purpose STRING, status STRING>> | This holds draft language-model classifications of a campaign's product category, purpose, and status. | not profiled | not profiled | — | not null |
| `segment_id` | STRING | Segment id | not profiled | not profiled | — | nullable |
| `segment_name` | STRING | Segment name | not profiled | not profiled | — | nullable |
| `segment_status` | STRING | Segment status | not profiled | not profiled | — | nullable |
| `segment_created_date` | DATE | Segment created date | not profiled | not profiled | — | nullable |
| `segment_definition_json` | STRING | Segment definition json | not profiled | not profiled | — | nullable |
| `segment_count` | INT64 | This is the count of campaign or audience segments represented by the record. | not profiled | not profiled | — | nullable |
| `segment_match_level` | STRING | Segment match level | not profiled | not profiled | — | nullable |
| `confident_match` | BOOL | Confident match | not profiled | not profiled | — | nullable |
| `families_used` | ARRAY<STRING> | Families used | not profiled | not profiled | — | not null |
| `segment_reuse` | STRING | Segment reuse | not profiled | not profiled | — | nullable |
| `name_audience_code` | STRING | Name audience code | not profiled | not profiled | — | nullable |
| `workfront_audience_segment` | STRING | Stores the audience segment recorded in Workfront for the campaign. | not profiled | not profiled | — | nullable |
| `crm_audience_segment` | STRING | Crm audience segment | not profiled | not profiled | — | nullable |
| `receiver_row_count` | INT64 | This counts receiver records associated with the campaign. | not profiled | not profiled | — | nullable |
| `receiver_count_with_customer_id` | INT64 | This counts campaign receivers whose records include a customer identifier. | not profiled | not profiled | — | nullable |
| `receiver_first_send` | DATE | Receiver first send | not profiled | not profiled | — | nullable |
| `receiver_last_first_send` | DATE | Receiver last first send | not profiled | not profiled | — | nullable |
| `receiver_list_table` | STRING | Receiver list table | not profiled | not profiled | — | nullable |
| `may_load_date` | STRING | May load date | not profiled | not profiled | — | nullable |
| `november_load_date` | STRING | Load date recorded for the November campaign planning snapshot. | not profiled | not profiled | — | nullable |
| `built_at` | TIMESTAMP | Built at | not profiled | not profiled | — | nullable |
| `code_version` | STRING | Code version | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false): a real build is still refused. Both Braze inputs have `known_from` after the window start (2026-11-05 and 2026-05-21 against 2025-01-01), which only a test build with `--reproduce-old` passes; the text-time rule (ruling ma-ops1780) is the owner's reason to allow it. The raw tables it reads are copies and are read only in a test build. Test builds and `compare` with the migrated copy (`segment_r_campaigns@1`) run: see the known issues.
- TEXT TIME RULE (ruling ma-ops1780): the Braze copies feed a model only for campaigns first sent on or before the cut. The end date of the window is the cut. For a campaign first sent after it, or with no known first send, every Braze column is NULL and text_allowed_for_model is FALSE. The two copies carry their load dates (may_load_date, november_load_date).
- The older README said both Braze copies were loaded after 2026-08-31. The May snapshot was loaded on 2026-05-21 (leak guard table_dates.yaml: status ok); only the November copy (2026-11-05) is later. The rule is applied to both, the safer reading.
- Results (sends, opens, orders, sales) come from the profile view, which sums the report to a fixed end date after the cut. They describe the whole campaign and must not be used as features.
- The performance report text is read only up to the end date of the window, but the report itself has no pinned snapshot (the same issue as raw.crm_campaign_daily).
- Receiver counts are left out. The old table counted receivers from the Segment R receiver list, which holds customer rows of every bucket including the locked ones, and the list has no bucket column to filter on. The old columns n_receiver_rows, n_receivers_with_customer_id, receiver_first_send, receiver_last_first_send and receiver_list_table are not built.
- The earlier draft model labels (draft_llm_labels) are left out so that model output cannot feed a new labeling run.
- One whole-window build (full_window_only): build-window makes the table once and refuses a table that already exists; it does not append or replace a partition. text_cut_date (the window end date) is the partition column and part of the grain so that a later cut can be told apart, but today a rerun or a new cut needs a fresh test tag (or a new version), not a write into this table.
- Not a rebuild of segr_campaign_info_v1: it drops 7 old columns, renames about 25, hides Braze text after the cut and reads report text only inside the window, so it is version 2. Version 1 stays free for a migrated copy of the old table.
- COMPARE with the migrated copy of segr_campaign_info_v1 (test build, tag segr2, `--inputs migrated --reproduce-old`, 2026-12-14): 880 of 880 campaigns on both sides, 0 keys missing either way, 0 duplicate keys. What, results, segment, CRM and audience columns are equal (same sums, same nulls, 0 rows different). The grade was FAIL because of three on-purpose differences; the grader now pins them as KNOWN-DIFF (tools/parity_grader.py `RESHAPES`, every number from this record, any other number is a FAIL). (1) Seven old columns are not built: `draft_language_model_labels`, `receiver_row_count`, `receiver_count_with_customer_id`, `receiver_first_send`, `receiver_last_first_send`, `receiver_list_table`, `code_version`. (2) The time rule hides Braze text for the 252 campaigns first sent after 2026-08-31 (199) or with no known first send (53): the Workfront columns differ on 210 rows each (the 252 hidden minus 42 the copy already had empty), `push_alert` on 114, `main_text` on 211, `email_body_text` on 11, `hero_level_0` on 14, `hero_level_1` on 7, `email_subject` on 4. (3) The report text is read only to 2026-08-31 (the old table read it to 2026-11-15): `performance_message_copy_text` and its version count differ on 192 rows, its date on 195; the 192 lose their report copy, 76 -> 268 campaigns with none. Two more differences are by design: `main_text_source` holds words (`performance report`, `Braze November copy`) where the copy holds table names (839 rows), and `built_at` is the build time (880 rows). The build also adds `text_allowed_for_model`.
- The comparison reads the copy with `parity_baseline`: six renamed columns and `text_cut_date` fixed to 2026-08-31 (`old_constants`), because the copy is one build of one cut and has no such column.
- Known gaps from the old table: no email body for most emails sent after the May snapshot; about 40 campaigns have no text at all; the live Braze feed refuses our access.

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
| `campaign_start` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `real_first_send` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `result_first_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `result_last_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `result_names` | [] | [] | [] |
| `result_found` | true | false | false |
| `result_missing_reason` | syn_result_missi_1 | syn_result_missi_2 | syn_result_missi_3 |
| `message_ids` | [] | [] | [] |
| `sends` | 1 | 3 | 0 |
| `delivered` | 1 | 3 | 0 |
| `opens` | 1 | 3 | 0 |
| `clicks` | 1 | 3 | 0 |
| `opt_out_count` | 1 | 3 | 0 |
| `visits` | 1 | 3 | 0 |
| `orders` | 1 | 3 | 0 |
| `sales_amount` | 12.48 | 3.97 | 0.0 |
| `main_text` | syn_main_text_1 | syn_main_text_2 | syn_main_text_3 |
| `main_text_source` | syn_main_text_so_1 | syn_main_text_so_2 | syn_main_text_so_3 |
| `performance_copy_text` | syn_performance__1 | syn_performance__2 | syn_performance__3 |
| `last_performance_message_copy_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `copy_version_count` | 1 | 3 | 0 |
| `push_alert` | syn_push_alert_1 | syn_push_alert_2 | syn_push_alert_3 |
| `email_subject` | syn_email_subjec_1 | syn_email_subjec_2 | syn_email_subjec_3 |
| `email_preheader` | syn_email_prehea_1 | syn_email_prehea_2 | syn_email_prehea_3 |
| `email_body_text` | syn_email_body_t_1 | syn_email_body_t_2 | syn_email_body_t_3 |
| `hero_hierarchy_level_0` | syn_hero_hierarc_1 | syn_hero_hierarc_2 | syn_hero_hierarc_3 |
| `hero_hierarchy_level_1` | syn_hero_hierarc_1 | syn_hero_hierarc_2 | syn_hero_hierarc_3 |
| `hero_brand` | syn_hero_brand_1 | syn_hero_brand_2 | syn_hero_brand_3 |
| `story_1_level_0` | syn_story_1_leve_1 | syn_story_1_leve_2 | syn_story_1_leve_3 |
| `campaign_story_level_1` | syn_campaign_sto_1 | syn_campaign_sto_2 | syn_campaign_sto_3 |
| `story_1_brand` | syn_story_1_bran_1 | syn_story_1_bran_2 | syn_story_1_bran_3 |
| `workfront_theme` | syn_workfront_th_1 | syn_workfront_th_2 | syn_workfront_th_3 |
| `workfront_story_name` | syn_workfront_st_1 | syn_workfront_st_2 | syn_workfront_st_3 |
| `workfront_level_zero` | syn_workfront_le_1 | syn_workfront_le_2 | syn_workfront_le_3 |
| `workfront_marketing_tags` | syn_workfront_ma_1 | syn_workfront_ma_2 | syn_workfront_ma_3 |
| `workfront_campaign_type` | syn_workfront_ca_1 | syn_workfront_ca_2 | syn_workfront_ca_3 |
| `braze_description` | syn_braze_descri_1 | syn_braze_descri_2 | syn_braze_descri_3 |
| `crm_goal` | syn_crm_goal_1 | syn_crm_goal_2 | syn_crm_goal_3 |
| `crm_category` | syn_crm_category_1 | syn_crm_category_2 | syn_crm_category_3 |
| `crm_campaign_theme` | syn_crm_campaign_1 | syn_crm_campaign_2 | syn_crm_campaign_3 |
| `crm_theme` | syn_crm_theme_1 | syn_crm_theme_2 | syn_crm_theme_3 |
| `decision_engine` | syn_decision_eng_1 | syn_decision_eng_2 | syn_decision_eng_3 |
| `rule_groups` | [] | [] | [] |
| `campaign_types` | [] | [] | [] |
| `draft_language_model_labels` | [] | [] | [] |
| `segment_id` | syn_segment_id_1 | syn_segment_id_2 | syn_segment_id_3 |
| `segment_name` | syn_segment_name_1 | syn_segment_name_2 | syn_segment_name_3 |
| `segment_status` | syn_segment_stat_1 | syn_segment_stat_2 | syn_segment_stat_3 |
| `segment_created_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `segment_definition_json` | syn_segment_defi_1 | syn_segment_defi_2 | syn_segment_defi_3 |
| `segment_count` | 1 | 3 | 0 |
| `segment_match_level` | syn_segment_matc_1 | syn_segment_matc_2 | syn_segment_matc_3 |
| `confident_match` | true | false | false |
| `families_used` | [] | [] | [] |
| `segment_reuse` | syn_segment_reus_1 | syn_segment_reus_2 | syn_segment_reus_3 |
| `name_audience_code` | syn_name_audienc_1 | syn_name_audienc_2 | syn_name_audienc_3 |
| `workfront_audience_segment` | syn_workfront_au_1 | syn_workfront_au_2 | syn_workfront_au_3 |
| `crm_audience_segment` | syn_crm_audience_1 | syn_crm_audience_2 | syn_crm_audience_3 |
| `receiver_row_count` | 1 | 3 | 0 |
| `receiver_count_with_customer_id` | 1 | 3 | 0 |
| `receiver_first_send` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `receiver_last_first_send` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `receiver_list_table` | syn_receiver_lis_1 | syn_receiver_lis_2 | syn_receiver_lis_3 |
| `may_load_date` | syn_may_load_dat_1 | syn_may_load_dat_2 | syn_may_load_dat_3 |
| `november_load_date` | syn_november_loa_1 | syn_november_loa_2 | syn_november_loa_3 |
| `built_at` | 2026-08-31 10:10:00 | 2026-08-22 10:11:00 | 2026-07-22 10:12:00 |
| `code_version` | syn_code_version_1 | syn_code_version_2 | syn_code_version_3 |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
