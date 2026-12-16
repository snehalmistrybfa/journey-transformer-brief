# wmt-rev-cdi-prod.campaign_features_level_1.campaign_llm_labels_draft_v1

- **Logical names:** `campaign_llm_labels_draft@1`
- **Layer/status:** features.level_1 / migrated_copy_only; BigQuery: **CLONE**.
- **What a row means:** One row per campaign (6,668 campaigns, all of them) with draft labels made by language models from campaign text only: purpose, product category, audience intent, life stage, offer type, urgency or season and brand spotlight, plus the family (batch or trigger), whether message text was available (`text_source`), a confidence mark and the models used.
- **Declared grain:** campaign_key. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** no date column to no date column, static table, written once (see Created date). Gaps: not applicable.
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 6,668 rows, 2.1 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/features/level_1/campaign_llm_labels_draft/spec.yaml` (see sibling README and SQL)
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
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | table metadata |

## Lineage

BigQuery description: "draft: model labels, not checked by a CRM manager. LLM campaign labels (taxonomy_v1, Gemini 3.8 Flash; offer_type checked by gpt-5.2). runs/side_campaign/llm_labels/FINDINGS.md"

- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.campaign_llm_labels_v1](campaign_llm_labels_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_raw.segment_r_campaign_profile_v1](segment_r_campaign_profile_v1.md).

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

- Switched off (enabled: false): a copy-only table; the runner never writes it and the migrated table is not replaced.
- Draft: model labels, no person has checked them. The old study says the labels are descriptive only until two CRM managers have checked 50 rows.
- No query builder was found in any repository or job folder. The only writer found is the Python script `scripts/campaign_llm_labels.py` (command `full-load`) of the old `persona-labeling` folder, which is not a git repository.
- The old load replaces the whole table each time it runs (`WRITE_TRUNCATE`), so the old writer was not append-only.
- Trigger campaigns have no message text in the source tables, only the coded name; the old study found them harder to label (87% to 90% accuracy against 94% to 96% for batch campaigns).
- `offer_type` is the weak field: where the two models disagree the value is `unclear` (9.6% of campaigns in the old study).
- The labels follow the old taxonomy version 1 (prompt file `label_taxonomy_v1.md`), which is not the department and category hierarchy used by `campaign_department_category`.
- Only campaign-level text went to the models; the old study says no customer rows, sends, orders or sales were used. This was read from the old study's findings file, not checked on the data.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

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

- TABLES: `4c9d50ad-e164-4cfb-842f-e001439ffab7` (dataset metadata query).
- COLUMNS: `3b09b2ef-a05f-43d7-ab5d-121ad657bf6f` (dataset metadata query).
- COLUMN_FIELD_PATHS: `7f93efb6-97db-4c65-9cad-bdc3ed80ee36` (dataset metadata query).
- TABLE_OPTIONS: `776804fe-79ec-42c8-95a4-8ac5c3a0f002` (dataset metadata query).
- PARTITIONS: `d9656a29-137a-4f55-a6ee-d3a45d05e13c` (dataset metadata query).
- VIEWS: `cb209182-63b2-4c23-bae2-b76d783fca57` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
