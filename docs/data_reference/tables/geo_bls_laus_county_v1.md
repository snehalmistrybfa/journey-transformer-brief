# wmt-rev-cdi-prod.campaign_raw.geo_bls_laus_county_v1

- **Logical names:** `geo_bls_laus_county@1`
- **Layer/status:** raw / migrated_copy_only; BigQuery: **CLONE**.
- **What a row means:** Monthly unemployment figures for each US county (labor force, employed, unemployed, rate), from the Bureau of Labor Statistics.
- **Declared grain:** county_fips, month_date. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2024-11-01 to 2026-10-01, monthly (distinct values of `month_date`). Gaps: none (no missing month between first and last).
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 74,161 rows, 8.1 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/geo_bls_laus_county/spec.yaml` (see sibling README and SQL)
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
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | aggregate query job d64fcee1-d28c-47df-bdb4-ccb2034d7031 (run on the twin copy `wmt-rev-cdi-prod.persona_labeling_scratch.cce_geo_bls_laus_county_v1`, same rows and columns) |

## Lineage

BigQuery description: "BLS Local Area Unemployment Statistics (LAUS), counties and equivalents, not seasonally adjusted, latest 24 months 2024-11..2026-10 (one row per county x month; measures 03-06 pivoted). October 2025 not collected (federal shutdown, footnote X) except Puerto Rico; 2026-10 is preliminary (P). Source: https://download.bls.gov/pub/time.series/la/la.data.64.County (+ la.area for names). Downloaded 2026-12-02 (file dated 2026-12-02). Licence: public domain; BLS asks to be cited as the source."

- Upstream: [wmt-rev-cdi-prod.persona_labeling_scratch.cce_geo_bls_laus_county_v1](cce_geo_bls_laus_county_v1.md).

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

- Switched off (enabled: false): a copy-only table; the runner never writes it and the migrated v1 table is not replaced.
- October 2025 was not collected (federal funding lapse, footnote X). Only the 78 Puerto Rico municipios have that month, so 23 full months exist plus Puerto Rico for 2025-10.
- The latest month, 2026-10, is preliminary (flag `P`). A later refresh will revise it, and this copy does not.
- The county list is 3,221: 50 states, DC and Puerto Rico, with Connecticut as its 9 planning regions (`09110` to `09190`). Connecticut does not join to `geo_census_zcta_county` (old Connecticut counties).
- Rows are known about six weeks after the month ends. The G4 monthly table treats a month as usable two months later.
- The old scratch table was loaded with an explicit expiry of 2027-05-31 00:00 UTC. Whether the migrated copy in campaign_raw kept it was not checked here (no table metadata was read). Project rules say none of our tables expires; check the copy's expiry before relying on it.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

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

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
