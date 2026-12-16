# wmt-rev-cdi-prod.persona_labeling_campaign.campaign_llm_labels_v1

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** no date column to no date column, static table, written once (see Created date). Gaps: not applicable.
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 6,668 rows, 2.1 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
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

- Downstream: [wmt-rev-cdi-prod.campaign_features_level_1.campaign_llm_labels_draft_v1](campaign_llm_labels_draft_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `campaign_key` | STRING | Campaign key | not profiled | not profiled | — | nullable |
| `audience_intent` | STRING | Audience intent | not profiled | not profiled | — | nullable |
| `brand_spotlight` | STRING | Brand spotlight | not profiled | not profiled | — | nullable |
| `life_stage` | STRING | Life stage | not profiled | not profiled | — | nullable |
| `offer_type` | STRING | Offer type | not profiled | not profiled | — | nullable |
| `product_category` | STRING | Product category | not profiled | not profiled | — | nullable |
| `purpose` | STRING | Purpose | not profiled | not profiled | — | nullable |
| `urgency_season` | STRING | Urgency season | not profiled | not profiled | — | nullable |
| `offer_type_gemini_3_8_flash` | STRING | Offer type gemini 3 8 flash | not profiled | not profiled | — | nullable |
| `offer_type_gpt_5_2` | STRING | Offer type gpt 5 2 | not profiled | not profiled | — | nullable |
| `family` | STRING | Family | not profiled | not profiled | — | nullable |
| `text_source` | STRING | Text source | not profiled | not profiled | — | nullable |
| `confidence` | STRING | Confidence | not profiled | not profiled | — | nullable |
| `evaluation` | STRING | Evaluation | not profiled | not profiled | — | nullable |
| `status` | STRING | Status | not profiled | not profiled | — | nullable |
| `model` | STRING | Model | not profiled | not profiled | — | nullable |
| `check_model` | STRING | Check model | not profiled | not profiled | — | nullable |
| `prompt_version` | STRING | Prompt version | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `campaign_key` | syn_campaign_key_1 | syn_campaign_key_2 | syn_campaign_key_3 |
| `audience_intent` | syn_audience_int_1 | syn_audience_int_2 | syn_audience_int_3 |
| `brand_spotlight` | syn_brand_spotli_1 | syn_brand_spotli_2 | syn_brand_spotli_3 |
| `life_stage` | syn_life_stage_1 | syn_life_stage_2 | syn_life_stage_3 |
| `offer_type` | syn_offer_type_1 | syn_offer_type_2 | syn_offer_type_3 |
| `product_category` | syn_product_cate_1 | syn_product_cate_2 | syn_product_cate_3 |
| `purpose` | syn_purpose_1 | syn_purpose_2 | syn_purpose_3 |
| `urgency_season` | syn_urgency_seas_1 | syn_urgency_seas_2 | syn_urgency_seas_3 |
| `offer_type_gemini_3_8_flash` | syn_offer_type_g_1 | syn_offer_type_g_2 | syn_offer_type_g_3 |
| `offer_type_gpt_5_2` | syn_offer_type_g_1 | syn_offer_type_g_2 | syn_offer_type_g_3 |
| `family` | syn_family_1 | syn_family_2 | syn_family_3 |
| `text_source` | syn_text_source_1 | syn_text_source_2 | syn_text_source_3 |
| `confidence` | syn_confidence_1 | syn_confidence_2 | syn_confidence_3 |
| `evaluation` | syn_evaluation_1 | syn_evaluation_2 | syn_evaluation_3 |
| `status` | syn_status_1 | syn_status_2 | syn_status_3 |
| `model` | syn_model_1 | syn_model_2 | syn_model_3 |
| `check_model` | syn_check_model_1 | syn_check_model_2 | syn_check_model_3 |
| `prompt_version` | syn_prompt_versi_1 | syn_prompt_versi_2 | syn_prompt_versi_3 |

## Evidence

- TABLES: `773b42e7-d16d-4516-8f60-ab1ab2ac089d` (dataset metadata query).
- COLUMNS: `6803b089-5f44-4930-9fc0-9d16f6553e18` (dataset metadata query).
- COLUMN_FIELD_PATHS: `5c8cb28c-f1fd-4a5f-a393-5cb5db1cf073` (dataset metadata query).
- TABLE_OPTIONS: `2ead557b-3918-4f32-8cf4-59276b76599e` (dataset metadata query).
- PARTITIONS: `1fbce3ed-5d49-49c9-be88-5331e9283eb5` (dataset metadata query).
- VIEWS: `73ef7705-e502-461b-858d-0e2dd8c2d81a` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
