# wmt-rev-cdi-prod.persona_labeling_campaign.cce_camp_text_labels_v3

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** no date column to no date column, static table, written once (see Created date). Gaps: not applicable.
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 2,235 rows, 643.4 KB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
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
| Created in BigQuery | 2026-12-12 |
| Last changed in BigQuery | 2026-12-12 |
| Evidence | table metadata |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_features_level_1.campaign_text_labels_v3](campaign_text_labels_v3.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `campaign_id` | INT64 | This identifies the campaign associated with the record. | not profiled | not profiled | — | nullable |
| `campaign_key` | STRING | Campaign key | not profiled | not profiled | — | nullable |
| `campaign_name` | STRING | Campaign name | not profiled | not profiled | — | nullable |
| `arm` | STRING | Arm | not profiled | not profiled | — | nullable |
| `scope` | STRING | Scope | not profiled | not profiled | — | nullable |
| `camp_type` | STRING | This describes the type assigned to the campaign. | not profiled | not profiled | — | nullable |
| `camp_type_opus` | STRING | Campaign type assigned by the Opus labeling run. | not profiled | not profiled | — | nullable |
| `camp_type_agree` | BOOL | This indicates whether the campaign type labels agree. | not profiled | not profiled | — | nullable |
| `camp_type_conf` | STRING | This gives the confidence in the assigned campaign type. | not profiled | not profiled | — | nullable |
| `camp_type_evidence` | STRING | This contains the evidence used to assign the campaign type. | not profiled | not profiled | — | nullable |
| `wplus_subtype` | STRING | Walmart plus subtype | not profiled | not profiled | — | nullable |
| `is_seasonal_event` | BOOL | Is seasonal event | not profiled | not profiled | — | nullable |
| `outcome_level` | STRING | Outcome level | not profiled | not profiled | — | nullable |
| `catch_all_v1` | BOOL | Whether the campaign text label is classified as a catch-all label. | not profiled | not profiled | — | nullable |
| `n_dept_labels` | INT64 | This counts department labels associated with the campaign text. | not profiled | not profiled | — | nullable |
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


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `campaign_id` | SYN-CAMP-1 | SYN-CAMP-2 | SYN-CAMP-3 |
| `campaign_key` | syn_campaign_key_1 | syn_campaign_key_2 | syn_campaign_key_3 |
| `campaign_name` | syn_campaign_nam_1 | syn_campaign_nam_2 | syn_campaign_nam_3 |
| `arm` | syn_arm_1 | syn_arm_2 | syn_arm_3 |
| `scope` | syn_scope_1 | syn_scope_2 | syn_scope_3 |
| `camp_type` | syn_camp_type_1 | syn_camp_type_2 | syn_camp_type_3 |
| `camp_type_opus` | syn_camp_type_op_1 | syn_camp_type_op_2 | syn_camp_type_op_3 |
| `camp_type_agree` | true | false | false |
| `camp_type_conf` | syn_camp_type_co_1 | syn_camp_type_co_2 | syn_camp_type_co_3 |
| `camp_type_evidence` | syn_camp_type_ev_1 | syn_camp_type_ev_2 | syn_camp_type_ev_3 |
| `wplus_subtype` | syn_wplus_subtyp_1 | syn_wplus_subtyp_2 | syn_wplus_subtyp_3 |
| `is_seasonal_event` | true | false | false |
| `outcome_level` | syn_outcome_leve_1 | syn_outcome_leve_2 | syn_outcome_leve_3 |
| `catch_all_v1` | true | false | false |
| `n_dept_labels` | 1 | 3 | 0 |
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

- TABLES: `773b42e7-d16d-4516-8f60-ab1ab2ac089d` (dataset metadata query).
- COLUMNS: `6803b089-5f44-4930-9fc0-9d16f6553e18` (dataset metadata query).
- COLUMN_FIELD_PATHS: `5c8cb28c-f1fd-4a5f-a393-5cb5db1cf073` (dataset metadata query).
- TABLE_OPTIONS: `2ead557b-3918-4f32-8cf4-59276b76599e` (dataset metadata query).
- PARTITIONS: `1fbce3ed-5d49-49c9-be88-5331e9283eb5` (dataset metadata query).
- VIEWS: `73ef7705-e502-461b-858d-0e2dd8c2d81a` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
