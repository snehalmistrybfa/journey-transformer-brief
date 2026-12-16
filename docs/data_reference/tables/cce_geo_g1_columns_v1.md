# wmt-rev-cdi-prod.persona_labeling_scratch.cce_geo_g1_columns_v1

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** no date column to no date column, static table, written once (see Created date). Gaps: not applicable.
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 140 rows, 30.9 KB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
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
| Created in BigQuery | 2026-12-07 |
| Last changed in BigQuery | 2026-12-12 |
| Evidence | table metadata |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_raw.geo_g1_columns_v1](geo_g1_columns_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `column` | STRING | Column | not profiled | not profiled | — | nullable |
| `source` | STRING | activity_day (crm_activity via sql 16) or crm_slim (CRM copy) | not profiled | not profiled | — | nullable |
| `reference_period` | STRING | Reference period | not profiled | not profiled | — | nullable |
| `publication_or_load` | STRING | Publication or load | not profiled | not profiled | — | nullable |
| `as_of_ok` | STRING | This indicates whether the source or record is suitable under the applicable as-of-date check. | not profiled | not profiled | — | nullable |
| `max_date_used` | STRING | Max date used | not profiled | not profiled | — | nullable |
| `transform` | STRING | Transform | not profiled | not profiled | — | nullable |
| `fit_mean_A` | STRING | The mean of the input before standardization weighted by training customers per ZIP area. | not profiled | not profiled | — | nullable |
| `fit_sd_A` | STRING | The standard deviation of the input before standardization weighted by training customers per ZIP area. | not profiled | not profiled | — | nullable |
| `n_missing_zcta` | STRING | The number of ZIP areas missing this input before missing values were filled. | not profiled | not profiled | — | nullable |
| `sensitive` | STRING | Sensitive | not profiled | not profiled | — | nullable |
| `in_pca` | STRING | Whether this input was used to build the ZIP-area principal components. | not profiled | not profiled | — | nullable |
| `stale_flag` | STRING | Stale flag | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `column` | syn_column_1 | syn_column_2 | syn_column_3 |
| `source` | syn_source_1 | syn_source_2 | syn_source_3 |
| `reference_period` | syn_reference_pe_1 | syn_reference_pe_2 | syn_reference_pe_3 |
| `publication_or_load` | syn_publication__1 | syn_publication__2 | syn_publication__3 |
| `as_of_ok` | syn_as_of_ok_1 | syn_as_of_ok_2 | syn_as_of_ok_3 |
| `max_date_used` | syn_max_date_use_1 | syn_max_date_use_2 | syn_max_date_use_3 |
| `transform` | syn_transform_1 | syn_transform_2 | syn_transform_3 |
| `fit_mean_A` | syn_fit_mean_a_1 | syn_fit_mean_a_2 | syn_fit_mean_a_3 |
| `fit_sd_A` | syn_fit_sd_a_1 | syn_fit_sd_a_2 | syn_fit_sd_a_3 |
| `n_missing_zcta` | syn_n_missing_zc_1 | syn_n_missing_zc_2 | syn_n_missing_zc_3 |
| `sensitive` | syn_sensitive_1 | syn_sensitive_2 | syn_sensitive_3 |
| `in_pca` | syn_in_pca_1 | syn_in_pca_2 | syn_in_pca_3 |
| `stale_flag` | syn_stale_flag_1 | syn_stale_flag_2 | syn_stale_flag_3 |

## Evidence

- TABLES: `53c20673-5f52-4102-be31-dfa9978fb3ab` (dataset metadata query).
- COLUMNS: `ab39b48f-ec9b-4ddc-934e-d32be7f163fc` (dataset metadata query).
- COLUMN_FIELD_PATHS: `b0f5b017-5b37-4dab-9cf8-35f60c13d479` (dataset metadata query).
- TABLE_OPTIONS: `ea3f37c6-3f9a-4ab3-92a5-3684662d06ce` (dataset metadata query).
- PARTITIONS: `2fcf07ef-538b-48b8-80e6-dd1c1485e50c` (dataset metadata query).
- VIEWS: `58bea679-7087-4bf1-97bb-b2b8f777ed73` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
