# wmt-rev-cdi-prod.campaign_raw.geo_zbp_zip_v1

- **Logical names:** `geo_zbp_zip@1`
- **Layer/status:** raw / migrated_copy_only; BigQuery: **CLONE**.
- **What a row means:** Business counts for each ZIP code and industry code (Census ZIP Code Business Patterns 2023): number of businesses, split by size class, plus ZIP-wide totals for employment and payroll.
- **Declared grain:** zip, industry_classification_code. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** no date column to no date column, static table, written once (see Created date). Gaps: not applicable.
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 2,974,116 rows, 485.3 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/geo_zbp_zip/spec.yaml` (see sibling README and SQL)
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

BigQuery description: "Census ZIP Code Business Patterns 2023 (zbp23detail + zbp23totals, files dated 2025-06-26), NAICS 2017 codes; one row per ZIP x NAICS (all levels; naics=total for all industries) with establishment counts by size class and ZIP totals (emp, payroll in USD thousands). Source: https://www2.census.gov/programs-surveys/cbp/datasets/2023/zbp23detail.zip. Downloaded 2026-12-02. Licence: U.S. Government work, public domain. as_of=2023; script=geo/scripts/parse_g2.py + load_g2.sh; built=2026-12-03T05:45:08Z; see geo/SOURCES.md"

- Upstream: [wmt-rev-cdi-prod.persona_labeling_scratch.cce_geo_zbp_zip_v1](cce_geo_zbp_zip_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `zip` | STRING | Zip | not profiled | not profiled | — | nullable |
| `year` | INT64 | Year | not profiled | not profiled | — | nullable |
| `industry_classification_vintage` | STRING | Identifies the version or year of the industry classification system. | not profiled | not profiled | — | nullable |
| `raw_industry_classification_code` | STRING | Contains the original industry classification code as supplied in the source data. | not profiled | not profiled | — | nullable |
| `industry_classification_code` | STRING | Identifies the North American Industry Classification System code for the industry. | not profiled | not profiled | — | nullable |
| `industry_classification_level` | INT64 | Indicates the level of detail of the industry classification. | not profiled | not profiled | — | nullable |
| `industry_classification_title` | STRING | Gives the descriptive title of the industry classification. | not profiled | not profiled | — | nullable |
| `focus_group` | STRING | Focus group | not profiled | not profiled | — | nullable |
| `establishments` | INT64 | Establishments | not profiled | not profiled | — | nullable |
| `establishments_with_1_to_4_employees` | INT64 | The number of establishments in the ZIP code with 1 to 4 employees. | not profiled | not profiled | — | nullable |
| `establishment_count_5_to_9_employees` | INT64 | This is the count of businesses in the ZIP code and industry with 5 to 9 employees. | not profiled | not profiled | — | nullable |
| `establishments_with_10_to_19_employees` | INT64 | The number of establishments in the ZIP code with 10 to 19 employees. | not profiled | not profiled | — | nullable |
| `establishment_count_20_to_49_employees` | INT64 | This is the count of businesses in the ZIP code and industry with 20 to 49 employees. | not profiled | not profiled | — | nullable |
| `establishment_count_50_to_99_employees` | INT64 | This is the count of businesses in the ZIP code and industry with 50 to 99 employees. | not profiled | not profiled | — | nullable |
| `establishments_with_100_to_249_employees` | INT64 | This is the count of establishments with 100 to 249 employees in the ZIP code and industry for 2023. | not profiled | not profiled | — | nullable |
| `establishment_count_250_to_499_employees` | INT64 | This is the count of businesses in the ZIP code and industry with 250 to 499 employees. | not profiled | not profiled | — | nullable |
| `establishment_count_500_to_999_employees` | INT64 | This is the count of businesses in the ZIP code and industry with 500 to 999 employees. | not profiled | not profiled | — | nullable |
| `establishments_with_1000_or_more_employees` | INT64 | This is the count of establishments with 1,000 or more employees in the ZIP code and industry for 2023. | not profiled | not profiled | — | nullable |
| `zip_name` | STRING | Zip name | not profiled | not profiled | — | nullable |
| `city` | STRING | City | not profiled | not profiled | — | nullable |
| `state_abbreviation` | STRING | This holds the two-letter abbreviation for the state associated with the ZIP code. | not profiled | not profiled | — | nullable |
| `county_name` | STRING | County name | not profiled | not profiled | — | nullable |
| `zip_code_total_establishment_count` | INT64 | The total number of business establishments across industries in the ZIP Code. | not profiled | not profiled | — | nullable |
| `zip_code_total_employee_count` | INT64 | The total number of employees across industries in the ZIP Code. | not profiled | not profiled | — | nullable |
| `zip_code_total_employee_noise_flag` | STRING | A flag indicating whether the total employee count for the ZIP Code is affected by statistical noise. | not profiled | not profiled | — | nullable |
| `zip_code_total_first_quarter_payroll_thousands_of_dollars` | INT64 | The total payroll across industries in the ZIP Code for the first quarter, reported in thousands of dollars. | not profiled | not profiled | — | nullable |
| `zip_code_total_annual_payroll_thousands_of_dollars` | INT64 | The total annual payroll across industries in the ZIP Code, reported in thousands of dollars. | not profiled | not profiled | — | nullable |
| `zip_total_payroll_noise_flag` | STRING | Zip total payroll noise flag | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false): a copy-only table; the runner never writes it and the migrated v1 table is not replaced.
- Cells with fewer than 3 businesses are left out. A missing row means 0, 1 or 2, not zero. Only 29 percent of supercenters and clubs and 15 percent of department stores show up, so do not use it for those store types.
- The industry codes are the 2017 system, not 2022 (2023 ZBP still uses 2017).
- Employment and payroll carry noise flags (G, H, J); business counts are exact.
- The ZIP is the business mailing ZIP, not a ZCTA.
- The old scratch table was loaded with an explicit expiry of 2027-05-31 00:00 UTC. Whether the migrated copy in campaign_raw kept it was not checked here (no table metadata was read). Project rules say none of our tables expires; check the copy's expiry before relying on it.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `zip` | syn_zip_1 | syn_zip_2 | syn_zip_3 |
| `year` | 1 | 3 | 0 |
| `industry_classification_vintage` | syn_industry_cla_1 | syn_industry_cla_2 | syn_industry_cla_3 |
| `raw_industry_classification_code` | syn_raw_industry_1 | syn_raw_industry_2 | syn_raw_industry_3 |
| `industry_classification_code` | syn_industry_cla_1 | syn_industry_cla_2 | syn_industry_cla_3 |
| `industry_classification_level` | 1 | 3 | 0 |
| `industry_classification_title` | syn_industry_cla_1 | syn_industry_cla_2 | syn_industry_cla_3 |
| `focus_group` | syn_focus_group_1 | syn_focus_group_2 | syn_focus_group_3 |
| `establishments` | 1 | 3 | 0 |
| `establishments_with_1_to_4_employees` | 1 | 3 | 0 |
| `establishment_count_5_to_9_employees` | 1 | 3 | 0 |
| `establishments_with_10_to_19_employees` | 1 | 3 | 0 |
| `establishment_count_20_to_49_employees` | 1 | 3 | 0 |
| `establishment_count_50_to_99_employees` | 1 | 3 | 0 |
| `establishments_with_100_to_249_employees` | 1 | 3 | 0 |
| `establishment_count_250_to_499_employees` | 1 | 3 | 0 |
| `establishment_count_500_to_999_employees` | 1 | 3 | 0 |
| `establishments_with_1000_or_more_employees` | 1 | 3 | 0 |
| `zip_name` | syn_zip_name_1 | syn_zip_name_2 | syn_zip_name_3 |
| `city` | syn_city_1 | syn_city_2 | syn_city_3 |
| `state_abbreviation` | syn_state_abbrev_1 | syn_state_abbrev_2 | syn_state_abbrev_3 |
| `county_name` | syn_county_name_1 | syn_county_name_2 | syn_county_name_3 |
| `zip_code_total_establishment_count` | 1 | 3 | 0 |
| `zip_code_total_employee_count` | 1 | 3 | 0 |
| `zip_code_total_employee_noise_flag` | syn_zip_code_tot_1 | syn_zip_code_tot_2 | syn_zip_code_tot_3 |
| `zip_code_total_first_quarter_payroll_thousands_of_dollars` | 1 | 3 | 0 |
| `zip_code_total_annual_payroll_thousands_of_dollars` | 1 | 3 | 0 |
| `zip_total_payroll_noise_flag` | syn_zip_total_pa_1 | syn_zip_total_pa_2 | syn_zip_total_pa_3 |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
