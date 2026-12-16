# Data contract: every table spec

Generated from tables/**/spec.yaml, each table's README and the migration column list. Column types where known; otherwise names from build.sql.

## campaign_category_map@1

- spec: `tables/features/level_1/campaign_category_map/spec.yaml`
- table: `campaign_features_level_1.campaign_category_map_v1`
- layer: features.level_1 · status: slice_versioned · time: slowly_changing_attribute · partition: None · grain: ['map_version', 'campaign_category_id', 'hierarchy_level', 'hierarchy_node_id'] · known_lag_days: 0
- input: legacy.cce_camp_hier_map_v1 (lookback 0, known_from None, read None..None)
- columns (8): campaign_category_id STRING, hierarchy_level STRING, hierarchy_node_id STRING, hierarchy_node_name STRING, STRING, campaign_count INT64, campaigns_with_node_count INT64, FLOAT64

## campaign_category_map@2

- spec: `tables/features/level_1/campaign_category_map_v2/spec.yaml`
- table: `campaign_features_level_1.campaign_category_map_v2`
- layer: features.level_1 · status: slice_versioned · time: slowly_changing_attribute · partition: None · grain: ['map_version', 'campaign_category_id', 'hierarchy_level', 'hierarchy_node_id'] · known_lag_days: 0
- input: legacy.cce_camp_hier_map_v1 (lookback 0, known_from None, read None..None)
- input: legacy.cce_l1_item_hier_v0 (lookback 0, known_from None, read None..None)
- columns (36): INT, STRING, c, campaign_category_id, campaign_count, campaigns_with_node_count, canon_c, canon_node_id, canon_s, d, hier_level, hierarchy_level, hierarchy_node_id, hierarchy_node_name, id, is_own_id, map_node_name, mean_weight, n, n_items, n_source_ids, name, name_key, node_id, node_name, node_weight, old_id, old_name, parent_id, parts, place, s, src_id, t, the, w

## campaign_department_category@1

- spec: `tables/features/level_1/campaign_department_category_v1/spec.yaml`
- table: `campaign_features_level_1.campaign_department_category_v1`
- layer: features.level_1 · status: migrated_copy_only · time: slowly_changing_attribute · partition: None · grain: ['map_version', 'campaign_id', 'hierarchy_level', 'hierarchy_node_id'] · known_lag_days: 0
- columns (25): STRING, campaign_category_id STRING, INT64, STRING, DATE, STRING, STRING, created_timestamp TIMESTAMP, STRING, hierarchy_level STRING, hierarchy_node_id STRING, hierarchy_node_name STRING, BOOL, is_safe_to_use_before_august_cutoff BOOL, BOOL, BOOL, layer_1_scope STRING, STRING, STRING, multi_department_deal BOOL, STRING, INT64, FLOAT64, STRING, FLOAT64

## campaign_department_category@2

- spec: `tables/features/level_1/campaign_department_category_v2/spec.yaml`
- table: `campaign_features_level_1.campaign_department_category_v2`
- layer: features.level_1 · status: migrated_copy_only · time: slowly_changing_attribute · partition: None · grain: ['map_version', 'campaign_id', 'hierarchy_level', 'hierarchy_node_id'] · known_lag_days: 0
- columns (31): STRING, campaign_category_id STRING, campaign_type STRING, INT64, STRING, DATE, STRING, STRING, created_timestamp TIMESTAMP, STRING, hierarchy_level STRING, hierarchy_node_id STRING, hierarchy_node_name STRING, BOOL, is_safe_to_use_before_august_cutoff BOOL, BOOL, BOOL, BOOL, layer_1_scope STRING, STRING, STRING, multi_department_deal BOOL, STRING, INT64, FLOAT64, BOOL, STRING, STRING, STRING, FLOAT64, walmart_plus_subtype STRING

## campaign_department_category@3

- spec: `tables/features/level_1/campaign_department_category_v3/spec.yaml`
- table: `campaign_features_level_1.campaign_department_category_v3`
- layer: features.level_1 · status: slice_versioned · time: slowly_changing_attribute · partition: label_run_date · grain: ['campaign_id', 'hierarchy_level', 'node_rank'] · known_lag_days: 0
- input: legacy.campaign_labels_v1 (lookback 0, known_from None, read None..None)
- columns (10): INT64, campaign_id, hierarchy_level, hierarchy_node_id, hierarchy_node_name, label_run_date, labeled, map_version, node_rank, nothing_named

## campaign_exposure_daily@1

- spec: `tables/features/level_1/campaign_exposure_daily/spec.yaml`
- table: `campaign_features_level_1.campaign_exposure_daily_v1`
- layer: features.level_1 · status: slice_versioned · time: as_of_measure · partition: day · grain: ['day', 'channel', 'customer_id'] · known_lag_days: 1
- input: legacy.cce_idmap_precut_c0831_v1 (lookback 0, known_from 2026-08-31, read None..None)
- input: raw.crm_activity_slim@1 (lookback 0, known_from None, read None..None)
- input: raw.crm_message_campaign_names_window_b@1 (lookback 0, known_from 2026-11-17, read None..None)
- input: raw.crm_campaign_name_types@1 (lookback 0, known_from 2026-11-17, read None..None)
- columns (28): STRING, BOOL, customer_id INT64, DATE, first_any_timestamp TIMESTAMP, first_batch_timestamp TIMESTAMP, first_trigger_timestamp TIMESTAMP, first_untyped_timestamp TIMESTAMP, STRING, INT64, INT64, INT64, INT64, INT64, INT64, batch_category_story_message_count INT64, batch_deals_message_count INT64, batch_marketplace_message_count INT64, batch_membership_message_count INT64, other_batch_message_count INT64, batch_seasonal_message_count INT64, browse_cart_trigger_message_count INT64, life_stage_trigger_message_count INT64, membership_trigger_message_count INT64, onboarding_trigger_message_count INT64, other_trigger_message_count INT64, replenishment_trigger_message_count INT64, STRING

## campaign_exposure_monthly@1

- spec: `tables/features/level_1/campaign_exposure_monthly/spec.yaml`
- table: `campaign_features_level_1.campaign_exposure_monthly_v1`
- layer: features.level_1 · status: slice_versioned · time: as_of_measure · partition: window_month · grain: ['window_month', 'channel', 'customer_id'] · known_lag_days: 1
- input: legacy.cce_camp_send_mapstatus_c0831_v3 (lookback 0, known_from 2026-08-31, read None..None)
- input: raw.crm_sends@1 (lookback 0, known_from None, read None..None)
- input: raw.crm_message_campaign_types@1 (lookback 0, known_from None, read None..None)
- columns (36): STRING, customer_id INT64, DATE, DATE, DATE, DATE, DATE, DATE, DATE, INT64, INT64, DATE, INT64, INT64, INT64, INT64, INT64, INT64, batch_category_story_message_count INT64, batch_deals_message_count INT64, batch_marketplace_message_count INT64, batch_membership_message_count INT64, other_batch_message_count INT64, batch_seasonal_message_count INT64, browse_cart_trigger_message_count INT64, life_stage_trigger_message_count INT64, membership_trigger_message_count INT64, onboarding_trigger_message_count INT64, other_trigger_message_count INT64, replenishment_trigger_message_count INT64, INT64, BOOL, STRING, BOOL, DATE, DATE

## campaign_llm_labels_draft@1

- spec: `tables/features/level_1/campaign_llm_labels_draft/spec.yaml`
- table: `campaign_features_level_1.campaign_llm_labels_draft_v1`
- layer: features.level_1 · status: migrated_copy_only · time: slowly_changing_attribute · partition: None · grain: ['campaign_key'] · known_lag_days: 0
- columns (18): STRING, STRING, STRING, STRING, STRING, STRING, STRING, STRING, STRING, STRING, STRING, STRING, STRING, STRING, STRING, STRING, STRING, STRING

## campaign_send_match_status@3

- spec: `tables/features/level_1/campaign_send_match_status_v3/spec.yaml`
- table: `campaign_features_level_1.campaign_send_match_status_v3`
- layer: features.level_1 · status: slice_versioned · time: dated_snapshot · partition: None · grain: ['cut_date', 'customer_id'] · known_lag_days: 1
- input: legacy.cce_idmap_precut_c0831_v1 (lookback 0, known_from 2026-08-31, read None..None)
- input: raw.campaign_send_history@4 (lookback 0, known_from 2026-08-31, read None..None)
- columns (16): customer_bucket INT64, customer_id INT64, DATE, STRING, february_2026_customer_mapping_count INT64, fallback_customer_mapping_count INT64, INT64, INT64, customer_bucket INT64, customer_id INT64, DATE, STRING, february_2026_customer_mapping_count INT64, fallback_customer_mapping_count INT64, INT64, INT64

## campaign_sends@1

- spec: `tables/features/level_1/campaign_sends_v1/spec.yaml`
- table: `campaign_features_level_1.campaign_sends_v1`
- layer: features.level_1 · status: slice_versioned · time: dated_snapshot · partition: send_date · grain: ['customer_send_id'] · known_lag_days: 0
- input: legacy.cce_camp_send_spine_c0831_v3 (lookback 0, known_from 2026-08-31, read None..None)
- input: legacy.segr_campaign_info_v1 (lookback 0, known_from None, read None..None)
- input: legacy.cce_camp_text_labels_v3 (lookback 0, known_from None, read None..None)
- columns (18): customer_bucket INT64, campaign_id INT64, campaign_type STRING, INT64, STRING, customer_id INT64, has_pre_cut_id_map INT64, label_needs_store_data_after_cutoff INT64, STRING, STRING, INT64, DATE, send_row_date DATE, customer_send_id STRING, DATE, message_send_id STRING, DATE, STRING

## campaign_sends@2

- spec: `tables/features/level_1/campaign_sends_v2/spec.yaml`
- table: `campaign_features_level_1.campaign_sends_v2`
- layer: features.level_1 · status: slice_versioned · time: dated_snapshot · partition: send_date · grain: ['customer_send_id'] · known_lag_days: 0
- input: legacy.cce_camp_send_spine_c0831_v3 (lookback 0, known_from 2026-08-31, read None..None)
- input: legacy.segr_campaign_info_v1 (lookback 0, known_from None, read None..None)
- input: legacy.cce_camp_text_labels_v3 (lookback 0, known_from None, read None..None)
- columns (19): customer_bucket INT64, campaign_id INT64, campaign_type STRING, quarterly_send_sample_cap INT64, INT64, STRING, customer_id INT64, has_pre_cut_id_map INT64, label_needs_store_data_after_cutoff INT64, STRING, STRING, INT64, DATE, send_row_date DATE, customer_send_id STRING, DATE, message_send_id STRING, DATE, STRING

## campaign_sends@3

- spec: `tables/features/level_1/campaign_sends_v3/spec.yaml`
- table: `campaign_features_level_1.campaign_sends_v3`
- layer: features.level_1 · status: slice_versioned · time: dated_snapshot · partition: send_date · grain: ['customer_send_id'] · known_lag_days: 0
- input: legacy.cce_camp_send_spine_c0831_v3 (lookback 0, known_from 2026-08-31, read None..None)
- input: legacy.segr_campaign_info_v1 (lookback 0, known_from None, read None..None)
- input: legacy.cce_camp_text_labels_v3 (lookback 0, known_from None, read None..None)
- columns (21): customer_bucket INT64, campaign_id INT64, campaign_type STRING, quarterly_send_sample_cap INT64, INT64, FLOAT64, STRING, customer_id INT64, has_pre_cut_id_map INT64, label_needs_store_data_after_cutoff INT64, STRING, STRING, available_count_in_stratum INT64, INT64, DATE, send_row_date DATE, customer_send_id STRING, DATE, message_send_id STRING, DATE, STRING

## campaign_sends@4

- spec: `tables/features/level_1/campaign_sends_v4/spec.yaml`
- table: `campaign_features_level_1.campaign_sends_v4`
- layer: features.level_1 · status: slice_versioned · time: dated_snapshot · partition: send_date · grain: ['customer_send_id'] · known_lag_days: 0
- input: legacy.cce_camp_send_spine_c0831_v3 (lookback 0, known_from 2026-08-31, read None..None)
- input: legacy.segr_campaign_info_v1 (lookback 0, known_from None, read None..None)
- input: legacy.cce_camp_text_labels_v3 (lookback 0, known_from None, read None..None)
- input: legacy.cce_camp_msg_type_labels_v1 (lookback 0, known_from None, read None..None)
- columns (22): customer_bucket INT64, campaign_id INT64, campaign_type STRING, quarterly_send_sample_cap INT64, INT64, FLOAT64, STRING, customer_id INT64, has_pre_cut_id_map INT64, label_needs_store_data_after_cutoff INT64, STRING, STRING, available_count_in_stratum INT64, INT64, DATE, send_row_date DATE, customer_send_id STRING, DATE, message_send_id STRING, DATE, STRING, STRING

## campaign_sends@5

- spec: `tables/features/level_1/campaign_sends_v5/spec.yaml`
- table: `campaign_features_level_1.campaign_sends_v5`
- layer: features.level_1 · status: slice_versioned · time: dated_snapshot · partition: send_date · grain: ['cut_id', 'customer_send_id'] · known_lag_days: 0
- input: legacy.cce_camp_send_spine_c0831_v3 (lookback 0, known_from 2026-08-31, read None..None)
- input: legacy.segr_campaign_info_v1 (lookback 0, known_from None, read None..None)
- input: legacy.cce_camp_text_labels_v3 (lookback 0, known_from None, read None..None)
- input: legacy.cce_camp_msg_type_labels_v2 (lookback 0, known_from None, read None..None)
- columns (44): customer_bucket INT64, campaign_id INT64, campaign_type STRING, quarterly_send_sample_cap INT64, INT64, FLOAT64, STRING, customer_id INT64, has_pre_cut_id_map INT64, label_needs_store_data_after_cutoff INT64, STRING, STRING, available_count_in_stratum INT64, INT64, DATE, send_row_date DATE, customer_send_id STRING, DATE, message_send_id STRING, DATE, STRING, STRING, customer_bucket INT64, campaign_id INT64, campaign_type STRING, quarterly_send_sample_cap INT64, INT64, FLOAT64, STRING, customer_id INT64, has_pre_cut_id_map INT64, label_needs_store_data_after_cutoff INT64, STRING, STRING, available_count_in_stratum INT64, INT64, DATE, send_row_date DATE, customer_send_id STRING, DATE, message_send_id STRING, DATE, STRING, STRING

## campaign_sends@6

- spec: `tables/features/level_1/campaign_sends_v6/spec.yaml`
- table: `campaign_features_level_1.campaign_sends_v6`
- layer: features.level_1 · status: slice_versioned · time: dated_snapshot · partition: send_date · grain: ['cut_id', 'customer_send_id'] · known_lag_days: 0
- input: raw.campaign_send_history@3 (lookback 0, known_from 2026-08-31, read None..None)
- input: raw.segment_r_campaigns@2 (lookback 0, known_from None, read None..None)
- input: legacy.cce_camp_msg_type_labels_v2 (lookback 0, known_from None, read None..None)
- columns (28): INT64, STRING, available_count_in_stratum, c, campaign_id, campaign_type, cap_q, cap_rank, cap_weight, has_pre_cut_id_map, k, label_needs_store_data_after_cutoff, listed_message_id, m, map_source, message_id, next_quarter, purge_gap_days, purge_until, q, r, row_date, s, send_quarter, single_campaign_id, split_role, type_source, v5

## campaign_text_labels@2

- spec: `tables/features/level_1/campaign_text_labels_v2/spec.yaml`
- table: `campaign_features_level_1.campaign_text_labels_v2`
- layer: features.level_1 · status: migrated_copy_only · time: slowly_changing_attribute · partition: None · grain: ['campaign_key', 'level', 'label_id'] · known_lag_days: 0
- columns (23): STRING, campaign_type STRING, is_campaign_type_agreement BOOL, campaign_type_confidence STRING, campaign_type_evidence STRING, opus_campaign_type STRING, STRING, STRING, is_catch_all_label BOOL, STRING, STRING, BOOL, BOOL, STRING, STRING, STRING, department_label_count INT64, STRING, STRING, INT64, STRING, FLOAT64, walmart_plus_subtype STRING

## campaign_text_labels@3

- spec: `tables/features/level_1/campaign_text_labels_v3/spec.yaml`
- table: `campaign_features_level_1.campaign_text_labels_v3`
- layer: features.level_1 · status: migrated_copy_only · time: slowly_changing_attribute · partition: None · grain: ['campaign_key', 'level', 'label_id'] · known_lag_days: 0
- columns (26): STRING, campaign_type STRING, is_campaign_type_agreement BOOL, campaign_type_confidence STRING, campaign_type_evidence STRING, opus_campaign_type STRING, INT64, STRING, STRING, is_catch_all_label BOOL, STRING, STRING, BOOL, BOOL, STRING, STRING, STRING, department_label_count INT64, BOOL, STRING, STRING, STRING, INT64, STRING, FLOAT64, walmart_plus_subtype STRING

## category_hierarchy@1

- spec: `tables/features/level_1/category_hierarchy/spec.yaml`
- table: `campaign_features_level_1.category_hierarchy_v1`
- layer: features.level_1 · status: slice_versioned · time: slowly_changing_attribute · partition: None · grain: ['node_id'] · known_lag_days: 0
- input: legacy.cce_hier_canon_idmap_v1 (lookback 0, known_from None, read None..None)
- input: legacy.cce_l1_item_hier_v0 (lookback 0, known_from None, read None..None)
- input: raw.item_dimension_round2_copy@1 (lookback 0, known_from None, read None..None)
- columns (11): canonical_brand_id STRING, hierarchy_level STRING, BOOL, is_prescription_related BOOL, BOOL, item_count INT64, source_id_count INT64, STRING, STRING, STRING, STRING

## category_hierarchy@2

- spec: `tables/features/level_1/category_hierarchy_v2/spec.yaml`
- table: `campaign_features_level_1.category_hierarchy_v2`
- layer: features.level_1 · status: slice_versioned · time: slowly_changing_attribute · partition: None · grain: ['node_id'] · known_lag_days: 0
- input: legacy.cce_l1_item_hier_v0 (lookback 0, known_from None, read None..None)
- input: raw.item_dimension_round2_copy@1 (lookback 0, known_from None, read None..None)
- columns (38): INT, STRING, c, canon_c, canon_node_id, canon_s, canonical_brand_id, d, dept_id, hier_level, hierarchy_level, id, is_health, is_own_id, is_prescription_related, is_walmart_brand, item_count, n, n_items, n_source_ids, name, name_key, node_id, node_name, old_id, old_name, parent_id, parent_node_id, parts, place, s, seg, source_id_count, src_id, taxonomy_version, the, version, w

## category_id_map@1

- spec: `tables/features/level_1/category_id_map/spec.yaml`
- table: `campaign_features_level_1.category_id_map_v1`
- layer: features.level_1 · status: slice_versioned · time: slowly_changing_attribute · partition: None · grain: ['hierarchy_level', 'old_id'] · known_lag_days: 0
- input: legacy.cce_l1_item_hier_v0 (lookback 0, known_from None, read None..None)
- columns (6): canonical_node_id STRING, hierarchy_level STRING, STRING, item_count INT64, INT64, STRING

## customer_day_rows@1

- spec: `tables/features/level_1/customer_day_rows_v1/spec.yaml`
- table: `campaign_features_level_1.customer_day_rows_v1`
- layer: features.level_1 · status: slice_versioned · time: dated_snapshot · partition: anchor_date · grain: ['customer_id', 'anchor_date'] · known_lag_days: 0
- input: legacy.cce_spine_anchor_v1 (lookback 0, known_from 2026-08-31, read None..None)
- columns (21): DATE, STRING, STRING, STRING, INT64, customer_bucket INT64, customer_id INT64, has_pre_cut_id_map INT64, INT64, inverse_probability_weight FLOAT64, target_anchor_count INT64, label_phase_2_end_date_within_91d DATE, label_phase_3_end_date_within_90d DATE, label_phase_4_end_date_within_91d DATE, label_mature_within_91d INT64, label_needs_store_data_after_cutoff INT64, STRING, task_2_purge_gap_days INT64, task_3_purge_gap_days INT64, task_4_purge_gap_days INT64, walmart_plus_is_eligible INT64

## customer_day_rows@2

- spec: `tables/features/level_1/customer_day_rows_v2/spec.yaml`
- table: `campaign_features_level_1.customer_day_rows_v2`
- layer: features.level_1 · status: slice_versioned · time: dated_snapshot · partition: anchor_date · grain: ['customer_id', 'anchor_date'] · known_lag_days: 0
- input: legacy.cce_spine_anchor_v2 (lookback 0, known_from 2026-08-31, read None..None)
- columns (24): DATE, STRING, STRING, STRING, INT64, customer_bucket INT64, customer_id INT64, has_pre_cut_id_map INT64, INT64, inverse_probability_weight FLOAT64, target_anchor_count INT64, label_phase_2_end_date_within_91d DATE, label_phase_3_end_date_within_90d DATE, label_phase_4_end_date_within_91d DATE, label_mature_within_91d INT64, label_needs_store_data_after_cutoff INT64, STRING, task_2_purge_gap_days INT64, task_3_purge_gap_days INT64, task_4_purge_gap_days INT64, send_date DATE, customer_send_id STRING, STRING, walmart_plus_is_eligible INT64

## customer_demographics@1

- spec: `tables/features/level_1/customer_demographics/spec.yaml`
- table: `campaign_features_level_1.customer_demographics_v1`
- layer: features.level_1 · status: slice_versioned · time: slowly_changing_attribute · partition: None · grain: ['customer_id'] · known_lag_days: 0
- input: legacy.cce_f37_demog_v1 (lookback 0, known_from 2026-08-31, read None..None)
- columns (26): adults_level STRING, age_as_of FLOAT64, STRING, DATE, customer_bucket INT64, children_level STRING, customer_id INT64, demographic_group STRING, demographic_status STRING, STRING, STRING, STRING, has_demographics BOOL, has_household_composition BOOL, BOOL, income_amount_thousands INT64, STRING, income_description STRING, STRING, BOOL, STRING, source_row_count INT64, STRING, source_snapshot_date DATE, source_tag STRING, STRING

## customer_demographics_columns@1

- spec: `tables/features/level_1/customer_demographics_columns/spec.yaml`
- table: `campaign_features_level_1.customer_demographics_columns_v1`
- layer: features.level_1 · status: slice_versioned · time: slowly_changing_attribute · partition: None · grain: ['column_name'] · known_lag_days: 0
- input: legacy.cce_f37_demog_columns_v1 (lookback 0, known_from 2026-08-31, read None..None)
- columns (6): STRING, STRING, STRING, STRING, BOOL, STRING

## customer_geo_keys@1

- spec: `tables/features/level_1/customer_geo_keys_v1/spec.yaml`
- table: `campaign_features_level_1.customer_geo_keys_v1`
- layer: features.level_1 · status: migrated_copy_only · time: slowly_changing_attribute · partition: None · grain: ['customer_id'] · known_lag_days: 0
- columns (11): DATE, customer_bucket INT64, STRING, customer_id INT64, STRING, STRING, preferred_store_number INT64, STRING, zip_code_tabulation_area_5_id STRING, FLOAT64, STRING

## customer_geo_keys@2

- spec: `tables/features/level_1/customer_geo_keys_v2/spec.yaml`
- table: `campaign_features_level_1.customer_geo_keys_v2`
- layer: features.level_1 · status: migrated_copy_only · time: slowly_changing_attribute · partition: None · grain: ['customer_id'] · known_lag_days: 0
- columns (17): DATE, customer_bucket INT64, STRING, customer_id INT64, fallback_county_fips_code STRING, fallback_state_fips_code STRING, has_geography BOOL, has_preferred_store BOOL, home_zip_first_3_digits STRING, STRING, STRING, home_geography_match_level_2 STRING, preferred_store_number INT64, STRING, zip_code_tabulation_area_5_id STRING, FLOAT64, STRING

## customer_geo_keys@3

- spec: `tables/features/level_1/customer_geo_keys_v3/spec.yaml`
- table: `campaign_features_level_1.customer_geo_keys_v3`
- layer: features.level_1 · status: migrated_copy_only · time: slowly_changing_attribute · partition: None · grain: ['customer_id'] · known_lag_days: 0
- columns (20): DATE, customer_bucket INT64, STRING, customer_id INT64, fallback_county_fips_code STRING, fallback_state_fips_code STRING, has_geography BOOL, has_geography_or_proxy BOOL, has_preferred_store BOOL, home_zip_first_3_digits STRING, STRING, STRING, home_geography_match_level_2 STRING, preferred_store_proxy_level STRING, preferred_store_number INT64, proxy_preferred_store_zip_code_tabulation_area_5 STRING, STRING, zip_code_tabulation_area_5_id STRING, FLOAT64, STRING

## customer_geo_keys@4

- spec: `tables/features/level_1/customer_geo_keys_v4/spec.yaml`
- table: `campaign_features_level_1.customer_geo_keys_v4`
- layer: features.level_1 · status: slice_versioned · time: slowly_changing_attribute · partition: None · grain: ['customer_id'] · known_lag_days: 0
- input: legacy.cce_geo_cust_keys_v2 (lookback 0, known_from 2026-08-31, read None..None)
- columns (9): customer_bucket, customer_id, fallback_county_fips_code, fallback_state_fips_code, has_geography, home_geography_match_level_2, home_zip_first_3_digits, the, zip_code_tabulation_area_5_id

## customer_id_map@1

- spec: `tables/features/level_1/customer_id_map/spec.yaml`
- table: `campaign_features_level_1.customer_id_map_v1`
- layer: features.level_1 · status: migrated_copy_only · time: dated_snapshot · partition: None · grain: ['cut_date', 'campaign_send_log_id'] · known_lag_days: 0
- columns (10): customer_bucket INT64, customer_id INT64, DATE, STRING, campaign_send_log_id STRING, customer_bucket INT64, customer_id INT64, DATE, STRING, campaign_send_log_id STRING

## customer_journey_pool_membership@1

- spec: `tables/features/level_1/customer_journey_pool_membership/spec.yaml`
- table: `campaign_features_level_1.customer_journey_pool_membership_v1`
- layer: features.level_1 · status: slice_versioned · time: dated_snapshot · partition: snapshot_date · grain: ['snapshot_date', 'customer_bucket', 'customer_id'] · known_lag_days: 0
- input: raw.purchase_lines_health_free@1 (lookback 365, known_from None, read None..None)
- columns (2): max_input_known_date, snapshot_date

## customer_level_cutoffs@2

- spec: `tables/features/level_1/customer_level_cutoffs/spec.yaml`
- table: `campaign_features_level_1.customer_level_cutoffs_v2`
- layer: features.level_1 · status: migrated_copy_only · time: dated_snapshot · partition: None · grain: ['window', 'measure'] · known_lag_days: 0
- columns (8): INT64, STRING, row_count INT64, percentile_40_cutoff FLOAT64, percentile_70_cutoff FLOAT64, percentile_90_cutoff FLOAT64, STRING, window STRING

## daily_customer_activity_with_health@1

- spec: `tables/features/level_1/daily_customer_activity_with_health/spec.yaml`
- table: `campaign_features_level_1.daily_customer_activity_with_health_v1`
- layer: features.level_1 · status: slice_versioned · time: as_of_measure · partition: visit_date · grain: ['customer_id', 'visit_date'] · known_lag_days: 1
- input: legacy.cce_p5_daily_wh_v1 (lookback 0, known_from None, read None..None)
- columns (5): customer_bucket INT64, customer_id INT64, FLOAT64, INT64, DATE

## daily_customer_browsing@4

- spec: `tables/features/level_1/daily_customer_browsing/spec.yaml`
- table: `campaign_features_level_1.daily_customer_browsing_v4`
- layer: features.level_1 · status: slice_versioned · time: as_of_measure · partition: event_date · grain: ['cut_id', 'customer_id', 'customer_bucket', 'event_date', 'hierarchy_level', 'hierarchy_node_id'] · known_lag_days: 1
- input: legacy.cce_daily_cust_browse_v4 (lookback 0, known_from 2026-08-31, read None..None)
- columns (15): add_to_cart_count FLOAT64, customer_bucket INT64, INT64, customer_id INT64, STRING, DATE, hierarchy_level STRING, hierarchy_node_id STRING, DATE, page_views INT64, INT64, INT64, INT64, INT64, INT64

## daily_customer_browsing@5

- spec: `tables/features/level_1/daily_customer_browsing_v5/spec.yaml`
- table: `campaign_features_level_1.daily_customer_browsing_v5`
- layer: features.level_1 · status: slice_versioned · time: as_of_measure · partition: event_date · grain: ['cut_id', 'customer_id', 'customer_bucket', 'event_date', 'hierarchy_level', 'hierarchy_node_id'] · known_lag_days: 1
- input: raw.site_sessions_signed_in@1 (lookback 0, known_from 2026-08-31, read None..None)
- columns (10): INT64, cut_id, event_date, hierarchy_level, hierarchy_node_id, in, max_source_date, search, sessions_email, sessions_push

## daily_customer_category_activity@1

- spec: `tables/features/level_1/daily_customer_category_activity/spec.yaml`
- table: `campaign_features_level_1.daily_customer_category_activity_v1`
- layer: features.level_1 · status: slice_versioned · time: as_of_measure · partition: activity_date · grain: ['customer_id', 'activity_date', 'hierarchy_level', 'node_id', 'is_health_line'] · known_lag_days: 1
- input: legacy.cce_daily_cust_node_v1 (lookback 0, known_from None, read None..None)
- columns (17): customer_bucket INT64, cancel_count INT64, customer_id INT64, FLOAT64, DATE, hierarchy_level STRING, hierarchy_node_id STRING, BOOL, DATE, purchase_line_count INT64, return_line_count INT64, INT64, return_amount FLOAT64, is_prescription INT64, FLOAT64, INT64, FLOAT64

## daily_customer_category_activity@2

- spec: `tables/features/level_1/daily_customer_category_activity_v2/spec.yaml`
- table: `campaign_features_level_1.daily_customer_category_activity_v2`
- layer: features.level_1 · status: slice_versioned · time: as_of_measure · partition: activity_date · grain: ['customer_id', 'activity_date', 'hierarchy_level', 'node_id', 'is_health_line'] · known_lag_days: 1
- input: raw.purchase_lines_with_health@1 (lookback 0, known_from None, read None..None)
- columns (20): FLOAT64, INT64, STRING, activity_date, any_online_line, any_pharmacy_line, cancel_count, deal_spend, hierarchy_level, l, max_source_date, node_id, purchase_line_count, return_amount, return_line_count, spend, the, trips, units, v

## daily_customer_order_days@3

- spec: `tables/features/level_1/daily_customer_order_days/spec.yaml`
- table: `campaign_features_level_1.daily_customer_order_days_v3`
- layer: features.level_1 · status: slice_versioned · time: as_of_measure · partition: activity_date · grain: ['customer_id', 'activity_date'] · known_lag_days: 1
- input: legacy.campaign_cust_order_days_v3 (lookback 0, known_from None, read None..None)
- input: legacy.cce_camp_send_mapstatus_c0831_v3 (lookback 0, known_from 2026-08-31, read None..None)
- columns (11): customer_id INT64, DATE, INT64, INT64, FLOAT64, INT64, INT64, FLOAT64, INT64, INT64, FLOAT64

## daily_customer_order_days@4

- spec: `tables/features/level_1/daily_customer_order_days_v4/spec.yaml`
- table: `campaign_features_level_1.daily_customer_order_days_v4`
- layer: features.level_1 · status: slice_versioned · time: as_of_measure · partition: activity_date · grain: ['customer_id', 'activity_date'] · known_lag_days: 1
- input: raw.purchase_lines_with_health@1 (lookback 0, known_from None, read None..None)
- columns (14): activity_date, line_count, lines, online_line_count, online_order_count, online_spend_total, order_count, orders, spend, spend_total, store_line_count, store_order_count, store_spend_total, version

## daily_customer_push_optin@1

- spec: `tables/features/level_1/daily_customer_push_optin/spec.yaml`
- table: `campaign_features_level_1.daily_customer_push_optin_v1`
- layer: features.level_1 · status: slice_versioned · time: as_of_measure · partition: snapshot_dt · grain: ['customer_id', 'snapshot_dt'] · known_lag_days: 1
- input: legacy.cce_push_optin_daily_c0831_v1 (lookback 0, known_from 2026-08-31, read None..None)
- columns (7): customer_bucket INT64, customer_id INT64, DATE, email_hash_count INT64, opted_in_email_hash_count INT64, has_any_push_opt_in INT64, DATE

## daily_customer_trips@1

- spec: `tables/features/level_1/daily_customer_trips/spec.yaml`
- table: `campaign_features_level_1.daily_customer_trips_v1`
- layer: features.level_1 · status: slice_versioned · time: as_of_measure · partition: activity_date · grain: ['customer_id', 'activity_date'] · known_lag_days: 1
- input: legacy.cce_daily_cust_trips_v1 (lookback 0, known_from None, read None..None)
- columns (5): customer_bucket INT64, customer_id INT64, DATE, trip_count_without_health INT64, trip_count_including_health INT64

## daily_customer_trips@2

- spec: `tables/features/level_1/daily_customer_trips_v2/spec.yaml`
- table: `campaign_features_level_1.daily_customer_trips_v2`
- layer: features.level_1 · status: slice_versioned · time: as_of_measure · partition: activity_date · grain: ['customer_id', 'activity_date'] · known_lag_days: 1
- input: raw.purchase_lines_with_health@1 (lookback 0, known_from None, read None..None)
- columns (3): activity_date, trip_count, trip_count_without_health

## department_super_department_map@1

- spec: `tables/features/level_1/department_super_department_map_v1/spec.yaml`
- table: `campaign_features_level_1.department_super_department_map_v1`
- layer: features.level_1 · status: migrated_copy_only · time: dated_snapshot · partition: None · grain: ['merchandise_hierarchy_department_id'] · known_lag_days: 1

## department_super_department_map@2

- spec: `tables/features/level_1/department_super_department_map_v2/spec.yaml`
- table: `campaign_features_level_1.department_super_department_map_v2`
- layer: features.level_1 · status: slice_versioned · time: dated_snapshot · partition: None · grain: ['cut_id', 'merchandise_hierarchy_department_id'] · known_lag_days: 1
- input: legacy.cce_h05_x13s_v1 (lookback 0, known_from None, read None..None)
- columns (7): cut_id, merchandise_hierarchy_department_id, n, place, row_count, super_department, total

## item_attributes@1

- spec: `tables/features/level_1/item_attributes/spec.yaml`
- table: `campaign_features_level_1.item_attributes_v1`
- layer: features.level_1 · status: slice_versioned · time: slowly_changing_attribute · partition: None · grain: ['channel', 'item_id', 'valid_from'] · known_lag_days: 0
- input: raw.item_dimension@1 (lookback 0, known_from None, read None..None)
- columns (8): DATE, brand_id, brand_name, brand_type, channel, item_id, valid_from, valid_to

## item_category_map@1

- spec: `tables/features/level_1/item_category_map_v1/spec.yaml`
- table: `campaign_features_level_1.item_category_map_v1`
- layer: features.level_1 · status: slice_versioned · time: slowly_changing_attribute · partition: None · grain: ['source_channel', 'source_item_id'] · known_lag_days: 0
- input: legacy.cce_hier_canon_idmap_v1 (lookback 0, known_from None, read None..None)
- input: legacy.cce_hier_canon_v1 (lookback 0, known_from None, read None..None)
- input: raw.item_dimension_round2_copy@1 (lookback 0, known_from None, read None..None)
- columns (11): canonical_category_id STRING, canonical_department_id STRING, canonical_hierarchy_level STRING, canonical_node_id STRING, canonical_subcategory_id STRING, canonical_super_department_id STRING, catalog_item_id INT64, BOOL, source_channel STRING, source_item_id INT64, STRING

## item_category_map@2

- spec: `tables/features/level_1/item_category_map_v2/spec.yaml`
- table: `campaign_features_level_1.item_category_map_v2`
- layer: features.level_1 · status: slice_versioned · time: slowly_changing_attribute · partition: None · grain: ['source_channel', 'source_item_id'] · known_lag_days: 0
- input: legacy.cce_hier_canon_idmap_v1 (lookback 0, known_from None, read None..None)
- input: legacy.cce_hier_canon_v1 (lookback 0, known_from None, read None..None)
- input: raw.item_dimension_with_health@2 (lookback 0, known_from None, read None..None)
- columns (12): STRING, canonical_category_id STRING, canonical_department_id STRING, canonical_hierarchy_level STRING, canonical_node_id STRING, canonical_subcategory_id STRING, canonical_super_department_id STRING, catalog_item_id INT64, BOOL, source_channel STRING, source_item_id INT64, STRING

## item_category_map@3

- spec: `tables/features/level_1/item_category_map_v3/spec.yaml`
- table: `campaign_features_level_1.item_category_map_v3`
- layer: features.level_1 · status: slice_versioned · time: slowly_changing_attribute · partition: None · grain: ['source_channel', 'source_item_id'] · known_lag_days: 0
- input: legacy.cce_l1_item_hier_v0 (lookback 0, known_from None, read None..None)
- input: raw.item_dimension_with_health@2 (lookback 0, known_from None, read None..None)
- columns (36): INT, STRING, bridge_version, c, canon_c, canon_node_id, canon_s, canonical_category_id, canonical_department_id, canonical_hierarchy_level, canonical_node_id, canonical_subcategory_id, canonical_super_department_id, d, department_id, hier_level, id, in, is_health, n, n_items, name, name_key, node_id, node_name, old_id, parent_id, parts, place, s, seg, super_department_id, taxonomy_version, the, version, w

## item_price_state_weekly@1

- spec: `tables/features/level_1/item_price_state_weekly/spec.yaml`
- table: `campaign_features_level_1.item_price_state_weekly_v1`
- layer: features.level_1 · status: slice_versioned · time: as_of_measure · partition: week_start · grain: ['channel', 'item_number', 'week_start'] · known_lag_days: 1
- input: raw.purchase_lines_health_free@1 (lookback 84, known_from None, read None..None)
- columns (12): channel, known_at, lines, p, price_state, prior_median_price, prior_weeks, trailing_reference_price, unit_price, w, week_median_price, week_start

## item_regular_price@1

- spec: `tables/features/level_1/item_regular_price/spec.yaml`
- table: `campaign_features_level_1.item_regular_price_v1`
- layer: features.level_1 · status: slice_versioned · time: slowly_changing_attribute · partition: valid_from · grain: ['channel', 'item_number', 'valid_from'] · known_lag_days: 0

## message_to_category@2

- spec: `tables/features/level_1/message_to_category_v2/spec.yaml`
- table: `campaign_features_level_1.message_to_category_v2`
- layer: features.level_1 · status: slice_versioned · time: slowly_changing_attribute · partition: label_run_date · grain: ['message_id', 'label_level', 'node_rank'] · known_lag_days: 0
- input: legacy.msg_to_node_cat_v2 (lookback 0, known_from None, read None..None)
- columns (9): category_id, category_name, label_level, label_run_date, label_version, labeled, message_id, node_rank, nothing_named

## message_to_department@2

- spec: `tables/features/level_1/message_to_department_v2/spec.yaml`
- table: `campaign_features_level_1.message_to_department_v2`
- layer: features.level_1 · status: slice_versioned · time: slowly_changing_attribute · partition: label_run_date · grain: ['message_id', 'label_level', 'node_rank'] · known_lag_days: 0
- input: legacy.msg_to_node_v2 (lookback 0, known_from None, read None..None)
- columns (9): department_id, department_name, label_level, label_run_date, label_version, labeled, message_id, node_rank, nothing_named

## message_types@1

- spec: `tables/features/level_1/message_types_v1/spec.yaml`
- table: `campaign_features_level_1.message_types_v1`
- layer: features.level_1 · status: migrated_copy_only · time: slowly_changing_attribute · partition: None · grain: ['message_id'] · known_lag_days: 0
- columns (20): has_send_after_may_cutoff BOOL, has_send_after_august_cutoff BOOL, campaign_type STRING, STRING, STRING, STRING, DATE, is_first_send_after_may_cutoff BOOL, is_first_send_after_august_cutoff BOOL, BOOL, STRING, DATE, STRING, DATE, STRING, STRING, STRING, STRING, STRING, walmart_plus_subtype STRING

## message_types@2

- spec: `tables/features/level_1/message_types_v2/spec.yaml`
- table: `campaign_features_level_1.message_types_v2`
- layer: features.level_1 · status: migrated_copy_only · time: slowly_changing_attribute · partition: None · grain: ['message_id'] · known_lag_days: 0
- columns (21): has_send_after_may_cutoff BOOL, has_send_after_august_cutoff BOOL, campaign_type STRING, STRING, STRING, STRING, DATE, is_first_send_after_may_cutoff BOOL, is_first_send_after_august_cutoff BOOL, BOOL, STRING, DATE, STRING, DATE, STRING, STRING, STRING, STRING, STRING, STRING, walmart_plus_subtype STRING

## message_types@3

- spec: `tables/features/level_1/message_types_v3/spec.yaml`
- table: `campaign_features_level_1.message_types_v3`
- layer: features.level_1 · status: slice_versioned · time: slowly_changing_attribute · partition: label_run_date · grain: ['message_id', 'label_level', 'node_rank'] · known_lag_days: 0
- input: legacy.msg_types_v3 (lookback 0, known_from None, read None..None)
- columns (9): label_level, label_name, label_run_date, label_value, label_version, labeled, message_id, node_rank, nothing_named

## monthly_customer_spend_by_business_unit@1

- spec: `tables/features/level_1/monthly_customer_spend_by_business_unit/spec.yaml`
- table: `campaign_features_level_1.monthly_customer_spend_by_business_unit_v1`
- layer: features.level_1 · status: slice_versioned · time: as_of_measure · partition: month_start · grain: ['customer_id', 'month_start'] · known_lag_days: 32
- input: legacy.campaign_cust_sbu_month_v1 (lookback 0, known_from None, read None..None)
- input: legacy.cce_camp_send_mapstatus_c0831_v3 (lookback 0, known_from 2026-08-31, read None..None)
- columns (14): customer_id INT64, DATE, FLOAT64, FLOAT64, FLOAT64, FLOAT64, FLOAT64, FLOAT64, FLOAT64, FLOAT64, FLOAT64, FLOAT64, FLOAT64, FLOAT64

## persona_percentile_grid@1

- spec: `tables/features/level_1/persona_percentile_grid/spec.yaml`
- table: `campaign_features_level_1.persona_percentile_grid_v1`
- layer: features.level_1 · status: migrated_copy_only · time: slowly_changing_attribute · partition: None · grain: ['unknown'] · known_lag_days: 0
- columns (199): ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>, ARRAY<FLOAT64>

## push_optin_email_customer_map@1

- spec: `tables/features/level_1/push_optin_email_customer_map/spec.yaml`
- table: `campaign_features_level_1.push_optin_email_customer_map_v1`
- layer: features.level_1 · status: migrated_copy_only · time: dated_snapshot · partition: None · grain: ['email_md5_hash', 'customer_id'] · known_lag_days: 0
- columns (3): customer_bucket INT64, customer_id INT64, email_md5_hash STRING

## sample_bucket_register@1

- spec: `tables/features/level_1/sample_bucket_register/spec.yaml`
- table: `campaign_features_level_1.sample_bucket_register_v1`
- layer: features.level_1 · status: migrated_copy_only · time: dated_snapshot · partition: None · grain: ['range_low'] · known_lag_days: 0
- columns (7): STRING, customers_counted INT64, hash_range_upper_bound INT64, range_low INT64, STRING, STRING, STRING

## sampling_days@1

- spec: `tables/features/level_1/sampling_days_v1/spec.yaml`
- table: `campaign_features_level_1.sampling_days_v1`
- layer: features.level_1 · status: migrated_copy_only · time: dated_snapshot · partition: None · grain: ['anchor_date'] · known_lag_days: 0
- columns (15): DATE, STRING, STRING, INT64, day_of_week INT64, is_back_to_school_window INT64, is_december_rush INT64, INT64, INT64, INT64, is_fourth_quarter_ramp INT64, INT64, INT64, INT64, sampling_probability FLOAT64

## sampling_days@2

- spec: `tables/features/level_1/sampling_days_v2/spec.yaml`
- table: `campaign_features_level_1.sampling_days_v2`
- layer: features.level_1 · status: migrated_copy_only · time: dated_snapshot · partition: None · grain: ['anchor_date'] · known_lag_days: 0
- columns (15): DATE, STRING, STRING, INT64, day_of_week INT64, is_back_to_school_window INT64, is_december_rush INT64, INT64, INT64, INT64, is_fourth_quarter_ramp INT64, INT64, INT64, INT64, sampling_probability FLOAT64

## sampling_days@3

- spec: `tables/features/level_1/sampling_days_v3/spec.yaml`
- table: `campaign_features_level_1.sampling_days_v3`
- layer: features.level_1 · status: migrated_copy_only · time: dated_snapshot · partition: None · grain: ['anchor_date'] · known_lag_days: 0
- columns (15): DATE, STRING, STRING, INT64, day_of_week INT64, is_back_to_school_window INT64, is_december_rush INT64, INT64, INT64, INT64, is_fourth_quarter_ramp INT64, INT64, INT64, INT64, sampling_probability FLOAT64

## sampling_days@4

- spec: `tables/features/level_1/sampling_days_v4/spec.yaml`
- table: `campaign_features_level_1.sampling_days_v4`
- layer: features.level_1 · status: slice_versioned · time: dated_snapshot · partition: None · grain: ['cut_id', 'anchor_date'] · known_lag_days: 0

## store_format@1

- spec: `tables/features/level_1/store_format/spec.yaml`
- table: `campaign_features_level_1.store_format_v1`
- layer: features.level_1 · status: slice_versioned · time: slowly_changing_attribute · partition: None · grain: ['store_number'] · known_lag_days: 0
- input: legacy.store_dim (lookback 0, known_from 2025-10-22, read None..None)
- columns (9): financial_report_code STRING, DATE, STRING, BOOL, state_province_code STRING, STRING, store_number INT64, store_number_text STRING, STRING

## untyped_message_items@1

- spec: `tables/features/level_1/untyped_message_items/spec.yaml`
- table: `campaign_features_level_1.untyped_message_items_v1`
- layer: features.level_1 · status: slice_versioned · time: dated_snapshot · partition: None · grain: ['message_id'] · known_lag_days: 0
- input: legacy.cce_camp_send_spine_c0831_v3 (lookback 0, known_from 2026-08-31, read None..None)
- input: legacy.segr_campaign_info_v1 (lookback 0, known_from None, read None..None)
- input: legacy.cce_camp_text_labels_v3 (lookback 0, known_from None, read None..None)
- input: raw.crm_messages@1 (lookback 0, known_from None, read None..None)
- input: legacy.v_message_metadata_cp_adhoc (lookback 0, known_from 2026-11-05, read None..None)
- input: legacy.message_meta_data1 (lookback 0, known_from 2026-05-21, read None..None)
- columns (17): has_send_after_may_cutoff BOOL, has_send_after_august_cutoff BOOL, STRING, STRING, STRING, STRING, STRING, STRING, DATE, DATE, STRING, channel_count INT64, STRING, STRING, INT64, INT64, workfront_theme STRING

## brand_price_position@1

- spec: `tables/features/level_2/brand_price_position/spec.yaml`
- table: `campaign_features_level_2.brand_price_position_v1`
- layer: features.level_2 · status: slice_versioned · time: as_of_measure · partition: as_of_date · grain: ['channel', 'subcategory_id', 'brand_id', 'as_of_date'] · known_lag_days: 1
- input: features.level_1.item_price_state_weekly@1 (lookback 13, known_from None, read None..None)
- input: features.level_1.item_attributes@1 (lookback 0, known_from None, read None..None)
- columns (17): STRING, a, as_of_date, b, brand_items_priced, brand_median_price, brand_price_percentile_in_subcategory, brand_to_subcategory_median_ratio, brand_type, known_at, max_input_known_date, of, price_week_start, s, subcategory_median_price, t, w

## campaign_labels@2

- spec: `tables/features/level_2/campaign_labels_v2/spec.yaml`
- table: `campaign_features_level_2.campaign_labels_v2`
- layer: features.level_2 · status: slice_versioned · time: dated_snapshot · partition: as_of_date · grain: ['as_of_date', 'campaign_id', 'level', 'node_rank'] · known_lag_days: 0
- input: raw.campaign_setup_text@1 (lookback 0, known_from None, read None..None)
- input: features.level_1.category_hierarchy@1 (lookback 0, known_from None, read None..None)

## campaign_match_features@1

- spec: `tables/features/level_2/campaign_match_features_v1/spec.yaml`
- table: `campaign_features_level_2.campaign_match_features_v1`
- layer: features.level_2 · status: migrated_copy_only · time: as_of_measure · partition: window_month · grain: ['window_month', 'customer_id'] · known_lag_days: 0
- columns (125): ai_as_of DATE, INT64, ai_mean_prediction FLOAT64, INT64, ai_candidate_count INT64, ai_scheduled_message_count INT64, FLOAT64, ai_purchase_probability FLOAT64, ai_top_prediction FLOAT64, INT64, BOOL, STRING, BOOL, BOOL, TIMESTAMP, customer_basket_mission_code INT64, customer_channel_mix_code INT64, customer_digital_engagement_code INT64, customer_geographic_settlement_code INT64, customer_online_fulfillment_mode_code INT64, customer_shopping_frequency_code INT64, customer_spend_tier_code INT64, customer_trip_style_code INT64, customer_walmart_plus_membership_code INT64, customer_app_engagement_score FLOAT64, customer_features_as_of_date DATE, customer_crm_email_tier STRING, customer_crm_push_tier STRING, customer_crm_tier STRING, customer_days_since_app_use INT64, campaign_match_days_since_email_click INT64, campaign_match_days_since_email_open INT64, campaign_match_email_preference INT64, campaign_match_push_preference INT64, STRING, INT64, INT64, INT64, INT64, STRING, STRING, customer_id INT64, days_since_email_click INT64, days_since_email_open INT64, days_since_email_response INT64, INT64, INT64, days_since_push_response INT64, STRING, eligible_age_days INT64, eligible_load_date DATE, BOOL, is_email_opted_in BOOL, BOOL, email_click_days_90 INT64, email_clicks_90 INT64, email_open_days_90 INT64, email_opens_90 INT64, email_order_days_90 INT64, email_credited_response_days_last_90d INT64, email_send_messages_90 INT64, engagement_covered_days INT64, geographic_settlement_type STRING, BOOL, home_core_based_statistical_area STRING, STRING, home_zip_first_3_digits STRING, in_eligible_load BOOL, STRING, INT64, INT64, INT64, INT64, loaded_customer_account_count INT64, online_fulfillment_mode STRING, INT64, online_spend_share_last_3m FLOAT64, FLOAT64, INT64, FLOAT64, INT64, FLOAT64, overall_order_count_days_181_to_364_before INT64, overall_order_count_days_1_to_28_before INT64, overall_order_count_days_29_to_90_before INT64, overall_order_count_days_91_to_180_before INT64, persona_label_as_of DATE, STRING, INT64, BOOL, INT64, INT64, INT64, overall_push_response_days_last_90d INT64, push_send_messages_90 INT64, BOOL, reachable_channels STRING, is_reachable_by_email BOOL, is_reachable_by_push BOOL, overall_merchandise_spend_total_last_3m FLOAT64, FLOAT64, FLOAT64, FLOAT64, FLOAT64, FLOAT64, FLOAT64, STRING, FLOAT64, FLOAT64, spend_days_181_to_364_before_window FLOAT64, spend_days_1_to_28_before_window FLOAT64, spend_days_29_to_90_before_window FLOAT64, spend_days_91_to_180_before_window FLOAT64, STRING, INT64, FLOAT64, omnichannel_purchase_recency_days INT64, trailing_52_week_order_count INT64, FLOAT64, track_snap_date DATE, STRING, STRING, DATE, DATE, walmart_plus_membership STRING

## campaign_response_history_crep03_d90@2

- spec: `tables/features/level_2/campaign_response_history_crep03_d90_v2/spec.yaml`
- table: `campaign_features_level_2.campaign_response_history_crep03_d90_v2`
- layer: features.level_2 · status: migrated_copy_only · time: as_of_measure · partition: None · grain: ['customer_id'] · known_lag_days: 0
- columns (10): DATE, customer_bucket INT64, email_click_rate_prior_strength_before_clipping FLOAT64, email_click_rate_prior_mean FLOAT64, email_click_rate_prior_customer_count INT64, email_click_rate_prior_correlation_estimate FLOAT64, customer_id INT64, email_click_rate_with_90_day_decay FLOAT64, email_click_rate_with_decay_and_fitted_prior FLOAT64, plain_email_control_rate FLOAT64

## campaign_response_history_p1_day@2

- spec: `tables/features/level_2/campaign_response_history_p1_day_v2/spec.yaml`
- table: `campaign_features_level_2.campaign_response_history_p1_day_v2`
- layer: features.level_2 · status: migrated_copy_only · time: as_of_measure · partition: None · grain: ['customer_id', 'channel'] · known_lag_days: 0
- columns (29): DATE, customer_bucket INT64, STRING, click_last_180d INT64, click_last_30d INT64, click_last_365d INT64, click_last_7d INT64, click_last_90d INT64, overall_click_count_exponential_fade_14d FLOAT64, overall_click_count_exponential_fade_60d FLOAT64, customer_id INT64, INT64, INT64, INT64, open_last_180d INT64, open_last_30d INT64, open_last_365d INT64, open_last_7d INT64, open_last_90d INT64, open_count_fading_14d FLOAT64, open_count_fading_60d FLOAT64, send_days_last_90d INT64, overall_send_count_last_180d INT64, overall_send_count_last_30d INT64, overall_send_count_last_365d INT64, overall_send_count_last_7d INT64, overall_send_count_last_90d INT64, overall_send_count_fading_14d FLOAT64, overall_send_count_fading_60d FLOAT64

## campaign_response_history_p2_credit@2

- spec: `tables/features/level_2/campaign_response_history_p2_credit_v2/spec.yaml`
- table: `campaign_features_level_2.campaign_response_history_p2_credit_v2`
- layer: features.level_2 · status: migrated_copy_only · time: as_of_measure · partition: None · grain: ['customer_id', 'scope', 'level'] · known_lag_days: 0
- columns (17): DATE, customer_bucket INT64, customer_id INT64, INT64, overall_sales_amount_last_30d FLOAT64, overall_sales_amount_last_365d FLOAT64, overall_sales_amount_last_90d FLOAT64, STRING, order_last_30d INT64, order_last_365d INT64, order_last_90d INT64, credited_order_count_fading_14d FLOAT64, credited_order_count_fading_60d FLOAT64, STRING, visit_last_30d INT64, visit_last_365d INT64, visit_last_90d INT64

## campaign_response_history_p3_send@2

- spec: `tables/features/level_2/campaign_response_history_p3_send_v2/spec.yaml`
- table: `campaign_features_level_2.campaign_response_history_p3_send_v2`
- layer: features.level_2 · status: migrated_copy_only · time: as_of_measure · partition: None · grain: ['customer_id', 'channel'] · known_lag_days: 0
- columns (17): DATE, customer_bucket INT64, STRING, customer_id INT64, bounced_message_count INT64, click_count INT64, overall_click_count_last_90d INT64, converted_send_count INT64, delivered_count INT64, overall_delivered_count_last_90d INT64, opened_count INT64, campaign_open_count_last_90d INT64, campaign_send_count_by_channel INT64, unsubscribe_count INT64, visit_count INT64, BOOL, DATE

## campaign_response_history_p4_band@2

- spec: `tables/features/level_2/campaign_response_history_p4_band_v2/spec.yaml`
- table: `campaign_features_level_2.campaign_response_history_p4_band_v2`
- layer: features.level_2 · status: migrated_copy_only · time: as_of_measure · partition: None · grain: ['customer_id'] · known_lag_days: 0
- columns (14): DATE, BOOL, customer_bucket INT64, customer_id INT64, email_eligible BOOL, STRING, email_preference_indicator INT64, INT64, INT64, load_date DATE, INT64, INT64, INT64, INT64

## campaign_response_history@2

- spec: `tables/features/level_2/campaign_response_history_v2/spec.yaml`
- table: `campaign_features_level_2.campaign_response_history_v2`
- layer: features.level_2 · status: migrated_copy_only · time: as_of_measure · partition: None · grain: ['customer_id'] · known_lag_days: 0
- columns (140): DATE, BOOL, customer_bucket INT64, credited_browse_cart_recovery_days_since_order INT64, credited_browse_cart_recovery_sales_amount_last_365d FLOAT64, credited_browse_cart_recovery_order_count_last_30d INT64, credited_browse_cart_recovery_order_count_last_365d INT64, credited_browse_cart_recovery_order_count_last_90d INT64, credited_category_story_days_since_order INT64, credited_category_story_sales_amount_last_365d FLOAT64, credited_category_story_order_count_last_30d INT64, credited_category_story_order_count_last_365d INT64, credited_category_story_order_count_last_90d INT64, credited_email_days_since_order INT64, credited_email_sales_amount_last_30d FLOAT64, credited_email_sales_amount_last_365d FLOAT64, credited_email_sales_amount_last_90d FLOAT64, credited_email_order_count_last_30d INT64, credited_email_order_count_last_365d INT64, credited_email_order_count_last_90d INT64, credited_email_order_count_fading_14d FLOAT64, credited_email_order_count_fading_60d FLOAT64, credited_email_visit_count_last_30d INT64, credited_email_visit_count_last_365d INT64, credited_email_visit_count_last_90d INT64, credited_life_stage_days_since_order INT64, credited_life_stage_sales_amount_last_365d FLOAT64, credited_life_stage_order_count_last_30d INT64, credited_response_life_stage_orders_count_last_365d INT64, credited_response_life_stage_orders_count_last_90d INT64, credited_response_marketplace_days_since_order INT64, credited_response_marketplace_sales_amount_last_365d FLOAT64, credited_response_marketplace_orders_count_last_30d INT64, credited_response_marketplace_orders_count_last_365d INT64, credited_response_marketplace_orders_count_last_90d INT64, credited_response_membership_walmart_plus_days_since_order INT64, credited_response_membership_walmart_plus_sales_amount_last_365d FLOAT64, credited_response_membership_walmart_plus_orders_count_last_30d INT64, credited_response_membership_walmart_plus_orders_count_last_365d INT64, credited_response_membership_walmart_plus_orders_count_last_90d INT64, credited_response_onboarding_welcome_days_since_order INT64, credited_response_onboarding_welcome_sales_amount_last_365d FLOAT64, credited_response_onboarding_welcome_orders_count_last_30d INT64, credited_response_onboarding_welcome_orders_count_last_365d INT64, credited_response_onboarding_welcome_orders_count_last_90d INT64, credited_response_other_days_since_order INT64, credited_response_other_sales_amount_last_365d FLOAT64, credited_response_other_orders_count_last_30d INT64, credited_response_other_orders_count_last_365d INT64, credited_response_other_orders_count_last_90d INT64, credited_response_post_purchase_replenishment_days_since_order INT64, credited_response_post_purchase_replenishment_sales_amount_last_365d FLOAT64, credited_response_post_purchase_replenishment_orders_count_last_30d INT64, credited_response_post_purchase_replenishment_orders_count_last_365d INT64, credited_response_post_purchase_replenishment_orders_count_last_90d INT64, credited_response_push_days_since_order INT64, credited_response_push_sales_amount_last_30d FLOAT64, credited_response_push_sales_amount_last_365d FLOAT64, credited_response_push_sales_amount_last_90d FLOAT64, credited_response_push_orders_count_last_30d INT64, credited_response_push_orders_count_last_365d INT64, credited_response_push_orders_count_last_90d INT64, credited_response_push_orders_fading_count_14d FLOAT64, credited_response_push_orders_fading_count_60d FLOAT64, credited_response_push_visits_count_last_30d INT64, credited_response_push_visits_count_last_365d INT64, credited_response_push_visits_count_last_90d INT64, credited_response_seasonal_event_days_since_order INT64, seasonal_event_credited_sales_amount_last_365d FLOAT64, seasonal_event_credited_order_count_last_30d INT64, seasonal_event_credited_order_count_last_365d INT64, seasonal_event_credited_order_count_last_90d INT64, days_since_last_value_deals_credited_order INT64, value_deals_credited_sales_amount_last_365d FLOAT64, value_deals_credited_order_count_last_30d INT64, value_deals_credited_order_count_last_365d INT64, value_deals_credited_order_count_last_90d INT64, customer_id INT64, email_marketing_band INT64, overall_email_click_rate_smoothed_last_90d FLOAT64, email_click_trend FLOAT64, overall_email_click_count_last_180d INT64, overall_email_click_count_last_30d INT64, overall_email_click_count_last_365d INT64, overall_email_click_count_last_7d INT64, overall_email_click_count_last_90d INT64, overall_email_click_fading_count_14d FLOAT64, overall_email_click_fading_count_60d FLOAT64, days_since_last_email_click INT64, days_since_last_email_open INT64, days_since_last_email_send INT64, overall_email_open_count_last_180d INT64, overall_email_open_count_last_30d INT64, overall_email_open_count_last_365d INT64, overall_email_open_count_last_7d INT64, overall_email_open_count_last_90d INT64, overall_email_open_fading_count_14d FLOAT64, overall_email_open_fading_count_60d FLOAT64, overall_email_send_days_count_last_90d INT64, email_send_count_last_180d INT64, email_send_count_last_30d INT64, email_send_count_last_365d INT64, email_send_count_last_7d INT64, email_send_count_last_90d INT64, email_send_count_fade_14d FLOAT64, email_send_count_fade_60d FLOAT64, email_eligible BOOL, STRING, email_preference_indicator INT64, STRING, INT64, INT64, INT64, INT64, customer_email_bounce_count INT64, customer_email_click_count INT64, customer_email_click_count_last_90d INT64, customer_email_conversion_count INT64, customer_email_delivery_count INT64, customer_email_delivery_count_last_90d INT64, customer_email_open_count INT64, customer_email_open_count_last_90d INT64, customer_email_send_count_per_month INT64, customer_email_unsubscribe_count INT64, customer_email_visit_count INT64, has_customer_email_opens_without_clicks BOOL, customer_push_bounce_count INT64, customer_push_click_count INT64, customer_push_click_count_last_90d INT64, customer_push_conversion_count INT64, customer_push_delivery_count INT64, customer_push_delivery_count_last_90d INT64, customer_push_open_count INT64, customer_push_open_count_last_90d INT64, push_history_sends_per_month INT64, push_history_unsubscribe_count INT64, push_history_visit_count INT64, has_push_history_opens_without_clicks BOOL, INT64, INT64

## campaign_text_customer_features@3

- spec: `tables/features/level_2/campaign_text_customer_features_v3/spec.yaml`
- table: `campaign_features_level_2.campaign_text_customer_features_v3`
- layer: features.level_2 · status: migrated_copy_only · time: as_of_measure · partition: None · grain: ['customer_id'] · known_lag_days: 0
- columns (39): customer_bucket INT64, campaign_text_vector_component_00 FLOAT64, campaign_text_vector_component_01 FLOAT64, campaign_text_vector_component_02 FLOAT64, campaign_text_vector_component_03 FLOAT64, campaign_text_vector_component_04 FLOAT64, campaign_text_vector_component_05 FLOAT64, campaign_text_vector_component_06 FLOAT64, campaign_text_vector_component_07 FLOAT64, campaign_text_vector_component_08 FLOAT64, campaign_text_vector_component_09 FLOAT64, campaign_text_vector_component_10 FLOAT64, campaign_text_vector_component_11 FLOAT64, campaign_text_vector_component_12 FLOAT64, campaign_text_vector_component_13 FLOAT64, campaign_text_vector_component_14 FLOAT64, campaign_text_vector_component_15 FLOAT64, campaign_text_vector_component_16 FLOAT64, campaign_text_vector_component_17 FLOAT64, campaign_text_vector_component_18 FLOAT64, campaign_text_vector_component_19 FLOAT64, campaign_text_vector_component_20 FLOAT64, campaign_text_vector_component_21 FLOAT64, campaign_text_vector_component_22 FLOAT64, campaign_text_vector_component_23 FLOAT64, campaign_text_vector_component_24 FLOAT64, campaign_text_vector_component_25 FLOAT64, campaign_text_vector_component_26 FLOAT64, campaign_text_vector_component_27 FLOAT64, campaign_text_vector_component_28 FLOAT64, campaign_text_vector_component_29 FLOAT64, campaign_text_vector_component_30 FLOAT64, campaign_text_vector_component_31 FLOAT64, customer_id INT64, INT64, campaign_send_count_with_text_vectors INT64, FLOAT64, DATE, DATE

## category_transition_shares@1

- spec: `tables/features/level_2/category_transition_shares/spec.yaml`
- table: `campaign_features_level_2.category_transition_shares_v1`
- layer: features.level_2 · status: migrated_copy_only · time: as_of_measure · partition: None · grain: ['channel', 'source_category', 'destination_category'] · known_lag_days: 0

## customer_data_store_history@2

- spec: `tables/features/level_2/customer_data_store_history_v2/spec.yaml`
- table: `campaign_features_level_2.customer_data_store_history_v2`
- layer: features.level_2 · status: migrated_copy_only · time: as_of_measure · partition: None · grain: ['customer_bucket', 'customer_id', 'cut_date'] · known_lag_days: 0
- columns (65): customer_bucket INT64, customer_id INT64, DATE, has_pre_cut_id_map BOOL, overall_app_session_days_last_30d INT64, overall_app_session_days_last_365d INT64, overall_app_session_days_last_90d INT64, overall_app_session_day_share_last_365d FLOAT64, overall_session_count_last_90d INT64, overall_session_days_last_30d INT64, overall_session_days_last_365d INT64, overall_session_days_last_90d INT64, days_since_last_session INT64, session_map_version STRING, session_missing_reason STRING, overall_browse_active_week_count_last_52w INT64, overall_browse_app_active_week_count_last_52w INT64, trailing_52_week_browse_recency_days INT64, trailing_52_week_browse_session_count INT64, has_trailing_52_week_row_this_year BOOL, has_trailing_52_week_row_one_year_ago BOOL, trailing_52_week_missing_reason STRING, trailing_52_week_snapshot_count_two_years INT64, trailing_52_week_online_sales_amount_consumables_this_year FLOAT64, trailing_52_week_online_sales_amount_consumables_one_year_ago FLOAT64, trailing_52_week_online_sales_amount_consumables_two_years_ago FLOAT64, trailing_52_week_online_sales_amount_fashion_this_year FLOAT64, trailing_52_week_online_sales_amount_fashion_one_year_ago FLOAT64, trailing_52_week_online_sales_amount_fashion_two_years_ago FLOAT64, trailing_52_week_online_sales_amount_food_this_year FLOAT64, trailing_52_week_online_sales_amount_food_one_year_ago FLOAT64, trailing_52_week_online_sales_amount_food_two_years_ago FLOAT64, trailing_52_week_online_sales_amount_general_merchandise_this_year FLOAT64, trailing_52_week_online_sales_amount_general_merchandise_one_year_ago FLOAT64, trailing_52_week_online_sales_amount_general_merchandise_two_years_ago FLOAT64, online_non_health_sales_amount_period_0_last_52w FLOAT64, trailing_52_week_online_health_free_sales_amount_1_year_ago FLOAT64, trailing_52_week_online_health_free_sales_amount_2_years_ago FLOAT64, trailing_52_week_online_health_free_sales_amount_year_over_year_ratio FLOAT64, trailing_52_week_scheduled_delivery_active_week_count INT64, trailing_52_week_scheduled_delivery_recency_days INT64, trailing_52_week_snapshot_end_date DATE, trailing_52_week_snapshot_version_date DATE, trailing_52_week_store_consumables_sales_amount_this_year FLOAT64, trailing_52_week_store_consumables_sales_amount_1_year_ago FLOAT64, trailing_52_week_store_consumables_sales_amount_2_years_ago FLOAT64, trailing_52_week_store_fashion_sales_amount_this_year FLOAT64, trailing_52_week_store_fashion_sales_amount_1_year_ago FLOAT64, trailing_52_week_store_fashion_sales_amount_2_years_ago FLOAT64, trailing_52_week_store_food_sales_amount_this_year FLOAT64, trailing_52_week_store_food_sales_amount_1_year_ago FLOAT64, trailing_52_week_store_food_sales_amount_2_years_ago FLOAT64, trailing_52_week_store_general_merchandise_sales_amount_this_year FLOAT64, trailing_52_week_store_general_merchandise_sales_amount_1_year_ago FLOAT64, store_general_merchandise_sales_amount_last_52w_2y_ago FLOAT64, store_health_free_sales_amount_last_52w FLOAT64, store_health_free_sales_amount_last_52w_1y_ago FLOAT64, store_health_free_sales_amount_last_52w_2y_ago FLOAT64, store_health_free_sales_amount_year_over_year_ratio FLOAT64, walmart_plus_cancel_count_last_2y INT64, walmart_plus_cancel_count_last_365d INT64, walmart_plus_cancel_ever_flag BOOL, walmart_plus_cancel_source_last_date DATE, walmart_plus_days_since_last_cancel INT64, walmart_plus_missing_reason STRING

## customer_data_store_joined@1

- spec: `tables/features/level_2/customer_data_store_joined_v1/spec.yaml`
- table: `campaign_features_level_2.customer_data_store_joined_v1`
- layer: features.level_2 · status: migrated_copy_only · time: as_of_measure · partition: None · grain: ['customer_bucket', 'customer_id', 'cut_date'] · known_lag_days: 0
- columns (89): average_product_availability_rating FLOAT64, customer_bucket INT64, customer_id INT64, DATE, has_zip_change_last_1y INT64, BOOL, has_pre_cut_id_map BOOL, BOOL, preferred_store_traceable_share FLOAT64, preferred_store_traceable_share_null_reason STRING, overall_app_session_days_last_30d INT64, overall_app_session_days_last_365d INT64, overall_app_session_days_last_90d INT64, overall_app_session_day_share_last_365d FLOAT64, overall_session_count_last_90d INT64, overall_session_days_last_30d INT64, overall_session_days_last_365d INT64, overall_session_days_last_90d INT64, days_since_last_session INT64, session_map_version STRING, session_missing_reason STRING, competitor_store_data_null_reason STRING, store_competitor_openings_within_5_miles_count_last_12m INT64, store_competitor_openings_within_5_miles_count_last_6m INT64, store_customer_experience_days_since_last_week INT64, store_days_since_competitor_open_within_5_miles INT64, INT64, FLOAT64, STRING, store_main_location_trip_share_last_12m FLOAT64, store_net_promoter_score_last_12w FLOAT64, store_net_promoter_score_change_12w_vs_52w FLOAT64, store_net_promoter_score_last_52w FLOAT64, store_net_promoter_score_response_count_last_12w INT64, store_remodel_completion_count_last_6m INT64, STRING, store_remodels_open_as_of_cutoff_count INT64, store_remodel_start_count_last_6m INT64, STRING, overall_browse_active_week_count_last_52w INT64, overall_browse_app_active_week_count_last_52w INT64, trailing_52_week_browse_recency_days INT64, trailing_52_week_browse_session_count INT64, has_trailing_52_week_row_this_year BOOL, has_trailing_52_week_row_one_year_ago BOOL, trailing_52_week_missing_reason STRING, trailing_52_week_snapshot_count_two_years INT64, trailing_52_week_online_sales_amount_consumables_this_year FLOAT64, trailing_52_week_online_sales_amount_consumables_one_year_ago FLOAT64, trailing_52_week_online_sales_amount_consumables_two_years_ago FLOAT64, trailing_52_week_online_sales_amount_fashion_this_year FLOAT64, trailing_52_week_online_sales_amount_fashion_one_year_ago FLOAT64, trailing_52_week_online_sales_amount_fashion_two_years_ago FLOAT64, trailing_52_week_online_sales_amount_food_this_year FLOAT64, trailing_52_week_online_sales_amount_food_one_year_ago FLOAT64, trailing_52_week_online_sales_amount_food_two_years_ago FLOAT64, trailing_52_week_online_sales_amount_general_merchandise_this_year FLOAT64, trailing_52_week_online_sales_amount_general_merchandise_one_year_ago FLOAT64, trailing_52_week_online_sales_amount_general_merchandise_two_years_ago FLOAT64, online_non_health_sales_amount_period_0_last_52w FLOAT64, trailing_52_week_online_health_free_sales_amount_1_year_ago FLOAT64, trailing_52_week_online_health_free_sales_amount_2_years_ago FLOAT64, trailing_52_week_online_health_free_sales_amount_year_over_year_ratio FLOAT64, trailing_52_week_scheduled_delivery_active_week_count INT64, trailing_52_week_scheduled_delivery_recency_days INT64, trailing_52_week_snapshot_end_date DATE, trailing_52_week_snapshot_version_date DATE, trailing_52_week_store_consumables_sales_amount_this_year FLOAT64, trailing_52_week_store_consumables_sales_amount_1_year_ago FLOAT64, trailing_52_week_store_consumables_sales_amount_2_years_ago FLOAT64, trailing_52_week_store_fashion_sales_amount_this_year FLOAT64, trailing_52_week_store_fashion_sales_amount_1_year_ago FLOAT64, trailing_52_week_store_fashion_sales_amount_2_years_ago FLOAT64, trailing_52_week_store_food_sales_amount_this_year FLOAT64, trailing_52_week_store_food_sales_amount_1_year_ago FLOAT64, trailing_52_week_store_food_sales_amount_2_years_ago FLOAT64, trailing_52_week_store_general_merchandise_sales_amount_this_year FLOAT64, trailing_52_week_store_general_merchandise_sales_amount_1_year_ago FLOAT64, store_general_merchandise_sales_amount_last_52w_2y_ago FLOAT64, store_health_free_sales_amount_last_52w FLOAT64, store_health_free_sales_amount_last_52w_1y_ago FLOAT64, store_health_free_sales_amount_last_52w_2y_ago FLOAT64, store_health_free_sales_amount_year_over_year_ratio FLOAT64, walmart_plus_cancel_count_last_2y INT64, walmart_plus_cancel_count_last_365d INT64, walmart_plus_cancel_ever_flag BOOL, walmart_plus_cancel_source_last_date DATE, walmart_plus_days_since_last_cancel INT64, walmart_plus_missing_reason STRING

## customer_data_store_joined@2

- spec: `tables/features/level_2/customer_data_store_joined_v2/spec.yaml`
- table: `campaign_features_level_2.customer_data_store_joined_v2`
- layer: features.level_2 · status: migrated_copy_only · time: as_of_measure · partition: None · grain: ['customer_bucket', 'customer_id', 'cut_date'] · known_lag_days: 0
- columns (89): average_product_availability_rating FLOAT64, customer_bucket INT64, customer_id INT64, DATE, has_zip_change_last_1y INT64, BOOL, has_pre_cut_id_map BOOL, BOOL, preferred_store_traceable_share FLOAT64, preferred_store_traceable_share_null_reason STRING, overall_app_session_days_last_30d INT64, overall_app_session_days_last_365d INT64, overall_app_session_days_last_90d INT64, overall_app_session_day_share_last_365d FLOAT64, overall_session_count_last_90d INT64, overall_session_days_last_30d INT64, overall_session_days_last_365d INT64, overall_session_days_last_90d INT64, days_since_last_session INT64, session_map_version STRING, session_missing_reason STRING, competitor_store_data_null_reason STRING, store_competitor_openings_within_5_miles_count_last_12m INT64, store_competitor_openings_within_5_miles_count_last_6m INT64, store_customer_experience_days_since_last_week INT64, store_days_since_competitor_open_within_5_miles INT64, INT64, FLOAT64, STRING, store_main_location_trip_share_last_12m FLOAT64, store_net_promoter_score_last_12w FLOAT64, store_net_promoter_score_change_12w_vs_52w FLOAT64, store_net_promoter_score_last_52w FLOAT64, store_net_promoter_score_response_count_last_12w INT64, store_remodel_completion_count_last_6m INT64, STRING, store_remodels_open_as_of_cutoff_count INT64, store_remodel_start_count_last_6m INT64, STRING, overall_browse_active_week_count_last_52w INT64, overall_browse_app_active_week_count_last_52w INT64, trailing_52_week_browse_recency_days INT64, trailing_52_week_browse_session_count INT64, has_trailing_52_week_row_this_year BOOL, has_trailing_52_week_row_one_year_ago BOOL, trailing_52_week_missing_reason STRING, trailing_52_week_snapshot_count_two_years INT64, trailing_52_week_online_sales_amount_consumables_this_year FLOAT64, trailing_52_week_online_sales_amount_consumables_one_year_ago FLOAT64, trailing_52_week_online_sales_amount_consumables_two_years_ago FLOAT64, trailing_52_week_online_sales_amount_fashion_this_year FLOAT64, trailing_52_week_online_sales_amount_fashion_one_year_ago FLOAT64, trailing_52_week_online_sales_amount_fashion_two_years_ago FLOAT64, trailing_52_week_online_sales_amount_food_this_year FLOAT64, trailing_52_week_online_sales_amount_food_one_year_ago FLOAT64, trailing_52_week_online_sales_amount_food_two_years_ago FLOAT64, trailing_52_week_online_sales_amount_general_merchandise_this_year FLOAT64, trailing_52_week_online_sales_amount_general_merchandise_one_year_ago FLOAT64, trailing_52_week_online_sales_amount_general_merchandise_two_years_ago FLOAT64, online_non_health_sales_amount_period_0_last_52w FLOAT64, trailing_52_week_online_health_free_sales_amount_1_year_ago FLOAT64, trailing_52_week_online_health_free_sales_amount_2_years_ago FLOAT64, trailing_52_week_online_health_free_sales_amount_year_over_year_ratio FLOAT64, trailing_52_week_scheduled_delivery_active_week_count INT64, trailing_52_week_scheduled_delivery_recency_days INT64, trailing_52_week_snapshot_end_date DATE, trailing_52_week_snapshot_version_date DATE, trailing_52_week_store_consumables_sales_amount_this_year FLOAT64, trailing_52_week_store_consumables_sales_amount_1_year_ago FLOAT64, trailing_52_week_store_consumables_sales_amount_2_years_ago FLOAT64, trailing_52_week_store_fashion_sales_amount_this_year FLOAT64, trailing_52_week_store_fashion_sales_amount_1_year_ago FLOAT64, trailing_52_week_store_fashion_sales_amount_2_years_ago FLOAT64, trailing_52_week_store_food_sales_amount_this_year FLOAT64, trailing_52_week_store_food_sales_amount_1_year_ago FLOAT64, trailing_52_week_store_food_sales_amount_2_years_ago FLOAT64, trailing_52_week_store_general_merchandise_sales_amount_this_year FLOAT64, trailing_52_week_store_general_merchandise_sales_amount_1_year_ago FLOAT64, store_general_merchandise_sales_amount_last_52w_2y_ago FLOAT64, store_health_free_sales_amount_last_52w FLOAT64, store_health_free_sales_amount_last_52w_1y_ago FLOAT64, store_health_free_sales_amount_last_52w_2y_ago FLOAT64, store_health_free_sales_amount_year_over_year_ratio FLOAT64, walmart_plus_cancel_count_last_2y INT64, walmart_plus_cancel_count_last_365d INT64, walmart_plus_cancel_ever_flag BOOL, walmart_plus_cancel_source_last_date DATE, walmart_plus_days_since_last_cancel INT64, walmart_plus_missing_reason STRING

## customer_data_store_scores@1

- spec: `tables/features/level_2/customer_data_store_scores_v1/spec.yaml`
- table: `campaign_features_level_2.customer_data_store_scores_v1`
- layer: features.level_2 · status: migrated_copy_only · time: as_of_measure · partition: None · grain: ['customer_bucket', 'customer_id', 'cut_date'] · known_lag_days: 0
- columns (22): customer_bucket INT64, snapshot_date DATE, customer_data_5y_predicted_online_sales_amount_period_0 FLOAT64, customer_data_5y_predicted_store_sales_amount_period_0 FLOAT64, customer_data_5y_predicted_online_sales_amount_period_1 FLOAT64, customer_data_5y_predicted_store_sales_amount_period_1 FLOAT64, customer_data_app_engagement_propensity_score FLOAT64, customer_data_fast_delivery_propensity_score FLOAT64, customer_data_online_general_merchandise_propensity_score FLOAT64, online_purchase_propensity_score FLOAT64, customer_data_pickup_and_delivery_propensity_score FLOAT64, scheduled_delivery_propensity_score FLOAT64, scheduled_pickup_propensity_score FLOAT64, customer_data_paid_walmart_plus_propensity_score FLOAT64, customer_data_snapshot_predicted_online_sales_amount FLOAT64, customer_data_snapshot_predicted_store_sales_amount FLOAT64, customer_id INT64, DATE, BOOL, STRING, spend_snapshot_end_date DATE, spend_snapshot_version_date DATE

## customer_data_store_store@2

- spec: `tables/features/level_2/customer_data_store_store_v2/spec.yaml`
- table: `campaign_features_level_2.customer_data_store_store_v2`
- layer: features.level_2 · status: slice_versioned · time: as_of_measure · partition: as_of_date · grain: ['customer_id', 'as_of_date'] · known_lag_days: 1
- input: raw.store_order_lines_health_free@1 (lookback 365, known_from 2026-08-31, read None..None)
- columns (50): average_product_availability_rating FLOAT64, customer_bucket INT64, customer_id INT64, DATE, has_zip_change_last_1y INT64, BOOL, preferred_store_traceable_share FLOAT64, preferred_store_traceable_share_null_reason STRING, competitor_store_data_null_reason STRING, store_competitor_openings_within_5_miles_count_last_12m INT64, store_competitor_openings_within_5_miles_count_last_6m INT64, store_customer_experience_days_since_last_week INT64, store_days_since_competitor_open_within_5_miles INT64, INT64, FLOAT64, store_main_location_trip_share_last_12m FLOAT64, store_net_promoter_score_last_12w FLOAT64, store_net_promoter_score_change_12w_vs_52w FLOAT64, store_net_promoter_score_last_52w FLOAT64, store_net_promoter_score_response_count_last_12w INT64, store_remodel_completion_count_last_6m INT64, STRING, store_remodels_open_as_of_cutoff_count INT64, store_remodel_start_count_last_6m INT64, STRING, average_product_availability_rating FLOAT64, customer_bucket INT64, customer_id INT64, DATE, has_zip_change_last_1y INT64, BOOL, preferred_store_traceable_share FLOAT64, preferred_store_traceable_share_null_reason STRING, competitor_store_data_null_reason STRING, store_competitor_openings_within_5_miles_count_last_12m INT64, store_competitor_openings_within_5_miles_count_last_6m INT64, store_customer_experience_days_since_last_week INT64, store_days_since_competitor_open_within_5_miles INT64, INT64, FLOAT64, store_main_location_trip_share_last_12m FLOAT64, store_net_promoter_score_last_12w FLOAT64, store_net_promoter_score_change_12w_vs_52w FLOAT64, store_net_promoter_score_last_52w FLOAT64, store_net_promoter_score_response_count_last_12w INT64, store_remodel_completion_count_last_6m INT64, STRING, store_remodels_open_as_of_cutoff_count INT64, store_remodel_start_count_last_6m INT64, STRING

## customer_item_profile_receiver@1

- spec: `tables/features/level_2/customer_item_profile_receiver/spec.yaml`
- table: `campaign_features_level_2.customer_item_profile_receiver_v1`
- layer: features.level_2 · status: migrated_copy_only · time: as_of_measure · partition: None · grain: ['customer_bucket', 'customer_id'] · known_lag_days: 0

## customer_journey_calendar_season@1

- spec: `tables/features/level_2/customer_journey/calendar_season/spec.yaml`
- table: `campaign_features_level_2.customer_journey_calendar_season_v1`
- layer: features.level_2 · status: slice_versioned · time: as_of_measure · partition: as_of_date · grain: ['customer_id', 'as_of_date', 'window_end', 'window_days', 'window_kind'] · known_lag_days: 1
- input: raw.purchase_lines_health_free@1 (lookback 31, known_from None, read 2024-06-01..2026-08-31)
- columns (136): BOOL, FLOAT64, INT64, STRING, a, active_days, as_of_date, b, c, calendar_rules_version, coverage_reason, coverage_status, covered_days, cutoff_in_back_to_school_window, cutoff_in_deals_event, cutoff_in_holiday_window, cutoff_in_snap_window, cutoff_month_day, cutoff_number, cutoff_weekday, cutoff_year, cutoff_year_position_cos, cutoff_year_position_sin, d, day_number, days_since, days_since_black_friday, days_since_christmas_day, days_since_christmas_eve, days_since_cyber_monday, days_since_easter, days_since_fathers_day, days_since_halloween, days_since_july_4, days_since_labor_day, days_since_last_holiday, days_since_memorial_day, days_since_mothers_day, days_since_new_years_day, days_since_new_years_eve, days_since_thanksgiving, days_since_valentines_day, days_to, days_to_black_friday, days_to_christmas_day, days_to_christmas_eve, days_to_cyber_monday, days_to_easter, days_to_fathers_day, days_to_halloween, days_to_july_4, days_to_labor_day, days_to_memorial_day, days_to_mothers_day, days_to_new_years_day, days_to_new_years_eve, days_to_next_deals_event, days_to_next_holiday, days_to_next_major_holiday, days_to_payday, days_to_super_bowl, days_to_thanksgiving, days_to_valentines_day, e, easter_day, f, first_dec, first_feb, first_jan, first_jul, first_jun, first_may, first_nov, first_sep, g, h, habit_active_days, habit_snap_window_trip_share, habit_store_hours_trip_share, habit_trip_share_friday, habit_trip_share_monday, habit_trip_share_saturday, habit_trip_share_sunday, habit_trip_share_thursday, habit_trip_share_tuesday, habit_trip_share_wednesday, habit_trips, habit_weekend_spend_share, habit_weekend_trip_share, holiday_id, i, in_window, is_major, is_payday_week, k, l, last_days, last_holiday_id, last_may, last_source_day, m, max_input_known_date, n, next_days, next_holiday_id, next_major_days, next_major_holiday_id, seasonal_scope_index, snap_window_x_ebt_share, spend, start_number, start_weekday, trips, trips_friday, trips_monday, trips_saturday, trips_sunday, trips_thursday, trips_tuesday, trips_wednesday, unbound_calendar_note, unbound_calendar_status, weekday, weekend_spend, weekend_trips, window_days, window_end, window_holiday_count, window_kind, window_month, window_quarter, window_start, window_weekend_days, y, year_start_number, yy

## customer_journey_campaign_context@1

- spec: `tables/features/level_2/customer_journey/campaign_context/spec.yaml`
- table: `campaign_features_level_2.customer_journey_campaign_context_v1`
- layer: features.level_2 · status: slice_versioned · time: as_of_measure · partition: as_of_date · grain: ['customer_id', 'window_end', 'window_days', 'window_kind'] · known_lag_days: 1
- input: raw.campaign_send_history@4 (lookback 31, known_from 2026-08-31, read None..None)
- input: features.level_1.daily_customer_order_days@4 (lookback 31, known_from None, read None..None)
- columns (33): INT64, STRING, as_of_date, c, coverage_reason, coverage_status, covered_days, d, deals_messages_count, delivery_messages_count, department_messages_count, email_distinct_messages_count, first_day, last_day, max_input_known_date, messages_all, messages_email, messages_push, n, no_data_measures, o, other_messages_count, overall_distinct_messages_count, p, push_distinct_messages_count, push_message_share, s, w, walmart_plus_messages_count, window_days, window_end, window_kind, window_start

## customer_journey_category_affinity@1

- spec: `tables/features/level_2/customer_journey/category_affinity/spec.yaml`
- table: `campaign_features_level_2.customer_journey_category_affinity_v1`
- layer: features.level_2 · status: slice_versioned · time: as_of_measure · partition: as_of_date · grain: ['customer_id', 'as_of_date', 'window_end', 'window_days', 'window_kind'] · known_lag_days: 1
- input: features.level_1.daily_customer_category_activity@2 (lookback 31, known_from None, read None..None)
- columns (93): FLOAT64, INT64, a, as_of_date, b, brand_nodes_distinct, browse_cart_adds_count, browse_id_map_pre_freeze, browse_nodes_distinct, browse_page_views_count, browse_searches_count, browse_without_purchase_nodes_share, c, category_level_spend, category_named_spend, category_nodes_distinct, category_spend_entropy, category_top1_spend, category_top1_spend_share, category_top3_spend, category_top3_spend_share, category_top_node_days_since_last_purchase, category_top_node_last_buy_day, category_unmapped_spend_share, consumables_business_unit_spend_total, coverage_reason, coverage_status, covered_days, department_level_spend, department_named_spend, department_nodes_distinct, department_spend_entropy, department_top1_spend, department_top1_spend_share, department_top1_spend_share_trend, department_top3_spend, department_top3_spend_share, department_top_node_days_since_last_purchase, department_top_node_last_buy_day, department_unmapped_spend_share, food_business_unit_spend_total, hardlines_business_unit_spend_total, health_business_unit_spend_total, health_spend_share, health_spend_total, is_ok, l, last_buy_day, last_input_day, level_spend, level_total, max_input_known_date, named_spend, named_total, nodes_distinct, orders_count, other_business_unit_spend_total, overall_orders_count, overall_spend_total, overall_units_total, private_label_spend_share, spend, spend_entropy, spend_rank, spend_total, style_business_unit_spend_total, subcategory_level_spend, subcategory_named_spend, subcategory_nodes_distinct, subcategory_spend_entropy, subcategory_top1_spend, subcategory_top1_spend_share, subcategory_top3_spend, subcategory_top3_spend_share, subcategory_top_node_days_since_last_purchase, subcategory_top_node_last_buy_day, subcategory_unmapped_spend_share, super_department_nodes_distinct, super_department_spend_entropy, super_department_top1_spend_share, super_department_top3_spend_share, super_department_top_node_days_since_last_purchase, super_department_unmapped_spend_share, t, top1_spend, top3_spend, top_node_last_buy_day, units_total, w, window_days, window_end, window_kind, window_start

## customer_journey_deals@1

- spec: `tables/features/level_2/customer_journey/deals/spec.yaml`
- table: `campaign_features_level_2.customer_journey_deals_v1`
- layer: features.level_2 · status: slice_versioned · time: as_of_measure · partition: as_of_date · grain: ['customer_id', 'as_of_date', 'window_end', 'window_days', 'window_kind'] · known_lag_days: 1
- input: raw.purchase_lines_health_free@1 (lookback 31, known_from None, read 2024-06-01..2026-08-31)
- input: features.level_1.item_price_state_weekly@1 (lookback 37, known_from None, read None..None)
- columns (74): FLOAT64, STRING, actual_deal_depth, actual_deal_dollar_share, actual_deal_line_share, actual_deal_line_share_online, actual_deal_line_share_store, actual_deal_mix_lift, actual_deal_note, actual_deal_order_share, actual_deal_status, actual_unknown_dollar_share, actual_unknown_line_share, as_of_date, c, campaign_mapped_order_share, channel, clearance_line_share, coverage_reason, coverage_status, covered_days, d, known_at, known_lines_online, known_lines_store, known_trips, l, last_input_day, last_known_at, last_source_day, m, max_input_known_date, price_drop, promo_code_order_share, proxy_deal_depth, proxy_deal_dollar_share, proxy_deal_line_share, proxy_deal_line_share_online, proxy_deal_line_share_store, proxy_deal_mix_lift, proxy_deal_mix_lift_note, proxy_deal_mix_lift_status, proxy_deal_order_share, proxy_known_lines_online, proxy_known_lines_store, proxy_method, proxy_qualifying_lines, proxy_reduced_lines, proxy_regular_lines, proxy_state, proxy_unknown_dollar_share, proxy_unknown_line_share, proxy_unknown_lines, qualifying_lines, reduced_drop_weighted, reduced_lines, reduced_lines_online, reduced_lines_store, reduced_spend, reduced_trips, regular_lines, regular_spend, rollback_line_share, t, total_spend, trips, unknown_lines, unknown_spend, w, week_start, window_days, window_end, window_kind, window_start

## customer_journey_fit_statistics@1

- spec: `tables/features/level_2/customer_journey/fit_statistics/spec.yaml`
- table: `campaign_features_level_2.customer_journey_fit_statistics_v1`
- layer: features.level_2 · status: slice_versioned · time: dated_snapshot · partition: as_of_date · grain: ['as_of_date'] · known_lag_days: 0
- input: features.level_2.customer_journey_monthly_matrix@1 (lookback 335, known_from None, read None..None)
- columns (1): as_of_date

## customer_journey_journey_behavior@1

- spec: `tables/features/level_2/customer_journey/journey_behavior/spec.yaml`
- table: `campaign_features_level_2.customer_journey_journey_behavior_v1`
- layer: features.level_2 · status: slice_versioned · time: as_of_measure · partition: as_of_date · grain: ['customer_id', 'as_of_date', 'window_end', 'window_days', 'window_kind'] · known_lag_days: 1
- input: raw.purchase_lines_with_health@1 (lookback 31, known_from None, read None..None)
- input: features.level_1.daily_customer_category_activity@2 (lookback 31, known_from None, read None..None)
- columns (116): FLOAT64, a, as_of_date, b, buy_days, c, coverage_reason, coverage_status, covered_days, d, day, deals_depth, deals_dollar_share, deals_line_share, deals_mix_lift, deals_online_share, deals_order_share, deals_store_share, deals_unknown_share, department_distinct_count, department_id, department_items, department_named_spend, department_repeat_items, department_spend, department_top1_spend, first_order_day, g, gap_days, i, is_ok, is_order_line, is_weekend, item_line_count, item_spend, item_spend_total, items_distinct, k, l, last_input_day, last_order_day, m, max_input_known_date, max_trip_quantity, median_gap_days, named_spend, named_total, nodes_distinct, orders_count, plain, popularity_brand_concentration, popularity_brand_loyalty, popularity_long_tail_spend_share, popularity_newly_seen_spend_share, popularity_top_10pct_spend_share, popularity_top_1pct_spend_share, popularity_trend, popularity_weighted_percentile, previous_day, price_middle_share, price_premium_share, price_private_label_share, price_trade_down, price_trade_up, price_unit_price_variation, price_value_share, price_variation, price_weighted_percentile, repeat_items, repeat_median_gap_days, repeat_new_item_share, repeat_same_item_rate, repeat_spend, repeat_spend_share, repeat_spend_share_12m, repeat_stock_up_spend_share, repeat_top_department_rate, repeat_trend, s, spend, spend_entropy, spend_rank, stock_up_spend, subcategory_department_distinct_count, subcategory_distinct_count, subcategory_drift_3m, subcategory_named_spend, subcategory_new_share, subcategory_spend_entropy, subcategory_top1_spend, subcategory_top1_spend_share, subcategory_top3_spend, subcategory_top3_spend_share, subcategory_top_department_spend_share, t, time_daypart_share, time_days_since_last_order, time_first_order_day_of_month, time_orders_count, time_prior_year_ratio, time_snap_window_share, time_trend_3m_vs_12m, time_weekend_order_share, top1_spend, top3_spend, trip_quantity, unit_price_mean, unit_price_stddev, varied_spend, w, weekend_orders, weighted_variation, window_days, window_end, window_kind, window_start

## customer_journey_last_year@1

- spec: `tables/features/level_2/customer_journey/last_year/spec.yaml`
- table: `campaign_features_level_2.customer_journey_last_year_v1`
- layer: features.level_2 · status: slice_versioned · time: as_of_measure · partition: as_of_date · grain: ['customer_id', 'as_of_date', 'window_end', 'window_days', 'window_kind'] · known_lag_days: 1
- input: raw.purchase_lines_health_free@1 (lookback 396, known_from None, read 2024-06-01..2026-08-31)
- columns (64): FLOAT64, INT64, STRING, as_of_date, c, coverage_reason, coverage_status, covered_days, current_covered_days, current_month_covered_days, current_month_spend, current_month_trips, current_ok, current_spend, current_trips, d, has_last_year_history, last_source_day, last_year_deal_note, last_year_deal_status, last_year_next_14d_order_days, last_year_next_14d_spend, last_year_next_14d_trips, last_year_next_30d_campaign_responses, last_year_next_30d_covered_days, last_year_next_30d_deal_spend, last_year_next_30d_order_days, last_year_next_30d_spend, last_year_next_30d_trips, last_year_response_note, last_year_response_status, last_year_same_month_order_days, last_year_same_month_spend, last_year_same_month_trips, max_input_known_date, next14_covered_days, next14_ok, next14_order_days, next14_spend, next14_to, next14_trips, next30_covered_days, next30_ok, next30_order_days, next30_spend, next30_to, next30_trips, s, same_covered_days, same_from, same_ok, same_order_days, same_spend, same_to, same_trips, spend, t, trips, window_days, window_end, window_kind, window_start, year_over_year_spend_ratio, year_over_year_trips_ratio

## customer_journey_membership@1

- spec: `tables/features/level_2/customer_journey/membership/spec.yaml`
- table: `campaign_features_level_2.customer_journey_membership_v1`
- layer: features.level_2 · status: slice_versioned · time: as_of_measure · partition: as_of_date · grain: ['customer_id', 'as_of_date', 'window_end', 'window_days', 'window_kind'] · known_lag_days: 1
- input: features.level_1.daily_customer_activity_with_health@1 (lookback 365, known_from None, read 2025-03-01..None)
- input: raw.online_fulfilment_lines_with_health@1 (lookback 365, known_from None, read 2025-09-01..None)
- columns (84): FLOAT64, STRING, a, as_of_date, b, built_day, c, coverage_reason, coverage_status, covered_days, d, days_since_first_plus_paid_order_in_window, days_since_last_plus_paid_order, days_since_last_scheduled_delivery, delivery_fee_order_count_last_365d, express_delivery_order_count_in_month, express_fee_amount_last_365d, express_in_month, first_built_day, first_paid_date, history_built_days, history_complete, history_covered_days, history_start, household_plus_paid_flag, input_versions, is_express_delivery, is_scheduled_delivery, last_activity_day, last_built_day, last_order_key, last_order_status, last_paid_date, last_scheduled_date, latest_built_day, max_input_known_date, month_built_days, month_complete, month_start, near_free_delivery_line_basket_share_last_365d, no_data_measures, no_data_reason, o, online_order_count_in_month, online_order_count_last_365d, order_date, orders_365d, orders_in_month, p, paid_365d, paid_in_month, plus_benefit_use_count, plus_cancel_count, plus_cancel_voluntary_share, plus_days_since_cancel, plus_discount_plan_flag, plus_eligible_flag, plus_paid_order_count_in_month, plus_paid_order_count_last_365d, plus_paid_order_share_in_month, plus_paid_start_count, plus_plan_tenure_days, plus_propensity_score, plus_rank, plus_rejoin_flag, plus_status_at_last_order, plus_status_unknown_order_count_in_month, plus_tenure_days, plus_trial_order_count_in_month, plus_trial_order_count_last_365d, plus_trial_start_count, scheduled_365d, scheduled_delivery_order_count_in_month, scheduled_delivery_order_count_last_365d, scheduled_in_month, slot_fee_amount_last_365d, t, trial_365d, trial_in_month, unknown_in_month, w, window_days, window_end, window_kind

## customer_journey_monthly@1

- spec: `tables/features/level_2/customer_journey/monthly/spec.yaml`
- table: `campaign_features_level_2.customer_journey_monthly_v1`
- layer: features.level_2 · status: slice_versioned · time: as_of_measure · partition: as_of_date · grain: ['customer_id', 'as_of_date'] · known_lag_days: 0
- input: features.level_2.customer_journey_monthly_matrix@1 (lookback 0, known_from None, read None..None)
- input: features.level_2.customer_journey_svd_basis@1 (lookback 0, known_from None, read None..None)
- columns (25): artifact_hash, axes, b, centers, coefficients, coordinate, defaults, distinct_columns, f, feature_index, feature_mask, invalid_axes, invalid_slots, m, matched_columns, maximum_columns, minimum_columns, position, scales, slot, svd_values, target_rank, v, w, width

## customer_journey_monthly_matrix@1

- spec: `tables/features/level_2/customer_journey/monthly_matrix/spec.yaml`
- table: `campaign_features_level_2.customer_journey_monthly_matrix_v1`
- layer: features.level_2 · status: slice_versioned · time: as_of_measure · partition: as_of_date · grain: ['customer_id', 'as_of_date'] · known_lag_days: 0
- input: features.level_1.customer_journey_all_customer_pool_membership@1 (lookback 0, known_from None, read None..None)
- input: features.level_2.customer_journey_calendar_season@1 (lookback 0, known_from None, read None..None)
- input: features.level_2.customer_journey_campaign_context@1 (lookback 0, known_from None, read None..None)
- input: features.level_2.customer_journey_category_affinity@1 (lookback 0, known_from None, read None..None)
- input: features.level_2.customer_journey_deals@1 (lookback 0, known_from None, read None..None)
- input: features.level_2.customer_journey_journey_behavior@1 (lookback 0, known_from None, read None..None)
- input: features.level_2.customer_journey_last_year@1 (lookback 0, known_from None, read None..None)
- input: features.level_2.customer_journey_membership@1 (lookback 0, known_from None, read None..None)
- input: features.level_2.customer_journey_past_response@1 (lookback 0, known_from None, read None..None)
- input: features.level_2.customer_journey_payment_household@1 (lookback 0, known_from None, read None..None)
- input: features.level_2.customer_journey_purchase_history@1 (lookback 0, known_from None, read None..None)
- input: features.level_2.customer_journey_send_fatigue@1 (lookback 0, known_from None, read None..None)
- columns (40): FLOAT64, as_of_date, behavior_values, calendar_season, campaign_context, category_affinity, channel_display_only_values, channel_fit_values, coverage_reason, coverage_status, covered_days, deals, dense_values, family, family_coverage, feature_name, feature_value, journey_behavior, last_year, m, max_input_known_date, membership, observed, p, past_response, payment_household, plain_dense_values, plain_values, plain_wide_values, present_families, purchase_history, s, send_fatigue, svd_input_known_date, svd_input_values, valid, wide_svd_values, window_days, window_end, window_kind

## customer_journey_past_response@1

- spec: `tables/features/level_2/customer_journey/past_response/spec.yaml`
- table: `campaign_features_level_2.customer_journey_past_response_v1`
- layer: features.level_2 · status: slice_versioned · time: as_of_measure · partition: as_of_date · grain: ['customer_id', 'window_end', 'window_days', 'window_kind'] · known_lag_days: 1
- input: raw.campaign_send_history@4 (lookback 31, known_from 2026-08-31, read None..None)
- input: features.level_1.daily_customer_order_days@4 (lookback 31, known_from None, read None..None)
- input: raw.crm_engagement_daily@1 (lookback 31, known_from 2026-08-31, read None..None)
- columns (103): BOOL, STRING, as_of_date, c, channel, click_answered, click_closed, click_closed_before, click_days, clicks_total, coverage_reason, coverage_status, covered_days, d, e, email_click_closed, email_click_closed_sends, email_click_rate_2d, email_clicked_sends, email_clicked_sends_count, email_clicks_total, email_days_since_last_click, email_days_since_last_open, email_days_since_last_order_response, email_engagement_closed_sends_count, email_last_open_answered, email_last_order_answered, email_open_answered, email_open_rate_2d, email_opened_sends_count, email_order_answered, email_order_closed, email_order_closed_sends_count, email_order_responded_sends_count, email_order_response_rate_14d, email_order_spend, email_order_spend_14d_per_closed_send, email_order_spend_14d_total, email_scanner_proxy, email_sends, engagement_covered, engagement_days_covered, first_day, k, last_click_answered, last_day, max_input_known_date, n, no_data_measures, o, open_answered, open_days, order_answered, order_closed, order_closed_before, order_days, order_days_covered, order_spend, orders_covered, overall_click_closed, overall_days_since_last_open, overall_days_since_last_order_response, overall_engagement_closed_sends_count, overall_last_open_answered, overall_last_order_answered, overall_open_answered, overall_open_rate_2d, overall_opened_sends_count, overall_order_answered, overall_order_closed, overall_order_closed_sends_count, overall_order_responded_sends_count, overall_order_response_rate_14d, overall_order_spend, overall_order_spend_14d_per_closed_send, overall_order_spend_14d_total, p, push_click_closed, push_clicked_any, push_days_since_last_open, push_days_since_last_order_response, push_engagement_closed_sends_count, push_last_open_answered, push_last_order_answered, push_open_answered, push_open_rate_2d, push_opened_sends_count, push_order_answered, push_order_closed, push_order_closed_sends_count, push_order_responded_sends_count, push_order_response_rate_14d, push_order_spend, push_order_spend_14d_per_closed_send, push_order_spend_14d_total, r, s, sends_covered, w, window_days, window_end, window_kind, window_start

## customer_journey_payment_household@1

- spec: `tables/features/level_2/customer_journey/payment_household/spec.yaml`
- table: `campaign_features_level_2.customer_journey_payment_household_v1`
- layer: features.level_2 · status: slice_versioned · time: as_of_measure · partition: as_of_date · grain: ['customer_id', 'as_of_date', 'window_end', 'window_days', 'window_kind'] · known_lag_days: 1
- input: features.level_1.daily_customer_activity_with_health@1 (lookback 365, known_from None, read 2025-03-01..None)
- input: raw.online_fulfilment_lines_with_health@1 (lookback 365, known_from None, read 2025-09-01..None)
- input: raw.online_order_lines_with_health@2 (lookback 90, known_from None, read 2025-09-01..None)
- input: raw.purchase_lines_with_health@1 (lookback 90, known_from None, read None..None)
- columns (126): FLOAT64, STRING, a, age_band, as_of_date, associate_365d, associate_online_order_flag_last_365d, b, built_day, c, card_or_wallet_tender_share_last_365d, coverage_reason, coverage_status, covered_days, d, ebt_365_complete, ebt_365d, ebt_90_complete, ebt_90d, ebt_history_covered_days, ebt_order_count_last_365d, ebt_order_count_last_90d, ebt_order_share_last_365d, ebt_order_share_last_90d, ebt_store_tender_share_last_365d, ebt_store_tender_share_last_90d, ebt_tender_order_share_last_365d, ebt_tender_order_share_last_90d, ebt_tender_orders, f, fill_day, fulfilment_days_365, fulfilment_days_90, fulfilment_days_month, gap_days, gender, h, has_ebt_tender, has_online_pharmacy_line, has_paypal_tender, has_split_tender, health_90d, health_complete, health_covered_days, health_spend, health_spend_last_365d, health_spend_last_90d, health_spend_share_last_365d, health_spend_share_last_90d, homeowner_flag, household_baby_flag, household_kids_flag, household_pet_flag, household_plus_paid_flag, household_size, household_stage_proxy, household_target_spend_last_90d, household_total_spend_last_90d, income_band, input_versions, is_associate, is_ebt, last_activity_day, last_built_day, latest_built_day, max_input_known_date, median_gap_days, month_start, moved_home_zip_last_365d_flag, moved_shipping_address_last_365d_flag, neighborhood_market_trip_share, no_data_measures, no_data_reason, o, online_order_count_last_365d, online_order_count_last_90d, online_pharmacy_fill_day_count_last_90d, online_pharmacy_median_gap_days_last_90d, online_pharmacy_share_of_health_spend_last_90d, online_pharmacy_spend_last_90d, order_date, orders_365d, orders_90d, p, paypal_tender_order_share_last_90d, paypal_tender_orders, pharmacy_90d, pharmacy_fill_days, pharmacy_online_90d, pharmacy_online_spend, pharmacy_spend, preferred_store_format, previous_fill_day, purchase_arm, purchase_day, purchase_days_90, purchase_days_month, purchase_spend_last_90d, r, snapshot_ebt_flag, snapshot_wallet_pay_flag, source, spend, spend_90d, split_tender_order_share_last_90d, split_tender_orders, start_365, start_90, store_in_stock_rate_last_52w, store_pharmacy_spend_last_90d, store_satisfaction_score_last_52w, t, tender_complete, tender_covered_days, tender_days_90, tender_days_month, tender_known, tender_known_order_count_last_90d, tender_orders, tender_top10_share_last_365d, urban_rural, w, window_days, window_end, window_kind, zip_to_store_miles

## customer_journey_purchase_history@1

- spec: `tables/features/level_2/customer_journey/purchase_history/spec.yaml`
- table: `campaign_features_level_2.customer_journey_purchase_history_v1`
- layer: features.level_2 · status: slice_versioned · time: as_of_measure · partition: as_of_date · grain: ['customer_id', 'as_of_date', 'window_end', 'window_days', 'window_kind'] · known_lag_days: 1
- input: raw.purchase_lines_with_health@1 (lookback 31, known_from None, read None..None)
- columns (65): FLOAT64, INT64, as_of_date, b, c, coverage_reason, coverage_status, covered_days, days_since_last_order, g, gap_days, health_spend_share, health_spend_total, is_ok, is_order_line, l, last_input_day, last_order_day, lines_count, max_input_known_date, median_days_between_order_days, median_gap_days, online_delivery_spend, online_delivery_spend_share, online_express_delivery_spend_share, online_orders_count, online_pickup_spend, online_pickup_spend_share, online_ship_spend, online_ship_spend_share, online_spend_share, online_spend_total, order_days_count, orders_count, overall_average_basket_spend, overall_cancel_orders_count, overall_lines_count, overall_order_days_count, overall_orders_count, overall_orders_trend_vs_prior_month, overall_return_lines_count, overall_returned_spend_total, overall_spend_decay_90d, overall_spend_total, overall_spend_trend_vs_prior_month, overall_trips_count, overall_units_total, previous_day, return_lines_count, returned_spend_total, service_friction_orders_share, signed_in_sessions_count, spend_total, store_orders_count, store_spend_share, store_spend_total, t, the, trips_count, units_total, w, window_days, window_end, window_kind, window_start

## customer_journey_send_fatigue@1

- spec: `tables/features/level_2/customer_journey/send_fatigue/spec.yaml`
- table: `campaign_features_level_2.customer_journey_send_fatigue_v1`
- layer: features.level_2 · status: slice_versioned · time: as_of_measure · partition: as_of_date · grain: ['customer_id', 'window_end', 'window_days', 'window_kind'] · known_lag_days: 1
- input: raw.campaign_send_history@4 (lookback 31, known_from 2026-08-31, read None..None)
- input: features.level_1.daily_customer_order_days@4 (lookback 31, known_from None, read None..None)
- input: raw.crm_engagement_daily@1 (lookback 31, known_from 2026-08-31, read None..None)
- input: features.level_1.daily_customer_push_optin@1 (lookback 1, known_from 2026-08-31, read None..None)
- columns (82): BOOL, STRING, a, as_of_date, b, c, channel, closed_before, closed_sends, coverage_reason, coverage_status, covered_days, d, day_sends, e, email_burst_ratio, email_closed_sends_count, email_days_since_last_send, email_send_days_count, email_sends_count, email_sends_count_last_7d, email_silent_streak_count, email_silent_streak_spans_window, engagement_days_covered, first_day, hits, k, l, last_3d_start, last_7d_start, last_day, last_response_send, last_send_all, last_send_email, last_send_push, max_input_known_date, max_sends_in_one_day, n, no_data_measures, no_response_in_window, o, order_days_covered, overall_days_since_last_send, overall_max_sends_in_one_day, overall_send_days_count, overall_sends_count, overall_sends_count_last_3d, overall_sends_count_last_7d, p, prior_unsubscribed, push_burst_ratio, push_closed_sends_count, push_days_since_last_send, push_opted_in_at_window_end, push_send_days_count, push_sends_count, push_sends_count_last_7d, push_silent_streak_count, push_silent_streak_spans_window, r, responded, responses_covered, s, se, send_days_all, send_days_email, send_days_push, sends_all, sends_all_last_3d, sends_all_last_7d, sends_covered, sends_email, sends_email_last_7d, sends_push, sends_push_last_7d, silent_streak, sp, w, window_days, window_end, window_kind, window_start

## customer_journey_svd_basis@1

- spec: `tables/features/level_2/customer_journey/svd_basis/spec.yaml`
- table: `campaign_features_level_2.customer_journey_svd_basis_v1`
- layer: features.level_2 · status: slice_versioned · time: dated_snapshot · partition: as_of_date · grain: ['as_of_date', 'feature_index', 'component_index'] · known_lag_days: 0
- input: features.level_2.customer_journey_monthly_matrix@1 (lookback 335, known_from None, read None..None)

## customer_line_summary_rich@1

- spec: `tables/features/level_2/customer_line_summary_rich_v1/spec.yaml`
- table: `campaign_features_level_2.customer_line_summary_rich_v1`
- layer: features.level_2 · status: migrated_copy_only · time: as_of_measure · partition: None · grain: ['customer_bucket', 'customer_id', 'cut_date'] · known_lag_days: 0
- columns (186): customer_bucket INT64, customer_id INT64, DATE, online_third_party_sales_amount_share_last_365d FLOAT64, online_walmart_fulfilled_third_party_sales_amount_share_last_365d FLOAT64, online_app_ordering_platform_sales_amount_share FLOAT64, online_unknown_ordering_platform_sales_amount_share FLOAT64, online_web_ordering_platform_sales_amount_share FLOAT64, is_walmart_associate_last_365d INT64, store_backfilled_brand_type_sales_amount_share_last_365d FLOAT64, online_known_brand_type_sales_amount_share_last_365d FLOAT64, store_known_brand_type_sales_amount_share_last_365d FLOAT64, overall_bulk_units_per_trip_last_365d FLOAT64, overall_purchase_amount_total_last_180d FLOAT64, overall_purchase_amount_total_last_30d FLOAT64, overall_purchase_amount_total_last_365d FLOAT64, overall_purchase_amount_total_last_90d FLOAT64, overall_purchase_amount_total_to_date FLOAT64, online_purchase_amount_total_last_180d FLOAT64, online_purchase_amount_total_last_30d FLOAT64, online_purchase_amount_total_last_365d FLOAT64, online_purchase_amount_total_last_90d FLOAT64, online_purchase_amount_total_to_date FLOAT64, store_purchase_amount_total_last_180d FLOAT64, store_purchase_amount_total_last_30d FLOAT64, store_purchase_amount_total_last_365d FLOAT64, store_purchase_amount_total_last_90d FLOAT64, store_purchase_amount_total_to_date FLOAT64, overall_purchase_orders_count_last_180d INT64, overall_purchase_orders_count_last_30d INT64, overall_purchase_orders_count_last_365d INT64, overall_purchase_orders_count_last_90d INT64, overall_purchase_orders_count_to_date INT64, online_purchase_orders_count_last_180d INT64, online_purchase_orders_count_last_30d INT64, online_purchase_orders_count_last_365d INT64, online_purchase_orders_count_last_90d INT64, online_purchase_orders_count_to_date INT64, store_purchase_orders_count_last_180d INT64, store_purchase_orders_count_last_30d INT64, store_purchase_orders_count_last_365d INT64, store_purchase_orders_count_last_90d INT64, store_purchase_orders_count_to_date INT64, overall_purchase_units_total_last_180d FLOAT64, overall_purchase_units_total_last_30d FLOAT64, overall_purchase_units_total_last_365d FLOAT64, overall_purchase_units_total_last_90d FLOAT64, overall_purchase_units_total_to_date FLOAT64, online_purchase_units_total_last_180d FLOAT64, online_purchase_units_total_last_30d FLOAT64, online_purchase_units_total_last_365d FLOAT64, online_purchase_units_total_last_90d FLOAT64, online_purchase_units_total_to_date FLOAT64, store_purchase_units_total_last_180d FLOAT64, store_purchase_units_total_last_30d FLOAT64, store_purchase_units_total_last_365d FLOAT64, store_purchase_units_total_last_90d FLOAT64, store_purchase_units_total_to_date FLOAT64, overall_canceled_customer_line_count_last_180d INT64, overall_canceled_customer_line_count_last_30d INT64, overall_canceled_customer_line_count_last_365d INT64, overall_canceled_customer_line_count_last_90d INT64, cumulative_cancel_customer_line_count INT64, cancel_customer_line_count_decay_30d FLOAT64, cancel_customer_line_count_decay_60d FLOAT64, cancel_customer_line_count_decay_90d FLOAT64, cancel_customer_order_count_last_180d INT64, cancel_customer_order_count_last_30d INT64, cancel_customer_order_count_last_365d INT64, cancel_customer_order_count_last_90d INT64, cumulative_cancel_customer_order_count INT64, cancel_customer_order_rate_last_180d FLOAT64, cancel_customer_order_rate_last_30d FLOAT64, cancel_customer_order_rate_last_365d FLOAT64, cancel_customer_order_rate_last_90d FLOAT64, cumulative_cancel_customer_order_rate FLOAT64, online_operations_cancelled_line_count_last_180d INT64, online_operations_cancelled_line_count_last_30d INT64, online_operations_cancelled_line_count_last_365d INT64, online_cancelled_order_line_count_last_90d INT64, online_cancelled_order_line_cumulative_count INT64, online_cancelled_order_lines_decayed_count_30d FLOAT64, online_cancelled_order_lines_decayed_count_60d FLOAT64, online_cancelled_order_lines_decayed_count_90d FLOAT64, online_cancelled_order_count_last_180d INT64, online_cancelled_order_count_last_30d INT64, online_cancelled_order_count_last_365d INT64, online_cancelled_order_count_last_90d INT64, online_cancelled_order_cumulative_count INT64, online_cancelled_order_rate_last_180d FLOAT64, online_cancelled_order_rate_last_30d FLOAT64, online_cancelled_order_rate_last_365d FLOAT64, online_cancelled_order_rate_last_90d FLOAT64, online_cancelled_order_cumulative_rate FLOAT64, online_consumables_sales_amount_share_last_365d FLOAT64, store_consumables_sales_amount_share_last_365d FLOAT64, online_marketing_vehicle_aeo_dollar_share FLOAT64, marketing_vehicle_affiliates_online_dollar_share FLOAT64, marketing_vehicle_apps_online_dollar_share FLOAT64, online_display_advertising_dollar_spend_share FLOAT64, marketing_vehicle_email_online_dollar_share FLOAT64, marketing_vehicle_organic_online_dollar_share FLOAT64, marketing_vehicle_other_online_dollar_share FLOAT64, marketing_vehicle_push_notifications_online_dollar_share FLOAT64, marketing_vehicle_search_engine_marketing_online_dollar_share FLOAT64, marketing_vehicle_search_engine_optimization_online_dollar_share FLOAT64, marketing_vehicle_social_online_dollar_share FLOAT64, marketing_vehicle_unknown_online_dollar_share FLOAT64, overall_distinct_stores_visited_count_last_365d INT64, is_customer_data_unavailable_last_365d BOOL, observed_days_count INT64, online_sales_amount_total_last_365d FLOAT64, online_private_label_sales_amount_share_last_365d FLOAT64, store_private_label_sales_amount_share_last_365d FLOAT64, online_refund_line_count_last_180d INT64, online_refund_line_count_last_30d INT64, customer_online_refund_line_count_last_365d INT64, customer_online_refund_line_count_last_90d INT64, customer_online_refund_line_count_cumulative INT64, customer_online_refund_line_count_decay_half_life_30d FLOAT64, customer_online_refund_line_count_decay_half_life_60d FLOAT64, customer_online_refund_line_count_decay_half_life_90d FLOAT64, customer_online_refund_order_count_last_180d INT64, customer_online_refund_order_count_last_30d INT64, customer_online_refund_order_count_last_365d INT64, customer_online_refund_order_count_last_90d INT64, customer_online_refund_order_count_cumulative INT64, customer_online_refunded_order_rate_last_180d FLOAT64, customer_online_refunded_order_rate_last_30d FLOAT64, customer_online_refunded_order_rate_last_365d FLOAT64, customer_online_refunded_order_rate_last_90d FLOAT64, customer_online_refunded_order_rate_cumulative FLOAT64, customer_store_return_amount_last_180d FLOAT64, store_return_amount_last_30d FLOAT64, store_return_amount_last_365d FLOAT64, store_return_amount_last_90d FLOAT64, store_return_amount_cumulative FLOAT64, store_return_units_last_180d FLOAT64, store_return_units_last_30d FLOAT64, store_return_units_last_365d FLOAT64, store_return_units_last_90d FLOAT64, store_return_units_cumulative FLOAT64, store_return_visit_count_last_180d INT64, store_return_visit_count_last_30d INT64, store_return_visit_count_last_365d INT64, store_return_visit_count_last_90d INT64, store_return_visit_count_cumulative INT64, store_return_visit_count_decay_30d FLOAT64, store_return_visit_count_decay_60d FLOAT64, store_return_visit_count_decay_90d FLOAT64, store_return_visit_concurrent_ratio_last_180d FLOAT64, store_return_visit_concurrent_ratio_last_30d FLOAT64, store_return_visit_concurrent_ratio_last_365d FLOAT64, store_return_visit_ratio_concurrent_last_90d FLOAT64, store_return_visit_ratio_concurrent_cumulative FLOAT64, online_seller_discount_amount_last_365d FLOAT64, online_known_seller_share_last_365d FLOAT64, store_most_visited_trip_share_last_365d FLOAT64, store_spend_total_last_365d FLOAT64, tender_card_or_walmart_pay_share_last_365d FLOAT64, online_known_tender_share_last_365d FLOAT64, store_known_tender_share_last_365d FLOAT64, online_other_tender_sales_amount_share_last_365d FLOAT64, online_tender_rank_10_sales_amount_share_last_365d FLOAT64, online_tender_rank_1_sales_amount_share_last_365d FLOAT64, online_tender_rank_2_sales_amount_share_last_365d FLOAT64, online_tender_rank_3_sales_amount_share_last_365d FLOAT64, online_tender_rank_4_sales_amount_share_last_365d FLOAT64, online_tender_rank_5_sales_amount_share_last_365d FLOAT64, online_tender_rank_6_sales_amount_share_last_365d FLOAT64, online_tender_rank_7_sales_amount_share_last_365d FLOAT64, online_tender_rank_8_sales_amount_share_last_365d FLOAT64, online_tender_rank_9_sales_amount_share_last_365d FLOAT64, store_tender_other_dollar_share_last_365d FLOAT64, store_payment_rank_10_dollar_share_last_365d FLOAT64, store_payment_rank_1_dollar_share_last_365d FLOAT64, store_payment_rank_2_dollar_share_last_365d FLOAT64, store_payment_rank_3_dollar_share_last_365d FLOAT64, store_payment_rank_4_dollar_share_last_365d FLOAT64, store_payment_rank_5_dollar_share_last_365d FLOAT64, store_payment_rank_6_dollar_share_last_365d FLOAT64, store_payment_rank_7_dollar_share_last_365d FLOAT64, store_payment_rank_8_dollar_share_last_365d FLOAT64, store_payment_rank_9_dollar_share_last_365d FLOAT64, BOOL, has_return_and_cancellation_feature_row BOOL

## customer_line_summary_rich@2

- spec: `tables/features/level_2/customer_line_summary_rich_v2/spec.yaml`
- table: `campaign_features_level_2.customer_line_summary_rich_v2`
- layer: features.level_2 · status: migrated_copy_only · time: as_of_measure · partition: None · grain: ['customer_bucket', 'customer_id', 'cut_date'] · known_lag_days: 0
- columns (186): customer_bucket INT64, customer_id INT64, DATE, online_third_party_sales_amount_share_last_365d FLOAT64, online_walmart_fulfilled_third_party_sales_amount_share_last_365d FLOAT64, online_app_ordering_platform_sales_amount_share FLOAT64, online_unknown_ordering_platform_sales_amount_share FLOAT64, online_web_ordering_platform_sales_amount_share FLOAT64, is_walmart_associate_last_365d INT64, store_backfilled_brand_type_sales_amount_share_last_365d FLOAT64, online_known_brand_type_sales_amount_share_last_365d FLOAT64, store_known_brand_type_sales_amount_share_last_365d FLOAT64, overall_bulk_units_per_trip_last_365d FLOAT64, overall_purchase_amount_total_last_180d FLOAT64, overall_purchase_amount_total_last_30d FLOAT64, overall_purchase_amount_total_last_365d FLOAT64, overall_purchase_amount_total_last_90d FLOAT64, overall_purchase_amount_total_to_date FLOAT64, online_purchase_amount_total_last_180d FLOAT64, online_purchase_amount_total_last_30d FLOAT64, online_purchase_amount_total_last_365d FLOAT64, online_purchase_amount_total_last_90d FLOAT64, online_purchase_amount_total_to_date FLOAT64, store_purchase_amount_total_last_180d FLOAT64, store_purchase_amount_total_last_30d FLOAT64, store_purchase_amount_total_last_365d FLOAT64, store_purchase_amount_total_last_90d FLOAT64, store_purchase_amount_total_to_date FLOAT64, overall_purchase_orders_count_last_180d INT64, overall_purchase_orders_count_last_30d INT64, overall_purchase_orders_count_last_365d INT64, overall_purchase_orders_count_last_90d INT64, overall_purchase_orders_count_to_date INT64, online_purchase_orders_count_last_180d INT64, online_purchase_orders_count_last_30d INT64, online_purchase_orders_count_last_365d INT64, online_purchase_orders_count_last_90d INT64, online_purchase_orders_count_to_date INT64, store_purchase_orders_count_last_180d INT64, store_purchase_orders_count_last_30d INT64, store_purchase_orders_count_last_365d INT64, store_purchase_orders_count_last_90d INT64, store_purchase_orders_count_to_date INT64, overall_purchase_units_total_last_180d FLOAT64, overall_purchase_units_total_last_30d FLOAT64, overall_purchase_units_total_last_365d FLOAT64, overall_purchase_units_total_last_90d FLOAT64, overall_purchase_units_total_to_date FLOAT64, online_purchase_units_total_last_180d FLOAT64, online_purchase_units_total_last_30d FLOAT64, online_purchase_units_total_last_365d FLOAT64, online_purchase_units_total_last_90d FLOAT64, online_purchase_units_total_to_date FLOAT64, store_purchase_units_total_last_180d FLOAT64, store_purchase_units_total_last_30d FLOAT64, store_purchase_units_total_last_365d FLOAT64, store_purchase_units_total_last_90d FLOAT64, store_purchase_units_total_to_date FLOAT64, overall_canceled_customer_line_count_last_180d INT64, overall_canceled_customer_line_count_last_30d INT64, overall_canceled_customer_line_count_last_365d INT64, overall_canceled_customer_line_count_last_90d INT64, cumulative_cancel_customer_line_count INT64, cancel_customer_line_count_decay_30d FLOAT64, cancel_customer_line_count_decay_60d FLOAT64, cancel_customer_line_count_decay_90d FLOAT64, cancel_customer_order_count_last_180d INT64, cancel_customer_order_count_last_30d INT64, cancel_customer_order_count_last_365d INT64, cancel_customer_order_count_last_90d INT64, cumulative_cancel_customer_order_count INT64, cancel_customer_order_rate_last_365d FLOAT64, cumulative_cancel_customer_order_rate FLOAT64, online_order_customer_cancellation_ratio_last_180d FLOAT64, online_order_customer_cancellation_ratio_last_30d FLOAT64, online_order_customer_cancellation_ratio_last_90d FLOAT64, online_operations_cancelled_line_count_last_180d INT64, online_operations_cancelled_line_count_last_30d INT64, online_operations_cancelled_line_count_last_365d INT64, online_cancelled_order_line_count_last_90d INT64, online_cancelled_order_line_cumulative_count INT64, online_cancelled_order_lines_decayed_count_30d FLOAT64, online_cancelled_order_lines_decayed_count_60d FLOAT64, online_cancelled_order_lines_decayed_count_90d FLOAT64, online_cancelled_order_count_last_180d INT64, online_cancelled_order_count_last_30d INT64, online_cancelled_order_count_last_365d INT64, online_cancelled_order_count_last_90d INT64, online_cancelled_order_cumulative_count INT64, online_cancelled_order_rate_last_365d FLOAT64, online_cancelled_order_cumulative_rate FLOAT64, online_order_operations_cancellation_ratio_last_180d FLOAT64, online_order_operations_cancellation_ratio_last_30d FLOAT64, online_order_operations_cancellation_ratio_last_90d FLOAT64, online_consumables_sales_amount_share_last_365d FLOAT64, store_consumables_sales_amount_share_last_365d FLOAT64, online_marketing_vehicle_aeo_dollar_share FLOAT64, marketing_vehicle_affiliates_online_dollar_share FLOAT64, marketing_vehicle_apps_online_dollar_share FLOAT64, online_display_advertising_dollar_spend_share FLOAT64, marketing_vehicle_email_online_dollar_share FLOAT64, marketing_vehicle_organic_online_dollar_share FLOAT64, marketing_vehicle_other_online_dollar_share FLOAT64, marketing_vehicle_push_notifications_online_dollar_share FLOAT64, marketing_vehicle_search_engine_marketing_online_dollar_share FLOAT64, marketing_vehicle_search_engine_optimization_online_dollar_share FLOAT64, marketing_vehicle_social_online_dollar_share FLOAT64, marketing_vehicle_unknown_online_dollar_share FLOAT64, overall_distinct_stores_visited_count_last_365d INT64, is_customer_data_unavailable_last_365d BOOL, observed_days_count INT64, online_sales_amount_total_last_365d FLOAT64, online_private_label_sales_amount_share_last_365d FLOAT64, store_private_label_sales_amount_share_last_365d FLOAT64, online_refund_line_count_last_180d INT64, online_refund_line_count_last_30d INT64, customer_online_refund_line_count_last_365d INT64, customer_online_refund_line_count_last_90d INT64, customer_online_refund_line_count_cumulative INT64, customer_online_refund_line_count_decay_half_life_30d FLOAT64, customer_online_refund_line_count_decay_half_life_60d FLOAT64, customer_online_refund_line_count_decay_half_life_90d FLOAT64, customer_online_refund_order_count_last_180d INT64, customer_online_refund_order_count_last_30d INT64, customer_online_refund_order_count_last_365d INT64, customer_online_refund_order_count_last_90d INT64, customer_online_refund_order_count_cumulative INT64, customer_online_refunded_order_rate_last_365d FLOAT64, customer_online_refunded_order_rate_cumulative FLOAT64, online_order_refund_ratio_last_180d FLOAT64, online_order_refund_ratio_last_30d FLOAT64, online_order_refund_ratio_last_90d FLOAT64, customer_store_return_amount_last_180d FLOAT64, store_return_amount_last_30d FLOAT64, store_return_amount_last_365d FLOAT64, store_return_amount_last_90d FLOAT64, store_return_amount_cumulative FLOAT64, store_return_units_last_180d FLOAT64, store_return_units_last_30d FLOAT64, store_return_units_last_365d FLOAT64, store_return_units_last_90d FLOAT64, store_return_units_cumulative FLOAT64, store_return_visit_count_last_180d INT64, store_return_visit_count_last_30d INT64, store_return_visit_count_last_365d INT64, store_return_visit_count_last_90d INT64, store_return_visit_count_cumulative INT64, store_return_visit_count_decay_30d FLOAT64, store_return_visit_count_decay_60d FLOAT64, store_return_visit_count_decay_90d FLOAT64, store_return_visit_concurrent_ratio_last_180d FLOAT64, store_return_visit_concurrent_ratio_last_30d FLOAT64, store_return_visit_concurrent_ratio_last_365d FLOAT64, store_return_visit_ratio_concurrent_last_90d FLOAT64, store_return_visit_ratio_concurrent_cumulative FLOAT64, online_seller_discount_amount_last_365d FLOAT64, online_known_seller_share_last_365d FLOAT64, store_most_visited_trip_share_last_365d FLOAT64, store_spend_total_last_365d FLOAT64, tender_card_or_walmart_pay_share_last_365d FLOAT64, online_known_tender_share_last_365d FLOAT64, store_known_tender_share_last_365d FLOAT64, online_other_tender_sales_amount_share_last_365d FLOAT64, online_tender_rank_10_sales_amount_share_last_365d FLOAT64, online_tender_rank_1_sales_amount_share_last_365d FLOAT64, online_tender_rank_2_sales_amount_share_last_365d FLOAT64, online_tender_rank_3_sales_amount_share_last_365d FLOAT64, online_tender_rank_4_sales_amount_share_last_365d FLOAT64, online_tender_rank_5_sales_amount_share_last_365d FLOAT64, online_tender_rank_6_sales_amount_share_last_365d FLOAT64, online_tender_rank_7_sales_amount_share_last_365d FLOAT64, online_tender_rank_8_sales_amount_share_last_365d FLOAT64, online_tender_rank_9_sales_amount_share_last_365d FLOAT64, store_tender_other_dollar_share_last_365d FLOAT64, store_payment_rank_10_dollar_share_last_365d FLOAT64, store_payment_rank_1_dollar_share_last_365d FLOAT64, store_payment_rank_2_dollar_share_last_365d FLOAT64, store_payment_rank_3_dollar_share_last_365d FLOAT64, store_payment_rank_4_dollar_share_last_365d FLOAT64, store_payment_rank_5_dollar_share_last_365d FLOAT64, store_payment_rank_6_dollar_share_last_365d FLOAT64, store_payment_rank_7_dollar_share_last_365d FLOAT64, store_payment_rank_8_dollar_share_last_365d FLOAT64, store_payment_rank_9_dollar_share_last_365d FLOAT64, BOOL, has_return_and_cancellation_feature_row BOOL

## customer_line_summary@1

- spec: `tables/features/level_2/customer_line_summary_v1/spec.yaml`
- table: `campaign_features_level_2.customer_line_summary_v1`
- layer: features.level_2 · status: migrated_copy_only · time: as_of_measure · partition: None · grain: ['customer_id', 'cut_date'] · known_lag_days: 0
- columns (120): customer_bucket INT64, customer_id INT64, DATE, online_third_party_sales_amount_share_last_365d FLOAT64, online_walmart_fulfilled_third_party_sales_amount_share_last_365d FLOAT64, online_app_ordering_platform_sales_amount_share FLOAT64, online_unknown_ordering_platform_sales_amount_share FLOAT64, online_web_ordering_platform_sales_amount_share FLOAT64, is_walmart_associate_last_365d INT64, store_backfilled_brand_type_sales_amount_share_last_365d FLOAT64, online_known_brand_type_sales_amount_share_last_365d FLOAT64, store_known_brand_type_sales_amount_share_last_365d FLOAT64, overall_bulk_units_per_trip_last_365d FLOAT64, online_consumables_sales_amount_share_last_365d FLOAT64, store_consumables_sales_amount_share_last_365d FLOAT64, online_marketing_vehicle_aeo_dollar_share FLOAT64, marketing_vehicle_affiliates_online_dollar_share FLOAT64, marketing_vehicle_apps_online_dollar_share FLOAT64, online_display_advertising_dollar_spend_share FLOAT64, marketing_vehicle_email_online_dollar_share FLOAT64, marketing_vehicle_organic_online_dollar_share FLOAT64, marketing_vehicle_other_online_dollar_share FLOAT64, marketing_vehicle_push_notifications_online_dollar_share FLOAT64, marketing_vehicle_search_engine_marketing_online_dollar_share FLOAT64, marketing_vehicle_search_engine_optimization_online_dollar_share FLOAT64, marketing_vehicle_social_online_dollar_share FLOAT64, marketing_vehicle_unknown_online_dollar_share FLOAT64, overall_distinct_stores_visited_count_last_365d INT64, online_sales_amount_total_last_365d FLOAT64, online_private_label_sales_amount_share_last_365d FLOAT64, store_private_label_sales_amount_share_last_365d FLOAT64, online_seller_discount_amount_last_365d FLOAT64, online_known_seller_share_last_365d FLOAT64, store_most_visited_trip_share_last_365d FLOAT64, store_spend_total_last_365d FLOAT64, tender_card_or_walmart_pay_share_last_365d FLOAT64, online_known_tender_share_last_365d FLOAT64, store_known_tender_share_last_365d FLOAT64, online_other_tender_sales_amount_share_last_365d FLOAT64, online_tender_rank_10_sales_amount_share_last_365d FLOAT64, online_tender_rank_1_sales_amount_share_last_365d FLOAT64, online_tender_rank_2_sales_amount_share_last_365d FLOAT64, online_tender_rank_3_sales_amount_share_last_365d FLOAT64, online_tender_rank_4_sales_amount_share_last_365d FLOAT64, online_tender_rank_5_sales_amount_share_last_365d FLOAT64, online_tender_rank_6_sales_amount_share_last_365d FLOAT64, online_tender_rank_7_sales_amount_share_last_365d FLOAT64, online_tender_rank_8_sales_amount_share_last_365d FLOAT64, online_tender_rank_9_sales_amount_share_last_365d FLOAT64, store_tender_other_dollar_share_last_365d FLOAT64, store_payment_rank_10_dollar_share_last_365d FLOAT64, store_payment_rank_1_dollar_share_last_365d FLOAT64, store_payment_rank_2_dollar_share_last_365d FLOAT64, store_payment_rank_3_dollar_share_last_365d FLOAT64, store_payment_rank_4_dollar_share_last_365d FLOAT64, store_payment_rank_5_dollar_share_last_365d FLOAT64, store_payment_rank_6_dollar_share_last_365d FLOAT64, store_payment_rank_7_dollar_share_last_365d FLOAT64, store_payment_rank_8_dollar_share_last_365d FLOAT64, store_payment_rank_9_dollar_share_last_365d FLOAT64, customer_bucket INT64, customer_id INT64, DATE, online_third_party_sales_amount_share_last_365d FLOAT64, online_walmart_fulfilled_third_party_sales_amount_share_last_365d FLOAT64, online_app_ordering_platform_sales_amount_share FLOAT64, online_unknown_ordering_platform_sales_amount_share FLOAT64, online_web_ordering_platform_sales_amount_share FLOAT64, is_walmart_associate_last_365d INT64, store_backfilled_brand_type_sales_amount_share_last_365d FLOAT64, online_known_brand_type_sales_amount_share_last_365d FLOAT64, store_known_brand_type_sales_amount_share_last_365d FLOAT64, overall_bulk_units_per_trip_last_365d FLOAT64, online_consumables_sales_amount_share_last_365d FLOAT64, store_consumables_sales_amount_share_last_365d FLOAT64, online_marketing_vehicle_aeo_dollar_share FLOAT64, marketing_vehicle_affiliates_online_dollar_share FLOAT64, marketing_vehicle_apps_online_dollar_share FLOAT64, online_display_advertising_dollar_spend_share FLOAT64, marketing_vehicle_email_online_dollar_share FLOAT64, marketing_vehicle_organic_online_dollar_share FLOAT64, marketing_vehicle_other_online_dollar_share FLOAT64, marketing_vehicle_push_notifications_online_dollar_share FLOAT64, marketing_vehicle_search_engine_marketing_online_dollar_share FLOAT64, marketing_vehicle_search_engine_optimization_online_dollar_share FLOAT64, marketing_vehicle_social_online_dollar_share FLOAT64, marketing_vehicle_unknown_online_dollar_share FLOAT64, overall_distinct_stores_visited_count_last_365d INT64, online_sales_amount_total_last_365d FLOAT64, online_private_label_sales_amount_share_last_365d FLOAT64, store_private_label_sales_amount_share_last_365d FLOAT64, online_seller_discount_amount_last_365d FLOAT64, online_known_seller_share_last_365d FLOAT64, store_most_visited_trip_share_last_365d FLOAT64, store_spend_total_last_365d FLOAT64, tender_card_or_walmart_pay_share_last_365d FLOAT64, online_known_tender_share_last_365d FLOAT64, store_known_tender_share_last_365d FLOAT64, online_other_tender_sales_amount_share_last_365d FLOAT64, online_tender_rank_10_sales_amount_share_last_365d FLOAT64, online_tender_rank_1_sales_amount_share_last_365d FLOAT64, online_tender_rank_2_sales_amount_share_last_365d FLOAT64, online_tender_rank_3_sales_amount_share_last_365d FLOAT64, online_tender_rank_4_sales_amount_share_last_365d FLOAT64, online_tender_rank_5_sales_amount_share_last_365d FLOAT64, online_tender_rank_6_sales_amount_share_last_365d FLOAT64, online_tender_rank_7_sales_amount_share_last_365d FLOAT64, online_tender_rank_8_sales_amount_share_last_365d FLOAT64, online_tender_rank_9_sales_amount_share_last_365d FLOAT64, store_tender_other_dollar_share_last_365d FLOAT64, store_payment_rank_10_dollar_share_last_365d FLOAT64, store_payment_rank_1_dollar_share_last_365d FLOAT64, store_payment_rank_2_dollar_share_last_365d FLOAT64, store_payment_rank_3_dollar_share_last_365d FLOAT64, store_payment_rank_4_dollar_share_last_365d FLOAT64, store_payment_rank_5_dollar_share_last_365d FLOAT64, store_payment_rank_6_dollar_share_last_365d FLOAT64, store_payment_rank_7_dollar_share_last_365d FLOAT64, store_payment_rank_8_dollar_share_last_365d FLOAT64, store_payment_rank_9_dollar_share_last_365d FLOAT64

## customer_own_item_history@1

- spec: `tables/features/level_2/customer_own_item_history/spec.yaml`
- table: `campaign_features_level_2.customer_own_item_history_v1`
- layer: features.level_2 · status: migrated_copy_only · time: as_of_measure · partition: None · grain: ['customer_bucket', 'customer_id'] · known_lag_days: 0

## customer_persona@1

- spec: `tables/features/level_2/customer_persona_v1/spec.yaml`
- table: `campaign_features_level_2.customer_persona_v1`
- layer: features.level_2 · status: slice_versioned · time: as_of_measure · partition: as_of_date · grain: ['customer_id', 'as_of_date'] · known_lag_days: 1

## customer_returns_cancels@2

- spec: `tables/features/level_2/customer_returns_cancels_v2/spec.yaml`
- table: `campaign_features_level_2.customer_returns_cancels_v2`
- layer: features.level_2 · status: slice_versioned · time: as_of_measure · partition: as_of_date · grain: ['customer_id', 'as_of_date'] · known_lag_days: 1
- input: raw.store_order_lines_health_free@1 (lookback 365, known_from 2026-08-31, read None..None)
- input: raw.online_order_lines_health_free@1 (lookback 365, known_from 2026-08-31, read None..None)
- columns (100): customer_bucket INT64, customer_id INT64, DATE, overall_purchase_amount_total_last_180d FLOAT64, overall_purchase_amount_total_last_30d FLOAT64, overall_purchase_amount_total_last_365d FLOAT64, overall_purchase_amount_total_last_90d FLOAT64, overall_purchase_amount_total_to_date FLOAT64, online_purchase_amount_total_last_180d FLOAT64, online_purchase_amount_total_last_30d FLOAT64, online_purchase_amount_total_last_365d FLOAT64, online_purchase_amount_total_last_90d FLOAT64, online_purchase_amount_total_to_date FLOAT64, store_purchase_amount_total_last_180d FLOAT64, store_purchase_amount_total_last_30d FLOAT64, store_purchase_amount_total_last_365d FLOAT64, store_purchase_amount_total_last_90d FLOAT64, store_purchase_amount_total_to_date FLOAT64, overall_purchase_orders_count_last_180d INT64, overall_purchase_orders_count_last_30d INT64, overall_purchase_orders_count_last_365d INT64, overall_purchase_orders_count_last_90d INT64, overall_purchase_orders_count_to_date INT64, online_purchase_orders_count_last_180d INT64, online_purchase_orders_count_last_30d INT64, online_purchase_orders_count_last_365d INT64, online_purchase_orders_count_last_90d INT64, online_purchase_orders_count_to_date INT64, store_purchase_orders_count_last_180d INT64, store_purchase_orders_count_last_30d INT64, store_purchase_orders_count_last_365d INT64, store_purchase_orders_count_last_90d INT64, store_purchase_orders_count_to_date INT64, overall_purchase_units_total_last_180d FLOAT64, overall_purchase_units_total_last_30d FLOAT64, overall_purchase_units_total_last_365d FLOAT64, overall_purchase_units_total_last_90d FLOAT64, overall_purchase_units_total_to_date FLOAT64, online_purchase_units_total_last_180d FLOAT64, online_purchase_units_total_last_30d FLOAT64, online_purchase_units_total_last_365d FLOAT64, online_purchase_units_total_last_90d FLOAT64, online_purchase_units_total_to_date FLOAT64, store_purchase_units_total_last_180d FLOAT64, store_purchase_units_total_last_30d FLOAT64, store_purchase_units_total_last_365d FLOAT64, store_purchase_units_total_last_90d FLOAT64, store_purchase_units_total_to_date FLOAT64, is_customer_data_unavailable_last_365d BOOL, observed_days_count INT64, customer_bucket INT64, customer_id INT64, DATE, overall_purchase_amount_total_last_180d FLOAT64, overall_purchase_amount_total_last_30d FLOAT64, overall_purchase_amount_total_last_365d FLOAT64, overall_purchase_amount_total_last_90d FLOAT64, overall_purchase_amount_total_to_date FLOAT64, online_purchase_amount_total_last_180d FLOAT64, online_purchase_amount_total_last_30d FLOAT64, online_purchase_amount_total_last_365d FLOAT64, online_purchase_amount_total_last_90d FLOAT64, online_purchase_amount_total_to_date FLOAT64, store_purchase_amount_total_last_180d FLOAT64, store_purchase_amount_total_last_30d FLOAT64, store_purchase_amount_total_last_365d FLOAT64, store_purchase_amount_total_last_90d FLOAT64, store_purchase_amount_total_to_date FLOAT64, overall_purchase_orders_count_last_180d INT64, overall_purchase_orders_count_last_30d INT64, overall_purchase_orders_count_last_365d INT64, overall_purchase_orders_count_last_90d INT64, overall_purchase_orders_count_to_date INT64, online_purchase_orders_count_last_180d INT64, online_purchase_orders_count_last_30d INT64, online_purchase_orders_count_last_365d INT64, online_purchase_orders_count_last_90d INT64, online_purchase_orders_count_to_date INT64, store_purchase_orders_count_last_180d INT64, store_purchase_orders_count_last_30d INT64, store_purchase_orders_count_last_365d INT64, store_purchase_orders_count_last_90d INT64, store_purchase_orders_count_to_date INT64, overall_purchase_units_total_last_180d FLOAT64, overall_purchase_units_total_last_30d FLOAT64, overall_purchase_units_total_last_365d FLOAT64, overall_purchase_units_total_last_90d FLOAT64, overall_purchase_units_total_to_date FLOAT64, online_purchase_units_total_last_180d FLOAT64, online_purchase_units_total_last_30d FLOAT64, online_purchase_units_total_last_365d FLOAT64, online_purchase_units_total_last_90d FLOAT64, online_purchase_units_total_to_date FLOAT64, store_purchase_units_total_last_180d FLOAT64, store_purchase_units_total_last_30d FLOAT64, store_purchase_units_total_last_365d FLOAT64, store_purchase_units_total_last_90d FLOAT64, store_purchase_units_total_to_date FLOAT64, is_customer_data_unavailable_last_365d BOOL, observed_days_count INT64

## customer_returns_cancels@3

- spec: `tables/features/level_2/customer_returns_cancels_v3/spec.yaml`
- table: `campaign_features_level_2.customer_returns_cancels_v3`
- layer: features.level_2 · status: migrated_copy_only · time: as_of_measure · partition: None · grain: ['customer_bucket', 'customer_id', 'cut_date'] · known_lag_days: 0
- columns (254): customer_bucket INT64, customer_id INT64, DATE, overall_purchase_amount_total_last_180d FLOAT64, overall_purchase_amount_total_last_30d FLOAT64, overall_purchase_amount_total_last_365d FLOAT64, overall_purchase_amount_total_last_90d FLOAT64, overall_purchase_amount_total_to_date FLOAT64, online_purchase_amount_total_last_180d FLOAT64, online_purchase_amount_total_last_30d FLOAT64, online_purchase_amount_total_last_365d FLOAT64, online_purchase_amount_total_last_90d FLOAT64, online_purchase_amount_total_to_date FLOAT64, store_purchase_amount_total_last_180d FLOAT64, store_purchase_amount_total_last_30d FLOAT64, store_purchase_amount_total_last_365d FLOAT64, store_purchase_amount_total_last_90d FLOAT64, store_purchase_amount_total_to_date FLOAT64, overall_purchase_orders_count_last_180d INT64, overall_purchase_orders_count_last_30d INT64, overall_purchase_orders_count_last_365d INT64, overall_purchase_orders_count_last_90d INT64, overall_purchase_orders_count_to_date INT64, online_purchase_orders_count_last_180d INT64, online_purchase_orders_count_last_30d INT64, online_purchase_orders_count_last_365d INT64, online_purchase_orders_count_last_90d INT64, online_purchase_orders_count_to_date INT64, store_purchase_orders_count_last_180d INT64, store_purchase_orders_count_last_30d INT64, store_purchase_orders_count_last_365d INT64, store_purchase_orders_count_last_90d INT64, store_purchase_orders_count_to_date INT64, overall_purchase_units_total_last_180d FLOAT64, overall_purchase_units_total_last_30d FLOAT64, overall_purchase_units_total_last_365d FLOAT64, overall_purchase_units_total_last_90d FLOAT64, overall_purchase_units_total_to_date FLOAT64, online_purchase_units_total_last_180d FLOAT64, online_purchase_units_total_last_30d FLOAT64, online_purchase_units_total_last_365d FLOAT64, online_purchase_units_total_last_90d FLOAT64, online_purchase_units_total_to_date FLOAT64, store_purchase_units_total_last_180d FLOAT64, store_purchase_units_total_last_30d FLOAT64, store_purchase_units_total_last_365d FLOAT64, store_purchase_units_total_last_90d FLOAT64, store_purchase_units_total_to_date FLOAT64, overall_canceled_customer_line_count_last_180d INT64, overall_canceled_customer_line_count_last_30d INT64, overall_canceled_customer_line_count_last_365d INT64, overall_canceled_customer_line_count_last_90d INT64, cumulative_cancel_customer_line_count INT64, cancel_customer_line_count_decay_30d FLOAT64, cancel_customer_line_count_decay_60d FLOAT64, cancel_customer_line_count_decay_90d FLOAT64, cancel_customer_order_count_last_180d INT64, cancel_customer_order_count_last_30d INT64, cancel_customer_order_count_last_365d INT64, cancel_customer_order_count_last_90d INT64, cumulative_cancel_customer_order_count INT64, cancel_customer_order_rate_last_180d FLOAT64, cancel_customer_order_rate_last_30d FLOAT64, cancel_customer_order_rate_last_365d FLOAT64, cancel_customer_order_rate_last_90d FLOAT64, cumulative_cancel_customer_order_rate FLOAT64, online_operations_cancelled_line_count_last_180d INT64, online_operations_cancelled_line_count_last_30d INT64, online_operations_cancelled_line_count_last_365d INT64, online_cancelled_order_line_count_last_90d INT64, online_cancelled_order_line_cumulative_count INT64, online_cancelled_order_lines_decayed_count_30d FLOAT64, online_cancelled_order_lines_decayed_count_60d FLOAT64, online_cancelled_order_lines_decayed_count_90d FLOAT64, online_cancelled_order_count_last_180d INT64, online_cancelled_order_count_last_30d INT64, online_cancelled_order_count_last_365d INT64, online_cancelled_order_count_last_90d INT64, online_cancelled_order_cumulative_count INT64, online_cancelled_order_rate_last_180d FLOAT64, online_cancelled_order_rate_last_30d FLOAT64, online_cancelled_order_rate_last_365d FLOAT64, online_cancelled_order_rate_last_90d FLOAT64, online_cancelled_order_cumulative_rate FLOAT64, is_customer_data_unavailable_last_365d BOOL, observed_days_count INT64, online_refund_line_count_last_180d INT64, online_refund_line_count_last_30d INT64, customer_online_refund_line_count_last_365d INT64, customer_online_refund_line_count_last_90d INT64, customer_online_refund_line_count_cumulative INT64, customer_online_refund_line_count_decay_half_life_30d FLOAT64, customer_online_refund_line_count_decay_half_life_60d FLOAT64, customer_online_refund_line_count_decay_half_life_90d FLOAT64, customer_online_refund_order_count_last_180d INT64, customer_online_refund_order_count_last_30d INT64, customer_online_refund_order_count_last_365d INT64, customer_online_refund_order_count_last_90d INT64, customer_online_refund_order_count_cumulative INT64, customer_online_refunded_order_rate_last_180d FLOAT64, customer_online_refunded_order_rate_last_30d FLOAT64, customer_online_refunded_order_rate_last_365d FLOAT64, customer_online_refunded_order_rate_last_90d FLOAT64, customer_online_refunded_order_rate_cumulative FLOAT64, customer_store_return_amount_last_180d FLOAT64, store_return_amount_last_30d FLOAT64, store_return_amount_last_365d FLOAT64, store_return_amount_last_90d FLOAT64, store_return_amount_cumulative FLOAT64, store_return_units_last_180d FLOAT64, store_return_units_last_30d FLOAT64, store_return_units_last_365d FLOAT64, store_return_units_last_90d FLOAT64, store_return_units_cumulative FLOAT64, store_return_visit_count_last_180d INT64, store_return_visit_count_last_30d INT64, store_return_visit_count_last_365d INT64, store_return_visit_count_last_90d INT64, store_return_visit_count_cumulative INT64, store_return_visit_count_decay_30d FLOAT64, store_return_visit_count_decay_60d FLOAT64, store_return_visit_count_decay_90d FLOAT64, store_return_visit_concurrent_ratio_last_180d FLOAT64, store_return_visit_concurrent_ratio_last_30d FLOAT64, store_return_visit_concurrent_ratio_last_365d FLOAT64, store_return_visit_ratio_concurrent_last_90d FLOAT64, store_return_visit_ratio_concurrent_cumulative FLOAT64, customer_bucket INT64, customer_id INT64, DATE, overall_purchase_amount_total_last_180d FLOAT64, overall_purchase_amount_total_last_30d FLOAT64, overall_purchase_amount_total_last_365d FLOAT64, overall_purchase_amount_total_last_90d FLOAT64, overall_purchase_amount_total_to_date FLOAT64, online_purchase_amount_total_last_180d FLOAT64, online_purchase_amount_total_last_30d FLOAT64, online_purchase_amount_total_last_365d FLOAT64, online_purchase_amount_total_last_90d FLOAT64, online_purchase_amount_total_to_date FLOAT64, store_purchase_amount_total_last_180d FLOAT64, store_purchase_amount_total_last_30d FLOAT64, store_purchase_amount_total_last_365d FLOAT64, store_purchase_amount_total_last_90d FLOAT64, store_purchase_amount_total_to_date FLOAT64, overall_purchase_orders_count_last_180d INT64, overall_purchase_orders_count_last_30d INT64, overall_purchase_orders_count_last_365d INT64, overall_purchase_orders_count_last_90d INT64, overall_purchase_orders_count_to_date INT64, online_purchase_orders_count_last_180d INT64, online_purchase_orders_count_last_30d INT64, online_purchase_orders_count_last_365d INT64, online_purchase_orders_count_last_90d INT64, online_purchase_orders_count_to_date INT64, store_purchase_orders_count_last_180d INT64, store_purchase_orders_count_last_30d INT64, store_purchase_orders_count_last_365d INT64, store_purchase_orders_count_last_90d INT64, store_purchase_orders_count_to_date INT64, overall_purchase_units_total_last_180d FLOAT64, overall_purchase_units_total_last_30d FLOAT64, overall_purchase_units_total_last_365d FLOAT64, overall_purchase_units_total_last_90d FLOAT64, overall_purchase_units_total_to_date FLOAT64, online_purchase_units_total_last_180d FLOAT64, online_purchase_units_total_last_30d FLOAT64, online_purchase_units_total_last_365d FLOAT64, online_purchase_units_total_last_90d FLOAT64, online_purchase_units_total_to_date FLOAT64, store_purchase_units_total_last_180d FLOAT64, store_purchase_units_total_last_30d FLOAT64, store_purchase_units_total_last_365d FLOAT64, store_purchase_units_total_last_90d FLOAT64, store_purchase_units_total_to_date FLOAT64, overall_canceled_customer_line_count_last_180d INT64, overall_canceled_customer_line_count_last_30d INT64, overall_canceled_customer_line_count_last_365d INT64, overall_canceled_customer_line_count_last_90d INT64, cumulative_cancel_customer_line_count INT64, cancel_customer_line_count_decay_30d FLOAT64, cancel_customer_line_count_decay_60d FLOAT64, cancel_customer_line_count_decay_90d FLOAT64, cancel_customer_order_count_last_180d INT64, cancel_customer_order_count_last_30d INT64, cancel_customer_order_count_last_365d INT64, cancel_customer_order_count_last_90d INT64, cumulative_cancel_customer_order_count INT64, cancel_customer_order_rate_last_180d FLOAT64, cancel_customer_order_rate_last_30d FLOAT64, cancel_customer_order_rate_last_365d FLOAT64, cancel_customer_order_rate_last_90d FLOAT64, cumulative_cancel_customer_order_rate FLOAT64, online_operations_cancelled_line_count_last_180d INT64, online_operations_cancelled_line_count_last_30d INT64, online_operations_cancelled_line_count_last_365d INT64, online_cancelled_order_line_count_last_90d INT64, online_cancelled_order_line_cumulative_count INT64, online_cancelled_order_lines_decayed_count_30d FLOAT64, online_cancelled_order_lines_decayed_count_60d FLOAT64, online_cancelled_order_lines_decayed_count_90d FLOAT64, online_cancelled_order_count_last_180d INT64, online_cancelled_order_count_last_30d INT64, online_cancelled_order_count_last_365d INT64, online_cancelled_order_count_last_90d INT64, online_cancelled_order_cumulative_count INT64, online_cancelled_order_rate_last_180d FLOAT64, online_cancelled_order_rate_last_30d FLOAT64, online_cancelled_order_rate_last_365d FLOAT64, online_cancelled_order_rate_last_90d FLOAT64, online_cancelled_order_cumulative_rate FLOAT64, is_customer_data_unavailable_last_365d BOOL, observed_days_count INT64, online_refund_line_count_last_180d INT64, online_refund_line_count_last_30d INT64, customer_online_refund_line_count_last_365d INT64, customer_online_refund_line_count_last_90d INT64, customer_online_refund_line_count_cumulative INT64, customer_online_refund_line_count_decay_half_life_30d FLOAT64, customer_online_refund_line_count_decay_half_life_60d FLOAT64, customer_online_refund_line_count_decay_half_life_90d FLOAT64, customer_online_refund_order_count_last_180d INT64, customer_online_refund_order_count_last_30d INT64, customer_online_refund_order_count_last_365d INT64, customer_online_refund_order_count_last_90d INT64, customer_online_refund_order_count_cumulative INT64, customer_online_refunded_order_rate_last_180d FLOAT64, customer_online_refunded_order_rate_last_30d FLOAT64, customer_online_refunded_order_rate_last_365d FLOAT64, customer_online_refunded_order_rate_last_90d FLOAT64, customer_online_refunded_order_rate_cumulative FLOAT64, customer_store_return_amount_last_180d FLOAT64, store_return_amount_last_30d FLOAT64, store_return_amount_last_365d FLOAT64, store_return_amount_last_90d FLOAT64, store_return_amount_cumulative FLOAT64, store_return_units_last_180d FLOAT64, store_return_units_last_30d FLOAT64, store_return_units_last_365d FLOAT64, store_return_units_last_90d FLOAT64, store_return_units_cumulative FLOAT64, store_return_visit_count_last_180d INT64, store_return_visit_count_last_30d INT64, store_return_visit_count_last_365d INT64, store_return_visit_count_last_90d INT64, store_return_visit_count_cumulative INT64, store_return_visit_count_decay_30d FLOAT64, store_return_visit_count_decay_60d FLOAT64, store_return_visit_count_decay_90d FLOAT64, store_return_visit_concurrent_ratio_last_180d FLOAT64, store_return_visit_concurrent_ratio_last_30d FLOAT64, store_return_visit_concurrent_ratio_last_365d FLOAT64, store_return_visit_ratio_concurrent_last_90d FLOAT64, store_return_visit_ratio_concurrent_cumulative FLOAT64

## customer_spend_history@1

- spec: `tables/features/level_2/customer_spend_history/spec.yaml`
- table: `campaign_features_level_2.customer_spend_history_v1`
- layer: features.level_2 · status: slice_versioned · time: as_of_measure · partition: as_of_date · grain: ['customer_id', 'as_of_date'] · known_lag_days: 1
- input: raw.campaign_send_history@3 (lookback 0, known_from None, read None..None)
- input: features.level_1.daily_customer_order_days@3 (lookback 90, known_from None, read None..None)
- columns (22): a, as_of_date, b, built, built_days_30d, built_days_90d, c, d, last_built_day, last_order_date, latest_input_day, max_input_known_date, max_input_order_date, o, orders_90d, overall_orders_last_90d, overall_spend_last_30d, overall_spend_last_90d, spend_30d, spend_90d, t, w

## customer_spend_levels@2

- spec: `tables/features/level_2/customer_spend_levels_v2/spec.yaml`
- table: `campaign_features_level_2.customer_spend_levels_v2`
- layer: features.level_2 · status: migrated_copy_only · time: as_of_measure · partition: None · grain: ['customer_id', 'cut_date', 'window'] · known_lag_days: 0
- columns (20): customer_bucket INT64, customer_id INT64, DATE, INT64, label_level_next INT64, label_level_spend_next INT64, label_level_trips_next INT64, label_spend_next FLOAT64, label_trips_next INT64, label_zero_purchase_next INT64, INT64, INT64, INT64, INT64, send_date DATE, FLOAT64, FLOAT64, INT64, INT64, window STRING

## department_transition_shares@1

- spec: `tables/features/level_2/department_transition_shares/spec.yaml`
- table: `campaign_features_level_2.department_transition_shares_v1`
- layer: features.level_2 · status: migrated_copy_only · time: as_of_measure · partition: None · grain: ['channel', 'source_category', 'destination_category'] · known_lag_days: 0

## item_deal_share@1

- spec: `tables/features/level_2/item_deal_share/spec.yaml`
- table: `campaign_features_level_2.item_deal_share_v1`
- layer: features.level_2 · status: slice_versioned · time: as_of_measure · partition: as_of_date · grain: ['channel', 'item_number', 'as_of_date'] · known_lag_days: 1
- input: features.level_1.item_price_state_weekly@1 (lookback 90, known_from None, read None..None)
- columns (16): a, as_of_date, b, built_weeks, c, expected_weeks, item_lines_count_last_90d, item_lines_with_price_state_last_90d, item_reduced_price_line_share_last_90d, last_known_at, lines, lines_with_state, max_input_known_date, reduced_lines, s, w

## item_popularity@1

- spec: `tables/features/level_2/item_popularity/spec.yaml`
- table: `campaign_features_level_2.item_popularity_v1`
- layer: features.level_2 · status: slice_versioned · time: as_of_measure · partition: as_of_date · grain: ['item_number', 'as_of_date'] · known_lag_days: 1
- input: raw.online_order_lines_with_health@2 (lookback 90, known_from 2025-09-01, read None..None)
- input: raw.store_order_lines_with_health@2 (lookback 90, known_from 2025-09-01, read None..None)
- columns (8): DATE, a, as_of_date, d, item_buyers_last_90d, item_units_last_90d, max_input_known_date, units

## item_price_position@1

- spec: `tables/features/level_2/item_price_position/spec.yaml`
- table: `campaign_features_level_2.item_price_position_v1`
- layer: features.level_2 · status: slice_versioned · time: as_of_measure · partition: as_of_date · grain: ['channel', 'item_number', 'as_of_date'] · known_lag_days: 1
- input: features.level_1.item_price_state_weekly@1 (lookback 13, known_from None, read None..None)
- input: features.level_1.item_attributes@1 (lookback 0, known_from None, read None..None)
- columns (16): STRING, a, as_of_date, items_priced, items_priced_in_subcategory, known_at, max_input_known_date, of, p, price_percentile_in_subcategory, price_to_subcategory_median_ratio, price_week_start, s, subcategory_median_price, t, w

## item_profile_brand@1

- spec: `tables/features/level_2/item_profile_brand/spec.yaml`
- table: `campaign_features_level_2.item_profile_brand_v1`
- layer: features.level_2 · status: migrated_copy_only · time: as_of_measure · partition: None · grain: ['channel', 'entity_key'] · known_lag_days: 0

## item_profile_brand_kind@1

- spec: `tables/features/level_2/item_profile_brand_kind/spec.yaml`
- table: `campaign_features_level_2.item_profile_brand_kind_v1`
- layer: features.level_2 · status: migrated_copy_only · time: as_of_measure · partition: None · grain: ['channel', 'entity_key'] · known_lag_days: 0

## item_profile_by_customer_group_brand@1

- spec: `tables/features/level_2/item_profile_by_customer_group_brand/spec.yaml`
- table: `campaign_features_level_2.item_profile_by_customer_group_brand_v1`
- layer: features.level_2 · status: migrated_copy_only · time: as_of_measure · partition: None · grain: ['entity_key', 'customer_channel_mix_and_spend_group'] · known_lag_days: 0

## item_profile_by_customer_group_category@1

- spec: `tables/features/level_2/item_profile_by_customer_group_category/spec.yaml`
- table: `campaign_features_level_2.item_profile_by_customer_group_category_v1`
- layer: features.level_2 · status: migrated_copy_only · time: as_of_measure · partition: None · grain: ['entity_key', 'customer_channel_mix_and_spend_group'] · known_lag_days: 0

## item_profile_by_customer_group_department@1

- spec: `tables/features/level_2/item_profile_by_customer_group_department/spec.yaml`
- table: `campaign_features_level_2.item_profile_by_customer_group_department_v1`
- layer: features.level_2 · status: migrated_copy_only · time: as_of_measure · partition: None · grain: ['entity_key', 'customer_channel_mix_and_spend_group'] · known_lag_days: 0

## item_profile_by_customer_group_price_tier@1

- spec: `tables/features/level_2/item_profile_by_customer_group_price_tier/spec.yaml`
- table: `campaign_features_level_2.item_profile_by_customer_group_price_tier_v1`
- layer: features.level_2 · status: migrated_copy_only · time: as_of_measure · partition: None · grain: ['entity_key', 'customer_channel_mix_and_spend_group'] · known_lag_days: 0

## item_profile_by_customer_group_super_department@1

- spec: `tables/features/level_2/item_profile_by_customer_group_super_department/spec.yaml`
- table: `campaign_features_level_2.item_profile_by_customer_group_super_department_v1`
- layer: features.level_2 · status: migrated_copy_only · time: as_of_measure · partition: None · grain: ['entity_key', 'customer_channel_mix_and_spend_group'] · known_lag_days: 0

## item_profile_category@1

- spec: `tables/features/level_2/item_profile_category/spec.yaml`
- table: `campaign_features_level_2.item_profile_category_v1`
- layer: features.level_2 · status: migrated_copy_only · time: as_of_measure · partition: None · grain: ['channel', 'entity_key'] · known_lag_days: 0

## item_profile_department@1

- spec: `tables/features/level_2/item_profile_department/spec.yaml`
- table: `campaign_features_level_2.item_profile_department_v1`
- layer: features.level_2 · status: migrated_copy_only · time: as_of_measure · partition: None · grain: ['channel', 'entity_key'] · known_lag_days: 0

## item_profile_fineline@1

- spec: `tables/features/level_2/item_profile_fineline/spec.yaml`
- table: `campaign_features_level_2.item_profile_fineline_v1`
- layer: features.level_2 · status: migrated_copy_only · time: as_of_measure · partition: None · grain: ['channel', 'entity_key'] · known_lag_days: 0

## item_profile_item@1

- spec: `tables/features/level_2/item_profile_item/spec.yaml`
- table: `campaign_features_level_2.item_profile_item_v1`
- layer: features.level_2 · status: migrated_copy_only · time: as_of_measure · partition: None · grain: ['channel', 'entity_key'] · known_lag_days: 0

## item_profile_keys@1

- spec: `tables/features/level_2/item_profile_keys/spec.yaml`
- table: `campaign_features_level_2.item_profile_keys_v1`
- layer: features.level_2 · status: migrated_copy_only · time: as_of_measure · partition: None · grain: ['catalog_item_id'] · known_lag_days: 0

## item_profile_price_tier@1

- spec: `tables/features/level_2/item_profile_price_tier/spec.yaml`
- table: `campaign_features_level_2.item_profile_price_tier_v1`
- layer: features.level_2 · status: migrated_copy_only · time: as_of_measure · partition: None · grain: ['channel', 'entity_key'] · known_lag_days: 0

## item_profile_subcategory@1

- spec: `tables/features/level_2/item_profile_subcategory/spec.yaml`
- table: `campaign_features_level_2.item_profile_subcategory_v1`
- layer: features.level_2 · status: migrated_copy_only · time: as_of_measure · partition: None · grain: ['channel', 'entity_key'] · known_lag_days: 0

## item_profile_super_department@1

- spec: `tables/features/level_2/item_profile_super_department/spec.yaml`
- table: `campaign_features_level_2.item_profile_super_department_v1`
- layer: features.level_2 · status: migrated_copy_only · time: as_of_measure · partition: None · grain: ['channel', 'entity_key'] · known_lag_days: 0

## item_repeat_buy_rate@1

- spec: `tables/features/level_2/item_repeat_buy_rate/spec.yaml`
- table: `campaign_features_level_2.item_repeat_buy_rate_v1`
- layer: features.level_2 · status: slice_versioned · time: as_of_measure · partition: as_of_date · grain: ['channel', 'item_number', 'as_of_date'] · known_lag_days: 1
- input: raw.purchase_lines_health_free@1 (lookback 365, known_from None, read None..None)
- columns (21): a, as_of_date, b, built_days, buyers, c, channel, day, first_as_of, item_buyers_count_last_365d, item_repeat_buy_rate_last_365d, item_repeat_buyers_count_last_365d, k, last_as_of_buyer, last_as_of_repeat, last_purchase_day, max_input_known_date, next_day, previous_day, repeat_buyers, s

## item_weekly_price@1

- spec: `tables/features/level_2/item_weekly_price/spec.yaml`
- table: `campaign_features_level_2.item_weekly_price_v1`
- layer: features.level_2 · status: migrated_copy_only · time: dated_snapshot · partition: week_start · grain: ['item_number', 'channel', 'week_start'] · known_lag_days: 0
- columns (9): STRING, item_number INT64, DATE, INT64, BOOL, INT64, trailing_reference_price FLOAT64, FLOAT64, DATE

## spend_same_period_last_year@1

- spec: `tables/features/level_2/spend_same_period_last_year_v1/spec.yaml`
- table: `campaign_features_level_2.spend_same_period_last_year_v1`
- layer: features.level_2 · status: migrated_copy_only · time: as_of_measure · partition: None · grain: ['row_id', 'scope_type', 'scope_id'] · known_lag_days: 0
- columns (28): customer_bucket INT64, campaign_id INT64, campaign_type STRING, customer_id INT64, is_in_may_cutoff_group BOOL, is_in_august_cutoff_group BOOL, INT64, send_date DATE, customer_send_id STRING, STRING, STRING, has_prior_year_history_with_7_day_buffer INT64, prior_year_7_day_buffer_latest_source_date DATE, overall_spend_total_year_ago_holiday_buffer_14d FLOAT64, overall_spend_total_year_ago_holiday_buffer_30d FLOAT64, overall_trips_count_year_ago_holiday_buffer_14d INT64, overall_trips_count_year_ago_holiday_buffer_30d INT64, overall_units_total_year_ago_holiday_buffer_14d FLOAT64, overall_units_total_year_ago_holiday_buffer_30d FLOAT64, has_same_period_last_year_history INT64, same_period_last_year_latest_source_date DATE, overall_spend_total_year_ago_14d FLOAT64, overall_spend_total_year_ago_30d FLOAT64, overall_trips_count_year_ago_14d INT64, overall_trips_count_year_ago_30d INT64, overall_units_total_year_ago_14d FLOAT64, overall_units_total_year_ago_30d FLOAT64, message_send_id STRING

## spend_same_period_last_year@2

- spec: `tables/features/level_2/spend_same_period_last_year_v2/spec.yaml`
- table: `campaign_features_level_2.spend_same_period_last_year_v2`
- layer: features.level_2 · status: slice_versioned · time: as_of_measure · partition: as_of_date · grain: ['customer_id', 'as_of_date'] · known_lag_days: 1
- input: raw.campaign_send_history@5 (lookback 0, known_from 2026-08-31, read None..None)
- input: features.level_1.daily_customer_order_days@4 (lookback 365, known_from 2026-08-31, read None..None)
- columns (24): a, as_of_date, b, built, built_days_14d, built_days_30d, c, d, last_built_day, last_order_date, latest_input_day, max_input_known_date, max_input_order_date, o, orders_14d, orders_30d, overall_orders_count_year_ago_14d, overall_orders_count_year_ago_30d, overall_spend_total_year_ago_14d, overall_spend_total_year_ago_30d, spend_14d, spend_30d, t, w

## super_department_transition_shares@1

- spec: `tables/features/level_2/super_department_transition_shares/spec.yaml`
- table: `campaign_features_level_2.super_department_transition_shares_v1`
- layer: features.level_2 · status: migrated_copy_only · time: as_of_measure · partition: None · grain: ['channel', 'source_category', 'destination_category'] · known_lag_days: 0

## campaign_credit_labels@2

- spec: `tables/labels/campaign_credit_labels/spec.yaml`
- table: `campaign_labels.campaign_credit_labels_v2`
- layer: labels · status: migrated_copy_only · time: as_of_measure · partition: None · grain: ['customer_id', 'scope', 'level'] · known_lag_days: 1
- columns (17): DATE, customer_bucket INT64, BOOL, BOOL, customer_id INT64, STRING, order_window_end_date DATE, STRING, STRING, campaign_send_window_status STRING, label_campaign_credited_response_within_28d INT64, label_campaign_credited_response_within_7d INT64, label_campaign_any_credited_response INT64, label_campaign_last_touch_order INT64, label_order_given_campaign_send_within_7d INT64, label_campaign_sent INT64, label_sent_and_order_within_7d INT64

## campaign_credit_labels_health_free@4

- spec: `tables/labels/campaign_credit_labels_health_free/spec.yaml`
- table: `campaign_labels.campaign_credit_labels_health_free_v4`
- layer: labels · status: migrated_copy_only · time: as_of_measure · partition: None · grain: ['customer_id', 'scope', 'level'] · known_lag_days: 1
- columns (17): DATE, customer_bucket INT64, BOOL, BOOL, customer_id INT64, STRING, order_window_end_date DATE, STRING, STRING, campaign_send_window_status STRING, label_campaign_credited_response_within_28d INT64, label_campaign_credited_response_within_7d INT64, label_campaign_any_credited_response INT64, label_campaign_last_touch_order INT64, label_order_given_campaign_send_within_7d INT64, label_campaign_sent INT64, label_sent_and_order_within_7d INT64

## campaign_credited_order_dollars@1

- spec: `tables/labels/campaign_credited_order_dollars/spec.yaml`
- table: `campaign_labels.campaign_credited_order_dollars_v1`
- layer: labels · status: slice_versioned · time: as_of_measure · partition: order_date · grain: ['customer_id', 'order_id'] · known_lag_days: 1
- input: raw.online_order_lines_health_free@1 (lookback 30, known_from 2026-08-31, read None..None)
- input: raw.crm_order_campaign_map@1 (lookback 0, known_from 2026-11-15, read None..None)
- columns (17): customer_bucket INT64, ARRAY<STRUCT<campaign_name STRING, mv STRING, campaign_type STRING, campaign_start_dt STRING, credit_dt DATE>>, STRING, STRING, STRING, DATE, STRING, credit_date DATE, customer_id INT64, FLOAT64, FLOAT64, marketing_vehicle STRING, campaign_count INT64, line_count INT64, campaign_mapping_row_count INT64, DATE, STRING

## campaign_credited_order_dollars_as_of_cut@3

- spec: `tables/labels/campaign_credited_order_dollars_as_of_cut_v3/spec.yaml`
- table: `campaign_labels.campaign_credited_order_dollars_as_of_cut_v3`
- layer: labels · status: slice_versioned · time: as_of_measure · partition: order_date · grain: ['cut_date', 'order_id'] · known_lag_days: 1
- input: raw.online_order_lines_health_free@1 (lookback 30, known_from 2026-08-31, read None..None)
- input: raw.crm_order_campaign_map@1 (lookback 0, known_from 2026-11-15, read None..None)
- columns (36): BOOL, customer_bucket INT64, ARRAY<STRUCT<campaign_name STRING, mv STRING, campaign_type STRING, credit_dt DATE>>, STRING, STRING, DATE, STRING, credit_date DATE, customer_id INT64, DATE, FLOAT64, FLOAT64, FLOAT64, campaign_count INT64, line_count INT64, campaign_mapping_row_count INT64, DATE, STRING, BOOL, customer_bucket INT64, ARRAY<STRUCT<campaign_name STRING, mv STRING, campaign_type STRING, credit_dt DATE>>, STRING, STRING, DATE, STRING, credit_date DATE, customer_id INT64, DATE, FLOAT64, FLOAT64, FLOAT64, campaign_count INT64, line_count INT64, campaign_mapping_row_count INT64, DATE, STRING

## campaign_credited_order_dollars_as_of_cut@4

- spec: `tables/labels/campaign_credited_order_dollars_as_of_cut_v4/spec.yaml`
- table: `campaign_labels.campaign_credited_order_dollars_as_of_cut_v4`
- layer: labels · status: slice_versioned · time: as_of_measure · partition: order_date · grain: ['cut_date', 'customer_id', 'order_id'] · known_lag_days: 1
- input: raw.online_order_lines_health_free@1 (lookback 30, known_from 2026-08-31, read None..None)
- input: raw.crm_order_campaign_map@1 (lookback 0, known_from 2026-11-15, read None..None)
- columns (44): BOOL, customer_bucket INT64, ARRAY<STRUCT<campaign_name STRING, mv STRING, campaign_type STRING, credit_dt DATE, credit_dt_last DATE>>, STRING, STRING, DATE, DATE, STRING, credit_date DATE, credit_date_last DATE, customer_id INT64, DATE, FLOAT64, FLOAT64, FLOAT64, campaign_count INT64, customer_count_on_order INT64, line_count INT64, campaign_mapping_row_count INT64, DATE, STRING, BOOL, BOOL, customer_bucket INT64, ARRAY<STRUCT<campaign_name STRING, mv STRING, campaign_type STRING, credit_dt DATE, credit_dt_last DATE>>, STRING, STRING, DATE, DATE, STRING, credit_date DATE, credit_date_last DATE, customer_id INT64, DATE, FLOAT64, FLOAT64, FLOAT64, campaign_count INT64, customer_count_on_order INT64, line_count INT64, campaign_mapping_row_count INT64, DATE, STRING, BOOL

## campaign_credited_order_dollars_full_horizon@3

- spec: `tables/labels/campaign_credited_order_dollars_full_horizon_v3/spec.yaml`
- table: `campaign_labels.campaign_credited_order_dollars_full_horizon_v3`
- layer: labels · status: slice_versioned · time: as_of_measure · partition: order_date · grain: ['cut_date', 'order_id'] · known_lag_days: 1
- input: raw.online_order_lines_health_free@1 (lookback 30, known_from 2026-08-31, read None..None)
- input: raw.crm_order_campaign_map@1 (lookback 0, known_from 2026-11-15, read None..None)
- columns (18): BOOL, customer_bucket INT64, ARRAY<STRUCT<campaign_name STRING, mv STRING, campaign_type STRING, credit_dt DATE>>, STRING, STRING, DATE, STRING, credit_date DATE, customer_id INT64, DATE, FLOAT64, FLOAT64, FLOAT64, campaign_count INT64, line_count INT64, campaign_mapping_row_count INT64, DATE, STRING

## campaign_credited_order_dollars_full_horizon@4

- spec: `tables/labels/campaign_credited_order_dollars_full_horizon_v4/spec.yaml`
- table: `campaign_labels.campaign_credited_order_dollars_full_horizon_v4`
- layer: labels · status: slice_versioned · time: as_of_measure · partition: order_date · grain: ['cut_date', 'customer_id', 'order_id'] · known_lag_days: 1
- input: raw.online_order_lines_health_free@1 (lookback 30, known_from 2026-08-31, read None..None)
- input: raw.crm_order_campaign_map@1 (lookback 0, known_from 2026-11-15, read None..None)
- columns (22): BOOL, customer_bucket INT64, ARRAY<STRUCT<campaign_name STRING, mv STRING, campaign_type STRING, credit_dt DATE, credit_dt_last DATE>>, STRING, STRING, DATE, DATE, STRING, credit_date DATE, credit_date_last DATE, customer_id INT64, DATE, FLOAT64, FLOAT64, FLOAT64, campaign_count INT64, customer_count_on_order INT64, line_count INT64, campaign_mapping_row_count INT64, DATE, STRING, BOOL

## campaign_outcomes@1

- spec: `tables/labels/campaign_outcomes/spec.yaml`
- table: `campaign_labels.campaign_outcomes_v1`
- layer: labels · status: migrated_copy_only · time: as_of_measure · partition: None · grain: ['customer_send_id', 'scope_type', 'scope_id'] · known_lag_days: 0
- columns (47): customer_bucket INT64, campaign_id INT64, campaign_type STRING, FLOAT64, customer_id INT64, INT64, INT64, label_is_mature_within_14d INT64, label_is_mature_within_1d INT64, label_is_mature_within_30d INT64, label_is_mature_within_3d INT64, label_is_mature_within_7d INT64, label_scope_enabled INT64, label_window_past_store_cutoff_within_14d INT64, label_window_past_store_cutoff_within_1d INT64, label_window_past_store_cutoff_within_30d INT64, label_window_past_store_cutoff_within_3d INT64, label_window_past_store_cutoff_within_7d INT64, label_scoped_click_within_1d INT64, label_scoped_click_within_3d INT64, label_scoped_click_within_7d INT64, label_scoped_net_spend_within_14d FLOAT64, label_scoped_net_spend_within_1d FLOAT64, label_scoped_net_spend_within_30d FLOAT64, label_scoped_net_spend_within_3d FLOAT64, label_scoped_net_spend_within_7d FLOAT64, label_scoped_open_within_1d INT64, label_scoped_open_within_3d INT64, label_scoped_open_within_7d INT64, label_scoped_order_within_14d INT64, label_scoped_order_within_1d INT64, label_scoped_order_within_30d INT64, label_scoped_order_within_3d INT64, label_scoped_order_within_7d INT64, label_scoped_spend_within_14d FLOAT64, label_scoped_spend_within_1d FLOAT64, label_scoped_spend_within_30d FLOAT64, label_scoped_spend_within_3d FLOAT64, label_scoped_spend_within_7d FLOAT64, INT64, send_date DATE, customer_send_id STRING, STRING, STRING, message_send_id STRING, STRING, is_store_label_window_after_cutoff INT64

## campaign_outcomes@2

- spec: `tables/labels/campaign_outcomes_v2/spec.yaml`
- table: `campaign_labels.campaign_outcomes_v2`
- layer: labels · status: migrated_copy_only · time: as_of_measure · partition: None · grain: ['customer_send_id', 'scope_type', 'scope_id'] · known_lag_days: 0
- columns (47): customer_bucket INT64, campaign_id INT64, campaign_type STRING, FLOAT64, customer_id INT64, INT64, INT64, label_is_mature_within_14d INT64, label_is_mature_within_1d INT64, label_is_mature_within_30d INT64, label_is_mature_within_3d INT64, label_is_mature_within_7d INT64, label_scope_enabled INT64, label_window_past_store_cutoff_within_14d INT64, label_window_past_store_cutoff_within_1d INT64, label_window_past_store_cutoff_within_30d INT64, label_window_past_store_cutoff_within_3d INT64, label_window_past_store_cutoff_within_7d INT64, label_scoped_click_within_1d INT64, label_scoped_click_within_3d INT64, label_scoped_click_within_7d INT64, label_scoped_net_spend_within_14d FLOAT64, label_scoped_net_spend_within_1d FLOAT64, label_scoped_net_spend_within_30d FLOAT64, label_scoped_net_spend_within_3d FLOAT64, label_scoped_net_spend_within_7d FLOAT64, label_scoped_open_within_1d INT64, label_scoped_open_within_3d INT64, label_scoped_open_within_7d INT64, label_scoped_order_within_14d INT64, label_scoped_order_within_1d INT64, label_scoped_order_within_30d INT64, label_scoped_order_within_3d INT64, label_scoped_order_within_7d INT64, label_scoped_spend_within_14d FLOAT64, label_scoped_spend_within_1d FLOAT64, label_scoped_spend_within_30d FLOAT64, label_scoped_spend_within_3d FLOAT64, label_scoped_spend_within_7d FLOAT64, INT64, send_date DATE, customer_send_id STRING, STRING, STRING, message_send_id STRING, STRING, is_store_label_window_after_cutoff INT64

## campaign_outcomes@3

- spec: `tables/labels/campaign_outcomes_v3/spec.yaml`
- table: `campaign_labels.campaign_outcomes_v3`
- layer: labels · status: migrated_copy_only · time: as_of_measure · partition: None · grain: ['customer_send_id', 'scope_type', 'scope_id'] · known_lag_days: 0
- columns (50): customer_bucket INT64, campaign_id INT64, campaign_type STRING, may_cutoff_send_sample_weight FLOAT64, august_cutoff_send_sample_weight FLOAT64, customer_id INT64, is_in_may_cutoff_group BOOL, is_in_august_cutoff_group BOOL, INT64, INT64, label_is_mature_within_14d INT64, label_is_mature_within_1d INT64, label_is_mature_within_30d INT64, label_is_mature_within_3d INT64, label_is_mature_within_7d INT64, label_scope_enabled INT64, label_window_past_store_cutoff_within_14d INT64, label_window_past_store_cutoff_within_1d INT64, label_window_past_store_cutoff_within_30d INT64, label_window_past_store_cutoff_within_3d INT64, label_window_past_store_cutoff_within_7d INT64, label_scoped_click_within_1d INT64, label_scoped_click_within_3d INT64, label_scoped_click_within_7d INT64, label_scoped_net_spend_within_14d FLOAT64, label_scoped_net_spend_within_1d FLOAT64, label_scoped_net_spend_within_30d FLOAT64, label_scoped_net_spend_within_3d FLOAT64, label_scoped_net_spend_within_7d FLOAT64, label_scoped_open_within_1d INT64, label_scoped_open_within_3d INT64, label_scoped_open_within_7d INT64, label_scoped_order_within_14d INT64, label_scoped_order_within_1d INT64, label_scoped_order_within_30d INT64, label_scoped_order_within_3d INT64, label_scoped_order_within_7d INT64, label_scoped_spend_within_14d FLOAT64, label_scoped_spend_within_1d FLOAT64, label_scoped_spend_within_30d FLOAT64, label_scoped_spend_within_3d FLOAT64, label_scoped_spend_within_7d FLOAT64, INT64, send_date DATE, customer_send_id STRING, STRING, STRING, message_send_id STRING, STRING, is_store_label_window_after_cutoff INT64

## campaign_outcomes@4

- spec: `tables/labels/campaign_outcomes_v4/spec.yaml`
- table: `campaign_labels.campaign_outcomes_v4`
- layer: labels · status: slice_versioned · time: as_of_measure · partition: send_date · grain: ['customer_send_id'] · known_lag_days: 1
- input: raw.campaign_send_history@3 (lookback 0, known_from 2026-08-31, read None..None)
- input: features.level_1.daily_customer_order_days@3 (lookback 0, known_from 2026-08-31, read None..None)
- columns (7): b, built_days, d, label_any_order_within_14d, o, s, w

## campaign_outcomes@5

- spec: `tables/labels/campaign_outcomes_v5/spec.yaml`
- table: `campaign_labels.campaign_outcomes_v5`
- layer: labels · status: slice_versioned · time: as_of_measure · partition: send_date · grain: ['customer_send_id'] · known_lag_days: 1
- input: raw.campaign_send_history@3 (lookback 0, known_from 2026-08-31, read None..None)
- input: features.level_1.daily_customer_category_activity@1 (lookback 0, known_from 2024-06-01, read None..None)
- columns (8): a, b, built_days, d, label_any_order_within_14d, o, s, w

## campaign_outcomes@6

- spec: `tables/labels/campaign_outcomes_v6/spec.yaml`
- table: `campaign_labels.campaign_outcomes_v6`
- layer: labels · status: slice_versioned · time: as_of_measure · partition: send_date · grain: ['cut_id', 'customer_send_id'] · known_lag_days: 1
- input: features.level_1.campaign_sends@6 (lookback 0, known_from None, read None..None)
- input: features.level_1.daily_customer_category_activity@1 (lookback 0, known_from None, read None..None)
- columns (28): a, b, built_days_14d, built_days_30d, c, closed_14d, closed_30d, d, is_order_day, label_any_order_within_14d, label_any_order_within_30d, label_overall_net_spend_within_14d, label_overall_net_spend_within_30d, label_overall_spend_within_14d, label_overall_spend_within_30d, net_spend, net_spend_14d, net_spend_30d, o, order_14d, order_30d, s, spend, spend_14d, spend_30d, t, w, zero

## customer_day_outcomes@1

- spec: `tables/labels/customer_day_outcomes_v1/spec.yaml`
- table: `campaign_labels.customer_day_outcomes_v1`
- layer: labels · status: migrated_copy_only · time: as_of_measure · partition: None · grain: ['customer_id', 'event_or_anchor_id', 'send_date', 'scope_type', 'scope_id'] · known_lag_days: 0
- columns (37): STRING, customer_bucket INT64, customer_id INT64, STRING, INT64, inverse_probability_weight FLOAT64, label_level_end_within_30d INT64, label_level_end_within_91d INT64, label_level_start_within_30d INT64, label_level_start_within_91d INT64, label_is_mature_within_30d INT64, label_is_mature_within_90d INT64, label_is_mature_within_91d INT64, label_customer_joined_within_30d INT64, label_customer_joined_within_91d INT64, label_scope_enabled INT64, label_spend_gross_within_30d FLOAT64, label_spend_gross_within_91d FLOAT64, label_spend_gross_health_within_30d FLOAT64, label_spend_gross_health_within_91d FLOAT64, label_spend_net_within_30d FLOAT64, label_spend_net_within_91d FLOAT64, label_source_covered INT64, label_stage_move_within_30d STRING, label_stage_move_within_91d STRING, label_window_past_store_cutoff_within_30d INT64, label_window_past_store_cutoff_within_90d INT64, label_window_past_store_cutoff_within_91d INT64, label_walmart_plus_paid_signup_within_30d INT64, label_walmart_plus_paid_signup_within_90d INT64, send_date DATE, customer_send_id STRING, STRING, STRING, STRING, is_store_label_window_after_cutoff INT64, walmart_plus_is_eligible INT64

## customer_day_outcomes@2

- spec: `tables/labels/customer_day_outcomes_v2/spec.yaml`
- table: `campaign_labels.customer_day_outcomes_v2`
- layer: labels · status: migrated_copy_only · time: as_of_measure · partition: None · grain: ['customer_id', 'event_or_anchor_id', 'send_date', 'scope_type', 'scope_id'] · known_lag_days: 0
- columns (39): STRING, customer_bucket INT64, customer_id INT64, STRING, INT64, inverse_probability_weight FLOAT64, label_level_end_within_30d INT64, label_level_end_within_91d INT64, label_level_start_within_30d INT64, label_level_start_within_91d INT64, label_is_mature_within_30d INT64, label_is_mature_within_90d INT64, label_is_mature_within_91d INT64, label_customer_active_within_365d INT64, label_customer_history_complete_within_365d INT64, label_scope_enabled INT64, label_spend_gross_within_30d FLOAT64, label_spend_gross_within_91d FLOAT64, label_spend_gross_health_within_30d FLOAT64, label_spend_gross_health_within_91d FLOAT64, label_spend_net_within_30d FLOAT64, label_spend_net_within_91d FLOAT64, label_source_covered INT64, label_stage_move_within_30d STRING, label_stage_move_within_91d STRING, label_window_past_store_cutoff_within_30d INT64, label_window_past_store_cutoff_within_90d INT64, label_window_past_store_cutoff_within_91d INT64, label_walmart_plus_paid_signup_within_30d INT64, label_walmart_plus_paid_signup_within_90d INT64, label_zero_purchase_within_30d INT64, label_zero_purchase_within_91d INT64, send_date DATE, customer_send_id STRING, STRING, STRING, STRING, is_store_label_window_after_cutoff INT64, walmart_plus_is_eligible INT64

## customer_day_outcomes@3

- spec: `tables/labels/customer_day_outcomes_v3/spec.yaml`
- table: `campaign_labels.customer_day_outcomes_v3`
- layer: labels · status: migrated_copy_only · time: as_of_measure · partition: None · grain: ['customer_id', 'event_or_anchor_id', 'send_date', 'scope_type', 'scope_id'] · known_lag_days: 0
- columns (39): STRING, customer_bucket INT64, customer_id INT64, STRING, INT64, inverse_probability_weight FLOAT64, label_level_end_within_30d INT64, label_level_end_within_91d INT64, label_level_start_within_30d INT64, label_level_start_within_91d INT64, label_is_mature_within_30d INT64, label_is_mature_within_90d INT64, label_is_mature_within_91d INT64, label_customer_active_within_365d INT64, label_customer_history_complete_within_365d INT64, label_scope_enabled INT64, label_spend_gross_within_30d FLOAT64, label_spend_gross_within_91d FLOAT64, label_spend_gross_health_within_30d FLOAT64, label_spend_gross_health_within_91d FLOAT64, label_spend_net_within_30d FLOAT64, label_spend_net_within_91d FLOAT64, label_source_covered INT64, label_stage_move_within_30d STRING, label_stage_move_within_91d STRING, label_window_past_store_cutoff_within_30d INT64, label_window_past_store_cutoff_within_90d INT64, label_window_past_store_cutoff_within_91d INT64, label_walmart_plus_paid_signup_within_30d INT64, label_walmart_plus_paid_signup_within_90d INT64, label_zero_purchase_within_30d INT64, label_zero_purchase_within_91d INT64, send_date DATE, customer_send_id STRING, STRING, STRING, STRING, is_store_label_window_after_cutoff INT64, walmart_plus_is_eligible INT64

## outcomes_union@1

- spec: `tables/labels/outcomes_union_v1/spec.yaml`
- table: `campaign_labels.outcomes_union_v1`
- layer: labels · status: migrated_copy_only · time: as_of_measure · partition: None · grain: ['row_kind', 'customer_id', 'event_or_anchor_id', 'send_date', 'scope_type', 'scope_id'] · known_lag_days: 0
- columns (73): STRING, customer_bucket INT64, campaign_id INT64, campaign_type STRING, customer_id INT64, STRING, INT64, INT64, label_level_end_within_30d INT64, label_level_end_within_91d INT64, label_level_start_within_30d INT64, label_level_start_within_91d INT64, label_is_mature_within_14d INT64, label_is_mature_within_1d INT64, label_is_mature_within_30d INT64, label_is_mature_within_3d INT64, label_is_mature_within_7d INT64, label_is_mature_within_90d INT64, label_is_mature_within_91d INT64, label_customer_active_within_365d INT64, label_customer_history_complete_within_365d INT64, label_scope_enabled INT64, label_spend_gross_within_30d FLOAT64, label_spend_gross_within_91d FLOAT64, label_spend_gross_health_within_30d FLOAT64, label_spend_gross_health_within_91d FLOAT64, label_spend_net_within_30d FLOAT64, label_spend_net_within_91d FLOAT64, label_source_covered INT64, label_stage_move_within_30d STRING, label_stage_move_within_91d STRING, label_window_past_store_cutoff_within_14d INT64, label_window_past_store_cutoff_within_1d INT64, label_window_past_store_cutoff_within_30d INT64, label_window_past_store_cutoff_within_3d INT64, label_window_past_store_cutoff_within_7d INT64, label_window_past_store_cutoff_within_90d INT64, label_window_past_store_cutoff_within_91d INT64, label_walmart_plus_paid_signup_within_30d INT64, label_walmart_plus_paid_signup_within_90d INT64, label_scoped_click_within_1d INT64, label_scoped_click_within_3d INT64, label_scoped_click_within_7d INT64, label_scoped_net_spend_within_14d FLOAT64, label_scoped_net_spend_within_1d FLOAT64, label_scoped_net_spend_within_30d FLOAT64, label_scoped_net_spend_within_3d FLOAT64, label_scoped_net_spend_within_7d FLOAT64, label_scoped_open_within_1d INT64, label_scoped_open_within_3d INT64, label_scoped_open_within_7d INT64, label_scoped_order_within_14d INT64, label_scoped_order_within_1d INT64, label_scoped_order_within_30d INT64, label_scoped_order_within_3d INT64, label_scoped_order_within_7d INT64, label_scoped_spend_within_14d FLOAT64, label_scoped_spend_within_1d FLOAT64, label_scoped_spend_within_30d FLOAT64, label_scoped_spend_within_3d FLOAT64, label_scoped_spend_within_7d FLOAT64, label_zero_purchase_within_30d INT64, label_zero_purchase_within_91d INT64, INT64, send_date DATE, customer_send_id STRING, STRING, FLOAT64, STRING, STRING, STRING, is_store_label_window_after_cutoff INT64, walmart_plus_is_eligible INT64

## outcomes_union@2

- spec: `tables/labels/outcomes_union_v2/spec.yaml`
- table: `campaign_labels.outcomes_union_v2`
- layer: labels · status: migrated_copy_only · time: as_of_measure · partition: None · grain: ['row_kind', 'customer_id', 'event_or_anchor_id', 'send_date', 'scope_type', 'scope_id'] · known_lag_days: 0
- columns (77): STRING, customer_bucket INT64, campaign_id INT64, campaign_type STRING, may_cutoff_send_sample_weight FLOAT64, august_cutoff_send_sample_weight FLOAT64, customer_id INT64, STRING, is_in_may_cutoff_group BOOL, is_in_august_cutoff_group BOOL, INT64, INT64, label_level_end_within_30d INT64, label_level_end_within_91d INT64, label_level_start_within_30d INT64, label_level_start_within_91d INT64, label_is_mature_within_14d INT64, label_is_mature_within_1d INT64, label_is_mature_within_30d INT64, label_is_mature_within_3d INT64, label_is_mature_within_7d INT64, label_is_mature_within_90d INT64, label_is_mature_within_91d INT64, label_customer_active_within_365d INT64, label_customer_history_complete_within_365d INT64, label_scope_enabled INT64, label_spend_gross_within_30d FLOAT64, label_spend_gross_within_91d FLOAT64, label_spend_gross_health_within_30d FLOAT64, label_spend_gross_health_within_91d FLOAT64, label_spend_net_within_30d FLOAT64, label_spend_net_within_91d FLOAT64, label_source_covered INT64, label_stage_move_within_30d STRING, label_stage_move_within_91d STRING, label_window_past_store_cutoff_within_14d INT64, label_window_past_store_cutoff_within_1d INT64, label_window_past_store_cutoff_within_30d INT64, label_window_past_store_cutoff_within_3d INT64, label_window_past_store_cutoff_within_7d INT64, label_window_past_store_cutoff_within_90d INT64, label_window_past_store_cutoff_within_91d INT64, label_walmart_plus_paid_signup_within_30d INT64, label_walmart_plus_paid_signup_within_90d INT64, label_scoped_click_within_1d INT64, label_scoped_click_within_3d INT64, label_scoped_click_within_7d INT64, label_scoped_net_spend_within_14d FLOAT64, label_scoped_net_spend_within_1d FLOAT64, label_scoped_net_spend_within_30d FLOAT64, label_scoped_net_spend_within_3d FLOAT64, label_scoped_net_spend_within_7d FLOAT64, label_scoped_open_within_1d INT64, label_scoped_open_within_3d INT64, label_scoped_open_within_7d INT64, label_scoped_order_within_14d INT64, label_scoped_order_within_1d INT64, label_scoped_order_within_30d INT64, label_scoped_order_within_3d INT64, label_scoped_order_within_7d INT64, label_scoped_spend_within_14d FLOAT64, label_scoped_spend_within_1d FLOAT64, label_scoped_spend_within_30d FLOAT64, label_scoped_spend_within_3d FLOAT64, label_scoped_spend_within_7d FLOAT64, label_zero_purchase_within_30d INT64, label_zero_purchase_within_91d INT64, INT64, send_date DATE, customer_send_id STRING, STRING, FLOAT64, STRING, STRING, STRING, is_store_label_window_after_cutoff INT64, walmart_plus_is_eligible INT64

## campaign_send_history@3

- spec: `tables/raw/campaign_send_history/spec.yaml`
- table: `campaign_raw.campaign_send_history_v3`
- layer: raw · status: slice_versioned · time: dated_snapshot · partition: send_date · grain: ['customer_send_id'] · known_lag_days: 0
- input: legacy.cce_camp_send_spine_c0831_v3 (lookback 0, known_from 2026-08-31, read None..None)
- input: legacy.segr_campaign_info_v1 (lookback 0, known_from None, read None..None)
- columns (24): STRING, customer_bucket INT64, STRING, STRING, customer_id INT64, DATE, STRING, campaign_id_count INT64, canvas_id_count INT64, DATE, INT64, source STRING, STRING, customer_bucket INT64, STRING, STRING, customer_id INT64, DATE, STRING, campaign_id_count INT64, canvas_id_count INT64, DATE, INT64, source STRING

## campaign_send_history@1

- spec: `tables/raw/campaign_send_history_v1/spec.yaml`
- table: `campaign_raw.campaign_send_history_v1`
- layer: raw · status: slice_versioned · time: dated_snapshot · partition: send_date · grain: ['send_date', 'channel', 'customer_id', 'message_id'] · known_lag_days: 1
- input: legacy.cce_idmap_precut_c0831_v1 (lookback 0, known_from 2026-08-31, read None..None)
- input: raw.crm_program_windows@1 (lookback 0, known_from None, read None..None)
- input: raw.crm_activity_daily@1 (lookback 0, known_from None, read None..None)
- input: raw.crm_activity_slim@1 (lookback 0, known_from None, read None..None)
- columns (10): STRING, customer_bucket INT64, STRING, STRING, customer_id INT64, STRING, STRING, DATE, INT64, source STRING

## campaign_send_history@2

- spec: `tables/raw/campaign_send_history_v2/spec.yaml`
- table: `campaign_raw.campaign_send_history_v2`
- layer: raw · status: slice_versioned · time: dated_snapshot · partition: send_date · grain: ['send_date', 'channel', 'customer_id', 'message_id'] · known_lag_days: 1
- input: raw.campaign_send_history@1 (lookback 0, known_from 2026-08-31, read None..None)
- columns (10): STRING, customer_bucket INT64, STRING, STRING, customer_id INT64, STRING, STRING, DATE, INT64, source STRING

## campaign_send_history@4

- spec: `tables/raw/campaign_send_history_v4/spec.yaml`
- table: `campaign_raw.campaign_send_history_v4`
- layer: raw · status: slice_versioned · time: dated_snapshot · partition: send_date · grain: ['send_date', 'channel', 'customer_id', 'map_source', 'message_id'] · known_lag_days: 1
- input: legacy.cce_idmap_precut_c0831_v1 (lookback 0, known_from 2026-08-31, read None..None)
- input: raw.crm_program_windows@1 (lookback 0, known_from None, read None..None)
- input: raw.crm_activity_daily@1 (lookback 0, known_from None, read None..None)
- input: raw.crm_activity_slim@1 (lookback 0, known_from None, read None..None)
- columns (15): a, braze_campaign_id, campaign_send_log_id, canvas_id, channel, customer_bucket, customer_id, input, k, loaded, r, s, send_date, send_rows, source

## campaign_setup_text@1

- spec: `tables/raw/campaign_setup_text_v1/spec.yaml`
- table: `campaign_raw.campaign_setup_text_v1`
- layer: raw · status: slice_versioned · time: dated_snapshot · partition: as_of_date · grain: ['as_of_date', 'campaign_id'] · known_lag_days: 0
- input: legacy.segr_campaign_info_v1 (lookback 0, known_from None, read None..None)
- columns (22): allow_braze, as_of_date, braze_description, c, d, email_body_text, email_preheader, email_subject, hero_brand, hero_l0, hero_l1, i, in, known_from_date, push_alert, source_hash, t, wf_campaign_type, wf_l0, wf_marketing_tags, wf_story_name, wf_theme

## crm_activity_daily@1

- spec: `tables/raw/crm_activity_daily/spec.yaml`
- table: `campaign_raw.crm_activity_daily_v1`
- layer: raw · status: slice_versioned · time: dated_snapshot · partition: activity_date · grain: ['activity_date', 'channel', 'campaign_send_log_id', 'message_id'] · known_lag_days: 1
- input: legacy.crm_activity (lookback 0, known_from None, read None..None)
- input: legacy.cce_idmap_precut_c0831_v1 (lookback 0, known_from 2026-08-31, read None..None)
- columns (20): DATE, INT64, STRING, STRING, STRING, STRING, INT64, INT64, customer_id INT64, INT64, machine_open_row_count INT64, STRING, message_type STRING, INT64, campaign_send_log_id STRING, INT64, STRING, INT64, STRING, INT64

## crm_activity_slim@1

- spec: `tables/raw/crm_activity_slim/spec.yaml`
- table: `campaign_raw.crm_activity_slim_v1`
- layer: raw · status: migrated_copy_only · time: dated_snapshot · partition: activity_date · grain: ['activity_date', 'vehicle', 'activity_type', 'data_source', 'campaign_send_log_id', 'message_id', 'timestamp'] · known_lag_days: 1
- columns (25): DATE, STRING, STRING, STRING, STRING, STRING, STRING, device_current_load_date STRING, device_current_run_id STRING, STRING, event_batch_id STRING, event_group_id STRING, event_prediction_date STRING, event_prediction_hour STRING, event_status_code STRING, hashed_email STRING, STRING, campaign_send_log_id STRING, STRING, STRING, STRING, timestamp INT64, STRING, STRING, STRING

## crm_campaign_daily@1

- spec: `tables/raw/crm_campaign_daily/spec.yaml`
- table: `campaign_raw.crm_campaign_daily_v1`
- layer: raw · status: slice_versioned · time: dated_snapshot · partition: campaign_date · grain: ['campaign_name', 'campaign_date'] · known_lag_days: 1
- input: legacy.crm_campaign_performance_overall (lookback 0, known_from None, read None..None)
- columns (40): STRING, INT64, DATE, STRING, STRING, STRING, STRING, STRING, STRING, STRING, INT64, campaign_business_unit STRING, INT64, STRING, duplicate_row_count INT64, STRING, campaign_order_sales_amount NUMERIC, pickup_and_delivery_order_sales_amount NUMERIC, us_general_merchandise_order_sales_amount NUMERIC, placed_sales_amount NUMERIC, BOOL, STRING, STRING, STRING, INT64, opt_out_count INT64, INT64, online_pickup_delivery_order_count INT64, us_general_merchandise_order_count INT64, STRING, INT64, BOOL, DATE, STRING, STRING, STRING, INT64, INT64, INT64, INT64

## crm_campaign_groups@1

- spec: `tables/raw/crm_campaign_groups/spec.yaml`
- table: `campaign_raw.crm_campaign_groups_v1`
- layer: raw · status: migrated_copy_only · time: slowly_changing_attribute · partition: None · grain: ['campaign_key', 'channel', 'axis', 'group', 'source', 'rule_version'] · known_lag_days: 0
- columns (9): STRING, STRING, STRING, STRING, STRING, STRING, STRING, STRING, FLOAT64

## crm_campaign_groups_window_b@1

- spec: `tables/raw/crm_campaign_groups_window_b/spec.yaml`
- table: `campaign_raw.crm_campaign_groups_window_b_v1`
- layer: raw · status: migrated_copy_only · time: slowly_changing_attribute · partition: None · grain: ['campaign_key', 'channel', 'axis', 'group', 'source', 'rule_version'] · known_lag_days: 0
- columns (9): STRING, STRING, STRING, STRING, STRING, STRING, STRING, STRING, FLOAT64

## crm_campaign_name_types@1

- spec: `tables/raw/crm_campaign_name_types/spec.yaml`
- table: `campaign_raw.crm_campaign_name_types_v1`
- layer: raw · status: migrated_copy_only · time: slowly_changing_attribute · partition: None · grain: ['uppercase_campaign_name'] · known_lag_days: 0
- columns (7): STRING, STRING, STRING, BOOL, uppercase_campaign_name STRING, STRING, STRING

## crm_campaign_types@1

- spec: `tables/raw/crm_campaign_types/spec.yaml`
- table: `campaign_raw.crm_campaign_types_v1`
- layer: raw · status: slice_versioned · time: slowly_changing_attribute · partition: None · grain: ['campaign_key'] · known_lag_days: 0
- input: raw.crm_campaign_groups@1 (lookback 0, known_from None, read None..None)
- columns (9): STRING, STRING, STRING, STRING, FLOAT64, STRING, BOOL, STRING, STRING

## crm_campaigns@1

- spec: `tables/raw/crm_campaigns/spec.yaml`
- table: `campaign_raw.crm_campaigns_v1`
- layer: raw · status: slice_versioned · time: slowly_changing_attribute · partition: None · grain: ['campaign_name'] · known_lag_days: 1
- input: raw.crm_campaign_daily@1 (lookback 0, known_from None, read None..None)
- columns (29): STRING, INT64, STRING, STRING, STRING, STRING, INT64, STRING, INT64, DATE, campaign_order_sales_amount NUMERIC, INT64, DATE, STRING, STRING, STRING, audience_segment_count INT64, channel_count INT64, copy_count INT64, opt_out_count INT64, INT64, INT64, INT64, DATE, STRING, STRING, INT64, INT64, INT64

## crm_eligibility_flags@1

- spec: `tables/raw/crm_eligibility_flags/spec.yaml`
- table: `campaign_raw.crm_eligibility_flags_v1`
- layer: raw · status: slice_versioned · time: dated_snapshot · partition: load_dt · grain: ['load_dt', 'run_id', 'campaign_send_log_id'] · known_lag_days: 1
- input: legacy.cce_idmap_precut_c0831_v1 (lookback 0, known_from 2026-08-31, read None..None)
- input: legacy.cmpdata_elig_flags (lookback 0, known_from None, read None..None)
- columns (30): has_android_app INT64, is_android_device_level_push_subscribed INT64, INT64, BOOL, BOOL, customer_id INT64, STRING, is_email_hard_bounced INT64, is_email_marked_as_spam INT64, is_guest INT64, hashed_email STRING, has_ios_app INT64, is_ios_device_push_subscribed INT64, INT64, BOOL, BOOL, INT64, INT64, INT64, DATE, INT64, INT64, INT64, INT64, has_marketing_email_preference INT64, campaign_send_log_id STRING, STRING, is_push_subscribed INT64, STRING, INT64

## crm_engagement_daily@1

- spec: `tables/raw/crm_engagement_daily/spec.yaml`
- table: `campaign_raw.crm_engagement_daily_v1`
- layer: raw · status: slice_versioned · time: dated_snapshot · partition: d · grain: ['customer_id', 'd', 'channel'] · known_lag_days: 1
- input: legacy.cce_idmap_precut_c0831_v1 (lookback 0, known_from 2026-08-31, read None..None)
- input: raw.crm_program_windows@1 (lookback 0, known_from None, read None..None)
- input: raw.crm_activity_daily@1 (lookback 0, known_from None, read None..2026-05-15)
- input: raw.crm_activity_slim@1 (lookback 0, known_from None, read 2026-05-16..None)
- columns (9): STRING, click_messages INT64, INT64, customer_id INT64, DATE, open_messages INT64, INT64, send_messages INT64, STRING

## crm_message_campaign_bridge@1

- spec: `tables/raw/crm_message_campaign_bridge/spec.yaml`
- table: `campaign_raw.crm_message_campaign_bridge_v1`
- layer: raw · status: slice_versioned · time: slowly_changing_attribute · partition: None · grain: ['channel', 'message_id', 'campaign_name'] · known_lag_days: 1
- input: legacy.cce_camp_send_mapstatus_c0831_v3 (lookback 0, known_from None, read None..None)
- input: raw.crm_activity_daily@1 (lookback 0, known_from None, read None..None)
- input: raw.crm_responders@1 (lookback 0, known_from None, read None..None)
- columns (8): STRING, STRING, INT64, FLOAT64, STRING, campaign_name_count INT64, INT64, INT64

## crm_message_campaign_bridge_window_b@1

- spec: `tables/raw/crm_message_campaign_bridge_window_b/spec.yaml`
- table: `campaign_raw.crm_message_campaign_bridge_window_b_v1`
- layer: raw · status: slice_versioned · time: slowly_changing_attribute · partition: None · grain: ['channel', 'message_id', 'campaign_name'] · known_lag_days: 1
- input: legacy.cce_idmap_precut_c0831_v1 (lookback 0, known_from 2026-08-31, read None..None)
- input: raw.crm_activity_slim@1 (lookback 0, known_from None, read None..None)
- input: raw.crm_responders@1 (lookback 0, known_from None, read None..None)
- columns (8): STRING, STRING, INT64, FLOAT64, STRING, campaign_name_count INT64, INT64, INT64

## crm_message_campaign_names@1

- spec: `tables/raw/crm_message_campaign_names/spec.yaml`
- table: `campaign_raw.crm_message_campaign_names_v1`
- layer: raw · status: slice_versioned · time: slowly_changing_attribute · partition: None · grain: ['channel', 'message_id'] · known_lag_days: 1
- input: raw.crm_messages@1 (lookback 0, known_from None, read None..None)
- input: raw.crm_message_campaign_bridge@1 (lookback 0, known_from 2026-03-30, read None..None)
- input: raw.crm_message_days@1 (lookback 0, known_from None, read None..None)
- columns (21): STRING, STRING, STRING, STRING, INT64, FLOAT64, co_occurrence_campaign_name STRING, STRING, STRING, STRING, INT64, INT64, DATE, DATE, STRING, STRING, INT64, INT64, BOOL, STRING, STRING

## crm_message_campaign_names_window_b@1

- spec: `tables/raw/crm_message_campaign_names_window_b/spec.yaml`
- table: `campaign_raw.crm_message_campaign_names_window_b_v1`
- layer: raw · status: slice_versioned · time: slowly_changing_attribute · partition: None · grain: ['channel', 'send_month', 'id_key'] · known_lag_days: 1
- input: legacy.cce_idmap_precut_c0831_v1 (lookback 0, known_from 2026-08-31, read None..None)
- input: raw.crm_activity_slim@1 (lookback 0, known_from None, read None..None)
- input: raw.crm_messages@1 (lookback 0, known_from None, read None..None)
- input: raw.crm_message_campaign_bridge_window_b@1 (lookback 0, known_from None, read None..None)
- input: raw.crm_message_campaign_names@1 (lookback 0, known_from None, read None..None)
- columns (15): STRING, STRING, STRING, STRING, STRING, DATE, STRING, DATE, STRING, STRING, INT64, INT64, DATE, INT64, STRING

## crm_message_campaign_types@1

- spec: `tables/raw/crm_message_campaign_types/spec.yaml`
- table: `campaign_raw.crm_message_campaign_types_v1`
- layer: raw · status: slice_versioned · time: slowly_changing_attribute · partition: None · grain: ['channel', 'message_id'] · known_lag_days: 1
- input: legacy.campaign_mech_name_dim_v1 (lookback 0, known_from None, read None..None)
- input: raw.crm_message_campaign_names@1 (lookback 0, known_from None, read None..None)
- input: raw.crm_campaign_types@1 (lookback 0, known_from None, read None..None)
- columns (9): STRING, STRING, STRING, INT64, STRING, DATE, DATE, STRING, STRING

## crm_message_days@1

- spec: `tables/raw/crm_message_days/spec.yaml`
- table: `campaign_raw.crm_message_days_v1`
- layer: raw · status: slice_versioned · time: slowly_changing_attribute · partition: None · grain: ['channel', 'message_id'] · known_lag_days: 1
- input: legacy.cce_camp_send_mapstatus_c0831_v3 (lookback 0, known_from None, read None..None)
- input: raw.crm_activity_daily@1 (lookback 0, known_from None, read None..None)
- columns (7): STRING, INT64, DATE, DATE, STRING, INT64, INT64

## crm_messages@1

- spec: `tables/raw/crm_messages/spec.yaml`
- table: `campaign_raw.crm_messages_v1`
- layer: raw · status: migrated_copy_only · time: slowly_changing_attribute · partition: None · grain: ['campaign_name', 'message_id'] · known_lag_days: 1
- columns (43): STRING, braze_audience_estimate STRING, STRING, STRING, STRING, STRING, STRING, STRING, STRING, STRING, STRING, STRING, STRING, STRING, STRING, STRING, STRING, STRING, STRING, end_date STRING, STRING, campaign_level_0 STRING, STRING, STRING, STRING, STRING, is_eligibility_recheck_required STRING, eligibility_recheck_window STRING, STRING, STRING, STRING, segmentr_audience_estimate STRING, STRING, start_date STRING, STRING, STRING, STRING, STRING, STRING, STRING, STRING, STRING, STRING

## crm_order_campaign_map@1

- spec: `tables/raw/crm_order_campaign_map/spec.yaml`
- table: `campaign_raw.crm_order_campaign_map_v1`
- layer: raw · status: migrated_copy_only · time: dated_snapshot · partition: dt · grain: ['dt', 'sales_order_number', 'campaign_name', 'campaign_start_date', 'campaign_marketing_vehicle', 'actvt_bu'] · known_lag_days: 1
- columns (24): STRING, STRING, campaign_start_date STRING, STRING, STRING, STRING, campaign_business_unit STRING, STRING, customer_account_map_id STRING, STRING, DATE, date_timestamp STRING, STRING, order_sales_amount FLOAT64, placed_order_sales_amount FLOAT64, hit_timestamp_gmt INT64, STRING, campaign_marketing_vehicle STRING, STRING, INT64, sales_order_number STRING, STRING, is_t360_mapped STRING, STRING

## crm_planning_events_daily@1

- spec: `tables/raw/crm_planning_events_daily/spec.yaml`
- table: `campaign_raw.crm_planning_events_daily_v1`
- layer: raw · status: slice_versioned · time: dated_snapshot · partition: activity_date · grain: ['activity_date', 'channel', 'data_source', 'activity_type', 'campaign_send_log_id'] · known_lag_days: 1
- input: legacy.crm_activity (lookback 0, known_from None, read None..None)
- input: legacy.cce_idmap_precut_c0831_v1 (lookback 0, known_from 2026-08-31, read None..None)
- columns (7): DATE, STRING, STRING, customer_id INT64, STRING, INT64, campaign_send_log_id STRING

## crm_program_windows@1

- spec: `tables/raw/crm_program_windows/spec.yaml`
- table: `campaign_raw.crm_program_windows_v1`
- layer: raw · status: migrated_copy_only · time: slowly_changing_attribute · partition: None · grain: ['send_start', 'send_end'] · known_lag_days: 0
- columns (6): duplicate_load_dates ARRAY<DATE>, label_as_of_date DATE, DATE, INT64, DATE, DATE

## crm_push_attempts_daily@1

- spec: `tables/raw/crm_push_attempts_daily/spec.yaml`
- table: `campaign_raw.crm_push_attempts_daily_v1`
- layer: raw · status: slice_versioned · time: dated_snapshot · partition: day · grain: ['day', 'customer_id'] · known_lag_days: 2
- input: legacy.cce_idmap_precut_c0831_v1 (lookback 0, known_from 2026-08-31, read None..None)
- input: raw.crm_activity_slim@1 (lookback 1, known_from None, read None..None)
- input: raw.crm_message_campaign_names_window_b@1 (lookback 0, known_from None, read None..None)
- columns (14): push_batch_send_attempt_count INT64, push_batch_handoff_without_send_count INT64, push_batch_handoff_non_2xx_count INT64, push_trigger_handoff_count INT64, push_post_purchase_handoff_count INT64, push_unnamed_trigger_handoff_count INT64, BOOL, customer_id INT64, DATE, first_batch_attempt_timestamp TIMESTAMP, STRING, INT64, DATE, STRING

## crm_push_preferences@1

- spec: `tables/raw/crm_push_preferences/spec.yaml`
- table: `campaign_raw.crm_push_preferences_v1`
- layer: raw · status: slice_versioned · time: dated_snapshot · partition: load_dt · grain: ['load_dt', 'run_id', 'campaign_send_log_id'] · known_lag_days: 1
- input: legacy.cce_idmap_precut_c0831_v1 (lookback 0, known_from 2026-08-31, read None..None)
- input: legacy.cmpdata_push_pref (lookback 0, known_from None, read None..None)
- columns (10): has_android_app INT64, is_android_device_level_push_subscribed INT64, has_ios_app INT64, is_ios_device_push_subscribed INT64, BOOL, source_load_date STRING, DATE, campaign_send_log_id STRING, is_push_subscribed INT64, STRING

## crm_responders@1

- spec: `tables/raw/crm_responders/spec.yaml`
- table: `campaign_raw.crm_responders_v1`
- layer: raw · status: slice_versioned · time: dated_snapshot · partition: response_date · grain: ['response_date', 'channel', 'campaign_send_log_id', 'campaign_name', 'campaign_start_date'] · known_lag_days: 1
- input: legacy.cce_idmap_precut_c0831_v1 (lookback 0, known_from 2026-08-31, read None..None)
- input: raw.crm_visit_campaign_map@1 (lookback 0, known_from None, read None..None)
- input: raw.crm_order_campaign_map@1 (lookback 0, known_from None, read None..None)
- columns (12): STRING, campaign_start_date DATE, STRING, customer_id INT64, campaign_order_sales_amount FLOAT64, placed_sales_amount FLOAT64, INT64, INT64, campaign_send_log_id STRING, DATE, INT64, INT64

## crm_sends@1

- spec: `tables/raw/crm_sends/spec.yaml`
- table: `campaign_raw.crm_sends_v1`
- layer: raw · status: slice_versioned · time: dated_snapshot · partition: send_date · grain: ['send_date', 'channel', 'campaign_send_log_id', 'message_id'] · known_lag_days: 8
- input: legacy.cce_camp_send_mapstatus_c0831_v3 (lookback 0, known_from None, read None..None)
- input: raw.crm_activity_daily@1 (lookback 0, known_from None, read None..None)
- columns (15): BOOL, STRING, BOOL, BOOL, customer_id INT64, BOOL, BOOL, STRING, BOOL, campaign_send_log_id STRING, INT64, DATE, INT64, BOOL, BOOL

## crm_sends_with_window@1

- spec: `tables/raw/crm_sends_with_window/spec.yaml`
- table: `campaign_raw.crm_sends_with_window_v1`
- layer: raw · status: slice_versioned · time: dated_snapshot · partition: send_date · grain: ['send_date', 'channel', 'campaign_send_log_id', 'message_id'] · known_lag_days: 8
- input: legacy.cce_camp_send_mapstatus_c0831_v3 (lookback 0, known_from 2026-08-31, read None..None)
- input: raw.crm_sends@1 (lookback 0, known_from None, read None..None)
- input: raw.crm_program_windows@1 (lookback 0, known_from None, read None..None)
- columns (17): BOOL, STRING, BOOL, BOOL, customer_id INT64, BOOL, is_duplicate_load_day BOOL, BOOL, STRING, BOOL, campaign_send_log_id STRING, INT64, DATE, INT64, BOOL, BOOL, BOOL

## crm_sent_customer_totals@1

- spec: `tables/raw/crm_sent_customer_totals/spec.yaml`
- table: `campaign_raw.crm_sent_customer_totals_v1`
- layer: raw · status: slice_versioned · time: slowly_changing_attribute · partition: None · grain: ['channel', 'campaign_send_log_id'] · known_lag_days: 8
- input: legacy.cce_camp_send_mapstatus_c0831_v3 (lookback 0, known_from 2026-08-31, read None..None)
- input: raw.crm_sends@1 (lookback 0, known_from None, read None..None)
- columns (15): STRING, INT64, INT64, customer_id INT64, INT64, INT64, DATE, DATE, INT64, INT64, campaign_send_log_id STRING, INT64, INT64, INT64, INT64

## crm_trigger_events_daily@1

- spec: `tables/raw/crm_trigger_events_daily/spec.yaml`
- table: `campaign_raw.crm_trigger_events_daily_v1`
- layer: raw · status: slice_versioned · time: dated_snapshot · partition: day · grain: ['day', 'customer_id'] · known_lag_days: 1
- input: legacy.cce_idmap_precut_c0831_v1 (lookback 0, known_from 2026-08-31, read None..None)
- input: raw.crm_activity_slim@1 (lookback 1, known_from None, read None..None)
- input: raw.crm_message_campaign_names_window_b@1 (lookback 0, known_from 2026-11-17, read None..None)
- input: raw.crm_campaign_name_types@1 (lookback 0, known_from 2026-11-17, read None..None)
- columns (8): push_browse_cart_trigger_handoff_count INT64, BOOL, customer_id INT64, DATE, email_browse_cart_trigger_send_count INT64, first_email_browse_cart_trigger_timestamp TIMESTAMP, STRING, INT64

## crm_unsubscribes_daily@1

- spec: `tables/raw/crm_unsubscribes_daily/spec.yaml`
- table: `campaign_raw.crm_unsubscribes_daily_v1`
- layer: raw · status: slice_versioned · time: dated_snapshot · partition: activity_date · grain: ['activity_date', 'channel', 'message_id'] · known_lag_days: 1
- input: legacy.cce_camp_send_mapstatus_c0831_v3 (lookback 0, known_from 2026-08-31, read None..None)
- input: raw.crm_activity_daily@1 (lookback 0, known_from None, read None..None)
- columns (10): DATE, STRING, keyed_customer_ids_sent INT64, keyed_customer_ids_unsubscribed INT64, STRING, campaign_send_log_ids_bounced_count INT64, campaign_send_log_ids_sent_count INT64, campaign_send_log_ids_unsubscribed_count INT64, campaign_send_log_ids_unsubscribed_same_day_send_count INT64, INT64

## crm_visit_campaign_aggregate_20261115@1

- spec: `tables/raw/crm_visit_campaign_aggregate_20261115/spec.yaml`
- table: `campaign_raw.crm_visit_campaign_aggregate_20261115_v1`
- layer: raw · status: migrated_copy_only · time: slowly_changing_attribute · partition: None · grain: ['campaign_type', 'campaign_marketing_vehicle'] · known_lag_days: 0
- columns (4): STRING, campaign_marketing_vehicle STRING, customer_count INT64, row_count INT64

## crm_visit_campaign_map@1

- spec: `tables/raw/crm_visit_campaign_map/spec.yaml`
- table: `campaign_raw.crm_visit_campaign_map_v1`
- layer: raw · status: migrated_copy_only · time: dated_snapshot · partition: dt · grain: ['dt', 'visit_id', 'campaign_name', 'campaign_start_date', 'campaign_marketing_vehicle', 'pg_cust_acct_id'] · known_lag_days: 1
- columns (6): STRING, campaign_start_date STRING, DATE, campaign_marketing_vehicle STRING, STRING, STRING

## customer_track_snapshot@1

- spec: `tables/raw/customer_track_snapshot/spec.yaml`
- table: `campaign_raw.customer_track_snapshot_v1`
- layer: raw · status: migrated_copy_only · time: dated_snapshot · partition: snapshot_end_dt · grain: ['snapshot_end_dt', 'customer_id'] · known_lag_days: 1
- columns (23): INT64, previous_activity_band INT64, customer_basket_mission_code INT64, customer_channel_mix_code INT64, customer_digital_engagement_code INT64, customer_geographic_settlement_code INT64, customer_online_fulfillment_mode_code INT64, customer_shopping_frequency_code INT64, customer_spend_tier_code INT64, customer_trip_style_code INT64, customer_walmart_plus_membership_code INT64, customer_id INT64, INT64, STRING, STRING, previous_snapshot_date DATE, DATE, omnichannel_purchase_recency_days INT64, trailing_52_week_online_order_count INT64, store_order_count INT64, STRING, week_now INT64, week_previous INT64

## geo_bls_laus_county@1

- spec: `tables/raw/geo_bls_laus_county/spec.yaml`
- table: `campaign_raw.geo_bls_laus_county_v1`
- layer: raw · status: migrated_copy_only · time: dated_snapshot · partition: None · grain: ['county_fips', 'month_date'] · known_lag_days: 0
- columns (13): STRING, STRING, INT64, STRING, BOOL, INT64, INT64, DATE, STRING, STRING, INT64, FLOAT64, INT64

## geo_cdc_places_zcta@1

- spec: `tables/raw/geo_cdc_places_zcta/spec.yaml`
- table: `campaign_raw.geo_cdc_places_zcta_v1`
- layer: raw · status: migrated_copy_only · time: slowly_changing_attribute · partition: None · grain: ['zip_code_tabulation_area_5_id'] · known_lag_days: 0
- columns (126): lack_of_health_insurance_crude_prevalence_confidence_interval_high FLOAT64, lack_of_health_insurance_crude_prevalence_confidence_interval_low FLOAT64, lack_of_health_insurance_crude_prevalence FLOAT64, arthritis_crude_prevalence_95_percent_confidence_interval_high FLOAT64, arthritis_crude_prevalence_95_percent_confidence_interval_low FLOAT64, arthritis_crude_prevalence FLOAT64, binge_drinking_crude_prevalence_confidence_interval_high FLOAT64, binge_drinking_crude_prevalence_confidence_interval_low FLOAT64, binge_drinking_crude_prevalence FLOAT64, high_blood_pressure_crude_prevalence_confidence_interval_high FLOAT64, high_blood_pressure_crude_prevalence_confidence_interval_low FLOAT64, high_blood_pressure_crude_prevalence FLOAT64, blood_pressure_medication_crude_prevalence_confidence_interval_high FLOAT64, blood_pressure_medication_crude_prevalence_confidence_interval_low FLOAT64, blood_pressure_medication_crude_prevalence FLOAT64, cancer_crude_prevalence_95_percent_confidence_interval_high FLOAT64, cancer_crude_prevalence_95_percent_confidence_interval_low FLOAT64, cancer_crude_prevalence FLOAT64, asthma_crude_prevalence_confidence_interval_high FLOAT64, asthma_crude_prevalence_confidence_interval_low FLOAT64, asthma_crude_prevalence FLOAT64, coronary_heart_disease_crude_prevalence_95_percent_confidence_interval_high FLOAT64, coronary_heart_disease_crude_prevalence_95_percent_confidence_interval_low FLOAT64, coronary_heart_disease_crude_prevalence FLOAT64, checkup_crude_prevalence_upper_95_percent_confidence_bound FLOAT64, checkup_crude_prevalence_lower_95_percent_confidence_bound FLOAT64, checkup_crude_prevalence_percent FLOAT64, cholesterol_screening_crude_prevalence_upper_95_percent_confidence_bound FLOAT64, cholesterol_screening_crude_prevalence_lower_95_percent_confidence_bound FLOAT64, cholesterol_screening_crude_prevalence_percent FLOAT64, cognitive_disability_crude_prevalence_95_percent_confidence_interval_high FLOAT64, cognitive_disability_crude_prevalence_95_percent_confidence_interval_low FLOAT64, cognitive_disability_crude_prevalence_percent FLOAT64, colorectal_screening_crude_prevalence_95_percent_confidence_interval_high FLOAT64, colorectal_screening_crude_prevalence_95_percent_confidence_interval_low FLOAT64, colorectal_screening_crude_prevalence_percent FLOAT64, chronic_obstructive_lung_disease_crude_95_percent_upper_bound FLOAT64, chronic_obstructive_lung_disease_crude_95_percent_lower_bound FLOAT64, chronic_obstructive_lung_disease_crude_prevalence_percent FLOAT64, current_smoking_prevalence_95_percent_confidence_interval_high FLOAT64, current_smoking_prevalence_95_percent_confidence_interval_low FLOAT64, current_smoking_crude_prevalence FLOAT64, dental_visit_crude_95_percent_upper_bound FLOAT64, dental_visit_crude_95_percent_lower_bound FLOAT64, dental_crude_prevalence FLOAT64, depression_crude_prevalence_95_percent_confidence_interval_high FLOAT64, depression_crude_prevalence_95_percent_confidence_interval_low FLOAT64, depression_crude_prevalence FLOAT64, diabetes_crude_prevalence_95_percent_confidence_interval_high FLOAT64, diabetes_crude_prevalence_95_percent_confidence_interval_low FLOAT64, diabetes_crude_prevalence FLOAT64, disability_crude_prevalence_95_percent_confidence_interval_high FLOAT64, disability_crude_prevalence_95_percent_confidence_interval_low FLOAT64, disability_crude_prevalence FLOAT64, emotional_support_prevalence_95_percent_confidence_interval_high FLOAT64, emotional_support_prevalence_95_percent_confidence_interval_low FLOAT64, emotional_support_crude_prevalence FLOAT64, food_insecurity_crude_prevalence_95_percent_confidence_interval_high FLOAT64, food_insecurity_crude_prevalence_95_percent_confidence_interval_low FLOAT64, food_insecurity_crude_prevalence FLOAT64, food_stamp_crude_prevalence_95_percent_confidence_interval_high FLOAT64, food_stamp_crude_prevalence_95_percent_confidence_interval_low FLOAT64, food_stamp_crude_prevalence FLOAT64, general_health_crude_prevalence_95_percent_confidence_interval_high FLOAT64, general_health_crude_prevalence_95_percent_confidence_interval_low FLOAT64, general_health_crude_prevalence_percent FLOAT64, hearing_crude_prevalence_95_percent_confidence_interval_high FLOAT64, hearing_crude_prevalence_95_percent_confidence_interval_low FLOAT64, hearing_crude_prevalence FLOAT64, high_cholesterol_crude_prevalence_95_percent_confidence_interval_high FLOAT64, high_cholesterol_crude_prevalence_95_percent_confidence_interval_low FLOAT64, high_cholesterol_crude_prevalence FLOAT64, housing_insecurity_crude_prevalence_95_percent_confidence_interval_high FLOAT64, housing_insecurity_crude_95_percent_confidence_interval_low FLOAT64, housing_insecurity_crude_prevalence FLOAT64, independent_living_difficulty_crude_prevalence_95_percent_high FLOAT64, independent_living_difficulty_crude_prevalence_95_percent_low FLOAT64, independent_living_difficulty_crude_prevalence FLOAT64, lack_of_transportation_crude_prevalence_confidence_interval_high FLOAT64, lack_of_transportation_crude_prevalence_confidence_interval_low FLOAT64, lack_of_transportation_crude_prevalence FLOAT64, FLOAT64, loneliness_prevalence_95_percent_confidence_interval_high FLOAT64, loneliness_prevalence_95_percent_confidence_interval_low FLOAT64, loneliness_crude_prevalence FLOAT64, FLOAT64, leisure_time_physical_inactivity_prevalence_95_percent_confidence_interval_high FLOAT64, leisure_time_physical_inactivity_prevalence_95_percent_confidence_interval_low FLOAT64, leisure_time_physical_inactivity_crude_prevalence FLOAT64, mammography_use_prevalence_95_percent_confidence_interval_high FLOAT64, mammography_use_prevalence_95_percent_confidence_interval_low FLOAT64, mammography_use_crude_prevalence FLOAT64, frequent_mental_distress_crude_95_percent_upper_bound FLOAT64, frequent_mental_distress_crude_95_percent_lower_bound FLOAT64, frequent_mental_distress_crude_prevalence_percent FLOAT64, mobility_disability_crude_95_percent_upper_bound FLOAT64, mobility_disability_crude_95_percent_lower_bound FLOAT64, mobility_disability_prevalence FLOAT64, obesity_crude_prevalence_95_percent_confidence_interval_high FLOAT64, obesity_crude_prevalence_95_percent_confidence_interval_low FLOAT64, obesity_crude_prevalence FLOAT64, poor_physical_health_prevalence_95_percent_confidence_interval_high FLOAT64, poor_physical_health_prevalence_95_percent_confidence_interval_low FLOAT64, poor_physical_health_crude_prevalence FLOAT64, STRING, self_care_difficulty_prevalence_confidence_interval_high FLOAT64, self_care_difficulty_prevalence_confidence_interval_low FLOAT64, self_care_difficulty_prevalence FLOAT64, utility_shutoff_crude_prevalence_95_percent_confidence_interval_high FLOAT64, utility_shutoff_crude_prevalence_95_percent_confidence_interval_low FLOAT64, utility_shutoff_crude_prevalence_percent FLOAT64, sleep_crude_prevalence_95_percent_confidence_interval_high FLOAT64, sleep_crude_prevalence_95_percent_confidence_interval_low FLOAT64, sleep_crude_prevalence_percent FLOAT64, stroke_crude_prevalence_95_percent_confidence_interval_high FLOAT64, stroke_crude_prevalence_95_percent_confidence_interval_low FLOAT64, stroke_crude_prevalence FLOAT64, teeth_lost_crude_prevalence_95_percent_confidence_interval_high FLOAT64, teeth_lost_crude_prevalence_95_percent_confidence_interval_low FLOAT64, teeth_lost_crude_prevalence FLOAT64, population_age_18_and_over INT64, total_population INT64, vision_crude_prevalence_95_percent_confidence_interval_high FLOAT64, vision_crude_prevalence_95_percent_confidence_interval_low FLOAT64, vision_crude_prevalence FLOAT64, zip_code_tabulation_area_5_id STRING

## geo_census_zcta_county@1

- spec: `tables/raw/geo_census_zcta_county/spec.yaml`
- table: `campaign_raw.geo_census_zcta_county_v1`
- layer: raw · status: migrated_copy_only · time: slowly_changing_attribute · partition: None · grain: ['zip_code_tabulation_area_5_id', 'county_fips'] · known_lag_days: 0
- columns (14): county_land_area_square_meters INT64, county_water_area_square_meters INT64, STRING, FLOAT64, STRING, BOOL, county_count_for_zip_code_tabulation_area INT64, zcta_county_part_land_area_square_meters INT64, zcta_county_part_water_area_square_meters INT64, STRING, zip_code_tabulation_area_5_id STRING, zip_code_tabulation_area_land_area_square_meters INT64, zip_code_tabulation_area_water_area_square_meters INT64, FLOAT64

## geo_comp_refresh_zcta@1

- spec: `tables/raw/geo_comp_refresh_zcta/spec.yaml`
- table: `campaign_raw.geo_comp_refresh_zcta_v1`
- layer: raw · status: slice_versioned · time: dated_snapshot · partition: None · grain: ['zip_code_tabulation_area_5_id', 'competitor_category'] · known_lag_days: 0
- input: legacy.competitor_opening_activation_log (lookback 0, known_from None, read None..None)
- input: raw.geo_store_comp_zcta@1 (lookback 0, known_from None, read None..None)
- columns (7): DATE, STRING, DATE, competitor_openings_within_10_miles INT64, competitor_openings_within_5_miles INT64, STRING, zip_code_tabulation_area_5_id STRING

## geo_fema_declarations@1

- spec: `tables/raw/geo_fema_declarations/spec.yaml`
- table: `campaign_raw.geo_fema_declarations_v1`
- layer: raw · status: migrated_copy_only · time: dated_snapshot · partition: None · grain: ['disaster_number', 'fips_state_code', 'fips_county_code', 'designated_area'] · known_lag_days: 0
- columns (17): declaration_date TIMESTAMP, declaration_title STRING, declaration_type STRING, designated_area STRING, disaster_number INT64, disaster_declaration_id STRING, fips_county_code STRING, fips_state_code STRING, is_hazard_mitigation_program_declared BOOL, is_individual_assistance_program_declared BOOL, is_individuals_and_households_program_declared BOOL, incident_begin_date TIMESTAMP, incident_end_date TIMESTAMP, incident_type STRING, last_refresh TIMESTAMP, public_assistance_program_declared BOOL, STRING

## geo_fema_nri_zcta@1

- spec: `tables/raw/geo_fema_nri_zcta/spec.yaml`
- table: `campaign_raw.geo_fema_nri_zcta_v1`
- layer: raw · status: migrated_copy_only · time: slowly_changing_attribute · partition: None · grain: ['zip_code_tabulation_area_5_id'] · known_lag_days: 0
- columns (64): agricultural_value FLOAT64, annualized_loss_rate_national_percentile FLOAT64, annualized_loss_rate_building_value FLOAT64, annualized_loss_rate_population FLOAT64, area_square_miles FLOAT64, avalanche_expected_annual_loss_total FLOAT64, avalanche_risk_score FLOAT64, building_value FLOAT64, coastal_flooding_expected_annual_loss_total FLOAT64, coastal_flooding_risk_score FLOAT64, community_risk_factor_value FLOAT64, coastal_wave_expected_annual_loss_total FLOAT64, coastal_wave_risk_score FLOAT64, drought_expected_annual_loss_total FLOAT64, drought_risk_measure FLOAT64, expected_annual_loss_building_rate FLOAT64, expected_annual_loss_risk_score FLOAT64, expected_annual_loss_agriculture_amount FLOAT64, expected_annual_loss_building_amount FLOAT64, expected_annual_loss_population_amount FLOAT64, expected_annual_loss_population_equivalence_amount FLOAT64, expected_annual_loss_total_amount FLOAT64, expected_annual_loss_per_person FLOAT64, earthquake_expected_annual_loss_total FLOAT64, earthquake_risk_score FLOAT64, hail_expected_annual_loss_total FLOAT64, FLOAT64, hurricane_expected_annual_loss_amount FLOAT64, hurricane_risk_score FLOAT64, heat_wave_expected_annual_loss_amount FLOAT64, heat_wave_risk_score FLOAT64, inland_flooding_expected_annual_loss_amount FLOAT64, inland_flooding_risk_score FLOAT64, ice_storm_expected_annual_loss_total FLOAT64, ice_storm_risk_score FLOAT64, landslide_expected_annual_loss_total FLOAT64, landslide_risk_score FLOAT64, lightning_expected_annual_loss_total FLOAT64, lightning_risk_score FLOAT64, tract_count INT64, national_risk_index_version STRING, FLOAT64, community_resilience_rating_of_largest_tract STRING, community_resilience_score FLOAT64, community_resilience_value FLOAT64, risk_rating_of_largest_tract STRING, FLOAT64, FLOAT64, social_vulnerability_rating_of_largest_tract STRING, social_vulnerability_score FLOAT64, strong_wind_expected_annual_loss_amount FLOAT64, strong_wind_risk_score FLOAT64, tornado_expected_annual_loss_total FLOAT64, tornado_risk_score FLOAT64, tsunami_expected_annual_loss_total FLOAT64, tsunami_risk_score FLOAT64, volcanic_hazard_expected_annual_loss FLOAT64, volcanic_hazard_risk_score FLOAT64, STRING, wildfire_expected_annual_loss_total FLOAT64, wildfire_risk_score FLOAT64, winter_weather_expected_annual_loss_total FLOAT64, winter_weather_risk_score FLOAT64, zip_code_tabulation_area_5_id STRING

## geo_food_access_zcta@1

- spec: `tables/raw/geo_food_access_zcta/spec.yaml`
- table: `campaign_raw.geo_food_access_zcta_v1`
- layer: raw · status: migrated_copy_only · time: slowly_changing_attribute · partition: None · grain: ['zip_code_tabulation_area_5_id'] · known_lag_days: 0
- columns (289): driving_households_without_vehicle_population_share FLOAT64, driving_population_beyond_1_and_10_miles_share FLOAT64, driving_population_beyond_1_and_20_miles_share FLOAT64, driving_american_indian_and_alaska_native_population_beyond_1_mile FLOAT64, driving_american_indian_and_alaska_native_population_beyond_10_miles FLOAT64, driving_american_indian_and_alaska_native_population_beyond_10_miles_share FLOAT64, driving_american_indian_and_alaska_native_population_beyond_1_mile_share FLOAT64, driving_american_indian_and_alaska_native_population_beyond_20_miles FLOAT64, driving_american_indian_and_alaska_native_population_beyond_20_miles_share FLOAT64, driving_low_access_american_indian_alaska_native_within_half_mile_population FLOAT64, driving_low_access_american_indian_alaska_native_within_half_mile_population_share FLOAT64, driving_asian_population_beyond_1_mile FLOAT64, driving_asian_population_beyond_10_miles FLOAT64, driving_asian_population_beyond_10_miles_share FLOAT64, driving_asian_population_beyond_1_mile_share FLOAT64, driving_asian_population_beyond_20_miles FLOAT64, driving_asian_population_beyond_20_miles_share FLOAT64, driving_low_access_asian_within_half_mile_population FLOAT64, driving_low_access_asian_within_half_mile_population_share FLOAT64, driving_black_population_beyond_1_mile FLOAT64, driving_black_population_beyond_10_miles FLOAT64, driving_black_population_beyond_10_miles_share FLOAT64, driving_black_population_beyond_1_mile_share FLOAT64, driving_black_population_beyond_20_miles FLOAT64, driving_black_population_beyond_20_miles_share FLOAT64, driving_black_population_beyond_half_a_mile FLOAT64, driving_black_population_share_beyond_half_a_mile FLOAT64, driving_tract_population_share_beyond_half_a_mile_or_10_miles FLOAT64, driving_hispanic_population_beyond_1_mile FLOAT64, driving_hispanic_population_beyond_10_miles FLOAT64, driving_hispanic_population_beyond_10_miles_share FLOAT64, driving_hispanic_population_beyond_1_mile_share FLOAT64, driving_hispanic_population_beyond_20_miles FLOAT64, driving_hispanic_population_beyond_20_miles_share FLOAT64, driving_hispanic_population_beyond_half_a_mile FLOAT64, driving_hispanic_population_share_beyond_half_a_mile FLOAT64, driving_households_without_vehicle_beyond_1_mile FLOAT64, driving_households_without_vehicle_beyond_10_miles FLOAT64, driving_households_without_vehicle_beyond_10_miles_share FLOAT64, driving_households_without_vehicle_beyond_1_mile_share FLOAT64, driving_households_without_vehicle_beyond_20_miles FLOAT64, driving_households_without_vehicle_beyond_20_miles_share FLOAT64, driving_households_without_vehicle_beyond_half_a_mile FLOAT64, driving_households_without_vehicle_share_beyond_half_a_mile FLOAT64, driving_kids_population_beyond_1_mile FLOAT64, driving_kids_population_beyond_10_miles FLOAT64, driving_kids_population_beyond_10_miles_share FLOAT64, driving_kids_population_beyond_1_mile_share FLOAT64, driving_children_population_beyond_20_miles FLOAT64, driving_children_population_share_beyond_20_miles FLOAT64, driving_child_population_beyond_half_a_mile FLOAT64, driving_child_population_share_beyond_half_a_mile FLOAT64, driving_low_income_population_beyond_half_mile_or_10_miles FLOAT64, driving_low_income_population_beyond_1_mile FLOAT64, driving_low_income_population_beyond_10_miles FLOAT64, driving_low_income_population_share_beyond_10_miles FLOAT64, driving_low_income_population_beyond_1_mile_or_10_miles FLOAT64, driving_low_income_population_beyond_1_mile_or_20_miles FLOAT64, driving_low_income_population_share_beyond_1_mile FLOAT64, driving_low_income_population_beyond_20_miles FLOAT64, driving_low_income_population_share_beyond_20_miles FLOAT64, driving_low_income_population_beyond_half_a_mile FLOAT64, driving_low_income_population_share_beyond_half_a_mile FLOAT64, driving_native_hawaiian_and_pacific_islander_population_beyond_1_mile FLOAT64, driving_native_hawaiian_and_pacific_islander_population_beyond_10_miles FLOAT64, driving_native_hawaiian_and_pacific_islander_population_share_beyond_10_miles FLOAT64, driving_native_hawaiian_and_pacific_islander_population_share_beyond_1_mile FLOAT64, driving_native_hawaiian_and_pacific_islander_population_beyond_20_miles FLOAT64, driving_low_access_native_hawaiian_and_pacific_islander_population_beyond_20_miles_share FLOAT64, driving_native_hawaiian_pacific_islander_beyond_half_a_mile FLOAT64, driving_native_hawaiian_pacific_islander_share_beyond_half_a_mile FLOAT64, driving_low_access_other_and_multiple_races_population_beyond_1_mile FLOAT64, driving_low_access_other_and_multiple_races_population_beyond_10_miles FLOAT64, driving_low_access_other_and_multiple_races_population_beyond_10_miles_share FLOAT64, driving_low_access_other_and_multiple_races_population_beyond_1_mile_share FLOAT64, driving_low_access_other_and_multiple_races_population_beyond_20_miles FLOAT64, driving_low_access_other_and_multiple_races_population_beyond_20_miles_share FLOAT64, driving_other_and_multiple_races_beyond_half_a_mile FLOAT64, driving_other_and_multiple_races_share_beyond_half_a_mile FLOAT64, driving_low_access_population_beyond_half_or_10_miles FLOAT64, driving_low_access_population_beyond_1_mile FLOAT64, driving_low_access_population_beyond_10_miles FLOAT64, driving_low_access_population_beyond_10_miles_share FLOAT64, driving_low_access_population_beyond_1_or_10_miles FLOAT64, driving_low_access_population_beyond_1_or_20_miles FLOAT64, driving_low_access_population_beyond_1_mile_share FLOAT64, driving_low_access_population_beyond_20_miles FLOAT64, driving_low_access_population_beyond_20_miles_share FLOAT64, driving_distance_low_access_population_beyond_half_mile FLOAT64, driving_distance_low_access_population_share_beyond_half_mile FLOAT64, driving_senior_population_beyond_1_mile FLOAT64, driving_senior_population_beyond_10_miles FLOAT64, driving_senior_population_share_beyond_10_miles FLOAT64, driving_senior_population_share_beyond_1_mile FLOAT64, driving_senior_population_beyond_20_miles FLOAT64, driving_senior_population_share_beyond_20_miles FLOAT64, driving_distance_low_access_senior_population_beyond_half_mile FLOAT64, driving_distance_low_access_senior_population_share_beyond_half_mile FLOAT64, driving_snap_benefit_recipient_population_beyond_1_mile FLOAT64, driving_snap_benefit_recipient_population_beyond_10_miles FLOAT64, driving_snap_benefit_recipient_population_share_beyond_10_miles FLOAT64, driving_snap_benefit_recipient_population_share_beyond_1_mile FLOAT64, driving_snap_benefit_recipient_population_beyond_20_miles FLOAT64, driving_snap_benefit_recipient_population_share_beyond_20_miles FLOAT64, driving_food_benefit_households_beyond_half_a_mile FLOAT64, driving_food_benefit_households_share_beyond_half_a_mile FLOAT64, driving_low_access_tract_population_share_beyond_10_miles FLOAT64, driving_low_access_tract_population_share_beyond_1_mile FLOAT64, driving_low_access_tract_population_share_beyond_20_miles FLOAT64, driving_low_access_tract_population_share_beyond_half_a_mile FLOAT64, driving_vehicle_access_tract_population_share_beyond_20_miles FLOAT64, driving_low_access_veteran_population_beyond_1_mile FLOAT64, driving_low_access_veteran_population_beyond_10_miles FLOAT64, driving_low_access_veteran_population_share_beyond_10_miles FLOAT64, driving_low_access_veteran_population_share_beyond_1_mile FLOAT64, driving_low_access_veteran_population_beyond_20_miles FLOAT64, driving_low_access_veteran_population_share_beyond_20_miles FLOAT64, driving_veteran_population_beyond_half_a_mile FLOAT64, driving_veteran_population_share_beyond_half_a_mile FLOAT64, driving_low_access_white_population_beyond_1_mile FLOAT64, driving_low_access_white_population_beyond_10_miles FLOAT64, driving_low_access_white_population_share_beyond_10_miles FLOAT64, driving_low_access_white_population_share_beyond_1_mile FLOAT64, driving_low_access_white_population_beyond_20_miles FLOAT64, driving_low_access_white_population_share_beyond_20_miles FLOAT64, driving_distance_low_access_white_population_within_half_mile FLOAT64, driving_distance_low_access_white_share_within_half_mile FLOAT64, driving_low_income_low_access_tract_population_share_beyond_1_and_10_miles FLOAT64, driving_low_income_low_access_population_share_beyond_1_and_20_miles FLOAT64, driving_low_income_low_access_population_share_beyond_half_and_10_miles FLOAT64, driving_low_income_vehicle_access_tract_population_share FLOAT64, food_access_research_atlas_release STRING, group_quarters_population_share FLOAT64, low_income_tract_population_share FLOAT64, median_family_income FLOAT64, tract_count INT64, group_quarters_count FLOAT64, occupied_housing_units_2020 FLOAT64, group_quarters_percent FLOAT64, population_2020 FLOAT64, poverty_rate FLOAT64, straight_line_households_without_vehicle_population_share FLOAT64, straight_line_low_access_population_beyond_1_and_10_miles_share FLOAT64, straight_line_low_access_population_beyond_1_and_20_miles_share FLOAT64, straight_line_american_indian_alaska_native_population_beyond_1_mile FLOAT64, straight_line_american_indian_alaska_native_population_beyond_10_miles FLOAT64, straight_line_american_indian_alaska_native_population_share_beyond_10_miles FLOAT64, straight_line_american_indian_alaska_native_population_share_beyond_1_mile FLOAT64, straight_line_american_indian_alaska_native_population_beyond_20_miles FLOAT64, straight_line_american_indian_alaska_native_population_share_beyond_20_miles FLOAT64, straight_line_low_access_american_indian_alaska_native_half_mile FLOAT64, straight_line_low_access_american_indian_alaska_native_half_mile_share FLOAT64, straight_line_asian_population_beyond_1_mile FLOAT64, straight_line_asian_population_beyond_10_miles FLOAT64, straight_line_asian_population_share_beyond_10_miles FLOAT64, straight_line_asian_population_share_beyond_1_mile FLOAT64, straight_line_asian_population_beyond_20_miles FLOAT64, straight_line_asian_population_share_beyond_20_miles FLOAT64, straight_line_asian_population_beyond_half_a_mile FLOAT64, straight_line_asian_population_share_beyond_half_a_mile FLOAT64, straight_line_black_population_beyond_1_mile FLOAT64, straight_line_black_population_beyond_10_miles FLOAT64, straight_line_black_population_share_beyond_10_miles FLOAT64, straight_line_black_population_share_beyond_1_mile FLOAT64, straight_line_black_population_beyond_20_miles FLOAT64, straight_line_black_population_share_beyond_20_miles FLOAT64, straight_line_black_population_beyond_half_a_mile FLOAT64, straight_line_black_population_share_beyond_half_a_mile FLOAT64, straight_line_tract_population_share_beyond_half_a_mile_or_10_miles FLOAT64, straight_line_hispanic_population_count_beyond_1_mile FLOAT64, straight_line_hispanic_population_count_beyond_10_miles FLOAT64, straight_line_hispanic_population_share_beyond_10_miles FLOAT64, straight_line_hispanic_population_share_beyond_1_mile FLOAT64, straight_line_hispanic_population_count_beyond_20_miles FLOAT64, straight_line_hispanic_population_share_beyond_20_miles FLOAT64, straight_line_low_access_hispanic_within_half_mile FLOAT64, straight_line_low_access_hispanic_within_half_mile_share FLOAT64, straight_line_households_without_vehicle_count_beyond_1_mile FLOAT64, straight_line_households_without_vehicle_count_beyond_10_miles FLOAT64, straight_line_households_without_vehicle_share_beyond_10_miles FLOAT64, straight_line_households_without_vehicle_share_beyond_1_mile FLOAT64, straight_line_households_without_vehicle_count_beyond_20_miles FLOAT64, straight_line_households_without_vehicle_share_beyond_20_miles FLOAT64, straight_line_low_access_no_vehicle_households_within_half_mile FLOAT64, straight_line_low_access_no_vehicle_households_within_half_mile_share FLOAT64, straight_line_children_population_count_beyond_1_mile FLOAT64, straight_line_low_access_children_beyond_10_miles FLOAT64, straight_line_low_access_children_beyond_10_miles_share FLOAT64, straight_line_low_access_children_beyond_1_mile_share FLOAT64, straight_line_low_access_children_beyond_20_miles FLOAT64, straight_line_low_access_children_beyond_20_miles_share FLOAT64, straight_line_low_access_children_within_half_mile FLOAT64, straight_line_low_access_children_within_half_mile_share FLOAT64, straight_line_low_income_population_beyond_half_a_mile_or_10_miles FLOAT64, straight_line_low_income_population_beyond_1_mile FLOAT64, straight_line_low_income_population_beyond_10_miles FLOAT64, straight_line_low_income_population_beyond_10_miles_share FLOAT64, straight_line_low_income_population_beyond_1_mile_or_10_miles FLOAT64, straight_line_low_income_population_beyond_1_mile_or_20_miles FLOAT64, straight_line_low_income_population_beyond_1_mile_share FLOAT64, straight_line_low_income_population_beyond_20_miles FLOAT64, straight_line_low_income_population_beyond_20_miles_share FLOAT64, straight_line_low_access_low_income_population_over_half_mile FLOAT64, straight_line_low_access_low_income_population_share_over_half_mile FLOAT64, straight_line_native_hawaiian_and_pacific_islander_population_beyond_1_mile FLOAT64, straight_line_native_hawaiian_and_pacific_islander_population_beyond_10_miles FLOAT64, straight_line_native_hawaiian_pacific_islander_share_beyond_10_miles FLOAT64, straight_line_native_hawaiian_pacific_islander_share_beyond_1_mile FLOAT64, straight_line_native_hawaiian_pacific_islander_population_beyond_20_miles FLOAT64, straight_line_native_hawaiian_pacific_islander_share_beyond_20_miles FLOAT64, straight_line_native_hawaiian_and_pacific_islander_low_access_population_over_half_mile FLOAT64, straight_line_native_hawaiian_and_pacific_islander_low_access_population_share_over_half_mile FLOAT64, straight_line_other_and_multiple_races_population_beyond_1_mile FLOAT64, straight_line_other_and_multiple_races_population_beyond_10_miles FLOAT64, straight_line_other_and_multiple_races_share_beyond_10_miles FLOAT64, straight_line_other_and_multiple_races_share_beyond_1_mile FLOAT64, straight_line_other_and_multiple_races_population_beyond_20_miles FLOAT64, straight_line_other_and_multiple_races_share_beyond_20_miles FLOAT64, straight_line_low_access_other_multiple_races_within_half_mile FLOAT64, straight_line_low_access_other_multiple_races_within_half_mile_share FLOAT64, straight_line_low_access_population_beyond_half_or_10_miles FLOAT64, straight_line_low_access_population_beyond_1_mile FLOAT64, straight_line_low_access_population_beyond_10_miles FLOAT64, straight_line_low_access_population_share_beyond_10_miles FLOAT64, straight_line_low_access_population_beyond_1_or_10_miles FLOAT64, straight_line_low_access_population_beyond_1_or_20_miles FLOAT64, straight_line_low_access_population_beyond_1_mile_share FLOAT64, straight_line_low_access_population_beyond_20_miles FLOAT64, straight_line_low_access_population_beyond_20_miles_share FLOAT64, straight_line_low_access_population_within_half_mile FLOAT64, straight_line_low_access_population_within_half_mile_share FLOAT64, straight_line_senior_population_beyond_1_mile FLOAT64, straight_line_senior_population_beyond_10_miles FLOAT64, straight_line_senior_population_beyond_10_miles_share FLOAT64, straight_line_senior_population_beyond_1_mile_share FLOAT64, straight_line_senior_population_beyond_20_miles FLOAT64, straight_line_senior_population_beyond_20_miles_share FLOAT64, straight_line_low_access_seniors_count_within_half_mile FLOAT64, straight_line_low_access_seniors_share_within_half_mile FLOAT64, straight_line_snap_benefit_population_beyond_1_mile FLOAT64, straight_line_snap_benefit_population_beyond_10_miles FLOAT64, straight_line_snap_benefit_population_beyond_10_miles_share FLOAT64, straight_line_snap_benefit_population_beyond_1_mile_share FLOAT64, straight_line_snap_benefit_population_beyond_20_miles FLOAT64, straight_line_snap_benefit_population_beyond_20_miles_share FLOAT64, straight_line_low_access_snap_population_count_within_half_mile FLOAT64, straight_line_low_access_snap_population_share_within_half_mile FLOAT64, straight_line_low_access_tract_population_beyond_10_miles_share FLOAT64, straight_line_low_access_tract_population_beyond_1_mile_share FLOAT64, straight_line_low_access_tract_population_beyond_20_miles_share FLOAT64, straight_line_low_access_tract_population_share_within_half_mile FLOAT64, straight_line_vehicle_access_tract_population_share_beyond_20_miles FLOAT64, straight_line_veteran_population_beyond_1_mile FLOAT64, straight_line_veteran_population_beyond_10_miles FLOAT64, straight_line_veteran_population_beyond_10_miles_share FLOAT64, straight_line_veteran_population_beyond_1_mile_share FLOAT64, straight_line_veteran_population_beyond_20_miles FLOAT64, straight_line_veteran_population_beyond_20_miles_share FLOAT64, straight_line_veteran_population_beyond_half_a_mile FLOAT64, straight_line_veteran_population_share_beyond_half_a_mile FLOAT64, straight_line_white_population_beyond_1_mile FLOAT64, straight_line_white_population_beyond_10_miles FLOAT64, straight_line_white_population_beyond_10_miles_share FLOAT64, straight_line_white_population_beyond_1_mile_share FLOAT64, straight_line_white_population_beyond_20_miles FLOAT64, straight_line_white_population_beyond_20_miles_share FLOAT64, straight_line_white_population_beyond_half_a_mile FLOAT64, straight_line_white_population_share_beyond_half_a_mile FLOAT64, straight_line_low_income_low_access_population_share_1_and_10_miles FLOAT64, straight_line_low_income_low_access_population_share_1_and_20_miles FLOAT64, straight_line_low_income_low_access_share_half_and_10_miles FLOAT64, straight_line_low_income_vehicle_access_tract_population_share FLOAT64, census_tract_american_indian_and_alaska_native_population FLOAT64, census_tract_asian_population FLOAT64, census_tract_black_population FLOAT64, census_tract_hispanic_population FLOAT64, census_tract_households_without_vehicle FLOAT64, census_tract_child_population FLOAT64, census_tract_low_income_population FLOAT64, census_tract_native_hawaiian_and_pacific_islander_population FLOAT64, census_tract_other_and_multiple_races_population FLOAT64, census_tract_senior_population FLOAT64, census_tract_snap_households FLOAT64, tribal_area_tract_population_share FLOAT64, census_tract_veteran_population FLOAT64, census_tract_white_population FLOAT64, urban_population_share FLOAT64, STRING, zip_code_tabulation_area_5_id STRING

## geo_g1_columns@1

- spec: `tables/raw/geo_g1_columns/spec.yaml`
- table: `campaign_raw.geo_g1_columns_v1`
- layer: raw · status: migrated_copy_only · time: dated_snapshot · partition: None · grain: ['column'] · known_lag_days: 0
- columns (13): is_valid_as_of_date STRING, STRING, training_customer_weighted_mean STRING, training_customer_weighted_standard_deviation STRING, is_used_in_principal_component_analysis STRING, STRING, missing_zip_area_count STRING, STRING, STRING, STRING, STRING, STRING, STRING

## geo_g1_zcta@1

- spec: `tables/raw/geo_g1_zcta/spec.yaml`
- table: `campaign_raw.geo_g1_zcta_v1`
- layer: raw · status: migrated_copy_only · time: dated_snapshot · partition: None · grain: ['zip_code_tabulation_area_5_id'] · known_lag_days: 0
- columns (161): DATE, STRING, principal_component_1_score FLOAT64, principal_component_2_score FLOAT64, principal_component_3_score FLOAT64, principal_component_4_score FLOAT64, principal_component_5_score FLOAT64, principal_component_6_score FLOAT64, principal_component_7_score FLOAT64, principal_component_8_score FLOAT64, principal_component_9_score FLOAT64, principal_component_10_score FLOAT64, principal_component_11_score FLOAT64, principal_component_12_score FLOAT64, principal_component_13_score FLOAT64, principal_component_14_score FLOAT64, principal_component_15_score FLOAT64, principal_component_16_score FLOAT64, STRING, DATE, training_customer_count INT64, missing_input_field_count INT64, STRING, STRING, zip_area_census_average_household_size FLOAT64, zip_area_census_household_count FLOAT64, zip_area_census_median_gross_rent FLOAT64, zip_area_census_median_household_income FLOAT64, zip_area_census_population_age_18_to_34_percent FLOAT64, zip_area_census_population_age_35_to_54_percent FLOAT64, zip_area_age_55_plus_percent FLOAT64, standardized_census_bachelors_degree_or_higher_percent FLOAT64, zip_area_census_households_with_broadband_percent FLOAT64, zip_area_census_workers_commuting_by_car_percent FLOAT64, zip_area_census_households_with_children_percent FLOAT64, zip_area_census_households_with_internet_percent FLOAT64, zip_area_census_owner_occupied_housing_percent FLOAT64, zip_area_census_population_below_poverty_percent FLOAT64, zip_area_census_same_house_one_year_ago_percent FLOAT64, zip_area_census_workers_commuting_by_transit_percent FLOAT64, zip_area_census_population_under_18_percent FLOAT64, zip_area_census_workers_working_from_home_percent FLOAT64, zip_area_census_population_count FLOAT64, zip_area_unemployment_rate FLOAT64, zip_area_annual_cooling_degree_days_fahrenheit FLOAT64, zip_area_days_at_least_90_fahrenheit FLOAT64, zip_area_distance_to_albertsons_family_miles FLOAT64, zip_area_distance_to_aldi_miles FLOAT64, zip_area_distance_to_amazon_fresh_miles FLOAT64, zip_area_distance_to_bjs_miles FLOAT64, zip_area_distance_to_costco_miles FLOAT64, zip_area_distance_to_cvs_miles FLOAT64, zip_area_distance_to_dollar_general_miles FLOAT64, zip_area_distance_to_dollar_tree_miles FLOAT64, zip_area_distance_to_family_dollar_miles FLOAT64, zip_area_distance_to_fresh_market_miles FLOAT64, zip_area_distance_to_grocery_outlet_miles FLOAT64, zip_area_distance_to_conventional_grocer_miles FLOAT64, zip_area_distance_to_discount_grocer_miles FLOAT64, zip_area_distance_to_dollar_store_miles FLOAT64, zip_area_distance_to_mass_merchant_miles FLOAT64, zip_area_distance_to_other_retailer_miles FLOAT64, zip_area_distance_to_pharmacy_miles FLOAT64, nearest_premium_grocery_store_distance_miles FLOAT64, nearest_warehouse_club_distance_miles FLOAT64, nearest_heb_store_distance_miles FLOAT64, nearest_kroger_family_store_distance_miles FLOAT64, nearest_lidl_store_distance_miles FLOAT64, nearest_mass_grocery_competitor_distance_miles FLOAT64, nearest_meijer_store_distance_miles FLOAT64, nearest_natural_grocers_store_distance_miles FLOAT64, nearest_other_chain_supermarket_distance_miles FLOAT64, nearest_other_supermarket_distance_miles FLOAT64, nearest_publix_store_distance_miles FLOAT64, nearest_rite_aid_store_distance_miles FLOAT64, nearest_sams_club_store_distance_miles FLOAT64, standardized_nearest_save_a_lot_distance_miles FLOAT64, nearest_sprouts_store_distance_miles FLOAT64, nearest_target_store_distance_miles FLOAT64, nearest_trader_joes_store_distance_miles FLOAT64, nearest_walgreens_store_distance_miles FLOAT64, nearest_walmart_store_any_format_distance_miles FLOAT64, nearest_walmart_neighborhood_market_distance_miles FLOAT64, nearest_walmart_other_store_distance_miles FLOAT64, nearest_walmart_supercenter_distance_miles FLOAT64, nearest_whole_foods_store_distance_miles FLOAT64, nearest_winco_store_distance_miles FLOAT64, low_access_population_share_beyond_1_or_10_miles FLOAT64, low_income_low_access_population_share_beyond_1_or_10_miles FLOAT64, snap_household_share FLOAT64, annual_heating_degree_days_fahrenheit FLOAT64, standardized_hurricane_count_within_50_miles_1990_2025 FLOAT64, standardized_tropical_storm_count_within_50_miles_1990_2025 FLOAT64, irs_mean_adjusted_gross_income_thousands FLOAT64, irs_return_count FLOAT64, standardized_tax_return_share_income_group_1 FLOAT64, standardized_tax_return_share_income_group_2 FLOAT64, standardized_tax_return_share_income_group_3 FLOAT64, standardized_tax_return_share_income_group_4 FLOAT64, standardized_tax_return_share_income_group_5 FLOAT64, standardized_tax_return_share_income_group_6 FLOAT64, june_labor_force FLOAT64, june_unemployment_rate FLOAT64, albertsons_family_store_count_within_10_miles FLOAT64, aldi_store_count_within_10_miles FLOAT64, amazon_fresh_store_count_within_10_miles FLOAT64, bjs_store_count_within_10_miles FLOAT64, competitor_store_count_within_10_miles FLOAT64, costco_store_count_within_10_miles FLOAT64, cvs_store_count_within_10_miles FLOAT64, dollar_general_store_count_within_10_miles FLOAT64, dollar_tree_store_count_within_10_miles FLOAT64, family_dollar_store_count_within_10_miles FLOAT64, fresh_market_store_count_within_10_miles FLOAT64, grocery_store_count_within_10_miles FLOAT64, grocery_outlet_store_count_within_10_miles FLOAT64, conventional_grocer_store_count_within_10_miles FLOAT64, discount_grocer_store_count_within_10_miles FLOAT64, dollar_store_count_within_10_miles FLOAT64, mass_retail_store_count_within_10_miles FLOAT64, other_retail_store_count_within_10_miles FLOAT64, pharmacy_store_count_within_10_miles FLOAT64, premium_grocer_store_count_within_10_miles FLOAT64, group_warehouse_club_store_count_within_10_miles FLOAT64, heb_store_count_within_10_miles FLOAT64, kroger_family_store_count_within_10_miles FLOAT64, lidl_store_count_within_10_miles FLOAT64, meijer_store_count_within_10_miles FLOAT64, natural_grocers_store_count_within_10_miles FLOAT64, other_chain_supermarket_store_count_within_10_miles FLOAT64, other_supermarket_store_count_within_10_miles FLOAT64, publix_store_count_within_10_miles FLOAT64, rite_aid_store_count_within_10_miles FLOAT64, sams_club_store_count_within_10_miles FLOAT64, standardized_save_a_lot_store_count_within_10_miles FLOAT64, sprouts_store_count_within_10_miles FLOAT64, target_store_count_within_10_miles FLOAT64, trader_joes_store_count_within_10_miles FLOAT64, walgreens_store_count_within_10_miles FLOAT64, walmart_any_store_count_within_10_miles FLOAT64, walmart_neighborhood_market_store_count_within_10_miles FLOAT64, other_walmart_store_count_within_10_miles FLOAT64, walmart_supercenter_store_count_within_10_miles FLOAT64, zcta_whole_foods_store_count_within_10_miles FLOAT64, zcta_winco_store_count_within_10_miles FLOAT64, zcta_national_risk_index_expected_annual_loss_per_capita FLOAT64, zcta_national_risk_index_expected_annual_loss_score FLOAT64, zcta_national_risk_index_resilience_score FLOAT64, zcta_national_risk_index_risk_score FLOAT64, zcta_population_within_10_miles FLOAT64, zcta_population FLOAT64, standardized_4_group_commuting_class_1_indicator FLOAT64, standardized_4_group_commuting_class_2_indicator FLOAT64, standardized_4_group_commuting_class_3_indicator FLOAT64, standardized_4_group_commuting_class_4_indicator FLOAT64, standardized_primary_rural_urban_commuting_area_code FLOAT64, zcta_annual_snowfall_inches FLOAT64, standardized_dollar_and_variety_store_count_within_10_miles FLOAT64, zip_business_employee_count FLOAT64, zcta_business_patterns_total_establishments FLOAT64, zip_code_tabulation_area_5_id STRING

## geo_g4_month@1

- spec: `tables/raw/geo_g4_month/spec.yaml`
- table: `campaign_raw.geo_g4_month_v1`
- layer: raw · status: slice_versioned · time: dated_snapshot · partition: None · grain: ['unit_type', 'unit_id', 'month', 'measure'] · known_lag_days: 0
- input: raw.geo_bls_laus_county@1 (lookback 0, known_from None, read None..2026-06-30)
- input: raw.geo_fema_declarations@1 (lookback 0, known_from None, read None..None)
- input: legacy.noaa_storm_events (lookback 0, known_from None, read None..None)
- input: legacy.store_weekly_customer_experience (lookback 123, known_from None, read None..None)
- input: legacy.store_remodels_event_log (lookback 609, known_from None, read None..None)
- input: legacy.competitor_opening_activation_log (lookback 0, known_from None, read None..None)
- columns (11): DATE, is_valid_as_of_date BOOL, DATE, STRING, DATE, contributing_record_count INT64, STRING, STRING, STRING, DATE, FLOAT64

## geo_input_manifest@1

- spec: `tables/raw/geo_input_manifest/spec.yaml`
- table: `campaign_raw.geo_input_manifest_v1`
- layer: raw · status: slice_versioned · time: dated_snapshot · partition: None · grain: ['source'] · known_lag_days: 0
- columns (10): is_valid_as_of_date BOOL, STRING, STRING, STRING, STRING, STRING, INT64, BOOL, STRING, STRING

## geo_irs_soi_zip@1

- spec: `tables/raw/geo_irs_soi_zip/spec.yaml`
- table: `campaign_raw.geo_irs_soi_zip_v1`
- layer: raw · status: migrated_copy_only · time: slowly_changing_attribute · partition: None · grain: ['state_fips', 'zip', 'adjusted_gross_income_class_code'] · known_lag_days: 0
- columns (170): adjusted_gross_income_amount FLOAT64, itemized_returns_adjusted_gross_income_amount FLOAT64, wages_and_salaries_amount FLOAT64, taxable_interest_amount FLOAT64, tax_exempt_interest_amount FLOAT64, ordinary_dividends_amount FLOAT64, qualified_dividends_amount FLOAT64, state_and_local_income_tax_refunds_amount FLOAT64, business_income_amount FLOAT64, net_capital_gain_amount FLOAT64, taxable_retirement_account_distributions_amount FLOAT64, taxable_pensions_and_annuities_amount FLOAT64, unemployment_compensation_amount FLOAT64, taxable_social_security_benefits_amount FLOAT64, total_income_amount FLOAT64, total_statutory_adjustments_amount FLOAT64, retirement_account_payments_amount FLOAT64, student_loan_interest_deduction_amount FLOAT64, educator_expenses_amount FLOAT64, self_employment_health_insurance_deduction_amount FLOAT64, self_employment_retirement_plans_amount FLOAT64, basic_standard_deduction_amount FLOAT64, additional_standard_deduction_amount FLOAT64, total_standard_deduction_amount FLOAT64, itemized_deductions_amount FLOAT64, qualified_business_income_deduction_amount FLOAT64, taxable_income_amount FLOAT64, excess_advance_premium_tax_credit_repayment_amount FLOAT64, income_tax_before_credits_amount FLOAT64, income_tax_after_credits_amount FLOAT64, total_tax_credits_amount FLOAT64, child_and_dependent_care_credit_amount FLOAT64, child_and_other_dependent_credit_amount FLOAT64, nonrefundable_education_credit_amount FLOAT64, retirement_savings_contribution_credit_amount FLOAT64, residential_clean_energy_credit_amount FLOAT64, energy_efficient_home_improvement_credit_amount FLOAT64, foreign_tax_credit_amount FLOAT64, self_employment_tax_amount FLOAT64, alternative_minimum_tax_amount FLOAT64, total_tax_liability_amount FLOAT64, total_tax_payments_amount FLOAT64, refundable_education_credit_amount FLOAT64, additional_child_tax_credit_amount FLOAT64, net_premium_tax_credit_amount FLOAT64, total_overpayments_amount FLOAT64, tax_due_at_filing_amount FLOAT64, overpayments_refunded_amount FLOAT64, credited_to_next_year_estimated_tax_amount FLOAT64, medical_and_dental_expense_deduction_amount FLOAT64, taxes_paid_amount FLOAT64, state_and_local_income_taxes_amount FLOAT64, state_and_local_general_sales_tax_amount FLOAT64, limited_state_and_local_taxes_amount FLOAT64, real_estate_taxes_amount FLOAT64, personal_property_taxes_amount FLOAT64, mortgage_interest_paid_amount FLOAT64, home_mortgage_from_personal_seller_amount FLOAT64, deductible_points_amount FLOAT64, investment_interest_paid_amount FLOAT64, total_charitable_contributions_amount FLOAT64, other_non_limited_miscellaneous_deductions_amount FLOAT64, rental_and_royalty_net_income_amount FLOAT64, partnership_and_s_corporation_income_amount FLOAT64, earned_income_tax_credit_amount FLOAT64, earned_income_credit_no_qualifying_children_amount FLOAT64, earned_income_credit_one_qualifying_child_amount FLOAT64, earned_income_credit_two_qualifying_children_amount FLOAT64, earned_income_credit_three_qualifying_children_amount FLOAT64, refundable_excess_earned_income_credit_amount FLOAT64, net_investment_income_tax_amount FLOAT64, additional_medicare_tax_amount FLOAT64, total_premium_tax_credit_amount FLOAT64, advance_premium_tax_credit_amount FLOAT64, adjusted_gross_income_class_code INT64, adjusted_gross_income_class_label STRING, computer_prepared_paper_return_count FLOAT64, direct_deposit_return_count FLOAT64, FLOAT64, electronic_filing_return_count FLOAT64, single_filing_status_return_count FLOAT64, married_filing_jointly_return_count FLOAT64, head_of_household_return_count FLOAT64, wages_and_salaries_return_count FLOAT64, taxable_interest_return_count FLOAT64, tax_exempt_interest_return_count FLOAT64, ordinary_dividends_return_count FLOAT64, qualified_dividends_return_count FLOAT64, state_and_local_income_tax_refunds_return_count FLOAT64, business_income_return_count FLOAT64, net_capital_gain_return_count FLOAT64, taxable_retirement_account_distributions_return_count FLOAT64, taxable_pensions_and_annuities_return_count FLOAT64, unemployment_compensation_return_count FLOAT64, taxable_social_security_benefits_return_count FLOAT64, total_income_return_count FLOAT64, total_statutory_adjustments_return_count FLOAT64, retirement_account_payments_return_count FLOAT64, student_loan_interest_deduction_return_count FLOAT64, educator_expenses_return_count FLOAT64, self_employment_health_insurance_deduction_return_count FLOAT64, self_employment_retirement_plans_return_count FLOAT64, basic_standard_deduction_return_count FLOAT64, additional_standard_deduction_return_count FLOAT64, total_standard_deduction_return_count FLOAT64, itemized_deductions_return_count FLOAT64, qualified_business_income_deduction_return_count FLOAT64, taxable_income_return_count FLOAT64, excess_advance_premium_tax_credit_repayment_return_count FLOAT64, income_tax_before_credits_return_count FLOAT64, income_tax_after_credits_return_count FLOAT64, total_tax_credits_return_count FLOAT64, child_and_dependent_care_credit_return_count FLOAT64, child_and_other_dependent_credit_return_count FLOAT64, nonrefundable_education_credit_return_count FLOAT64, retirement_savings_contribution_credit_return_count FLOAT64, residential_clean_energy_credit_return_count FLOAT64, energy_efficient_home_improvement_credit_return_count FLOAT64, foreign_tax_credit_return_count FLOAT64, self_employment_tax_return_count FLOAT64, alternative_minimum_tax_return_count FLOAT64, individual_income_tax_return_count FLOAT64, total_tax_liability_return_count FLOAT64, total_tax_payments_return_count FLOAT64, refundable_education_credit_return_count FLOAT64, additional_child_tax_credit_return_count FLOAT64, net_premium_tax_credit_return_count FLOAT64, total_overpayments_return_count FLOAT64, tax_due_at_filing_return_count FLOAT64, overpayments_refunded_return_count FLOAT64, credited_to_next_year_estimated_tax_return_count FLOAT64, medical_and_dental_expense_deduction_return_count FLOAT64, taxes_paid_return_count FLOAT64, state_and_local_income_taxes_return_count FLOAT64, state_and_local_general_sales_tax_return_count FLOAT64, limited_state_and_local_taxes_return_count FLOAT64, real_estate_taxes_return_count FLOAT64, personal_property_taxes_return_count FLOAT64, mortgage_interest_paid_return_count FLOAT64, home_mortgage_from_personal_seller_return_count FLOAT64, deductible_points_return_count FLOAT64, investment_interest_paid_return_count FLOAT64, total_charitable_contributions_return_count FLOAT64, individual_count FLOAT64, other_non_limited_miscellaneous_deductions_return_count FLOAT64, rental_and_royalty_net_income_return_count FLOAT64, partnership_and_s_corporation_income_return_count FLOAT64, earned_income_tax_credit_return_count FLOAT64, earned_income_credit_no_qualifying_children_return_count FLOAT64, earned_income_credit_one_qualifying_child_return_count FLOAT64, earned_income_credit_two_qualifying_children_return_count FLOAT64, earned_income_credit_three_qualifying_children_return_count FLOAT64, refundable_excess_earned_income_credit_return_count FLOAT64, net_investment_income_tax_return_count FLOAT64, additional_medicare_tax_return_count FLOAT64, total_premium_tax_credit_return_count FLOAT64, advance_premium_tax_credit_return_count FLOAT64, FLOAT64, refund_anticipation_check_return_count FLOAT64, farm_return_count FLOAT64, state_abbreviation STRING, STRING, INT64, tax_counseling_for_older_adults_return_count FLOAT64, total_volunteer_tax_assistance_return_count FLOAT64, volunteer_income_tax_assistance_return_count FLOAT64, volunteer_tax_assistance_earned_income_credit_return_count FLOAT64, virtual_currency_return_count FLOAT64, STRING, STRING

## geo_noaa_normals_zip@1

- spec: `tables/raw/geo_noaa_normals_zip/spec.yaml`
- table: `campaign_raw.geo_noaa_normals_zip_v1`
- layer: raw · status: migrated_copy_only · time: slowly_changing_attribute · partition: None · grain: ['zip_code_tabulation_area_5_id'] · known_lag_days: 0
- columns (33): annual_cooling_degree_days FLOAT64, STRING, days_max_temperature_at_least_90_fahrenheit FLOAT64, annual_heating_degree_days FLOAT64, hurricane_track_year_range STRING, hurricane_count_within_50_miles_1990_2025 INT64, tropical_storm_count_within_50_miles_1990_2025 INT64, latitude FLOAT64, longitude FLOAT64, cooling_degree_day_station_count INT64, station_count_for_days_at_least_90_degrees INT64, heating_degree_day_station_count INT64, snowfall_station_count INT64, nearest_station_distance_kilometers_cooling_degree_days FLOAT64, nearest_station_distance_kilometers_90_degree_days FLOAT64, nearest_station_distance_kilometers_heating_degree_days FLOAT64, nearest_station_distance_kilometers_snowfall FLOAT64, STRING, INT64, cooling_degree_days_quintile_group STRING, days_at_least_90_degrees_quintile_group STRING, heating_degree_days_quintile_group STRING, hurricane_strength_storm_count_quintile_group STRING, tropical_storm_strength_count_quintile_group STRING, snowfall_quintile_group STRING, annual_snowfall_inches FLOAT64, cooling_degree_days_source STRING, days_at_least_90_degrees_source STRING, heating_degree_days_source STRING, snowfall_source STRING, STRING, STRING, zip_code_tabulation_area_5_id STRING

## geo_store_comp_zcta@1

- spec: `tables/raw/geo_store_comp_zcta/spec.yaml`
- table: `campaign_raw.geo_store_comp_zcta_v1`
- layer: raw · status: migrated_copy_only · time: dated_snapshot · partition: None · grain: ['zip_code_tabulation_area_5_id'] · known_lag_days: 0
- columns (180): GEOGRAPHY, STRING, competing_clubs_per_sams_club_within_20_miles FLOAT64, club_store_share_of_non_walmart_stores_within_20_miles FLOAT64, competitors_per_walmart_store_within_10_miles FLOAT64, distance_to_nearest_albertsons_family_store_miles FLOAT64, distance_to_nearest_aldi_store_miles FLOAT64, distance_to_nearest_amazon_fresh_store_miles FLOAT64, distance_to_nearest_bjs_store_miles FLOAT64, distance_to_nearest_costco_store_miles FLOAT64, distance_to_nearest_cvs_store_miles FLOAT64, distance_to_nearest_dollar_general_store_miles FLOAT64, distance_to_nearest_dollar_tree_store_miles FLOAT64, distance_to_nearest_family_dollar_store_miles FLOAT64, distance_to_nearest_fresh_market_store_miles FLOAT64, distance_to_nearest_grocery_outlet_store_miles FLOAT64, distance_to_nearest_conventional_grocer_miles FLOAT64, distance_to_nearest_discount_grocer_miles FLOAT64, distance_to_nearest_dollar_store_miles FLOAT64, distance_to_nearest_mass_retailer_miles FLOAT64, distance_to_nearest_other_store_miles FLOAT64, distance_to_nearest_pharmacy_miles FLOAT64, distance_to_nearest_premium_grocer_miles FLOAT64, distance_to_nearest_warehouse_club_miles FLOAT64, distance_to_nearest_heb_miles FLOAT64, distance_to_nearest_kroger_family_store_miles FLOAT64, distance_to_nearest_lidl_miles FLOAT64, distance_to_nearest_mass_grocery_competitor_miles FLOAT64, distance_to_nearest_meijer_miles FLOAT64, distance_to_nearest_natural_grocers_miles FLOAT64, distance_to_nearest_other_chain_supermarket_miles FLOAT64, distance_to_nearest_other_supermarket_miles FLOAT64, distance_to_nearest_publix_miles FLOAT64, distance_to_nearest_rite_aid_miles FLOAT64, distance_to_nearest_sams_club_miles FLOAT64, nearest_save_a_lot_store_distance_miles FLOAT64, distance_to_nearest_sprouts_store_miles FLOAT64, distance_to_nearest_target_store_miles FLOAT64, distance_to_nearest_trader_joes_store_miles FLOAT64, distance_to_nearest_walgreens_store_miles FLOAT64, distance_to_nearest_walmart_store_miles FLOAT64, distance_to_nearest_walmart_neighborhood_market_miles FLOAT64, distance_to_nearest_other_walmart_store_miles FLOAT64, distance_to_nearest_walmart_supercenter_miles FLOAT64, distance_to_nearest_whole_foods_store_miles FLOAT64, distance_to_nearest_winco_store_miles FLOAT64, mapped_dollar_stores_per_10000_people_within_10_miles FLOAT64, dollar_and_variety_stores_per_10000_people_within_10_miles FLOAT64, BOOL, albertsons_family_store_count_within_10_miles INT64, albertsons_family_store_count_within_20_miles INT64, albertsons_family_store_count_within_5_miles INT64, aldi_store_count_within_10_miles INT64, aldi_store_count_within_20_miles INT64, aldi_store_count_within_5_miles INT64, amazon_fresh_store_count_within_10_miles INT64, amazon_fresh_store_count_within_20_miles INT64, amazon_fresh_store_count_within_5_miles INT64, bjs_store_count_within_10_miles INT64, bjs_store_count_within_20_miles INT64, bjs_store_count_within_5_miles INT64, competitor_store_count_within_10_miles INT64, competitor_store_count_within_20_miles INT64, competitor_store_count_within_5_miles INT64, costco_store_count_within_10_miles INT64, costco_store_count_within_20_miles INT64, costco_store_count_within_5_miles INT64, cvs_store_count_within_10_miles INT64, cvs_store_count_within_20_miles INT64, cvs_store_count_within_5_miles INT64, dollar_general_store_count_within_10_miles INT64, dollar_general_store_count_within_20_miles INT64, dollar_general_store_count_within_5_miles INT64, dollar_tree_store_count_within_10_miles INT64, dollar_tree_store_count_within_20_miles INT64, dollar_tree_store_count_within_5_miles INT64, family_dollar_store_count_within_10_miles INT64, family_dollar_store_count_within_20_miles INT64, family_dollar_store_count_within_5_miles INT64, fresh_market_store_count_within_10_miles INT64, fresh_market_store_count_within_20_miles INT64, fresh_market_store_count_within_5_miles INT64, grocery_store_count_within_10_miles INT64, grocery_outlet_store_count_within_10_miles INT64, grocery_outlet_store_count_within_20_miles INT64, grocery_outlet_store_count_within_5_miles INT64, conventional_grocer_store_count_within_10_miles INT64, conventional_grocer_store_count_within_20_miles INT64, conventional_grocer_store_count_within_5_miles INT64, discount_grocer_store_count_within_10_miles INT64, discount_grocer_store_count_within_20_miles INT64, discount_grocer_store_count_within_5_miles INT64, dollar_store_count_within_10_miles INT64, dollar_store_count_within_20_miles INT64, dollar_store_count_within_5_miles INT64, mass_merchant_store_count_within_10_miles INT64, mass_merchant_store_count_within_20_miles INT64, mass_merchant_store_count_within_5_miles INT64, other_group_store_count_within_10_miles INT64, other_group_store_count_within_20_miles INT64, other_group_store_count_within_5_miles INT64, pharmacy_store_count_within_10_miles INT64, pharmacy_store_count_within_20_miles INT64, pharmacy_store_count_within_5_miles INT64, premium_grocery_store_count_within_10_miles INT64, premium_grocery_store_count_within_20_miles INT64, premium_grocery_store_count_within_5_miles INT64, warehouse_club_store_count_within_10_miles INT64, warehouse_club_store_count_within_20_miles INT64, warehouse_club_store_count_within_5_miles INT64, heb_store_count_within_10_miles INT64, heb_store_count_within_20_miles INT64, heb_store_count_within_5_miles INT64, kroger_family_store_count_within_10_miles INT64, kroger_family_store_count_within_20_miles INT64, kroger_family_store_count_within_5_miles INT64, lidl_store_count_within_10_miles INT64, lidl_store_count_within_20_miles INT64, lidl_store_count_within_5_miles INT64, meijer_store_count_within_10_miles INT64, meijer_store_count_within_20_miles INT64, meijer_store_count_within_5_miles INT64, natural_grocers_store_count_within_10_miles INT64, natural_grocers_store_count_within_20_miles INT64, natural_grocers_store_count_within_5_miles INT64, other_chain_supermarket_store_count_within_10_miles INT64, other_chain_supermarket_store_count_within_20_miles INT64, other_chain_supermarket_store_count_within_5_miles INT64, other_supermarket_store_count_within_10_miles INT64, other_supermarket_store_count_within_20_miles INT64, other_supermarket_store_count_within_5_miles INT64, publix_store_count_within_10_miles INT64, publix_store_count_within_20_miles INT64, publix_store_count_within_5_miles INT64, rite_aid_store_count_within_10_miles INT64, rite_aid_store_count_within_20_miles INT64, rite_aid_store_count_within_5_miles INT64, sams_club_store_count_within_10_miles INT64, sams_club_store_count_within_20_miles INT64, sams_club_store_count_within_5_miles INT64, save_a_lot_store_count_within_10_miles INT64, save_a_lot_store_count_within_20_miles INT64, save_a_lot_store_count_within_5_miles INT64, sprouts_store_count_within_10_miles INT64, sprouts_store_count_within_20_miles INT64, sprouts_store_count_within_5_miles INT64, target_store_count_within_10_miles INT64, target_store_count_within_20_miles INT64, target_store_count_within_5_miles INT64, trader_joes_store_count_within_10_miles INT64, trader_joes_store_count_within_20_miles INT64, trader_joes_store_count_within_5_miles INT64, walgreens_store_count_within_10_miles INT64, walgreens_store_count_within_20_miles INT64, walgreens_store_count_within_5_miles INT64, any_walmart_store_count_within_10_miles INT64, any_walmart_store_count_within_20_miles INT64, any_walmart_store_count_within_5_miles INT64, walmart_neighborhood_market_count_within_10_miles INT64, walmart_neighborhood_market_count_within_20_miles INT64, walmart_neighborhood_market_count_within_5_miles INT64, other_walmart_store_count_within_10_miles INT64, other_walmart_store_count_within_20_miles INT64, other_walmart_store_count_within_5_miles INT64, walmart_supercenter_count_within_10_miles INT64, walmart_supercenter_count_within_20_miles INT64, walmart_supercenter_count_within_5_miles INT64, whole_foods_store_count_within_10_miles INT64, whole_foods_store_count_within_20_miles INT64, whole_foods_store_count_within_5_miles INT64, winco_store_count_within_10_miles INT64, winco_store_count_within_20_miles INT64, winco_store_count_within_5_miles INT64, population_within_10_miles INT64, INT64, premium_grocery_store_share_within_10_miles FLOAT64, STRING, BOOL, dollar_and_variety_store_count_within_10_miles INT64, zip_code_tabulation_area_5_id STRING

## geo_store_points@1

- spec: `tables/raw/geo_store_points/spec.yaml`
- table: `campaign_raw.geo_store_points_v1`
- layer: raw · status: migrated_copy_only · time: dated_snapshot · partition: None · grain: ['store_id'] · known_lag_days: 0
- columns (24): postal_code STRING, STRING, area_square_meters FLOAT64, STRING, STRING, STRING, STRING, STRING, store_deduplication_distance_meters INT64, is_walmart_owned_store BOOL, latitude FLOAT64, longitude FLOAT64, openstreetmap_feature_count INT64, STRING, openstreetmap_feature_id INT64, openstreetmap_layer STRING, openstreetmap_timestamp TIMESTAMP, openstreetmap_way_id INT64, feature_location GEOGRAPHY, STRING, STRING, STRING, STRING, STRING

## geo_store_zip_map@1

- spec: `tables/raw/geo_store_zip_map/spec.yaml`
- table: `campaign_raw.geo_store_zip_map_v1`
- layer: raw · status: migrated_copy_only · time: dated_snapshot · partition: None · grain: ['store_number'] · known_lag_days: 0
- columns (6): BOOL, distinct_zip_code_count INT64, snapshot_end_date DATE, store_number INT64, zip_code_tabulation_area_5_id STRING, zip_code STRING

## geo_usda_ruca_zip@1

- spec: `tables/raw/geo_usda_ruca_zip/spec.yaml`
- table: `campaign_raw.geo_usda_ruca_zip_v1`
- layer: raw · status: migrated_copy_only · time: slowly_changing_attribute · partition: None · grain: ['zip'] · known_lag_days: 0
- columns (8): post_office_name STRING, rural_urban_commuting_area_classification STRING, rural_urban_commuting_area_primary_code INT64, rural_urban_commuting_area_secondary_code STRING, rural_urban_commuting_area_year INT64, state_abbreviation STRING, STRING, STRING

## geo_zbp_zip@1

- spec: `tables/raw/geo_zbp_zip/spec.yaml`
- table: `campaign_raw.geo_zbp_zip_v1`
- layer: raw · status: migrated_copy_only · time: slowly_changing_attribute · partition: None · grain: ['zip', 'industry_classification_code'] · known_lag_days: 0
- columns (28): STRING, STRING, INT64, STRING, establishments_with_1000_or_more_employees INT64, establishments_with_100_to_249_employees INT64, establishments_with_10_to_19_employees INT64, establishments_with_1_to_4_employees INT64, establishment_count_20_to_49_employees INT64, establishment_count_250_to_499_employees INT64, establishment_count_500_to_999_employees INT64, establishment_count_50_to_99_employees INT64, establishment_count_5_to_9_employees INT64, industry_classification_code STRING, industry_classification_level INT64, raw_industry_classification_code STRING, industry_classification_title STRING, industry_classification_vintage STRING, state_abbreviation STRING, INT64, STRING, STRING, zip_code_total_annual_payroll_thousands_of_dollars INT64, zip_code_total_employee_count INT64, zip_code_total_employee_noise_flag STRING, zip_code_total_establishment_count INT64, STRING, zip_code_total_first_quarter_payroll_thousands_of_dollars INT64

## item_dimension@1

- spec: `tables/raw/item_dimension/spec.yaml`
- table: `campaign_raw.item_dimension_v1`
- layer: raw · status: migrated_copy_only · time: slowly_changing_attribute · partition: None · grain: ['source_channel', 'source_item_id'] · known_lag_days: 0
- columns (25): canonical_brand_id INT64, canonical_brand_name STRING, brand_category_id INT64, STRING, brand_name_raw STRING, STRING, STRING, STRING, STRING, built_date DATE, category_id INT64, catalog_item_id INT64, department_id INT64, fineline_number INT64, hierarchy_source STRING, BOOL, STRING, merchandise_family_id INT64, missing_brand_type_line_count INT64, line_count INT64, source_brand_id INT64, source_channel STRING, source_item_id INT64, subcategory_id INT64, normalized_universal_product_code STRING

## item_dimension_round2_copy@1

- spec: `tables/raw/item_dimension_round2_copy/spec.yaml`
- table: `campaign_raw.item_dimension_round2_copy_v1`
- layer: raw · status: migrated_copy_only · time: slowly_changing_attribute · partition: None · grain: ['source_channel', 'source_item_id'] · known_lag_days: 0
- columns (26): canonical_brand_id INT64, canonical_brand_name STRING, brand_category_id INT64, STRING, brand_name_raw STRING, brand_parent_name STRING, STRING, STRING, STRING, STRING, built_date DATE, category_id INT64, catalog_item_id INT64, department_id INT64, fineline_number INT64, hierarchy_source STRING, BOOL, STRING, merchandise_family_id INT64, missing_brand_type_line_count INT64, line_count INT64, source_brand_id INT64, source_channel STRING, source_item_id INT64, subcategory_id INT64, normalized_universal_product_code STRING

## item_dimension_with_health@1

- spec: `tables/raw/item_dimension_with_health/spec.yaml`
- table: `campaign_raw.item_dimension_with_health_v1`
- layer: raw · status: migrated_copy_only · time: slowly_changing_attribute · partition: None · grain: ['source_channel', 'source_item_id'] · known_lag_days: 0
- columns (26): canonical_brand_id INT64, canonical_brand_name STRING, brand_category_id INT64, STRING, brand_name_raw STRING, brand_parent_name STRING, STRING, STRING, STRING, STRING, built_date DATE, category_id INT64, catalog_item_id INT64, department_id INT64, fineline_number INT64, hierarchy_source STRING, BOOL, STRING, merchandise_family_id INT64, missing_brand_type_line_count INT64, line_count INT64, source_brand_id INT64, source_channel STRING, source_item_id INT64, subcategory_id INT64, normalized_universal_product_code STRING

## item_dimension_with_health@2

- spec: `tables/raw/item_dimension_with_health_v2/spec.yaml`
- table: `campaign_raw.item_dimension_with_health_v2`
- layer: raw · status: migrated_copy_only · time: slowly_changing_attribute · partition: None · grain: ['source_channel', 'source_item_id'] · known_lag_days: 0
- columns (26): canonical_brand_id INT64, canonical_brand_name STRING, brand_category_id INT64, STRING, brand_name_raw STRING, brand_parent_name STRING, STRING, STRING, STRING, STRING, built_date DATE, category_id INT64, catalog_item_id INT64, department_id INT64, fineline_number INT64, hierarchy_source STRING, BOOL, STRING, merchandise_family_id INT64, missing_brand_type_line_count INT64, line_count INT64, source_brand_id INT64, source_channel STRING, source_item_id INT64, subcategory_id INT64, normalized_universal_product_code STRING

## online_fulfilment_lines_health_free@1

- spec: `tables/raw/online_fulfilment_lines_health_free/spec.yaml`
- table: `campaign_raw.online_fulfilment_lines_health_free_v1`
- layer: raw · status: slice_versioned · time: dated_snapshot · partition: visit_date · grain: ['customer_id', 'visit_date', 'group_order_number', 'financial_accounting_department_number', 'financial_subgroup_number'] · known_lag_days: 0
- input: raw.online_fulfilment_lines_universe@1 (lookback 0, known_from None, read None..None)
- columns (26): INT64, customer_bucket INT64, STRING, cancel_quantity INT64, customer_id INT64, electronic_benefit_transfer_order_type STRING, financial_accounting_department_number INT64, financial_subgroup_number INT64, fulfillment_level_1 STRING, fulfillment_level_2 STRING, fulfillment_description STRING, cancelled_sales_amount NUMERIC, order_sales_amount NUMERIC, refunded_sales_amount NUMERIC, group_order_number STRING, STRING, DATE, STRING, STRING, quantity INT64, return_quantity INT64, return_store_quantity INT64, strategic_business_unit_description STRING, service_name STRING, DATE, walmart_plus_status STRING

## online_fulfilment_lines_universe@1

- spec: `tables/raw/online_fulfilment_lines_universe/spec.yaml`
- table: `campaign_raw.online_fulfilment_lines_universe_v1`
- layer: raw · status: migrated_copy_only · time: dated_snapshot · partition: visit_date · grain: ['customer_id', 'visit_date', 'group_order_number', 'financial_accounting_department_number', 'financial_subgroup_number'] · known_lag_days: 0

## online_fulfilment_lines_with_health@1

- spec: `tables/raw/online_fulfilment_lines_with_health/spec.yaml`
- table: `campaign_raw.online_fulfilment_lines_with_health_v1`
- layer: raw · status: migrated_copy_only · time: dated_snapshot · partition: visit_date · grain: ['customer_id', 'visit_date', 'group_order_number', 'financial_accounting_department_number', 'financial_subgroup_number'] · known_lag_days: 0
- columns (27): INT64, customer_bucket INT64, STRING, cancel_quantity INT64, customer_id INT64, electronic_benefit_transfer_order_type STRING, financial_accounting_department_number INT64, financial_subgroup_number INT64, fulfillment_level_1 STRING, fulfillment_level_2 STRING, fulfillment_description STRING, cancelled_sales_amount NUMERIC, order_sales_amount NUMERIC, refunded_sales_amount NUMERIC, group_order_number STRING, STRING, DATE, STRING, STRING, quantity INT64, return_quantity INT64, return_store_quantity INT64, is_prescription INT64, strategic_business_unit_description STRING, service_name STRING, DATE, walmart_plus_status STRING

## online_order_lines_full_universe@1

- spec: `tables/raw/online_order_lines_full_universe/spec.yaml`
- table: `campaign_raw.online_order_lines_full_universe_v1`
- layer: raw · status: slice_versioned · time: dated_snapshot · partition: visit_date · grain: ['customer_id', 'visit_date', 'visit_timestamp', 'item_number', 'group_order_number'] · known_lag_days: 1
- input: legacy.csol_v4_online (lookback 0, known_from None, read None..None)
- input: legacy.cce_u_universe_v0 (lookback 0, known_from 2026-08-31, read None..None)
- columns (46): FLOAT64, STRING, amount, app_type, associate_flag, brand_id, brand_name, brand_type, channel, customer_bucket, customer_id, fulfillment_description, fulfillment_method, fulfillment_type_id, group_order_number, household_id, in_universe, is_consumable, is_return, item_key_type, item_number, k, marketing_vehicle, merchandise_hierarchy_category_group_id, merchandise_hierarchy_category_id, merchandise_hierarchy_department_id, merchandise_hierarchy_fine_line_number, merchandise_hierarchy_segment_id, merchandise_hierarchy_subcategory_id, merchandise_hierarchy_subgroup_id, month, o, period, platform_type, quantity, scan_type, service_name, ship_zip, store_number, tender_type, the, visit_date, visit_hour, visit_number, visit_timestamp, zip

## online_order_lines_health_free@1

- spec: `tables/raw/online_order_lines_health_free/spec.yaml`
- table: `campaign_raw.online_order_lines_health_free_v1`
- layer: raw · status: slice_versioned · time: dated_snapshot · partition: visit_date · grain: ['customer_id', 'visit_date', 'visit_timestamp', 'item_number', 'group_order_number'] · known_lag_days: 0
- input: raw.online_order_lines_universe@1 (lookback 0, known_from None, read None..None)
- columns (40): FLOAT64, STRING, INT64, INT64, brand_name STRING, STRING, customer_bucket INT64, STRING, is_consumable INT64, customer_id INT64, fulfillment_method STRING, fulfillment_description STRING, fulfillment_type_id INT64, group_order_number STRING, INT64, BOOL, STRING, item_number INT64, marketing_vehicle STRING, DATE, merchandise_hierarchy_category_group_id INT64, merchandise_hierarchy_category_id INT64, merchandise_hierarchy_department_id INT64, merchandise_hierarchy_fine_line_number INT64, merchandise_hierarchy_segment_id INT64, merchandise_hierarchy_subcategory_id INT64, merchandise_hierarchy_subgroup_id INT64, STRING, STRING, quantity FLOAT64, STRING, STRING, store_number STRING, service_name STRING, STRING, DATE, INT64, visit_number STRING, visit_timestamp DATETIME, STRING

## online_order_lines_universe@1

- spec: `tables/raw/online_order_lines_universe/spec.yaml`
- table: `campaign_raw.online_order_lines_universe_v1`
- layer: raw · status: slice_versioned · time: dated_snapshot · partition: visit_date · grain: ['customer_id', 'visit_date', 'visit_timestamp', 'item_number', 'group_order_number'] · known_lag_days: 1
- input: legacy.csol_v4_online (lookback 0, known_from None, read None..None)
- input: legacy.cce_u_universe_v0 (lookback 0, known_from 2026-08-31, read None..None)
- columns (45): FLOAT64, STRING, amount, app_type, associate_flag, brand_id, brand_name, brand_type, channel, customer_bucket, customer_id, fulfillment_description, fulfillment_method, fulfillment_type_id, group_order_number, household_id, is_consumable, is_return, item_key_type, item_number, k, marketing_vehicle, merchandise_hierarchy_category_group_id, merchandise_hierarchy_category_id, merchandise_hierarchy_department_id, merchandise_hierarchy_fine_line_number, merchandise_hierarchy_segment_id, merchandise_hierarchy_subcategory_id, merchandise_hierarchy_subgroup_id, month, o, period, platform_type, quantity, scan_type, service_name, ship_zip, store_number, tender_type, the, visit_date, visit_hour, visit_number, visit_timestamp, zip

## online_order_lines_with_health@1

- spec: `tables/raw/online_order_lines_with_health/spec.yaml`
- table: `campaign_raw.online_order_lines_with_health_v1`
- layer: raw · status: slice_versioned · time: dated_snapshot · partition: visit_date · grain: ['customer_id', 'visit_date', 'visit_timestamp', 'item_number', 'group_order_number'] · known_lag_days: 0
- input: raw.online_order_lines_full_universe@1 (lookback 0, known_from None, read None..None)
- columns (42): FLOAT64, STRING, INT64, INT64, brand_name STRING, STRING, customer_bucket INT64, STRING, is_consumable INT64, customer_id INT64, fulfillment_method STRING, fulfillment_description STRING, fulfillment_type_id INT64, group_order_number STRING, INT64, BOOL, BOOL, BOOL, STRING, item_number INT64, marketing_vehicle STRING, DATE, merchandise_hierarchy_category_group_id INT64, merchandise_hierarchy_category_id INT64, merchandise_hierarchy_department_id INT64, merchandise_hierarchy_fine_line_number INT64, merchandise_hierarchy_segment_id INT64, merchandise_hierarchy_subcategory_id INT64, merchandise_hierarchy_subgroup_id INT64, STRING, STRING, quantity FLOAT64, STRING, STRING, store_number STRING, service_name STRING, STRING, DATE, INT64, visit_number STRING, visit_timestamp DATETIME, STRING

## online_order_lines_with_health@2

- spec: `tables/raw/online_order_lines_with_health_v2/spec.yaml`
- table: `campaign_raw.online_order_lines_with_health_v2`
- layer: raw · status: slice_versioned · time: dated_snapshot · partition: visit_date · grain: ['customer_id', 'visit_date', 'visit_timestamp', 'item_number', 'group_order_number'] · known_lag_days: 0
- input: raw.online_order_lines_with_health@1 (lookback 0, known_from None, read None..None)
- columns (42): FLOAT64, STRING, INT64, INT64, brand_name STRING, STRING, customer_bucket INT64, STRING, is_consumable INT64, customer_id INT64, fulfillment_method STRING, fulfillment_description STRING, fulfillment_type_id INT64, group_order_number STRING, INT64, BOOL, BOOL, BOOL, STRING, item_number INT64, marketing_vehicle STRING, DATE, merchandise_hierarchy_category_group_id INT64, merchandise_hierarchy_category_id INT64, merchandise_hierarchy_department_id INT64, merchandise_hierarchy_fine_line_number INT64, merchandise_hierarchy_segment_id INT64, merchandise_hierarchy_subcategory_id INT64, merchandise_hierarchy_subgroup_id INT64, STRING, STRING, quantity FLOAT64, STRING, STRING, store_number STRING, service_name STRING, STRING, DATE, INT64, visit_number STRING, visit_timestamp DATETIME, STRING

## order_line_price_delivery@1

- spec: `tables/raw/order_line_price_delivery/spec.yaml`
- table: `campaign_raw.order_line_price_delivery_v1`
- layer: raw · status: migrated_copy_only · time: slowly_changing_attribute · partition: None · grain: ['customer_id', 'order_number'] · known_lag_days: 0
- columns (32): customer_bucket INT64, customer_id INT64, cut_date DATE, discount_promotion_placed_amount NUMERIC, delivery_null_flag INT64, INT64, placed_order_sales_amount NUMERIC, INT64, has_promo_code INT64, INT64, placed_list_amount NUMERIC, customer_order_item_line_count INT64, promotional_code_line_count INT64, is_at_or_just_above_35_dollars INT64, is_just_below_35_dollars INT64, has_unfilled_pick INT64, order_date DATE, order_number STRING, is_paid_below_list_price INT64, INT64, has_matching_fulfillment_order INT64, INT64, is_substitution_rejected INT64, scheduled_delivery_flag INT64, scheduled_pickup_flag INT64, INT64, slot_fee_amount NUMERIC, has_item_substitution INT64, unit_price_times_quantity_placed_amount NUMERIC, is_unscheduled_delivery INT64, is_unscheduled_pickup INT64, express_fee_placed_amount NUMERIC

## order_line_price_delivery@2

- spec: `tables/raw/order_line_price_delivery_v2/spec.yaml`
- table: `campaign_raw.order_line_price_delivery_v2`
- layer: raw · status: migrated_copy_only · time: slowly_changing_attribute · partition: None · grain: ['customer_id', 'order_number'] · known_lag_days: 0
- columns (32): INT64, customer_bucket INT64, customer_id INT64, cut_date DATE, discount_promotion_placed_amount NUMERIC, delivery_null_flag INT64, INT64, placed_order_sales_amount NUMERIC, INT64, has_promo_code INT64, INT64, placed_list_amount NUMERIC, customer_order_item_line_count INT64, promotional_code_line_count INT64, is_at_or_just_above_35_dollars INT64, is_just_below_35_dollars INT64, has_unfilled_pick INT64, order_date DATE, order_number STRING, INT64, has_matching_fulfillment_order INT64, INT64, is_substitution_rejected INT64, scheduled_delivery_flag INT64, scheduled_pickup_flag INT64, INT64, slot_fee_amount NUMERIC, has_item_substitution INT64, unit_price_times_quantity_placed_amount NUMERIC, is_unscheduled_delivery INT64, is_unscheduled_pickup INT64, express_fee_placed_amount NUMERIC

## purchase_lines_b20_64@1

- spec: `tables/raw/purchase_lines_b20_64/spec.yaml`
- table: `campaign_raw.purchase_lines_b20_64_v1`
- layer: raw · status: migrated_copy_only · time: slowly_changing_attribute · partition: None · grain: ['customer_id', 'visit_date', 'visit_timestamp', 'item_number'] · known_lag_days: 0
- columns (19): FLOAT64, customer_bucket INT64, STRING, STRING, customer_id INT64, fulfillment_method STRING, BOOL, BOOL, item_number INT64, STRING, DATE, merchandise_hierarchy_category_id INT64, merchandise_hierarchy_department_id INT64, merchandise_hierarchy_subcategory_id INT64, quantity FLOAT64, service_name STRING, STRING, DATE, visit_timestamp DATETIME

## purchase_lines_health_delta@1

- spec: `tables/raw/purchase_lines_health_delta/spec.yaml`
- table: `campaign_raw.purchase_lines_health_delta_v1`
- layer: raw · status: slice_versioned · time: dated_snapshot · partition: visit_date · grain: ['customer_id', 'visit_date', 'visit_timestamp', 'item_number', 'line_source'] · known_lag_days: 1
- input: raw.purchase_lines_older_with_health@1 (lookback 0, known_from None, read None..None)
- columns (19): FLOAT64, customer_bucket INT64, STRING, STRING, customer_id INT64, fulfillment_method STRING, BOOL, BOOL, item_number INT64, STRING, DATE, merchandise_hierarchy_category_id INT64, merchandise_hierarchy_department_id INT64, merchandise_hierarchy_subcategory_id INT64, quantity FLOAT64, service_name STRING, STRING, DATE, visit_timestamp DATETIME

## purchase_lines_health_free@1

- spec: `tables/raw/purchase_lines_health_free/spec.yaml`
- table: `campaign_raw.purchase_lines_health_free_v1`
- layer: raw · status: slice_versioned · time: dated_snapshot · partition: visit_date · grain: ['customer_id', 'visit_date', 'visit_timestamp', 'item_number', 'line_source'] · known_lag_days: 1
- input: legacy.csol_v4_store (lookback 0, known_from None, read None..None)
- input: legacy.csol_v4_online (lookback 0, known_from None, read None..None)
- columns (17): FLOAT64, customer_bucket INT64, STRING, customer_id INT64, fulfillment_method STRING, BOOL, item_number INT64, STRING, DATE, merchandise_hierarchy_category_id INT64, merchandise_hierarchy_department_id INT64, merchandise_hierarchy_subcategory_id INT64, quantity FLOAT64, service_name STRING, STRING, DATE, visit_timestamp DATETIME

## purchase_lines_health_free_customer_rows@1

- spec: `tables/raw/purchase_lines_health_free_customer_rows/spec.yaml`
- table: `campaign_raw.purchase_lines_health_free_customer_rows_v1`
- layer: raw · status: migrated_copy_only · time: slowly_changing_attribute · partition: None · grain: ['cut_date', 'customer_id', 'visit_date', 'visit_timestamp', 'item_number', 'line_source'] · known_lag_days: 0
- columns (34): FLOAT64, customer_bucket INT64, STRING, customer_id INT64, fulfillment_method STRING, BOOL, item_number INT64, STRING, DATE, merchandise_hierarchy_category_id INT64, merchandise_hierarchy_department_id INT64, merchandise_hierarchy_subcategory_id INT64, quantity FLOAT64, service_name STRING, STRING, DATE, visit_timestamp DATETIME, FLOAT64, customer_bucket INT64, STRING, customer_id INT64, fulfillment_method STRING, BOOL, item_number INT64, STRING, DATE, merchandise_hierarchy_category_id INT64, merchandise_hierarchy_department_id INT64, merchandise_hierarchy_subcategory_id INT64, quantity FLOAT64, service_name STRING, STRING, DATE, visit_timestamp DATETIME

## purchase_lines_health_free_item_pool@1

- spec: `tables/raw/purchase_lines_health_free_item_pool/spec.yaml`
- table: `campaign_raw.purchase_lines_health_free_item_pool_v1`
- layer: raw · status: migrated_copy_only · time: slowly_changing_attribute · partition: None · grain: ['cut_date', 'customer_id', 'visit_date', 'visit_timestamp', 'item_number'] · known_lag_days: 0
- columns (34): FLOAT64, customer_bucket INT64, STRING, customer_id INT64, fulfillment_method STRING, BOOL, item_number INT64, STRING, DATE, merchandise_hierarchy_category_id INT64, merchandise_hierarchy_department_id INT64, merchandise_hierarchy_subcategory_id INT64, quantity FLOAT64, service_name STRING, STRING, DATE, visit_timestamp DATETIME, FLOAT64, customer_bucket INT64, STRING, customer_id INT64, fulfillment_method STRING, BOOL, item_number INT64, STRING, DATE, merchandise_hierarchy_category_id INT64, merchandise_hierarchy_department_id INT64, merchandise_hierarchy_subcategory_id INT64, quantity FLOAT64, service_name STRING, STRING, DATE, visit_timestamp DATETIME

## purchase_lines_older_with_health@1

- spec: `tables/raw/purchase_lines_older_with_health/spec.yaml`
- table: `campaign_raw.purchase_lines_older_with_health_v1`
- layer: raw · status: slice_versioned · time: dated_snapshot · partition: visit_date · grain: ['customer_id', 'visit_date', 'visit_timestamp', 'item_number', 'line_source'] · known_lag_days: 1
- input: legacy.csol_v4_store (lookback 0, known_from None, read None..None)
- input: legacy.csol_v4_online (lookback 0, known_from None, read None..None)
- columns (19): FLOAT64, customer_bucket INT64, STRING, STRING, customer_id INT64, fulfillment_method STRING, BOOL, BOOL, item_number INT64, STRING, DATE, merchandise_hierarchy_category_id INT64, merchandise_hierarchy_department_id INT64, merchandise_hierarchy_subcategory_id INT64, quantity FLOAT64, service_name STRING, STRING, DATE, visit_timestamp DATETIME

## purchase_lines_rich@1

- spec: `tables/raw/purchase_lines_rich/spec.yaml`
- table: `campaign_raw.purchase_lines_rich_v1`
- layer: raw · status: migrated_copy_only · time: slowly_changing_attribute · partition: None · grain: ['cut_date', 'customer_id', 'visit_date', 'visit_timestamp', 'item_number'] · known_lag_days: 0
- columns (32): FLOAT64, STRING, INT64, canonical_brand_id INT64, brand_category_id INT64, STRING, STRING, STRING, customer_bucket INT64, catalog_item_id INT64, STRING, is_consumable INT64, customer_id INT64, DATE, is_marketplace_seller_item BOOL, BOOL, BOOL, item_number INT64, marketing_vehicle STRING, merchandise_hierarchy_department_id INT64, quantity FLOAT64, seller_discount_amount FLOAT64, INT64, BOOL, seller_group_name STRING, seller_type_name STRING, store_number STRING, is_card_or_walmart_pay_tender BOOL, STRING, STRING, DATE, is_fulfilled_by_walmart INT64

## purchase_lines_with_health@1

- spec: `tables/raw/purchase_lines_with_health/spec.yaml`
- table: `campaign_raw.purchase_lines_with_health_v1`
- layer: raw · status: slice_versioned · time: dated_snapshot · partition: visit_date · grain: ['customer_id', 'visit_date', 'visit_timestamp', 'item_number', 'line_source'] · known_lag_days: 1
- input: raw.purchase_lines_health_free@1 (lookback 0, known_from None, read None..2025-08-31)
- input: raw.purchase_lines_older_with_health@1 (lookback 0, known_from None, read None..2025-08-31)
- input: raw.store_order_lines_with_health@1 (lookback 0, known_from None, read 2025-09-01..None)
- input: raw.online_order_lines_with_health@1 (lookback 0, known_from None, read 2025-09-01..None)
- columns (19): FLOAT64, customer_bucket INT64, STRING, STRING, customer_id INT64, fulfillment_method STRING, BOOL, BOOL, item_number INT64, STRING, DATE, merchandise_hierarchy_category_id INT64, merchandise_hierarchy_department_id INT64, merchandise_hierarchy_subcategory_id INT64, quantity FLOAT64, service_name STRING, STRING, DATE, visit_timestamp DATETIME

## segment_r_campaign_groups@1

- spec: `tables/raw/segment_r_campaign_groups/spec.yaml`
- table: `campaign_raw.segment_r_campaign_groups_v1`
- layer: raw · status: migrated_copy_only · time: slowly_changing_attribute · partition: None · grain: ['campaign_id', 'group_kind', 'group_version'] · known_lag_days: 0
- columns (15): STRING, STRING, TIMESTAMP, INT64, STRING, INT64, FLOAT64, STRING, STRING, STRING, STRING, STRING, cluster_count INT64, STRING, STRING

## segment_r_campaign_match@1

- spec: `tables/raw/segment_r_campaign_match/spec.yaml`
- table: `campaign_raw.segment_r_campaign_match_v1`
- layer: raw · status: migrated_copy_only · time: slowly_changing_attribute · partition: campaign_start · grain: ['segment_id', 'campaign_name'] · known_lag_days: 0
- columns (24): STRING, DATE, STRING, STRING, STRING, BOOL, INT64, INT64, INT64, BOOL, is_within_guardrail BOOL, BOOL, STRING, INT64, ARRAY<STRING>, BOOL, DATE, DATE, DATE, STRING, STRING, STRING, FLOAT64, DATE

## segment_r_campaign_match_best@1

- spec: `tables/raw/segment_r_campaign_match_best/spec.yaml`
- table: `campaign_raw.segment_r_campaign_match_best_v1`
- layer: raw · status: slice_versioned · time: slowly_changing_attribute · partition: None · grain: ['campaign_name'] · known_lag_days: 1
- input: raw.segment_r_campaign_match@1 (lookback 0, known_from None, read None..None)
- columns (25): STRING, DATE, STRING, STRING, STRING, BOOL, INT64, INT64, INT64, BOOL, is_within_guardrail BOOL, BOOL, STRING, INT64, ARRAY<STRING>, segment_count INT64, BOOL, DATE, DATE, DATE, STRING, STRING, STRING, FLOAT64, DATE

## segment_r_campaign_matches@1

- spec: `tables/raw/segment_r_campaign_matches/spec.yaml`
- table: `campaign_raw.segment_r_campaign_matches_v1`
- layer: raw · status: migrated_copy_only · time: slowly_changing_attribute · partition: None · grain: ['campaign_id'] · known_lag_days: 0
- columns (63): STRING, STRING, STRING, TIMESTAMP, STRING, INT64, STRING, STRING, DATE, INT64, STRING, ARRAY<STRING>, STRING, STRING, STRING, BOOL, ARRAY<STRING>, is_business_to_business_family INT64, INT64, INT64, INT64, INT64, INT64, STRING, INT64, INT64, INT64, INT64, INT64, INT64, INT64, INT64, INT64, INT64, INT64, INT64, STRING, STRING, BOOL, INT64, label_snapshot_date DATE, STRING, ARRAY<STRING>, BOOL, segment_count INT64, DATE, STRING, ARRAY<STRING>, has_owned_results BOOL, DATE, has_mappable_recipients BOOL, BOOL, STRING, STRING, STRING, BOOL, ARRAY<STRING>, INT64, DATE, STRING, STRING, STRING, STRING

## segment_r_campaign_profile@1

- spec: `tables/raw/segment_r_campaign_profile/spec.yaml`
- table: `campaign_raw.segment_r_campaign_profile_v1`
- layer: raw · status: migrated_copy_only · time: slowly_changing_attribute · partition: None · grain: ['campaign_id'] · known_lag_days: 0
- columns (67): STRING, STRING, STRING, TIMESTAMP, STRING, INT64, STRING, STRING, DATE, ARRAY<STRUCT<campaign_type STRING, type_label STRING, types_version STRING>>, STRING, STRING, STRING, INT64, STRING, ARRAY<STRING>, STRING, STRING, INT64, STRING, BOOL, INT64, draft_language_model_labels ARRAY<STRUCT<product_category STRING, purpose STRING, status STRING>>, STRING, STRING, STRING, ARRAY<STRING>, STRING, DATE, sales_amount NUMERIC, STRING, STRING, BOOL, INT64, label_snapshot_date DATE, DATE, STRING, ARRAY<STRING>, BOOL, segment_count INT64, DATE, STRING, INT64, opt_out_count INT64, INT64, ARRAY<STRING>, has_owned_results BOOL, DATE, has_mappable_recipients BOOL, BOOL, STRING, STRING, STRING, BOOL, ARRAY<STRING>, ARRAY<STRUCT<axis STRING, `group` STRING, rule_version STRING>>, STRING, STRING, STRING, INT64, DATE, STRING, STRING, STRING, INT64, STRING, INT64

## segment_r_campaign_receivers@1

- spec: `tables/raw/segment_r_campaign_receivers/spec.yaml`
- table: `campaign_raw.segment_r_campaign_receivers_v1`
- layer: raw · status: migrated_copy_only · time: slowly_changing_attribute · partition: first_send_dt · grain: ['campaign_id', 'customer_id', 'campaign_send_log_id_key'] · known_lag_days: 0
- columns (15): STRING, BOOL, audience_snapshot_date DATE, TIMESTAMP, INT64, STRING, STRING, customer_id INT64, DATE, BOOL, BOOL, BOOL, campaign_send_log_id_key STRING, INT64, STRING

## segment_r_campaign_windows@1

- spec: `tables/raw/segment_r_campaign_windows/spec.yaml`
- table: `campaign_raw.segment_r_campaign_windows_v1`
- layer: raw · status: migrated_copy_only · time: slowly_changing_attribute · partition: None · grain: ['campaign_id'] · known_lag_days: 0
- columns (17): TIMESTAMP, INT64, first_send_date DATE, STRING, first_send_match_day_difference INT64, message_post_complete BOOL, DATE, BOOL, DATE, DATE, DATE, DATE, is_unsubscribe_followup_complete BOOL, DATE, DATE, DATE, DATE

## segment_r_campaigns@2

- spec: `tables/raw/segment_r_campaigns/spec.yaml`
- table: `campaign_raw.segment_r_campaigns_v2`
- layer: raw · status: slice_versioned · time: slowly_changing_attribute · partition: text_cut_date · grain: ['text_cut_date', 'campaign_id'] · known_lag_days: 1
- input: raw.segment_r_campaign_profile@1 (lookback 0, known_from None, read None..None)
- input: raw.crm_campaign_daily@1 (lookback 0, known_from None, read None..None)
- input: raw.crm_messages@1 (lookback 0, known_from None, read None..None)
- input: raw.segment_r_segments@1 (lookback 0, known_from None, read None..None)
- input: legacy.v_message_metadata_cp_adhoc (lookback 0, known_from 2026-11-05, read None..None)
- input: legacy.message_meta_data1 (lookback 0, known_from 2026-05-21, read None..None)
- columns (72): a, alert_text, audience_segment, b, body_html, body_text, braze_description, built_at, c, campaign_theme, campaign_type, category, copy_date, copy_last_date, copy_text, copy_version_count, crm_audience_segment, crm_campaign_theme, crm_category, crm_goal, crm_theme, d, decision_engine, description, email_body_text, email_preheader, email_subject, goal, hero_brand, hero_level_0, hero_level_1, last_performance_message_copy_date, level_0, load_date, m, main_text, main_text_source, marketing_tags, may_load_date, message_id, n, name_audience_code, name_goal, november_load_date, p, performance_message_copy_text, performance_message_copy_version_count, preheader, push_alert, r, result_first_date, result_last_date, result_name, s, segment_created_date, segment_definition_json, segment_match_level, segment_status, story_1_brand, story_1_level_0, story_1_level_1, story_name, subject, text_allowed_for_model, text_cut_date, theme, workfront_audience_segment, workfront_campaign_type, workfront_level_0, workfront_marketing_tags, workfront_story_name, workfront_theme

## segment_r_campaigns@1

- spec: `tables/raw/segment_r_campaigns_v1/spec.yaml`
- table: `campaign_raw.segment_r_campaigns_v1`
- layer: raw · status: migrated_copy_only · time: slowly_changing_attribute · partition: None · grain: ['campaign_id'] · known_lag_days: 0
- columns (84): STRING, TIMESTAMP, STRING, INT64, STRING, STRING, DATE, ARRAY<STRUCT<campaign_type STRING, type_label STRING, types_version STRING>>, STRING, STRING, STRING, STRING, INT64, STRING, BOOL, STRING, STRING, STRING, STRING, STRING, STRING, INT64, draft_language_model_labels ARRAY<STRUCT<product_category STRING, purpose STRING, status STRING>>, STRING, STRING, STRING, STRING, STRING, STRING, ARRAY<STRING>, sales_amount NUMERIC, STRING, hero_hierarchy_level_0 STRING, hero_hierarchy_level_1 STRING, STRING, STRING, STRING, ARRAY<STRING>, copy_version_count INT64, receiver_row_count INT64, receiver_count_with_customer_id INT64, segment_count INT64, STRING, STRING, STRING, november_load_date STRING, INT64, opt_out_count INT64, INT64, last_performance_message_copy_date DATE, performance_copy_text STRING, STRING, DATE, DATE, DATE, STRING, DATE, BOOL, DATE, STRING, ARRAY<STRING>, ARRAY<STRUCT<axis STRING, `group` STRING, rule_version STRING>>, STRING, STRING, STRING, DATE, STRING, STRING, STRING, STRING, STRING, STRING, INT64, STRING, story_1_brand STRING, story_1_level_0 STRING, campaign_story_level_1 STRING, INT64, workfront_audience_segment STRING, workfront_campaign_type STRING, workfront_level_zero STRING, workfront_marketing_tags STRING, workfront_story_name STRING, workfront_theme STRING

## segment_r_segment_exports@1

- spec: `tables/raw/segment_r_segment_exports/spec.yaml`
- table: `campaign_raw.segment_r_segment_exports_v1`
- layer: raw · status: migrated_copy_only · time: slowly_changing_attribute · partition: None · grain: ['segment_id', 'event_index'] · known_lag_days: 0
- columns (9): created_timestamp STRING, STRING, end_timestamp STRING, INT64, last_modified_timestamp STRING, INT64, STRING, start_timestamp STRING, STRING

## segment_r_segment_facets@1

- spec: `tables/raw/segment_r_segment_facets/spec.yaml`
- table: `campaign_raw.segment_r_segment_facets_v1`
- layer: raw · status: migrated_copy_only · time: slowly_changing_attribute · partition: None · grain: ['segment_id', 'include', 'block', 'rule'] · known_lag_days: 0
- columns (8): INT64, customer_bucket INT64, BOOL, STRING, INT64, STRING, STRING, STRING

## segment_r_segments@1

- spec: `tables/raw/segment_r_segments/spec.yaml`
- table: `campaign_raw.segment_r_segments_v1`
- layer: raw · status: migrated_copy_only · time: slowly_changing_attribute · partition: None · grain: ['segment_id'] · known_lag_days: 0
- columns (16): DATE, INT64, DATE, created_timestamp STRING, STRING, STRING, BOOL, completed_export_count INT64, STRING, STRING, DATE, STRING, STRING, STRING, STRING, updated_by STRING

## site_sessions_signed_in@1

- spec: `tables/raw/site_sessions_signed_in/spec.yaml`
- table: `campaign_raw.site_sessions_signed_in_v1`
- layer: raw · status: slice_versioned · time: dated_snapshot · partition: session_date · grain: ['session_date', 'customer_id', 'map_source', 'id_map_cut_date'] · known_lag_days: 1
- input: legacy.ecomm_session_daily_summary (lookback 0, known_from None, read None..None)
- input: legacy.cce_idmap_precut_c0831_v1 (lookback 0, known_from 2026-08-31, read None..None)
- columns (13): add_to_cart_count, campaign_send_log_id, checkout_attempts, customer_bucket, customer_id, id_map_cut_date, k, page_views, s, searches, session_date, session_orders, sessions

## store_order_lines_full_universe@1

- spec: `tables/raw/store_order_lines_full_universe/spec.yaml`
- table: `campaign_raw.store_order_lines_full_universe_v1`
- layer: raw · status: slice_versioned · time: dated_snapshot · partition: visit_date · grain: ['customer_id', 'visit_date', 'visit_timestamp', 'item_number', 'visit_number'] · known_lag_days: 1
- input: legacy.csol_v4_store (lookback 0, known_from None, read None..None)
- input: legacy.cce_u_universe_v0 (lookback 0, known_from 2026-08-31, read None..None)
- columns (43): STRING, amount, associate_flag, brand_id, brand_name, brand_type, channel, customer_bucket, customer_id, fulfillment_description, fulfillment_method, group_order_number, household_id, in_universe, is_consumable, is_return, item_key_type, item_number, k, merchandise_hierarchy_category_group_id, merchandise_hierarchy_category_id, merchandise_hierarchy_department_id, merchandise_hierarchy_fine_line_number, merchandise_hierarchy_segment_id, merchandise_hierarchy_subcategory_id, merchandise_hierarchy_subgroup_id, month, o, period, platform_type, quantity, scan_type, service_name, store_number, tender_type, the, trip_key, trip_key_type, visit_date, visit_hour, visit_number, visit_timestamp, zip

## store_order_lines_health_free@1

- spec: `tables/raw/store_order_lines_health_free/spec.yaml`
- table: `campaign_raw.store_order_lines_health_free_v1`
- layer: raw · status: slice_versioned · time: dated_snapshot · partition: visit_date · grain: ['customer_id', 'visit_date', 'visit_timestamp', 'item_number', 'visit_number'] · known_lag_days: 0
- input: raw.store_order_lines_universe@1 (lookback 0, known_from None, read None..None)
- columns (38): FLOAT64, INT64, INT64, brand_name STRING, STRING, customer_bucket INT64, STRING, is_consumable INT64, customer_id INT64, fulfillment_method STRING, fulfillment_description STRING, group_order_number STRING, INT64, BOOL, STRING, item_number INT64, DATE, merchandise_hierarchy_category_group_id INT64, merchandise_hierarchy_category_id INT64, merchandise_hierarchy_department_id INT64, merchandise_hierarchy_fine_line_number INT64, merchandise_hierarchy_segment_id INT64, merchandise_hierarchy_subcategory_id INT64, merchandise_hierarchy_subgroup_id INT64, STRING, STRING, quantity FLOAT64, STRING, store_number STRING, service_name STRING, STRING, STRING, STRING, DATE, INT64, visit_number STRING, visit_timestamp DATETIME, STRING

## store_order_lines_universe@1

- spec: `tables/raw/store_order_lines_universe/spec.yaml`
- table: `campaign_raw.store_order_lines_universe_v1`
- layer: raw · status: slice_versioned · time: dated_snapshot · partition: visit_date · grain: ['customer_id', 'visit_date', 'visit_timestamp', 'item_number', 'visit_number'] · known_lag_days: 1
- input: legacy.csol_v4_store (lookback 0, known_from None, read None..None)
- input: legacy.cce_u_universe_v0 (lookback 0, known_from 2026-08-31, read None..None)
- columns (42): STRING, amount, associate_flag, brand_id, brand_name, brand_type, channel, customer_bucket, customer_id, fulfillment_description, fulfillment_method, group_order_number, household_id, is_consumable, is_return, item_key_type, item_number, k, merchandise_hierarchy_category_group_id, merchandise_hierarchy_category_id, merchandise_hierarchy_department_id, merchandise_hierarchy_fine_line_number, merchandise_hierarchy_segment_id, merchandise_hierarchy_subcategory_id, merchandise_hierarchy_subgroup_id, month, o, period, platform_type, quantity, scan_type, service_name, store_number, tender_type, the, trip_key, trip_key_type, visit_date, visit_hour, visit_number, visit_timestamp, zip

## store_order_lines_with_health@1

- spec: `tables/raw/store_order_lines_with_health/spec.yaml`
- table: `campaign_raw.store_order_lines_with_health_v1`
- layer: raw · status: slice_versioned · time: dated_snapshot · partition: visit_date · grain: ['customer_id', 'visit_date', 'visit_timestamp', 'item_number', 'visit_number'] · known_lag_days: 0
- input: raw.store_order_lines_full_universe@1 (lookback 0, known_from None, read None..None)
- columns (40): FLOAT64, INT64, INT64, brand_name STRING, STRING, customer_bucket INT64, STRING, is_consumable INT64, customer_id INT64, fulfillment_method STRING, fulfillment_description STRING, group_order_number STRING, INT64, BOOL, BOOL, BOOL, STRING, item_number INT64, DATE, merchandise_hierarchy_category_group_id INT64, merchandise_hierarchy_category_id INT64, merchandise_hierarchy_department_id INT64, merchandise_hierarchy_fine_line_number INT64, merchandise_hierarchy_segment_id INT64, merchandise_hierarchy_subcategory_id INT64, merchandise_hierarchy_subgroup_id INT64, STRING, STRING, quantity FLOAT64, STRING, store_number STRING, service_name STRING, STRING, STRING, STRING, DATE, INT64, visit_number STRING, visit_timestamp DATETIME, STRING

## store_order_lines_with_health@2

- spec: `tables/raw/store_order_lines_with_health_v2/spec.yaml`
- table: `campaign_raw.store_order_lines_with_health_v2`
- layer: raw · status: slice_versioned · time: dated_snapshot · partition: visit_date · grain: ['customer_id', 'visit_date', 'visit_timestamp', 'item_number', 'visit_number'] · known_lag_days: 0
- input: raw.store_order_lines_with_health@1 (lookback 0, known_from None, read None..None)
- columns (40): FLOAT64, INT64, INT64, brand_name STRING, STRING, customer_bucket INT64, STRING, is_consumable INT64, customer_id INT64, fulfillment_method STRING, fulfillment_description STRING, group_order_number STRING, INT64, BOOL, BOOL, BOOL, STRING, item_number INT64, DATE, merchandise_hierarchy_category_group_id INT64, merchandise_hierarchy_category_id INT64, merchandise_hierarchy_department_id INT64, merchandise_hierarchy_fine_line_number INT64, merchandise_hierarchy_segment_id INT64, merchandise_hierarchy_subcategory_id INT64, merchandise_hierarchy_subgroup_id INT64, STRING, STRING, quantity FLOAT64, STRING, store_number STRING, service_name STRING, STRING, STRING, STRING, DATE, INT64, visit_number STRING, visit_timestamp DATETIME, STRING

## tender_types_top10@1

- spec: `tables/raw/tender_types_top10/spec.yaml`
- table: `campaign_raw.tender_types_top10_v1`
- layer: raw · status: slice_versioned · time: slowly_changing_attribute · partition: window_end_date · grain: ['window_end_date', 'channel', 'tender_rank'] · known_lag_days: 0
- input: raw.store_order_lines_health_free@1 (lookback 0, known_from 2026-08-31, read None..None)
- input: raw.online_order_lines_health_free@1 (lookback 0, known_from 2026-08-31, read None..None)
- columns (3): STRING, INT64, STRING

## campaign_response_training@1

- spec: `tables/training/campaign_response_training/spec.yaml`
- table: `campaign_training.campaign_response_training_v1`
- layer: training · status: slice_versioned · time: as_of_measure · partition: send_date · grain: ['customer_send_id'] · known_lag_days: 0
- input: raw.campaign_send_history@4 (lookback 0, known_from None, read None..None)
- input: labels.campaign_outcomes@4 (lookback 0, known_from None, read None..None)

## campaign_response_training@2

- spec: `tables/training/campaign_response_training_v2/spec.yaml`
- table: `campaign_training.campaign_response_training_v2`
- layer: training · status: slice_versioned · time: as_of_measure · partition: send_date · grain: ['cut_id', 'customer_send_id'] · known_lag_days: 1
- input: features.level_1.campaign_sends@6 (lookback 0, known_from None, read None..None)
- input: features.level_2.customer_spend_history@1 (lookback 0, known_from None, read None..None)
- input: features.level_2.spend_same_period_last_year@2 (lookback 0, known_from None, read None..None)
- input: labels.campaign_outcomes@6 (lookback 0, known_from None, read None..None)
- columns (8): cce_train_p1_v1, f, feature_as_of_date, feature_input_present, max_input_known_date, o, s, y

## campaign_send_rows@1

- spec: `tables/training/campaign_send_rows/spec.yaml`
- table: `campaign_training.campaign_send_rows_v1`
- layer: training · status: slice_versioned · time: as_of_measure · partition: send_date · grain: ['customer_send_id'] · known_lag_days: 1
- input: raw.campaign_send_history@3 (lookback 0, known_from None, read None..None)
- input: features.level_2.customer_spend_history@1 (lookback 0, known_from None, read None..None)
- input: labels.campaign_outcomes@4 (lookback 0, known_from None, read None..None)
- columns (5): f, feature_as_of_date, feature_input_present, o, s

## campaign_send_rows@2

- spec: `tables/training/campaign_send_rows_v2/spec.yaml`
- table: `campaign_training.campaign_send_rows_v2`
- layer: training · status: slice_versioned · time: as_of_measure · partition: send_date · grain: ['customer_send_id'] · known_lag_days: 1
- input: raw.campaign_send_history@3 (lookback 0, known_from None, read None..None)
- input: features.level_2.customer_spend_history@1 (lookback 0, known_from None, read None..None)
- input: labels.campaign_outcomes@5 (lookback 0, known_from None, read None..None)
- columns (5): f, feature_as_of_date, feature_input_present, o, s

## customer_level_population@1

- spec: `tables/training/customer_level_population/spec.yaml`
- table: `campaign_training.customer_level_population_v1`
- layer: training · status: migrated_copy_only · time: dated_snapshot · partition: cut_date · grain: ['cut_date', 'customer_id'] · known_lag_days: 0
- columns (11): customer_bucket INT64, customer_id INT64, DATE, INT64, INT64, label_overall_customer_level_within_91d INT64, label_overall_zero_purchase_within_91d INT64, send_date DATE, overall_spend_total_last_91d FLOAT64, INT64, overall_trip_count_last_91d INT64

