# wmt-rev-cdi-prod.campaign_raw.segment_r_campaign_profile_v1

- **Logical names:** `raw.segment_r_campaign_profile@1`, `segment_r_campaign_profile@1`
- **Layer/status:** raw / migrated_copy_only; BigQuery: **VIEW**.
- **What a row means:** One row for each matched Segment R campaign with its results added: the sums of sends, delivered, opens, clicks, opt outs, visits, orders and sales over the campaign's own result names, plus the rule groups, the campaign types and the draft model labels.
- **Declared grain:** campaign_id. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2025-01-01 to 2026-11-23, view over 4 base table(s); daily (partition IDs). Gaps: `crm_campaign_daily_v1` 2025-01-01 to 2026-11-15 (gaps: none (no missing day between first and last)); `crm_campaign_types_v1` 2026-11-17 to 2026-11-17 (gaps: unknown (not built)); `crm_campaigns_v1` 2025-01-01 to 2026-11-15 (gaps: days with no row: 12 gap(s): 2025-09-03 to 2025-09-03 missing; 2025-10-11 to 2025-10-11 missing; 2025-10-29 to 2025-10-29 missing; 2026-01-20 to 2026-01-20 missing; 2026-01-27 to 2026-01-27 missing; 2026-02-19 to 2026-02-19 missing; 2026-06-10 to 2026-06-10 missing; 2026-07-08 to 2026-07-08 missing; plus 4 more gaps (this is an event date in a small table, so a day with no row is normal, not missing data)); `segment_r_campaign_matches_v1` 2025-11-04 to 2026-11-23 (gaps: days with no row: 81 gap(s): 2025-11-05 to 2025-11-12 missing; 2025-11-14 to 2025-11-15 missing; 2025-11-19 to 2025-11-23 missing; 2025-11-25 to 2025-11-27 missing; 2025-11-29 to 2025-11-29 missing; 2025-12-03 to 2025-12-03 missing; 2025-12-19 to 2025-12-19 missing; 2025-12-24 to 2025-12-25 missing; plus 73 more gaps (this is an event date in a small table, so a day with no row is normal, not missing data)).
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** view (no stored rows) rows, 0 logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/segment_r_campaign_profile/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2025-01-01 (column `campaign_date`) |
| Last date | 2026-11-23 |
| Cadence | view over 4 base table(s); daily (partition IDs) |
| Gaps | `crm_campaign_daily_v1` 2025-01-01 to 2026-11-15 (gaps: none (no missing day between first and last)); `crm_campaign_types_v1` 2026-11-17 to 2026-11-17 (gaps: unknown (not built)); `crm_campaigns_v1` 2025-01-01 to 2026-11-15 (gaps: days with no row: 12 gap(s): 2025-09-03 to 2025-09-03 missing; 2025-10-11 to 2025-10-11 missing; 2025-10-29 to 2025-10-29 missing; 2026-01-20 to 2026-01-20 missing; 2026-01-27 to 2026-01-27 missing; 2026-02-19 to 2026-02-19 missing; 2026-06-10 to 2026-06-10 missing; 2026-07-08 to 2026-07-08 missing; plus 4 more gaps (this is an event date in a small table, so a day with no row is normal, not missing data)); `segment_r_campaign_matches_v1` 2025-11-04 to 2026-11-23 (gaps: days with no row: 81 gap(s): 2025-11-05 to 2025-11-12 missing; 2025-11-14 to 2025-11-15 missing; 2025-11-19 to 2025-11-23 missing; 2025-11-25 to 2025-11-27 missing; 2025-11-29 to 2025-11-29 missing; 2025-12-03 to 2025-12-03 missing; 2025-12-19 to 2025-12-19 missing; 2025-12-24 to 2025-12-25 missing; plus 73 more gaps (this is an event date in a small table, so a day with no row is normal, not missing data)) |
| Size of the date range | none |
| Other date columns | none |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | view: dates follow its base tables `wmt-rev-cdi-prod.campaign_raw.crm_campaign_daily_v1`, `wmt-rev-cdi-prod.campaign_raw.crm_campaign_types_v1`, `wmt-rev-cdi-prod.campaign_raw.crm_campaigns_v1`, `wmt-rev-cdi-prod.campaign_raw.segment_r_campaign_matches_v1` |

## Lineage

BigQuery description: "One row = matched campaign with results through configured cutoff; SQL 9x09_segx_profile.sql; built_at from campaign spine; results 2025-01-01 through 2026-11-15; config sha256 22a2ac3d40e12d5539a1a27aace84ecf7e65958007c2980dbd86788553f924c3; aggregates leave BigQuery only through release_table"

- Upstream: [wmt-rev-cdi-prod.campaign_features_level_1.campaign_llm_labels_draft_v1](campaign_llm_labels_draft_v1.md).
- Upstream: [wmt-rev-cdi-prod.campaign_raw.crm_campaign_daily_v1](crm_campaign_daily_v1.md).
- Upstream: [wmt-rev-cdi-prod.campaign_raw.crm_campaign_groups_v1](crm_campaign_groups_v1.md).
- Upstream: [wmt-rev-cdi-prod.campaign_raw.crm_campaign_types_v1](crm_campaign_types_v1.md).
- Upstream: [wmt-rev-cdi-prod.campaign_raw.crm_campaigns_v1](crm_campaigns_v1.md).
- Upstream: [wmt-rev-cdi-prod.campaign_raw.segment_r_campaign_matches_v1](segment_r_campaign_matches_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_raw.segment_r_campaigns_v2](segment_r_campaigns_v2.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `audience` | STRING | Audience | not profiled | not profiled | — | nullable |
| `bindings_version` | STRING | Bindings version | not profiled | not profiled | — | nullable |
| `bp_rules_version` | STRING | Version of the behaviour persona rules (bp_v1, bp_v2) used, when the source supplies one. | not profiled | not profiled | — | nullable |
| `built_at` | TIMESTAMP | Built at | not profiled | not profiled | — | nullable |
| `business_unit` | STRING | Business unit | not profiled | not profiled | — | nullable |
| `campaign_id` | INT64 | This identifies the campaign associated with the record. | not profiled | not profiled | — | nullable |
| `campaign_key` | STRING | Campaign key | not profiled | not profiled | — | nullable |
| `campaign_name` | STRING | Campaign name | not profiled | not profiled | — | nullable |
| `campaign_start` | DATE | Campaign start | not profiled | not profiled | — | nullable |
| `campaign_types` | ARRAY<STRUCT<campaign_type STRING, type_label STRING, types_version STRING>> | Campaign types | not profiled | not profiled | — | not null |
| `campaigns_using_segment` | INT64 | Campaigns using segment | not profiled | not profiled | — | nullable |
| `category_code` | STRING | Category code | not profiled | not profiled | — | nullable |
| `category_codes` | ARRAY<STRING> | Category codes | not profiled | not profiled | — | not null |
| `category_source` | STRING | Category source | not profiled | not profiled | — | nullable |
| `channel` | STRING | vehicle: eml or push | not profiled | not profiled | — | nullable |
| `clicks` | INT64 | Clicks | not profiled | not profiled | — | nullable |
| `code_version` | STRING | Code version | not profiled | not profiled | — | nullable |
| `confident_match` | BOOL | Confident match | not profiled | not profiled | — | nullable |
| `delivered` | INT64 | Delivered | not profiled | not profiled | — | nullable |
| `draft_language_model_labels` | ARRAY<STRUCT<product_category STRING, purpose STRING, status STRING>> | This holds draft language-model classifications of a campaign's product category, purpose, and status. | not profiled | not profiled | — | not null |
| `families_used` | ARRAY<STRING> | Families used | not profiled | not profiled | — | not null |
| `family_map_version` | STRING | Family map version | not profiled | not profiled | — | nullable |
| `first_date` | DATE | First date | not profiled | not profiled | — | nullable |
| `sales_amount` | NUMERIC | The sales amount reported for the campaign or matched campaign. | not profiled | not profiled | — | nullable |
| `goal` | STRING | Goal | not profiled | not profiled | — | nullable |
| `group_version` | STRING | Group version | not profiled | not profiled | — | nullable |
| `label_after_send` | BOOL | Label after send | not profiled | not profiled | — | nullable |
| `label_gap_days` | INT64 | Label gap days | not profiled | not profiled | — | nullable |
| `label_snapshot_date` | DATE | Label snapshot date | not profiled | not profiled | — | nullable |
| `last_date` | DATE | Last date | not profiled | not profiled | — | nullable |
| `level` | STRING | Level | not profiled | not profiled | — | nullable |
| `message_ids` | ARRAY<STRING> | Message ids | not profiled | not profiled | — | not null |
| `multi_result_name` | BOOL | Multi result name | not profiled | not profiled | — | nullable |
| `segment_count` | INT64 | This is the count of campaign or audience segments represented by the record. | not profiled | not profiled | — | nullable |
| `name_date` | DATE | Name date | not profiled | not profiled | — | nullable |
| `name_word` | STRING | Name word | not profiled | not profiled | — | nullable |
| `opens` | INT64 | Opens | not profiled | not profiled | — | nullable |
| `opt_out_count` | INT64 | The number of campaign recipients who opted out. | not profiled | not profiled | — | nullable |
| `orders` | INT64 | distinct orders that day: online group_order_nbr + store group_order_nbr | not profiled | not profiled | — | nullable |
| `owned_result_names` | ARRAY<STRING> | Owned result names | not profiled | not profiled | — | not null |
| `has_owned_results` | BOOL | Whether the matched campaign has results recorded as owned by it. | not profiled | not profiled | — | nullable |
| `real_first_send` | DATE | Real first send | not profiled | not profiled | — | nullable |
| `has_mappable_recipients` | BOOL | Whether the campaign is recent enough and has a mapped message that can be used to find recipients. | not profiled | not profiled | — | nullable |
| `result_found` | BOOL | Result found | not profiled | not profiled | — | nullable |
| `result_found_by` | STRING | Result found by | not profiled | not profiled | — | nullable |
| `result_missing_reason` | STRING | Result missing reason | not profiled | not profiled | — | nullable |
| `result_name` | STRING | Result name | not profiled | not profiled | — | nullable |
| `result_name_collision` | BOOL | Result name collision | not profiled | not profiled | — | nullable |
| `result_names` | ARRAY<STRING> | Result names | not profiled | not profiled | — | not null |
| `rule_groups` | ARRAY<STRUCT<axis STRING, `group` STRING, rule_version STRING>> | Rule groups | not profiled | not profiled | — | not null |
| `segment_age_days` | INT64 | Segment age days | not profiled | not profiled | — | nullable |
| `segment_created` | DATE | Segment created | not profiled | not profiled | — | nullable |
| `segment_id` | STRING | Segment id | not profiled | not profiled | — | nullable |
| `segment_reuse` | STRING | Segment reuse | not profiled | not profiled | — | nullable |
| `send_key` | STRING | Send key | not profiled | not profiled | — | nullable |
| `sends` | INT64 | Sends | not profiled | not profiled | — | nullable |
| `series` | STRING | Series | not profiled | not profiled | — | nullable |
| `visits` | INT64 | Visits | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated v1 table is not replaced.
- The result window ends on 2026-11-15, after the 2026-08-31 cut. The result columns describe the whole campaign and must not be used as features.
- The view reads the draft model labels from `campaign_features_level_1.campaign_llm_labels_draft_v1`, a later layer than raw. Model output sits inside a raw table.
- The two dates of the result window are written inside the view, not in settings.
- This is a view. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `audience` | syn_audience_1 | syn_audience_2 | syn_audience_3 |
| `bindings_version` | syn_bindings_ver_1 | syn_bindings_ver_2 | syn_bindings_ver_3 |
| `bp_rules_version` | syn_bp_rules_ver_1 | syn_bp_rules_ver_2 | syn_bp_rules_ver_3 |
| `built_at` | 2026-11-23 10:10:00 | 2026-11-14 10:11:00 | 2026-10-14 10:12:00 |
| `business_unit` | syn_business_uni_1 | syn_business_uni_2 | syn_business_uni_3 |
| `campaign_id` | SYN-CAMP-1 | SYN-CAMP-2 | SYN-CAMP-3 |
| `campaign_key` | syn_campaign_key_1 | syn_campaign_key_2 | syn_campaign_key_3 |
| `campaign_name` | syn_campaign_nam_1 | syn_campaign_nam_2 | syn_campaign_nam_3 |
| `campaign_start` | 2026-11-23 | 2026-11-14 | 2026-10-14 |
| `campaign_types` | [] | [] | [] |
| `campaigns_using_segment` | 1 | 3 | 0 |
| `category_code` | syn_category_cod_1 | syn_category_cod_2 | syn_category_cod_3 |
| `category_codes` | [] | [] | [] |
| `category_source` | syn_category_sou_1 | syn_category_sou_2 | syn_category_sou_3 |
| `channel` | OG | DOTCOM | STORE |
| `clicks` | 1 | 3 | 0 |
| `code_version` | syn_code_version_1 | syn_code_version_2 | syn_code_version_3 |
| `confident_match` | true | false | false |
| `delivered` | 1 | 3 | 0 |
| `draft_language_model_labels` | [] | [] | [] |
| `families_used` | [] | [] | [] |
| `family_map_version` | syn_family_map_v_1 | syn_family_map_v_2 | syn_family_map_v_3 |
| `first_date` | 2026-11-23 | 2026-11-14 | 2026-10-14 |
| `sales_amount` | 12.48 | 3.97 | 0.0 |
| `goal` | syn_goal_1 | syn_goal_2 | syn_goal_3 |
| `group_version` | syn_group_versio_1 | syn_group_versio_2 | syn_group_versio_3 |
| `label_after_send` | true | false | false |
| `label_gap_days` | 1 | 3 | 0 |
| `label_snapshot_date` | 2026-11-23 | 2026-11-14 | 2026-10-14 |
| `last_date` | 2026-11-23 | 2026-11-14 | 2026-10-14 |
| `level` | syn_level_1 | syn_level_2 | syn_level_3 |
| `message_ids` | [] | [] | [] |
| `multi_result_name` | true | false | false |
| `segment_count` | 1 | 3 | 0 |
| `name_date` | 2026-11-23 | 2026-11-14 | 2026-10-14 |
| `name_word` | syn_name_word_1 | syn_name_word_2 | syn_name_word_3 |
| `opens` | 1 | 3 | 0 |
| `opt_out_count` | 1 | 3 | 0 |
| `orders` | 1 | 3 | 0 |
| `owned_result_names` | [] | [] | [] |
| `has_owned_results` | true | false | false |
| `real_first_send` | 2026-11-23 | 2026-11-14 | 2026-10-14 |
| `has_mappable_recipients` | true | false | false |
| `result_found` | true | false | false |
| `result_found_by` | syn_result_found_1 | syn_result_found_2 | syn_result_found_3 |
| `result_missing_reason` | syn_result_missi_1 | syn_result_missi_2 | syn_result_missi_3 |
| `result_name` | syn_result_name_1 | syn_result_name_2 | syn_result_name_3 |
| `result_name_collision` | true | false | false |
| `result_names` | [] | [] | [] |
| `rule_groups` | [] | [] | [] |
| `segment_age_days` | 1 | 3 | 0 |
| `segment_created` | 2026-11-23 | 2026-11-14 | 2026-10-14 |
| `segment_id` | syn_segment_id_1 | syn_segment_id_2 | syn_segment_id_3 |
| `segment_reuse` | syn_segment_reus_1 | syn_segment_reus_2 | syn_segment_reus_3 |
| `send_key` | syn_send_key_1 | syn_send_key_2 | syn_send_key_3 |
| `sends` | 1 | 3 | 0 |
| `series` | syn_series_1 | syn_series_2 | syn_series_3 |
| `visits` | 1 | 3 | 0 |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
