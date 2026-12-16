# wmt-rev-cdi-prod.campaign_raw.geo_census_zcta_county_v1

- **Logical names:** `geo_census_zcta_county@1`
- **Layer/status:** raw / migrated_copy_only; BigQuery: **CLONE**.
- **What a row means:** Which counties each ZIP area (ZCTA) lies in, with land and water area of each part and the share of the ZCTA's land in each county.
- **Declared grain:** zip_code_tabulation_area_5_id, county_fips. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** no date column to no date column, static table, written once (see Created date). Gaps: not applicable.
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 46,960 rows, 4.8 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/geo_census_zcta_county/spec.yaml` (see sibling README and SQL)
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

BigQuery description: "US Census Bureau 2020 ZCTA5-to-county relationship file (tab20_zcta520_county20_natl.txt), one row per ZCTA x county part; 903 county-part rows with no ZCTA dropped. Land-area shares and is_primary_county (largest land part) derived; no population weights in this file. Source: https://www2.census.gov/geo/docs/maps-data/data/rel2020/zcta520/tab20_zcta520_county20_natl.txt. Downloaded 2026-12-02. Licence: U.S. Government work, public domain."

- Upstream: [wmt-rev-cdi-prod.persona_labeling_scratch.cce_geo_census_zcta_county_v1](cce_geo_census_zcta_county_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `zip_code_tabulation_area_5_id` | STRING | The five-digit identifier for the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `county_fips` | STRING | County fips | not profiled | not profiled | — | nullable |
| `state_fips` | STRING | State fips | not profiled | not profiled | — | nullable |
| `county_name` | STRING | County name | not profiled | not profiled | — | nullable |
| `zip_code_tabulation_area_land_area_square_meters` | INT64 | The land area of the ZIP Code Tabulation Area in square meters. | not profiled | not profiled | — | nullable |
| `zip_code_tabulation_area_water_area_square_meters` | INT64 | The total water area of the ZIP Code Tabulation Area, measured in square meters. | not profiled | not profiled | — | nullable |
| `county_land_area_square_meters` | INT64 | The land area, in square meters, of the county portion associated with the ZCTA. | not profiled | not profiled | — | nullable |
| `county_water_area_square_meters` | INT64 | The water area, in square meters, of the county portion associated with the ZCTA. | not profiled | not profiled | — | nullable |
| `zcta_county_part_land_area_square_meters` | INT64 | This is the land area, in square meters, of the portion shared by a ZCTA and a county in the 2020 relationship file. | not profiled | not profiled | — | nullable |
| `zcta_county_part_water_area_square_meters` | INT64 | This is the water area, in square meters, of the portion shared by a ZCTA and a county in the 2020 relationship file. | not profiled | not profiled | — | nullable |
| `zcta_land_share` | FLOAT64 | Zcta land share | not profiled | not profiled | — | nullable |
| `county_land_share` | FLOAT64 | County land share | not profiled | not profiled | — | nullable |
| `county_count_for_zip_code_tabulation_area` | INT64 | This counts the counties associated with the zip code tabulation area. | not profiled | not profiled | — | nullable |
| `is_primary_county` | BOOL | Is primary county | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false): a copy-only table; the runner never writes it and the migrated v1 table is not replaced.
- Weights are land area, not people, so a split ZCTA is allocated by land.
- Connecticut appears as its 8 old counties (`09001` to `09015`), while BLS unemployment uses the 9 planning regions. Connecticut ZCTAs do not join to `geo_bls_laus_county` through this table.
- The county parts that lie in no ZCTA (903 rows of water and empty land) were dropped.
- It is on 2020 ZCTA geography; the ACS ZCTA table uses 2010 ZCTAs, and 197 of its ZCTAs are missing here.
- The old scratch table was loaded with an explicit expiry of 2027-05-31 00:00 UTC. Whether the migrated copy in campaign_raw kept it was not checked here (no table metadata was read). Project rules say none of our tables expires; check the copy's expiry before relying on it.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `zip_code_tabulation_area_5_id` | syn_zip_code_tab_1 | syn_zip_code_tab_2 | syn_zip_code_tab_3 |
| `county_fips` | syn_county_fips_1 | syn_county_fips_2 | syn_county_fips_3 |
| `state_fips` | syn_state_fips_1 | syn_state_fips_2 | syn_state_fips_3 |
| `county_name` | syn_county_name_1 | syn_county_name_2 | syn_county_name_3 |
| `zip_code_tabulation_area_land_area_square_meters` | 1 | 3 | 0 |
| `zip_code_tabulation_area_water_area_square_meters` | 1 | 3 | 0 |
| `county_land_area_square_meters` | 1 | 3 | 0 |
| `county_water_area_square_meters` | 1 | 3 | 0 |
| `zcta_county_part_land_area_square_meters` | 1 | 3 | 0 |
| `zcta_county_part_water_area_square_meters` | 1 | 3 | 0 |
| `zcta_land_share` | 12.48 | 3.97 | 0.0 |
| `county_land_share` | 12.48 | 3.97 | 0.0 |
| `county_count_for_zip_code_tabulation_area` | 1 | 3 | 0 |
| `is_primary_county` | true | false | false |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
