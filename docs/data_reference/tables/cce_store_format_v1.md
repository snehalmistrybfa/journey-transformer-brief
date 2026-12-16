# wmt-rev-cdi-prod.persona_labeling_campaign.cce_store_format_v1

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2025-10-22 to 2025-10-22, one date only (distinct values of `known_at`). Gaps: not applicable (one date).
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 4,326 rows, 452.6 KB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2025-10-22 (column `known_at`) |
| Last date | 2025-10-22 |
| Cadence | one date only (distinct values of `known_at`) |
| Gaps | not applicable (one date) |
| Size of the date range | 1 distinct dates; about 4,300 rows; NULL dates in 0 rows |
| Other date columns | none |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-12-12 |
| Last changed in BigQuery | 2026-12-12 |
| Evidence | aggregate query job 38dad602-cbd8-4aba-bdef-92c1f953c2dd |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_features_level_1.store_format_v1](store_format_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `store_nbr` | INT64 | Store number | not profiled | not profiled | — | nullable |
| `store_nbr_str` | STRING | This holds the store number as text. | not profiled | not profiled | — | nullable |
| `financial_rpt_code` | STRING | This is the financial report code associated with the store. | not profiled | not profiled | — | nullable |
| `store_type_code_raw` | STRING | Store type code raw | not profiled | not profiled | — | nullable |
| `store_format` | STRING | Store format | not profiled | not profiled | — | nullable |
| `name_flags_closed_or_special` | BOOL | Name flags closed or special | not profiled | not profiled | — | nullable |
| `state_prov_code` | STRING | This holds the state or province code for the store's location. | not profiled | not profiled | — | nullable |
| `known_at` | DATE | Known at | not profiled | not profiled | — | nullable |
| `known_at_source` | STRING | Known at source | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `store_nbr` | SYN-STOR-1 | SYN-STOR-2 | SYN-STOR-3 |
| `store_nbr_str` | syn_store_nbr_st_1 | syn_store_nbr_st_2 | syn_store_nbr_st_3 |
| `financial_rpt_code` | syn_financial_rp_1 | syn_financial_rp_2 | syn_financial_rp_3 |
| `store_type_code_raw` | syn_store_type_c_1 | syn_store_type_c_2 | syn_store_type_c_3 |
| `store_format` | syn_store_format_1 | syn_store_format_2 | syn_store_format_3 |
| `name_flags_closed_or_special` | true | false | false |
| `state_prov_code` | syn_state_prov_c_1 | syn_state_prov_c_2 | syn_state_prov_c_3 |
| `known_at` | 2025-10-22 | 2025-10-22 | 2025-10-22 |
| `known_at_source` | syn_known_at_sou_1 | syn_known_at_sou_2 | syn_known_at_sou_3 |

## Evidence

- TABLES: `773b42e7-d16d-4516-8f60-ab1ab2ac089d` (dataset metadata query).
- COLUMNS: `6803b089-5f44-4930-9fc0-9d16f6553e18` (dataset metadata query).
- COLUMN_FIELD_PATHS: `5c8cb28c-f1fd-4a5f-a393-5cb5db1cf073` (dataset metadata query).
- TABLE_OPTIONS: `2ead557b-3918-4f32-8cf4-59276b76599e` (dataset metadata query).
- PARTITIONS: `1fbce3ed-5d49-49c9-be88-5331e9283eb5` (dataset metadata query).
- VIEWS: `73ef7705-e502-461b-858d-0e2dd8c2d81a` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
