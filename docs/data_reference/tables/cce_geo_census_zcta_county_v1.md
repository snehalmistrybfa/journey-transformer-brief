# wmt-rev-cdi-prod.persona_labeling_scratch.cce_geo_census_zcta_county_v1

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** no date column to no date column, static table, written once (see Created date). Gaps: not applicable.
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 46,960 rows, 4.8 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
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

- Downstream: [wmt-rev-cdi-prod.campaign_raw.geo_census_zcta_county_v1](geo_census_zcta_county_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `zcta5` | STRING | The five-digit identifier for the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `county_fips` | STRING | County fips | not profiled | not profiled | — | nullable |
| `state_fips` | STRING | State fips | not profiled | not profiled | — | nullable |
| `county_name` | STRING | County name | not profiled | not profiled | — | nullable |
| `zcta_arealand_m2` | INT64 | The land area of the ZIP Code Tabulation Area in square meters. | not profiled | not profiled | — | nullable |
| `zcta_areawater_m2` | INT64 | The total water area of the ZIP Code Tabulation Area, measured in square meters. | not profiled | not profiled | — | nullable |
| `county_arealand_m2` | INT64 | The land area, in square meters, of the county portion associated with the ZCTA. | not profiled | not profiled | — | nullable |
| `county_areawater_m2` | INT64 | The water area, in square meters, of the county portion associated with the ZCTA. | not profiled | not profiled | — | nullable |
| `part_arealand_m2` | INT64 | This is the land area, in square meters, of the portion shared by a ZCTA and a county in the 2020 relationship file. | not profiled | not profiled | — | nullable |
| `part_areawater_m2` | INT64 | This is the water area, in square meters, of the portion shared by a ZCTA and a county in the 2020 relationship file. | not profiled | not profiled | — | nullable |
| `zcta_land_share` | FLOAT64 | Zcta land share | not profiled | not profiled | — | nullable |
| `county_land_share` | FLOAT64 | County land share | not profiled | not profiled | — | nullable |
| `n_counties_for_zcta` | INT64 | This counts the counties associated with the zip code tabulation area. | not profiled | not profiled | — | nullable |
| `is_primary_county` | BOOL | Is primary county | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `zcta5` | syn_zcta5_1 | syn_zcta5_2 | syn_zcta5_3 |
| `county_fips` | syn_county_fips_1 | syn_county_fips_2 | syn_county_fips_3 |
| `state_fips` | syn_state_fips_1 | syn_state_fips_2 | syn_state_fips_3 |
| `county_name` | syn_county_name_1 | syn_county_name_2 | syn_county_name_3 |
| `zcta_arealand_m2` | 1 | 3 | 0 |
| `zcta_areawater_m2` | 1 | 3 | 0 |
| `county_arealand_m2` | 1 | 3 | 0 |
| `county_areawater_m2` | 1 | 3 | 0 |
| `part_arealand_m2` | 1 | 3 | 0 |
| `part_areawater_m2` | 1 | 3 | 0 |
| `zcta_land_share` | 12.48 | 3.97 | 0.0 |
| `county_land_share` | 12.48 | 3.97 | 0.0 |
| `n_counties_for_zcta` | 1 | 3 | 0 |
| `is_primary_county` | true | false | false |

## Evidence

- TABLES: `53c20673-5f52-4102-be31-dfa9978fb3ab` (dataset metadata query).
- COLUMNS: `ab39b48f-ec9b-4ddc-934e-d32be7f163fc` (dataset metadata query).
- COLUMN_FIELD_PATHS: `b0f5b017-5b37-4dab-9cf8-35f60c13d479` (dataset metadata query).
- TABLE_OPTIONS: `ea3f37c6-3f9a-4ab3-92a5-3684662d06ce` (dataset metadata query).
- PARTITIONS: `2fcf07ef-538b-48b8-80e6-dd1c1485e50c` (dataset metadata query).
- VIEWS: `58bea679-7087-4bf1-97bb-b2b8f777ed73` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
