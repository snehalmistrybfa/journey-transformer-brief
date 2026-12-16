# wmt-rev-cdi-prod.campaign_raw.geo_g1_columns_v1

- **Logical names:** `geo_g1_columns@1`
- **Layer/status:** raw / migrated_copy_only; BigQuery: **CLONE**.
- **What a row means:** One row for each column of the G1 area vector, saying where the column came from: source, reference period, publication or load date, whether it was known by the cut date, and whether it is sensitive.
- **Declared grain:** column. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** no date column to no date column, static table, written once (see Created date). Gaps: not applicable.
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 140 rows, 30.9 KB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/geo_g1_columns/spec.yaml` (see sibling README and SQL)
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

BigQuery description: "G02 G1 column manifest: source, reference period (vintage), publication, max_date_used, transform, A-fit mean/sd, sensitive flag; GP P1"

- Upstream: [wmt-rev-cdi-prod.persona_labeling_scratch.cce_geo_g1_columns_v1](cce_geo_g1_columns_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `column` | STRING | Column | not profiled | not profiled | — | nullable |
| `source` | STRING | Source | not profiled | not profiled | — | nullable |
| `reference_period` | STRING | Reference period | not profiled | not profiled | — | nullable |
| `publication_or_load` | STRING | Publication or load | not profiled | not profiled | — | nullable |
| `is_valid_as_of_date` | STRING | This indicates whether the source or record is suitable under the applicable as-of-date check. | not profiled | not profiled | — | nullable |
| `max_date_used` | STRING | Max date used | not profiled | not profiled | — | nullable |
| `transform` | STRING | Transform | not profiled | not profiled | — | nullable |
| `training_customer_weighted_mean` | STRING | The mean of the input before standardization weighted by training customers per ZIP area. | not profiled | not profiled | — | nullable |
| `training_customer_weighted_standard_deviation` | STRING | The standard deviation of the input before standardization weighted by training customers per ZIP area. | not profiled | not profiled | — | nullable |
| `missing_zip_area_count` | STRING | The number of ZIP areas missing this input before missing values were filled. | not profiled | not profiled | — | nullable |
| `sensitive` | STRING | Sensitive | not profiled | not profiled | — | nullable |
| `is_used_in_principal_component_analysis` | STRING | Whether this input was used to build the ZIP-area principal components. | not profiled | not profiled | — | nullable |
| `stale_flag` | STRING | Stale flag | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false): a copy-only table; the runner never writes it and the migrated v1 table is not replaced.
- The table is a record of one G1 run, not a source. It changes whenever the G1 vector is rebuilt.
- The column list is hard-coded in the script (source prefix to source table), so a new source needs a code edit.
- The grain (one row per column name) is a guess from the column names; uniqueness was not checked.
- The old scratch table was loaded with an explicit expiry of 2027-05-31 00:00 UTC. Whether the migrated copy in campaign_raw kept it was not checked here (no table metadata was read). Project rules say none of our tables expires; check the copy's expiry before relying on it.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `column` | syn_column_1 | syn_column_2 | syn_column_3 |
| `source` | syn_source_1 | syn_source_2 | syn_source_3 |
| `reference_period` | syn_reference_pe_1 | syn_reference_pe_2 | syn_reference_pe_3 |
| `publication_or_load` | syn_publication__1 | syn_publication__2 | syn_publication__3 |
| `is_valid_as_of_date` | syn_is_valid_as__1 | syn_is_valid_as__2 | syn_is_valid_as__3 |
| `max_date_used` | syn_max_date_use_1 | syn_max_date_use_2 | syn_max_date_use_3 |
| `transform` | syn_transform_1 | syn_transform_2 | syn_transform_3 |
| `training_customer_weighted_mean` | syn_training_cus_1 | syn_training_cus_2 | syn_training_cus_3 |
| `training_customer_weighted_standard_deviation` | syn_training_cus_1 | syn_training_cus_2 | syn_training_cus_3 |
| `missing_zip_area_count` | syn_missing_zip__1 | syn_missing_zip__2 | syn_missing_zip__3 |
| `sensitive` | syn_sensitive_1 | syn_sensitive_2 | syn_sensitive_3 |
| `is_used_in_principal_component_analysis` | syn_is_used_in_p_1 | syn_is_used_in_p_2 | syn_is_used_in_p_3 |
| `stale_flag` | syn_stale_flag_1 | syn_stale_flag_2 | syn_stale_flag_3 |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
