# wmt-rev-cdi-prod.campaign_features_level_1.campaign_text_labels_v3

- **Logical names:** `campaign_text_labels@3`, `features.level_1.campaign_text_labels@3`
- **Layer/status:** features.level_1 / migrated_copy_only; BigQuery: **CLONE**.
- **What a row means:** The same labels as version 2 (campaign type, Walmart+ subtype, seasonal flag, outcome level and one row for each department, category, sub-category or brand label), with three differences: a first column `campaign_id` (the Segment R campaign id, which the campaign hierarchy map joins on), the columns `outcome_hold` and `outcome_hold_reason`, and new health department labels for 4 campaigns (cold and flu medicine, allergy relief).
- **Declared grain:** campaign_key, level, label_id. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** no date column to no date column, static table, written once (see Created date). Gaps: not applicable.
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 2,235 rows, 643.4 KB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/features/level_1/campaign_text_labels_v3/spec.yaml` (see sibling README and SQL)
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

BigQuery description: "Model-made labels from campaign text; reliability open (ruling 8)."

- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.cce_camp_text_labels_v3](cce_camp_text_labels_v3.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `campaign_id` | INT64 | This identifies the campaign associated with the record. | not profiled | not profiled | — | nullable |
| `campaign_key` | STRING | Campaign key | not profiled | not profiled | — | nullable |
| `campaign_name` | STRING | Campaign name | not profiled | not profiled | — | nullable |
| `arm` | STRING | Arm | not profiled | not profiled | — | nullable |
| `scope` | STRING | Scope | not profiled | not profiled | — | nullable |
| `campaign_type` | STRING | This describes the type assigned to the campaign. | not profiled | not profiled | — | nullable |
| `opus_campaign_type` | STRING | Campaign type assigned by the Opus labeling run. | not profiled | not profiled | — | nullable |
| `is_campaign_type_agreement` | BOOL | This indicates whether the campaign type labels agree. | not profiled | not profiled | — | nullable |
| `campaign_type_confidence` | STRING | This gives the confidence in the assigned campaign type. | not profiled | not profiled | — | nullable |
| `campaign_type_evidence` | STRING | This contains the evidence used to assign the campaign type. | not profiled | not profiled | — | nullable |
| `walmart_plus_subtype` | STRING | Walmart plus subtype | not profiled | not profiled | — | nullable |
| `is_seasonal_event` | BOOL | Is seasonal event | not profiled | not profiled | — | nullable |
| `outcome_level` | STRING | Outcome level | not profiled | not profiled | — | nullable |
| `is_catch_all_label` | BOOL | Whether the campaign text label is classified as a catch-all label. | not profiled | not profiled | — | nullable |
| `department_label_count` | INT64 | This counts department labels associated with the campaign text. | not profiled | not profiled | — | nullable |
| `level` | STRING | Level | not profiled | not profiled | — | nullable |
| `label_id` | STRING | Label id | not profiled | not profiled | — | nullable |
| `label_name` | STRING | Label name | not profiled | not profiled | — | nullable |
| `parent_id` | STRING | Parent id | not profiled | not profiled | — | nullable |
| `rank` | INT64 | Rank | not profiled | not profiled | — | nullable |
| `is_primary` | BOOL | Is primary | not profiled | not profiled | — | nullable |
| `weight` | FLOAT64 | Weight | not profiled | not profiled | — | nullable |
| `confidence` | STRING | Confidence | not profiled | not profiled | — | nullable |
| `evidence` | STRING | Evidence | not profiled | not profiled | — | nullable |
| `outcome_hold` | BOOL | Outcome hold | not profiled | not profiled | — | nullable |
| `outcome_hold_reason` | STRING | Outcome hold reason | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false): a copy-only table; the runner never writes it and the migrated table is not replaced.
- Model-made labels from campaign text; reliability open (ruling 8 in the old description). No human check is recorded in the table.
- The table has no column for the model or the prompt version. The `arm` column holds the label route (the job report names `neon_on_a_free` as the chosen route); `opus_campaign_type` holds the second model's answer for the campaign type.
- Grain not checked: the guess is one row for each campaign, label level and label (`campaign_key`, `level`, `label_id`). A campaign with no label has one row without a label (job report).
- WALMART brand rows were removed by the old build (274 in the v2 run, per the job report) and the brand rows were ranked again, so Walmart is never a brand label.
- Read `outcome_level` together with `campaign_type`: some Walmart+ and delivery campaigns also have a department label, so they get a department or category level (job report).
- The old table lives in `persona_labeling_campaign`; no table expiry was checked (no table metadata read beyond the schema, row count and size).
- 4 campaigns (c00036, c00037, c00200, c00201) have `outcome_hold` set: their health outcome scoring is held until the owner answers plan section 16 question 1 (job report). Their normal `outcome_level` is kept too.
- 6 campaigns have the type `department` and no department label (c00234, c00493, c00494, c00673, c00755, c00756). Their copy is vague and not about health, so they were left alone on purpose (job report).
- `services_health` holds 6 campaigns, not the 10 the design expected; the counts by campaign type are the same as in version 2 (job report).
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `campaign_id` | SYN-CAMP-1 | SYN-CAMP-2 | SYN-CAMP-3 |
| `campaign_key` | syn_campaign_key_1 | syn_campaign_key_2 | syn_campaign_key_3 |
| `campaign_name` | syn_campaign_nam_1 | syn_campaign_nam_2 | syn_campaign_nam_3 |
| `arm` | syn_arm_1 | syn_arm_2 | syn_arm_3 |
| `scope` | syn_scope_1 | syn_scope_2 | syn_scope_3 |
| `campaign_type` | department | deals_only | walmart_plus |
| `opus_campaign_type` | syn_opus_campaig_1 | syn_opus_campaig_2 | syn_opus_campaig_3 |
| `is_campaign_type_agreement` | true | false | false |
| `campaign_type_confidence` | syn_campaign_typ_1 | syn_campaign_typ_2 | syn_campaign_typ_3 |
| `campaign_type_evidence` | syn_campaign_typ_1 | syn_campaign_typ_2 | syn_campaign_typ_3 |
| `walmart_plus_subtype` | syn_walmart_plus_1 | syn_walmart_plus_2 | syn_walmart_plus_3 |
| `is_seasonal_event` | true | false | false |
| `outcome_level` | syn_outcome_leve_1 | syn_outcome_leve_2 | syn_outcome_leve_3 |
| `is_catch_all_label` | true | false | false |
| `department_label_count` | 1 | 3 | 0 |
| `level` | syn_level_1 | syn_level_2 | syn_level_3 |
| `label_id` | syn_label_id_1 | syn_label_id_2 | syn_label_id_3 |
| `label_name` | syn_label_name_1 | syn_label_name_2 | syn_label_name_3 |
| `parent_id` | syn_parent_id_1 | syn_parent_id_2 | syn_parent_id_3 |
| `rank` | 1 | 3 | 0 |
| `is_primary` | true | false | false |
| `weight` | 12.48 | 3.97 | 0.0 |
| `confidence` | syn_confidence_1 | syn_confidence_2 | syn_confidence_3 |
| `evidence` | syn_evidence_1 | syn_evidence_2 | syn_evidence_3 |
| `outcome_hold` | true | false | false |
| `outcome_hold_reason` | syn_outcome_hold_1 | syn_outcome_hold_2 | syn_outcome_hold_3 |

## Evidence

- TABLES: `4c9d50ad-e164-4cfb-842f-e001439ffab7` (dataset metadata query).
- COLUMNS: `3b09b2ef-a05f-43d7-ab5d-121ad657bf6f` (dataset metadata query).
- COLUMN_FIELD_PATHS: `7f93efb6-97db-4c65-9cad-bdc3ed80ee36` (dataset metadata query).
- TABLE_OPTIONS: `776804fe-79ec-42c8-95a4-8ac5c3a0f002` (dataset metadata query).
- PARTITIONS: `d9656a29-137a-4f55-a6ee-d3a45d05e13c` (dataset metadata query).
- VIEWS: `cb209182-63b2-4c23-bae2-b76d783fca57` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
