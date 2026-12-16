# wmt-rev-cdi-prod.campaign_raw.campaign_setup_text_v1

- **Logical names:** `campaign_setup_text@1`, `raw.campaign_setup_text@1`
- **Layer/status:** raw / slice_versioned; BigQuery: **Not listed in current metadata**.
- **What a row means:** One row for each Segment R campaign and as-of date, once the campaign is known: the campaign setup text the labelers read (name, Braze message text, Workfront and CRM planning fields) with the Braze text hidden when the campaign is too new to use it.
- **Declared grain:** as_of_date, campaign_id. This is not a uniqueness test.
- **Partition / cluster:** as_of_date (spec) / campaign_id (spec).
- **Coverage:** not built in BigQuery yet to not built in BigQuery yet, not built. Gaps: not applicable.
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** not in BigQuery yet (checked in `__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, 2026-12-16).
- **Spec:** `tables/raw/campaign_setup_text_v1/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | not built in BigQuery yet (column `as_of_date`) |
| Last date | not built in BigQuery yet |
| Cadence | not built |
| Gaps | not applicable |
| Size of the date range | none |
| Other date columns | none |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | not in BigQuery yet |
| Last changed in BigQuery | not in BigQuery yet |
| Evidence | `__TABLES__` and INFORMATION_SCHEMA.COLUMNS show no such table (2026-12-16) |

## Lineage

- Spec input `legacy.segr_campaign_info_v1`. Lookback 0 days; known_from not set.
- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.segr_campaign_info_v1](segr_campaign_info_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_features_level_2.campaign_labels_v2](campaign_labels_v2.md).

## Columns

Schema source: final SELECT of `tables/raw/campaign_setup_text_v1/build.sql` (table not in BigQuery yet; types guessed from the same column name elsewhere, else from the name). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `as_of_date` | DATE | From the name: as of date. | not profiled | not profiled | — | nullable |
| `campaign_id` | INT64 | This identifies the campaign associated with the record. | not profiled | not profiled | — | nullable |
| `known_from_date` | DATE | From the name: known from date. | not profiled | not profiled | — | nullable |
| `campaign_name` | STRING | Campaign name | not profiled | not profiled | — | nullable |
| `push_alert` | STRING | Push alert | not profiled | not profiled | — | nullable |
| `email_subject` | STRING | Email subject | not profiled | not profiled | — | nullable |
| `email_preheader` | STRING | Email preheader | not profiled | not profiled | — | nullable |
| `email_body_text` | STRING | Email body text | not profiled | not profiled | — | nullable |
| `hero_l0` | STRING | Holds the campaign's value at the top level of its hero hierarchy. | not profiled | not profiled | — | nullable |
| `hero_l1` | STRING | Holds the campaign's value at the next level of its hero hierarchy. | not profiled | not profiled | — | nullable |
| `hero_brand` | STRING | Hero brand | not profiled | not profiled | — | nullable |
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
| `channel` | STRING | vehicle: eml or push | not profiled | not profiled | — | nullable |
| `business_unit` | STRING | Business unit | not profiled | not profiled | — | nullable |
| `campaign_start` | DATE | Campaign start | not profiled | not profiled | — | nullable |
| `real_first_send` | DATE | Real first send | not profiled | not profiled | — | nullable |
| `source_hash` | STRING | From the name: source hash. | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the first real load of the campaign labels (job L5 of the labels design); test mode only until then.
- known_from rule (labels design D4, section 1): a campaign has a row on an as-of date only when `known_from_date <= as_of_date`, where `known_from_date` is the earlier of `campaign_start` and `real_first_send` (the one that is present when only one is). A campaign with neither date never appears. Its text is the same on every as-of date after that.
- The source table has no recorded load date, so the text is the text as it is today, shown from the campaign's own start or first send. The columns `may_load_date` and `nov_load_date` of the source (when the Braze text was loaded) are private metadata and are not copied.
- Braze text rule (ma-ops1780, same as labeling/campaigns/items.sql): the 13 Braze text fields are kept only when `campaign_start` and `real_first_send` are both on or before `sql_dates.braze_cut`. The date is a source-coverage fact, committed once in this spec and filled into build.sql; a changed day is a new version. When a date is missing the Braze text is hidden.
- Only the setup fields are read. The blended main text and the performance copy of the source are never read.
- Not rebuilt from older data: a later run of this table gives the source as it is on that day. Appending new campaigns is safe; a changed source text for an old campaign would be a new version.
- The checks the labels design asks for beyond the runner's two (rows per day never fall, share of campaigns with no text at all under a limit) do not exist in the runner yet; the pipeline coordinator builds the shared check framework (deliverable 7d).

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `as_of_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `campaign_id` | SYN-CAMP-1 | SYN-CAMP-2 | SYN-CAMP-3 |
| `known_from_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `campaign_name` | syn_campaign_nam_1 | syn_campaign_nam_2 | syn_campaign_nam_3 |
| `push_alert` | syn_push_alert_1 | syn_push_alert_2 | syn_push_alert_3 |
| `email_subject` | syn_email_subjec_1 | syn_email_subjec_2 | syn_email_subjec_3 |
| `email_preheader` | syn_email_prehea_1 | syn_email_prehea_2 | syn_email_prehea_3 |
| `email_body_text` | syn_email_body_t_1 | syn_email_body_t_2 | syn_email_body_t_3 |
| `hero_l0` | syn_hero_l0_1 | syn_hero_l0_2 | syn_hero_l0_3 |
| `hero_l1` | syn_hero_l1_1 | syn_hero_l1_2 | syn_hero_l1_3 |
| `hero_brand` | syn_hero_brand_1 | syn_hero_brand_2 | syn_hero_brand_3 |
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
| `channel` | OG | DOTCOM | STORE |
| `business_unit` | syn_business_uni_1 | syn_business_uni_2 | syn_business_uni_3 |
| `campaign_start` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `real_first_send` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `source_hash` | syn_source_hash_1 | syn_source_hash_2 | syn_source_hash_3 |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
