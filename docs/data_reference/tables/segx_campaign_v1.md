# wmt-rev-cdi-prod.persona_labeling_campaign.segx_campaign_v1

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2025-11-04 to 2026-11-23, daily (distinct values of `campaign_start`). Gaps: days with no row: 81 gap(s): 2025-11-05 to 2025-11-12 missing; 2025-11-14 to 2025-11-15 missing; 2025-11-19 to 2025-11-23 missing; 2025-11-25 to 2025-11-27 missing; 2025-11-29 to 2025-11-29 missing; 2025-12-03 to 2025-12-03 missing; 2025-12-19 to 2025-12-19 missing; 2025-12-24 to 2025-12-25 missing; plus 73 more gaps (this is an event date in a small table, so a day with no row is normal, not missing data).
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 880 rows, 719.8 KB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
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
| Other date columns | `real_first_send` runs 2025-11-16 to 2026-11-16; `name_date` runs 2025-11-04 to 2026-11-23 |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-11-19 |
| Last changed in BigQuery | 2026-11-19 |
| Evidence | aggregate query job dd39d9a6-2447-45e8-9fe5-c3680b3a988a |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_raw.segment_r_campaign_matches_v1](segment_r_campaign_matches_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `campaign_id` | INT64 | This identifies the campaign associated with the record. | not profiled | not profiled | — | nullable |
| `campaign_name` | STRING | Campaign name | not profiled | not profiled | — | nullable, cluster column 1 |
| `campaign_key` | STRING | Campaign key | not profiled | not profiled | — | nullable |
| `segment_id` | STRING | Segment id | not profiled | not profiled | — | nullable |
| `n_segments` | INT64 | This is the count of campaign or audience segments represented by the record. | not profiled | not profiled | — | nullable |
| `channel` | STRING | vehicle: eml or push | not profiled | not profiled | — | nullable |
| `campaign_start` | DATE | Campaign start | not profiled | not profiled | — | nullable |
| `real_first_send` | DATE | Real first send | not profiled | not profiled | — | nullable |
| `name_date` | DATE | Name date | not profiled | not profiled | — | nullable |
| `business_unit` | STRING | Business unit | not profiled | not profiled | — | nullable |
| `goal` | STRING | Goal | not profiled | not profiled | — | nullable |
| `audience` | STRING | Audience | not profiled | not profiled | — | nullable |
| `series` | STRING | Series | not profiled | not profiled | — | nullable |
| `name_word` | STRING | Name word | not profiled | not profiled | — | nullable |
| `result_name` | STRING | Result name | not profiled | not profiled | — | nullable |
| `result_names` | ARRAY<STRING> | Result names | not profiled | not profiled | — | not null |
| `owned_result_names` | ARRAY<STRING> | Owned result names | not profiled | not profiled | — | not null |
| `owns_results` | BOOL | Whether the matched campaign has results recorded as owned by it. | not profiled | not profiled | — | nullable |
| `send_key` | STRING | Send key | not profiled | not profiled | — | nullable |
| `result_found_by` | STRING | Result found by | not profiled | not profiled | — | nullable |
| `result_found` | BOOL | Result found | not profiled | not profiled | — | nullable |
| `result_missing_reason` | STRING | Result missing reason | not profiled | not profiled | — | nullable |
| `multi_result_name` | BOOL | Multi result name | not profiled | not profiled | — | nullable |
| `result_name_collision` | BOOL | Result name collision | not profiled | not profiled | — | nullable |
| `level` | STRING | Level | not profiled | not profiled | — | nullable |
| `confident_match` | BOOL | Confident match | not profiled | not profiled | — | nullable |
| `receivers_possible` | BOOL | Whether the campaign is recent enough and has a mapped message that can be used to find recipients. | not profiled | not profiled | — | nullable |
| `message_ids` | ARRAY<STRING> | Message ids | not profiled | not profiled | — | not null |
| `segment_created` | DATE | Segment created | not profiled | not profiled | — | nullable |
| `campaigns_using_segment` | INT64 | Campaigns using segment | not profiled | not profiled | — | nullable |
| `segment_age_days` | INT64 | Segment age days | not profiled | not profiled | — | nullable |
| `segment_reuse` | STRING | Segment reuse | not profiled | not profiled | — | nullable |
| `category_code` | STRING | Category code | not profiled | not profiled | — | nullable |
| `category_codes` | ARRAY<STRING> | Category codes | not profiled | not profiled | — | not null |
| `category_source` | STRING | Category source | not profiled | not profiled | — | nullable |
| `family_b2b` | INT64 | This indicates whether the matched campaign belongs to a business-to-business family. | not profiled | not profiled | — | nullable |
| `family_walmart` | INT64 | Family walmart | not profiled | not profiled | — | nullable |
| `family_browse_and_app_use` | INT64 | Family browse and app use | not profiled | not profiled | — | nullable |
| `family_demographics` | INT64 | Family demographics | not profiled | not profiled | — | nullable |
| `family_engagement_email` | INT64 | Family engagement email | not profiled | not profiled | — | nullable |
| `family_engagement_push` | INT64 | Family engagement push | not profiled | not profiled | — | nullable |
| `family_experiment` | INT64 | Family experiment | not profiled | not profiled | — | nullable |
| `family_opt_in` | INT64 | Family opt in | not profiled | not profiled | — | nullable |
| `family_other` | INT64 | Family other | not profiled | not profiled | — | nullable |
| `family_persona` | INT64 | Family persona | not profiled | not profiled | — | nullable |
| `family_place_store` | INT64 | Family place store | not profiled | not profiled | — | nullable |
| `family_place_zip` | INT64 | Family place zip | not profiled | not profiled | — | nullable |
| `family_propensity_brand` | INT64 | Family propensity brand | not profiled | not profiled | — | nullable |
| `family_propensity_department` | INT64 | Family propensity department | not profiled | not profiled | — | nullable |
| `family_propensity_division` | INT64 | Family propensity division | not profiled | not profiled | — | nullable |
| `family_purchase_history` | INT64 | Family purchase history | not profiled | not profiled | — | nullable |
| `family_shopping_channel_and_delivery` | INT64 | Family shopping channel and delivery | not profiled | not profiled | — | nullable |
| `family_technical` | INT64 | Family technical | not profiled | not profiled | — | nullable |
| `families_used` | ARRAY<STRING> | Families used | not profiled | not profiled | — | not null |
| `code_version` | STRING | Code version | not profiled | not profiled | — | nullable |
| `label_snapshot_dt` | DATE | Label snapshot date | not profiled | not profiled | — | nullable |
| `label_gap_days` | INT64 | Label gap days | not profiled | not profiled | — | nullable |
| `label_after_send` | BOOL | Label after send | not profiled | not profiled | — | nullable |
| `family_map_version` | STRING | Family map version | not profiled | not profiled | — | nullable |
| `bindings_version` | STRING | Bindings version | not profiled | not profiled | — | nullable |
| `bp_rules_version` | STRING | Version of the behaviour persona rules (bp_v1, bp_v2) used, when the source supplies one. | not profiled | not profiled | — | nullable |
| `group_version` | STRING | Group version | not profiled | not profiled | — | nullable |
| `built_at` | TIMESTAMP | Built at | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `campaign_id` | SYN-CAMP-1 | SYN-CAMP-2 | SYN-CAMP-3 |
| `campaign_name` | syn_campaign_nam_1 | syn_campaign_nam_2 | syn_campaign_nam_3 |
| `campaign_key` | syn_campaign_key_1 | syn_campaign_key_2 | syn_campaign_key_3 |
| `segment_id` | syn_segment_id_1 | syn_segment_id_2 | syn_segment_id_3 |
| `n_segments` | 1 | 3 | 0 |
| `channel` | OG | DOTCOM | STORE |
| `campaign_start` | 2026-11-23 | 2026-11-14 | 2026-10-14 |
| `real_first_send` | 2026-11-23 | 2026-11-14 | 2026-10-14 |
| `name_date` | 2026-11-23 | 2026-11-14 | 2026-10-14 |
| `business_unit` | syn_business_uni_1 | syn_business_uni_2 | syn_business_uni_3 |
| `goal` | syn_goal_1 | syn_goal_2 | syn_goal_3 |
| `audience` | syn_audience_1 | syn_audience_2 | syn_audience_3 |
| `series` | syn_series_1 | syn_series_2 | syn_series_3 |
| `name_word` | syn_name_word_1 | syn_name_word_2 | syn_name_word_3 |
| `result_name` | syn_result_name_1 | syn_result_name_2 | syn_result_name_3 |
| `result_names` | [] | [] | [] |
| `owned_result_names` | [] | [] | [] |
| `owns_results` | true | false | false |
| `send_key` | syn_send_key_1 | syn_send_key_2 | syn_send_key_3 |
| `result_found_by` | syn_result_found_1 | syn_result_found_2 | syn_result_found_3 |
| `result_found` | true | false | false |
| `result_missing_reason` | syn_result_missi_1 | syn_result_missi_2 | syn_result_missi_3 |
| `multi_result_name` | true | false | false |
| `result_name_collision` | true | false | false |
| `level` | syn_level_1 | syn_level_2 | syn_level_3 |
| `confident_match` | true | false | false |
| `receivers_possible` | true | false | false |
| `message_ids` | [] | [] | [] |
| `segment_created` | 2026-11-23 | 2026-11-14 | 2026-10-14 |
| `campaigns_using_segment` | 1 | 3 | 0 |
| `segment_age_days` | 1 | 3 | 0 |
| `segment_reuse` | syn_segment_reus_1 | syn_segment_reus_2 | syn_segment_reus_3 |
| `category_code` | syn_category_cod_1 | syn_category_cod_2 | syn_category_cod_3 |
| `category_codes` | [] | [] | [] |
| `category_source` | syn_category_sou_1 | syn_category_sou_2 | syn_category_sou_3 |
| `family_b2b` | 1 | 3 | 0 |
| `family_walmart` | 1 | 3 | 0 |
| `family_browse_and_app_use` | 1 | 3 | 0 |
| `family_demographics` | 1 | 3 | 0 |
| `family_engagement_email` | 1 | 3 | 0 |
| `family_engagement_push` | 1 | 3 | 0 |
| `family_experiment` | 1 | 3 | 0 |
| `family_opt_in` | 1 | 3 | 0 |
| `family_other` | 1 | 3 | 0 |
| `family_persona` | 1 | 3 | 0 |
| `family_place_store` | 1 | 3 | 0 |
| `family_place_zip` | 1 | 3 | 0 |
| `family_propensity_brand` | 1 | 3 | 0 |
| `family_propensity_department` | 1 | 3 | 0 |
| `family_propensity_division` | 1 | 3 | 0 |
| `family_purchase_history` | 1 | 3 | 0 |
| `family_shopping_channel_and_delivery` | 1 | 3 | 0 |
| `family_technical` | 1 | 3 | 0 |
| `families_used` | [] | [] | [] |
| `code_version` | syn_code_version_1 | syn_code_version_2 | syn_code_version_3 |
| `label_snapshot_dt` | 2026-11-23 | 2026-11-14 | 2026-10-14 |
| `label_gap_days` | 1 | 3 | 0 |
| `label_after_send` | true | false | false |
| `family_map_version` | syn_family_map_v_1 | syn_family_map_v_2 | syn_family_map_v_3 |
| `bindings_version` | syn_bindings_ver_1 | syn_bindings_ver_2 | syn_bindings_ver_3 |
| `bp_rules_version` | syn_bp_rules_ver_1 | syn_bp_rules_ver_2 | syn_bp_rules_ver_3 |
| `group_version` | syn_group_versio_1 | syn_group_versio_2 | syn_group_versio_3 |
| `built_at` | 2026-11-23 10:10:00 | 2026-11-14 10:11:00 | 2026-10-14 10:12:00 |

## Evidence

- TABLES: `773b42e7-d16d-4516-8f60-ab1ab2ac089d` (dataset metadata query).
- COLUMNS: `6803b089-5f44-4930-9fc0-9d16f6553e18` (dataset metadata query).
- COLUMN_FIELD_PATHS: `5c8cb28c-f1fd-4a5f-a393-5cb5db1cf073` (dataset metadata query).
- TABLE_OPTIONS: `2ead557b-3918-4f32-8cf4-59276b76599e` (dataset metadata query).
- PARTITIONS: `1fbce3ed-5d49-49c9-be88-5331e9283eb5` (dataset metadata query).
- VIEWS: `73ef7705-e502-461b-858d-0e2dd8c2d81a` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
