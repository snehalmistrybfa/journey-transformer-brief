# wmt-rev-cdi-prod.persona_labeling_scratch.cce_geo_bls_laus_county_v1

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2024-11-01 to 2026-10-01, monthly (distinct values of `month_date`). Gaps: none (no missing month between first and last).
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 74,161 rows, 8.1 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2024-11-01 (column `month_date`) |
| Last date | 2026-10-01 |
| Cadence | monthly (distinct values of `month_date`) |
| Gaps | none (no missing month between first and last) |
| Size of the date range | 24 distinct dates; about 74,200 rows; NULL dates in 0 rows |
| Other date columns | none |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-12-03 |
| Last changed in BigQuery | 2026-12-12 |
| Evidence | aggregate query job d64fcee1-d28c-47df-bdb4-ccb2034d7031 |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_raw.geo_bls_laus_county_v1](geo_bls_laus_county_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `county_fips` | STRING | County fips | not profiled | not profiled | — | nullable |
| `state_fips` | STRING | State fips | not profiled | not profiled | — | nullable |
| `county_name` | STRING | County name | not profiled | not profiled | — | nullable |
| `year` | INT64 | Year | not profiled | not profiled | — | nullable |
| `month` | INT64 | Month | not profiled | not profiled | — | nullable |
| `month_date` | DATE | Month date | not profiled | not profiled | — | nullable |
| `labor_force` | INT64 | Labor force | not profiled | not profiled | — | nullable |
| `employed` | INT64 | Employed | not profiled | not profiled | — | nullable |
| `unemployed` | INT64 | Unemployed | not profiled | not profiled | — | nullable |
| `unemployment_rate` | FLOAT64 | Unemployment rate | not profiled | not profiled | — | nullable |
| `footnote_codes` | STRING | Footnote codes | not profiled | not profiled | — | nullable |
| `is_preliminary` | BOOL | Is preliminary | not profiled | not profiled | — | nullable |
| `seasonal_adjustment` | STRING | Seasonal adjustment | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `county_fips` | syn_county_fips_1 | syn_county_fips_2 | syn_county_fips_3 |
| `state_fips` | syn_state_fips_1 | syn_state_fips_2 | syn_state_fips_3 |
| `county_name` | syn_county_name_1 | syn_county_name_2 | syn_county_name_3 |
| `year` | 1 | 3 | 0 |
| `month` | 1 | 3 | 0 |
| `month_date` | 2026-10-01 | 2026-09-22 | 2026-08-22 |
| `labor_force` | 1 | 3 | 0 |
| `employed` | 1 | 3 | 0 |
| `unemployed` | 1 | 3 | 0 |
| `unemployment_rate` | 12.48 | 3.97 | 0.0 |
| `footnote_codes` | syn_footnote_cod_1 | syn_footnote_cod_2 | syn_footnote_cod_3 |
| `is_preliminary` | true | false | false |
| `seasonal_adjustment` | syn_seasonal_adj_1 | syn_seasonal_adj_2 | syn_seasonal_adj_3 |

## Evidence

- TABLES: `53c20673-5f52-4102-be31-dfa9978fb3ab` (dataset metadata query).
- COLUMNS: `ab39b48f-ec9b-4ddc-934e-d32be7f163fc` (dataset metadata query).
- COLUMN_FIELD_PATHS: `b0f5b017-5b37-4dab-9cf8-35f60c13d479` (dataset metadata query).
- TABLE_OPTIONS: `ea3f37c6-3f9a-4ab3-92a5-3684662d06ce` (dataset metadata query).
- PARTITIONS: `2fcf07ef-538b-48b8-80e6-dd1c1485e50c` (dataset metadata query).
- VIEWS: `58bea679-7087-4bf1-97bb-b2b8f777ed73` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
