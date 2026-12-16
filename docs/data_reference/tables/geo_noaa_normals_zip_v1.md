# wmt-rev-cdi-prod.campaign_raw.geo_noaa_normals_zip_v1

- **Logical names:** `geo_noaa_normals_zip@1`
- **Layer/status:** raw / migrated_copy_only; BigQuery: **CLONE**.
- **What a row means:** Climate facts for each ZIP area (ZCTA): yearly heating and cooling degree days, snowfall, days at or above 90 F (1991-2020 normals), and tropical storm and hurricane counts within 50 miles (1990-2025).
- **Declared grain:** zip_code_tabulation_area_5_id. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** no date column to no date column, static table, written once (see Created date). Gaps: not applicable.
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 33,791 rows, 9.0 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/geo_noaa_normals_zip/spec.yaml` (see sibling README and SQL)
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

BigQuery description: "W1.F4 (HOW 1.5) NOAA climate by ZCTA: 1991-2020 US Climate Normals (annual HTDD / CLDD base 65F, snowfall inches, days Tmax>=90F; station level, ncei.noaa.gov), ZCTA = IDW mean of the 3 nearest valid stations within 50 km from the population-weighted ZCTA centroid, county fallback (population-weighted over ZCTAs of the same primary county); tropical-storm / hurricane counts within 50 miles 1990-2025 from HURDAT2 Atlantic + NE Pacific (nhc.noaa.gov). normals tar md5 3e460d226747a832d8962d05efadabe5; hurdat atl md5 2a6ab0d9316f55ff8b41fa232ea54921; pac md5 f3aeb508b878bd369e3f94e659a430df; script evidence/main/noaa/build_noaa_zip.py; static, no as_of; no customer data; feature_eng"

- Upstream: [wmt-rev-cdi-prod.persona_labeling_scratch.cce_geo_noaa_normals_zip_v1](cce_geo_noaa_normals_zip_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `zip_code_tabulation_area_5_id` | STRING | The five-digit identifier for the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `state_fips` | STRING | State fips | not profiled | not profiled | — | nullable |
| `county_fips` | STRING | County fips | not profiled | not profiled | — | nullable |
| `latitude` | FLOAT64 | This gives the north-south coordinate of the location in decimal degrees. | not profiled | not profiled | — | nullable |
| `longitude` | FLOAT64 | This gives the east-west geographic coordinate of the location or ZCTA. | not profiled | not profiled | — | nullable |
| `population` | INT64 | Population | not profiled | not profiled | — | nullable |
| `annual_heating_degree_days` | FLOAT64 | This is the annual heating degree-day climate normal for the ZCTA, calculated using a 65°F base. | not profiled | not profiled | — | nullable |
| `heating_degree_days_source` | STRING | This identifies the source of the heating degree days climate value assigned to the ZCTA. | not profiled | not profiled | — | nullable |
| `heating_degree_day_station_count` | INT64 | Counts the climate stations contributing heating degree day normals for the ZCTA. | not profiled | not profiled | — | nullable |
| `nearest_station_distance_kilometers_heating_degree_days` | FLOAT64 | Measures the distance in kilometers to the nearest station associated with heating degree day climate normals. | not profiled | not profiled | — | nullable |
| `annual_cooling_degree_days` | FLOAT64 | This is the annual cooling degree-day climate normal for the ZCTA, calculated using the NOAA base temperature. | not profiled | not profiled | — | nullable |
| `cooling_degree_days_source` | STRING | This identifies the source of the cooling degree days climate value assigned to the ZCTA. | not profiled | not profiled | — | nullable |
| `cooling_degree_day_station_count` | INT64 | Counts the climate stations contributing cooling degree day normals for the ZCTA. | not profiled | not profiled | — | nullable |
| `nearest_station_distance_kilometers_cooling_degree_days` | FLOAT64 | Measures the distance in kilometers to the nearest station associated with cooling degree day climate normals. | not profiled | not profiled | — | nullable |
| `annual_snowfall_inches` | FLOAT64 | This is the annual snowfall in inches for the ZCTA, based on 1991–2020 climate normals. | not profiled | not profiled | — | nullable |
| `snowfall_source` | STRING | This identifies the source used for the ZCTA's annual snowfall normal. | not profiled | not profiled | — | nullable |
| `snowfall_station_count` | INT64 | Counts the climate stations contributing snowfall normals for the ZCTA. | not profiled | not profiled | — | nullable |
| `nearest_station_distance_kilometers_snowfall` | FLOAT64 | Measures the distance in kilometers to the nearest station associated with snowfall climate normals. | not profiled | not profiled | — | nullable |
| `days_max_temperature_at_least_90_fahrenheit` | FLOAT64 | This is the annual-normal count of days when the maximum temperature reaches at least 90 degrees Fahrenheit. | not profiled | not profiled | — | nullable |
| `days_at_least_90_degrees_source` | STRING | Whether the ZIP area’s estimate of annual days reaching at least 90 degrees Fahrenheit came from nearby stations, a county fallback, or neither. | not profiled | not profiled | — | nullable |
| `station_count_for_days_at_least_90_degrees` | INT64 | The number of nearby stations used directly in the ZIP area’s estimate of annual days reaching at least 90 degrees Fahrenheit. | not profiled | not profiled | — | nullable |
| `nearest_station_distance_kilometers_90_degree_days` | FLOAT64 | The distance in kilometers from the ZIP Code area centroid to the nearest valid climate station used for days with temperatures at least 90 degrees Fahrenheit. | not profiled | not profiled | — | nullable |
| `tropical_storm_count_within_50_miles_1990_2025` | INT64 | This counts tropical storms recorded within 50 miles of the ZCTA from 1990 through 2025. | not profiled | not profiled | — | nullable |
| `hurricane_count_within_50_miles_1990_2025` | INT64 | This counts hurricanes recorded within 50 miles of the ZCTA from 1990 through 2025. | not profiled | not profiled | — | nullable |
| `heating_degree_days_quintile_group` | STRING | The population-weighted quintile group assigned to this ZIP area based on normal annual heating degree days. | not profiled | not profiled | — | nullable |
| `cooling_degree_days_quintile_group` | STRING | The population-weighted quintile group assigned to this ZIP area based on normal annual cooling degree days. | not profiled | not profiled | — | nullable |
| `snowfall_quintile_group` | STRING | The population-weighted quintile group assigned to this ZIP area based on normal annual snowfall. | not profiled | not profiled | — | nullable |
| `days_at_least_90_degrees_quintile_group` | STRING | The population-weighted quintile group assigned to this ZIP area based on normal annual days reaching 90 degrees Fahrenheit or more. | not profiled | not profiled | — | nullable |
| `tropical_storm_strength_count_quintile_group` | STRING | The population-weighted quintile group assigned to this ZIP area based on the number of storms reaching at least tropical-storm strength within 50 miles from 1990 through 2025. | not profiled | not profiled | — | nullable |
| `hurricane_strength_storm_count_quintile_group` | STRING | The population-weighted quintile group assigned to this ZIP area based on the number of storms reaching hurricane strength within 50 miles from 1990 through 2025. | not profiled | not profiled | — | nullable |
| `normals_period` | STRING | Normals period | not profiled | not profiled | — | nullable |
| `hurricane_track_year_range` | STRING | The range of hurricane track observation years used to count storms near the ZIP-area center. | not profiled | not profiled | — | nullable |
| `version` | STRING | Version | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false): a copy-only table; the runner never writes it and the migrated v1 table is not replaced.
- Built locally in Python from files on a Mac, with a BigQuery export as one input. Not repeatable by a query.
- Values near the edge of the station network use far stations; the table keeps the nearest station distance and the source of each value (`..._source`).
- Storm counts use a 50 mile radius from the population-weighted ZCTA centroid, which is the centroid of the late-2021 OpenStreetMap work, not a Census point.
- The old scratch table was loaded with an explicit expiry of 2027-05-31 00:00 UTC. Whether the migrated copy in campaign_raw kept it was not checked here (no table metadata was read). Project rules say none of our tables expires; check the copy's expiry before relying on it.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `zip_code_tabulation_area_5_id` | syn_zip_code_tab_1 | syn_zip_code_tab_2 | syn_zip_code_tab_3 |
| `state_fips` | syn_state_fips_1 | syn_state_fips_2 | syn_state_fips_3 |
| `county_fips` | syn_county_fips_1 | syn_county_fips_2 | syn_county_fips_3 |
| `latitude` | 12.48 | 3.97 | 0.0 |
| `longitude` | 12.48 | 3.97 | 0.0 |
| `population` | 1 | 3 | 0 |
| `annual_heating_degree_days` | 12.48 | 3.97 | 0.0 |
| `heating_degree_days_source` | syn_heating_degr_1 | syn_heating_degr_2 | syn_heating_degr_3 |
| `heating_degree_day_station_count` | 1 | 3 | 0 |
| `nearest_station_distance_kilometers_heating_degree_days` | 12.48 | 3.97 | 0.0 |
| `annual_cooling_degree_days` | 12.48 | 3.97 | 0.0 |
| `cooling_degree_days_source` | syn_cooling_degr_1 | syn_cooling_degr_2 | syn_cooling_degr_3 |
| `cooling_degree_day_station_count` | 1 | 3 | 0 |
| `nearest_station_distance_kilometers_cooling_degree_days` | 12.48 | 3.97 | 0.0 |
| `annual_snowfall_inches` | 12.48 | 3.97 | 0.0 |
| `snowfall_source` | syn_snowfall_sou_1 | syn_snowfall_sou_2 | syn_snowfall_sou_3 |
| `snowfall_station_count` | 1 | 3 | 0 |
| `nearest_station_distance_kilometers_snowfall` | 12.48 | 3.97 | 0.0 |
| `days_max_temperature_at_least_90_fahrenheit` | 12.48 | 3.97 | 0.0 |
| `days_at_least_90_degrees_source` | syn_days_at_leas_1 | syn_days_at_leas_2 | syn_days_at_leas_3 |
| `station_count_for_days_at_least_90_degrees` | 1 | 3 | 0 |
| `nearest_station_distance_kilometers_90_degree_days` | 12.48 | 3.97 | 0.0 |
| `tropical_storm_count_within_50_miles_1990_2025` | 1 | 3 | 0 |
| `hurricane_count_within_50_miles_1990_2025` | 1 | 3 | 0 |
| `heating_degree_days_quintile_group` | syn_heating_degr_1 | syn_heating_degr_2 | syn_heating_degr_3 |
| `cooling_degree_days_quintile_group` | syn_cooling_degr_1 | syn_cooling_degr_2 | syn_cooling_degr_3 |
| `snowfall_quintile_group` | syn_snowfall_qui_1 | syn_snowfall_qui_2 | syn_snowfall_qui_3 |
| `days_at_least_90_degrees_quintile_group` | syn_days_at_leas_1 | syn_days_at_leas_2 | syn_days_at_leas_3 |
| `tropical_storm_strength_count_quintile_group` | syn_tropical_sto_1 | syn_tropical_sto_2 | syn_tropical_sto_3 |
| `hurricane_strength_storm_count_quintile_group` | syn_hurricane_st_1 | syn_hurricane_st_2 | syn_hurricane_st_3 |
| `normals_period` | syn_normals_peri_1 | syn_normals_peri_2 | syn_normals_peri_3 |
| `hurricane_track_year_range` | syn_hurricane_tr_1 | syn_hurricane_tr_2 | syn_hurricane_tr_3 |
| `version` | syn_version_1 | syn_version_2 | syn_version_3 |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
