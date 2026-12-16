# wmt-rev-cdi-prod.persona_labeling_scratch.cce_geo_zbp_zip_v1

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** no date column to no date column, static table, written once (see Created date). Gaps: not applicable.
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 2,974,116 rows, 485.3 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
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
| Created in BigQuery | 2026-12-03 |
| Last changed in BigQuery | 2026-12-12 |
| Evidence | table metadata |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_raw.geo_zbp_zip_v1](geo_zbp_zip_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `zip` | STRING | Zip | not profiled | not profiled | — | nullable |
| `year` | INT64 | Year | not profiled | not profiled | — | nullable |
| `naics_vintage` | STRING | Identifies the version or year of the industry classification system. | not profiled | not profiled | — | nullable |
| `naics_raw` | STRING | Contains the original industry classification code as supplied in the source data. | not profiled | not profiled | — | nullable |
| `naics` | STRING | Identifies the North American Industry Classification System code for the industry. | not profiled | not profiled | — | nullable |
| `naics_level` | INT64 | Indicates the level of detail of the industry classification. | not profiled | not profiled | — | nullable |
| `naics_title` | STRING | Gives the descriptive title of the industry classification. | not profiled | not profiled | — | nullable |
| `focus_group` | STRING | Focus group | not profiled | not profiled | — | nullable |
| `establishments` | INT64 | Establishments | not profiled | not profiled | — | nullable |
| `n1_4` | INT64 | The number of establishments in the ZIP code with 1 to 4 employees. | not profiled | not profiled | — | nullable |
| `n5_9` | INT64 | This is the count of businesses in the ZIP code and industry with 5 to 9 employees. | not profiled | not profiled | — | nullable |
| `n10_19` | INT64 | The number of establishments in the ZIP code with 10 to 19 employees. | not profiled | not profiled | — | nullable |
| `n20_49` | INT64 | This is the count of businesses in the ZIP code and industry with 20 to 49 employees. | not profiled | not profiled | — | nullable |
| `n50_99` | INT64 | This is the count of businesses in the ZIP code and industry with 50 to 99 employees. | not profiled | not profiled | — | nullable |
| `n100_249` | INT64 | This is the count of establishments with 100 to 249 employees in the ZIP code and industry for 2023. | not profiled | not profiled | — | nullable |
| `n250_499` | INT64 | This is the count of businesses in the ZIP code and industry with 250 to 499 employees. | not profiled | not profiled | — | nullable |
| `n500_999` | INT64 | This is the count of businesses in the ZIP code and industry with 500 to 999 employees. | not profiled | not profiled | — | nullable |
| `n1000_plus` | INT64 | This is the count of establishments with 1,000 or more employees in the ZIP code and industry for 2023. | not profiled | not profiled | — | nullable |
| `zip_name` | STRING | Zip name | not profiled | not profiled | — | nullable |
| `city` | STRING | City | not profiled | not profiled | — | nullable |
| `state_abbr` | STRING | This holds the two-letter abbreviation for the state associated with the ZIP code. | not profiled | not profiled | — | nullable |
| `county_name` | STRING | County name | not profiled | not profiled | — | nullable |
| `zip_total_est` | INT64 | The total number of business establishments across industries in the ZIP Code. | not profiled | not profiled | — | nullable |
| `zip_total_emp` | INT64 | The total number of employees across industries in the ZIP Code. | not profiled | not profiled | — | nullable |
| `zip_total_emp_noise_flag` | STRING | A flag indicating whether the total employee count for the ZIP Code is affected by statistical noise. | not profiled | not profiled | — | nullable |
| `zip_total_q1_payroll_kusd` | INT64 | The total payroll across industries in the ZIP Code for the first quarter, reported in thousands of dollars. | not profiled | not profiled | — | nullable |
| `zip_total_annual_payroll_kusd` | INT64 | The total annual payroll across industries in the ZIP Code, reported in thousands of dollars. | not profiled | not profiled | — | nullable |
| `zip_total_payroll_noise_flag` | STRING | Zip total payroll noise flag | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `zip` | syn_zip_1 | syn_zip_2 | syn_zip_3 |
| `year` | 1 | 3 | 0 |
| `naics_vintage` | syn_naics_vintag_1 | syn_naics_vintag_2 | syn_naics_vintag_3 |
| `naics_raw` | syn_naics_raw_1 | syn_naics_raw_2 | syn_naics_raw_3 |
| `naics` | syn_naics_1 | syn_naics_2 | syn_naics_3 |
| `naics_level` | 1 | 3 | 0 |
| `naics_title` | syn_naics_title_1 | syn_naics_title_2 | syn_naics_title_3 |
| `focus_group` | syn_focus_group_1 | syn_focus_group_2 | syn_focus_group_3 |
| `establishments` | 1 | 3 | 0 |
| `n1_4` | 1 | 3 | 0 |
| `n5_9` | 1 | 3 | 0 |
| `n10_19` | 1 | 3 | 0 |
| `n20_49` | 1 | 3 | 0 |
| `n50_99` | 1 | 3 | 0 |
| `n100_249` | 1 | 3 | 0 |
| `n250_499` | 1 | 3 | 0 |
| `n500_999` | 1 | 3 | 0 |
| `n1000_plus` | 1 | 3 | 0 |
| `zip_name` | syn_zip_name_1 | syn_zip_name_2 | syn_zip_name_3 |
| `city` | syn_city_1 | syn_city_2 | syn_city_3 |
| `state_abbr` | syn_state_abbr_1 | syn_state_abbr_2 | syn_state_abbr_3 |
| `county_name` | syn_county_name_1 | syn_county_name_2 | syn_county_name_3 |
| `zip_total_est` | 1 | 3 | 0 |
| `zip_total_emp` | 1 | 3 | 0 |
| `zip_total_emp_noise_flag` | syn_zip_total_em_1 | syn_zip_total_em_2 | syn_zip_total_em_3 |
| `zip_total_q1_payroll_kusd` | 1 | 3 | 0 |
| `zip_total_annual_payroll_kusd` | 1 | 3 | 0 |
| `zip_total_payroll_noise_flag` | syn_zip_total_pa_1 | syn_zip_total_pa_2 | syn_zip_total_pa_3 |

## Evidence

- TABLES: `53c20673-5f52-4102-be31-dfa9978fb3ab` (dataset metadata query).
- COLUMNS: `ab39b48f-ec9b-4ddc-934e-d32be7f163fc` (dataset metadata query).
- COLUMN_FIELD_PATHS: `b0f5b017-5b37-4dab-9cf8-35f60c13d479` (dataset metadata query).
- TABLE_OPTIONS: `ea3f37c6-3f9a-4ab3-92a5-3684662d06ce` (dataset metadata query).
- PARTITIONS: `2fcf07ef-538b-48b8-80e6-dd1c1485e50c` (dataset metadata query).
- VIEWS: `58bea679-7087-4bf1-97bb-b2b8f777ed73` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
