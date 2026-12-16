# wmt-rev-cdi-prod.campaign_raw.geo_food_access_zcta_v1

- **Logical names:** `geo_food_access_zcta@1`
- **Layer/status:** raw / migrated_copy_only; BigQuery: **CLONE**.
- **What a row means:** USDA food access measures (distance to SNAP-authorized food stores, low-income low-access shares, SNAP and no-vehicle households) rolled up from census tracts to ZIP areas (ZCTA).
- **Declared grain:** zip_code_tabulation_area_5_id. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** no date column to no date column, static table, written once (see Created date). Gaps: not applicable.
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 33,642 rows, 78.1 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/geo_food_access_zcta/spec.yaml` (see sibling README and SQL)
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

BigQuery description: "USDA ERS Food Access Research Atlas, 2025 SNAP-authorized Retailer Access Map (SRAM; 2020 tracts; STARS SNAP retailers June 2025, farmers markets and delivery routes excluded; 2020 Census + 2020-24 ACS; initial release July 2026). General + driving-distance (dd_) + straight-line (sd_) tables merged. Source: https://www.ers.usda.gov/media/29395/2025-snap-authorized-retailer-access-map-sram-data.zip (page https://www.ers.usda.gov/data-products/food-access-research-atlas/download-the-data). Downloaded 2026-12-02. Licence: U.S. Government work, public domain; ERS citation: USDA ERS, Food Access Research Atlas, SNAP-authorized Retailer Access Map. as_of=2025; rolled up to 2020 ZCTA with cce_geo_census_zcta_tract_v1: counts split by tract land share, flags -> *_popshare and shares/rates weighted by land-split tract population (housing units for hunv/snap). script=geo/scripts/parse_g2.py + load_g2.sh; built=2026-12-03T05:45:08Z; see geo/SOURCES.md"

- Upstream: [wmt-rev-cdi-prod.persona_labeling_scratch.cce_geo_food_access_zcta_v1](cce_geo_food_access_zcta_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `zip_code_tabulation_area_5_id` | STRING | The five-digit identifier for the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `tract_count` | INT64 | Counts the census tracts represented in the ZCTA-level data. | not profiled | not profiled | — | nullable |
| `population_2020` | FLOAT64 | This is the population count for the area in 2020. | not profiled | not profiled | — | nullable |
| `occupied_housing_units_2020` | FLOAT64 | Counts occupied housing units in the geographic area in 2020. | not profiled | not profiled | — | nullable |
| `group_quarters_count` | FLOAT64 | Counts group-quarters housing units in the geographic area. | not profiled | not profiled | — | nullable |
| `census_tract_low_income_population` | FLOAT64 | This is the low-income population represented by the census tracts in the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `census_tract_child_population` | FLOAT64 | This is the child population represented by the census tracts in the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `census_tract_senior_population` | FLOAT64 | This is the senior population represented by the census tracts in the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `census_tract_white_population` | FLOAT64 | This is the White population represented by the census tracts in the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `census_tract_black_population` | FLOAT64 | This is the Black population represented by the census tracts in the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `census_tract_asian_population` | FLOAT64 | This is the Asian population represented by the census tracts in the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `census_tract_native_hawaiian_and_pacific_islander_population` | FLOAT64 | This is the Native Hawaiian and Pacific Islander population represented by the census tracts in the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `census_tract_american_indian_and_alaska_native_population` | FLOAT64 | This is the American Indian and Alaska Native population represented by the census tracts in the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `census_tract_other_and_multiple_races_population` | FLOAT64 | This is the population identifying as another race or multiple races represented by the census tracts in the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `census_tract_hispanic_population` | FLOAT64 | This is the Hispanic population represented by the census tracts in the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `census_tract_households_without_vehicle` | FLOAT64 | This is the number of households without a vehicle represented by the census tracts in the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `census_tract_snap_households` | FLOAT64 | This is the number of households receiving SNAP benefits represented by the census tracts in the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `census_tract_veteran_population` | FLOAT64 | This is the veteran population represented by the census tracts in the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `driving_low_access_population_beyond_1_or_10_miles` | FLOAT64 | The number of people living beyond the 1-mile or 10-mile driving-distance threshold from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `driving_low_access_population_beyond_half_or_10_miles` | FLOAT64 | The number of people living beyond the half-mile or 10-mile driving-distance threshold from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `driving_low_access_population_beyond_1_or_20_miles` | FLOAT64 | The number of people living beyond the 1-mile or 20-mile driving-distance threshold from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `driving_low_income_population_beyond_1_mile_or_10_miles` | FLOAT64 | This is the number of low-income people living beyond the low-access distance, likely 1 mile in urban areas or 10 miles in rural areas, by driving distance from a SNAP retailer. | not profiled | not profiled | — | nullable |
| `driving_low_income_population_beyond_half_mile_or_10_miles` | FLOAT64 | This is the number of low-income people living beyond the low-access distance, likely half a mile in urban areas or 10 miles in rural areas, by driving distance from a SNAP retailer. | not profiled | not profiled | — | nullable |
| `driving_low_income_population_beyond_1_mile_or_20_miles` | FLOAT64 | This is the number of low-income people living beyond the low-access distance, likely 1 mile in urban areas or 20 miles in rural areas, by driving distance from a SNAP retailer. | not profiled | not profiled | — | nullable |
| `driving_distance_low_access_population_beyond_half_mile` | FLOAT64 | This is the number of ZIP Code Tabulation Area residents living beyond a half-mile driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `driving_low_income_population_beyond_half_a_mile` | FLOAT64 | The estimated number of low-income residents in the ZIP area more than half a mile from a retailer that accepts SNAP benefits by driving distance. | not profiled | not profiled | — | nullable |
| `driving_child_population_beyond_half_a_mile` | FLOAT64 | The estimated number of children in the ZIP area more than half a mile from a retailer that accepts SNAP benefits by driving distance. | not profiled | not profiled | — | nullable |
| `driving_distance_low_access_senior_population_beyond_half_mile` | FLOAT64 | This is the number of older residents in the ZIP Code Tabulation Area living beyond a half-mile driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `driving_distance_low_access_white_population_within_half_mile` | FLOAT64 | This measures the number of white residents in low-access areas within a half-mile driving-distance threshold for each ZIP Code Tabulation Area, using 2020 tract data. | not profiled | not profiled | — | nullable |
| `driving_black_population_beyond_half_a_mile` | FLOAT64 | The estimated number of Black residents in the ZIP area more than half a mile from a retailer that accepts SNAP benefits by driving distance. | not profiled | not profiled | — | nullable |
| `driving_low_access_asian_within_half_mile_population` | FLOAT64 | The number of Asian residents in the ZCTA classified as having low access to SNAP-authorized retailers using a half-mile driving-distance threshold. | not profiled | not profiled | — | nullable |
| `driving_native_hawaiian_pacific_islander_beyond_half_a_mile` | FLOAT64 | The estimated number of Native Hawaiian or Pacific Islander residents in the ZIP area more than half a mile from a retailer that accepts SNAP benefits by driving distance. | not profiled | not profiled | — | nullable |
| `driving_low_access_american_indian_alaska_native_within_half_mile_population` | FLOAT64 | The number of American Indian and Alaska Native residents in the ZCTA classified as having low access to SNAP-authorized retailers using a half-mile driving-distance threshold. | not profiled | not profiled | — | nullable |
| `driving_other_and_multiple_races_beyond_half_a_mile` | FLOAT64 | The estimated number of residents of other or multiple races in the ZIP area more than half a mile from a retailer that accepts SNAP benefits by driving distance. | not profiled | not profiled | — | nullable |
| `driving_hispanic_population_beyond_half_a_mile` | FLOAT64 | The estimated number of Hispanic residents in the ZIP area more than half a mile from a retailer that accepts SNAP benefits by driving distance. | not profiled | not profiled | — | nullable |
| `driving_households_without_vehicle_beyond_half_a_mile` | FLOAT64 | The estimated number of households without a vehicle in the ZIP area more than half a mile from a retailer that accepts SNAP benefits by driving distance. | not profiled | not profiled | — | nullable |
| `driving_food_benefit_households_beyond_half_a_mile` | FLOAT64 | The estimated number of households receiving SNAP benefits in the ZIP area more than half a mile from a retailer that accepts SNAP benefits by driving distance. | not profiled | not profiled | — | nullable |
| `driving_veteran_population_beyond_half_a_mile` | FLOAT64 | The estimated number of veterans in the ZIP area more than half a mile from a retailer that accepts SNAP benefits by driving distance. | not profiled | not profiled | — | nullable |
| `driving_low_access_population_beyond_1_mile` | FLOAT64 | The number of people living more than 1 mile by driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `driving_low_income_population_beyond_1_mile` | FLOAT64 | This is the number of low-income people in the zip area living more than 1 mile away by driving distance from a SNAP retailer. | not profiled | not profiled | — | nullable |
| `driving_kids_population_beyond_1_mile` | FLOAT64 | The estimated number of children in the ZCTA living more than 1 mile from a SNAP-authorized retailer, based on 2020 Census and 2020–24 ACS data. | not profiled | not profiled | — | nullable |
| `driving_senior_population_beyond_1_mile` | FLOAT64 | This is the senior population in the zip area living more than 1 mile by driving distance from a SNAP retailer in the 2025 map. | not profiled | not profiled | — | nullable |
| `driving_low_access_white_population_beyond_1_mile` | FLOAT64 | The number of white residents living in low-access areas beyond 1 mile from a SNAP-authorized retailer, measured using driving distance. | not profiled | not profiled | — | nullable |
| `driving_black_population_beyond_1_mile` | FLOAT64 | This is the number of Black people living more than 1 mile away by driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `driving_asian_population_beyond_1_mile` | FLOAT64 | This is the number of Asian people living more than 1 mile away by driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `driving_native_hawaiian_and_pacific_islander_population_beyond_1_mile` | FLOAT64 | This is the number of Native Hawaiian and Pacific Islander people in the zip area living more than 1 mile away by driving distance from a SNAP retailer. | not profiled | not profiled | — | nullable |
| `driving_american_indian_and_alaska_native_population_beyond_1_mile` | FLOAT64 | This is the American Indian and Alaska Native population living more than 1 mile from a SNAP retailer by driving distance. | not profiled | not profiled | — | nullable |
| `driving_low_access_other_and_multiple_races_population_beyond_1_mile` | FLOAT64 | The number of people of other or multiple races living more than 1 mile by driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `driving_hispanic_population_beyond_1_mile` | FLOAT64 | The estimated number of Hispanic people in the ZCTA living more than 1 mile from a SNAP-authorized retailer, based on 2020 Census and 2020–24 ACS data. | not profiled | not profiled | — | nullable |
| `driving_households_without_vehicle_beyond_1_mile` | FLOAT64 | The estimated number of households without a vehicle in the ZCTA living more than 1 mile from a SNAP-authorized retailer, based on 2020 Census and 2020–24 ACS data. | not profiled | not profiled | — | nullable |
| `driving_snap_benefit_recipient_population_beyond_1_mile` | FLOAT64 | This is the population in the zip area living more than 1 mile by driving distance from a SNAP retailer and associated with SNAP benefits in the 2025 map. | not profiled | not profiled | — | nullable |
| `driving_low_access_veteran_population_beyond_1_mile` | FLOAT64 | The number of veterans living in low-access areas beyond 1 mile from a SNAP-authorized retailer, measured using driving distance. | not profiled | not profiled | — | nullable |
| `driving_low_access_population_beyond_10_miles` | FLOAT64 | The number of people living more than 10 miles by driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `driving_low_income_population_beyond_10_miles` | FLOAT64 | This is the number of low-income people in the zip area living more than 10 miles away by driving distance from a SNAP retailer. | not profiled | not profiled | — | nullable |
| `driving_kids_population_beyond_10_miles` | FLOAT64 | The estimated number of children in the ZCTA living more than 10 miles from a SNAP-authorized retailer, based on 2020 Census and 2020–24 ACS data. | not profiled | not profiled | — | nullable |
| `driving_senior_population_beyond_10_miles` | FLOAT64 | This is the senior population in the zip area living more than 10 miles by driving distance from a SNAP retailer in the 2025 map. | not profiled | not profiled | — | nullable |
| `driving_low_access_white_population_beyond_10_miles` | FLOAT64 | The number of white residents living in low-access areas beyond 10 miles from a SNAP-authorized retailer, measured using driving distance. | not profiled | not profiled | — | nullable |
| `driving_black_population_beyond_10_miles` | FLOAT64 | This is the number of Black people living more than 10 miles away by driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `driving_asian_population_beyond_10_miles` | FLOAT64 | This is the number of Asian people living more than 10 miles away by driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `driving_native_hawaiian_and_pacific_islander_population_beyond_10_miles` | FLOAT64 | This is the number of Native Hawaiian and Pacific Islander people in the zip area living more than 10 miles away by driving distance from a SNAP retailer. | not profiled | not profiled | — | nullable |
| `driving_american_indian_and_alaska_native_population_beyond_10_miles` | FLOAT64 | This is the American Indian and Alaska Native population living more than 10 miles from a SNAP retailer by driving distance. | not profiled | not profiled | — | nullable |
| `driving_low_access_other_and_multiple_races_population_beyond_10_miles` | FLOAT64 | The number of people of other or multiple races living more than 10 miles by driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `driving_hispanic_population_beyond_10_miles` | FLOAT64 | The estimated number of Hispanic people in the ZCTA living more than 10 miles from a SNAP-authorized retailer, based on 2020 Census and 2020–24 ACS data. | not profiled | not profiled | — | nullable |
| `driving_households_without_vehicle_beyond_10_miles` | FLOAT64 | The estimated number of households without a vehicle in the ZCTA living more than 10 miles from a SNAP-authorized retailer, based on 2020 Census and 2020–24 ACS data. | not profiled | not profiled | — | nullable |
| `driving_snap_benefit_recipient_population_beyond_10_miles` | FLOAT64 | This is the population in the zip area living more than 10 miles by driving distance from a SNAP retailer and associated with SNAP benefits in the 2025 map. | not profiled | not profiled | — | nullable |
| `driving_low_access_veteran_population_beyond_10_miles` | FLOAT64 | The number of veterans living in low-access areas beyond 10 miles from a SNAP-authorized retailer, measured using driving distance. | not profiled | not profiled | — | nullable |
| `driving_low_access_population_beyond_20_miles` | FLOAT64 | The number of people living more than 20 miles by driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `driving_low_income_population_beyond_20_miles` | FLOAT64 | This is the number of low-income people in the zip area living more than 20 miles away by driving distance from a SNAP retailer. | not profiled | not profiled | — | nullable |
| `driving_children_population_beyond_20_miles` | FLOAT64 | This is the number of children in the zip area living more than 20 miles away by driving distance from a SNAP retailer. | not profiled | not profiled | — | nullable |
| `driving_senior_population_beyond_20_miles` | FLOAT64 | This is the senior population in the zip area living more than 20 miles by driving distance from a SNAP retailer in the 2025 map. | not profiled | not profiled | — | nullable |
| `driving_low_access_white_population_beyond_20_miles` | FLOAT64 | The number of white residents living in low-access areas beyond 20 miles from a SNAP-authorized retailer, measured using driving distance. | not profiled | not profiled | — | nullable |
| `driving_black_population_beyond_20_miles` | FLOAT64 | This is the number of Black people living more than 20 miles away by driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `driving_asian_population_beyond_20_miles` | FLOAT64 | This is the number of Asian people living more than 20 miles away by driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `driving_native_hawaiian_and_pacific_islander_population_beyond_20_miles` | FLOAT64 | This is the number of Native Hawaiian and Pacific Islander people in the zip area living more than 20 miles away by driving distance from a SNAP retailer. | not profiled | not profiled | — | nullable |
| `driving_american_indian_and_alaska_native_population_beyond_20_miles` | FLOAT64 | This is the American Indian and Alaska Native population living more than 20 miles from a SNAP retailer by driving distance. | not profiled | not profiled | — | nullable |
| `driving_low_access_other_and_multiple_races_population_beyond_20_miles` | FLOAT64 | The number of people of other or multiple races living more than 20 miles by driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `driving_hispanic_population_beyond_20_miles` | FLOAT64 | The estimated number of Hispanic people in the ZCTA living more than 20 miles from a SNAP-authorized retailer, based on 2020 Census and 2020–24 ACS data. | not profiled | not profiled | — | nullable |
| `driving_households_without_vehicle_beyond_20_miles` | FLOAT64 | The estimated number of households without a vehicle in the ZCTA living more than 20 miles from a SNAP-authorized retailer, based on 2020 Census and 2020–24 ACS data. | not profiled | not profiled | — | nullable |
| `driving_snap_benefit_recipient_population_beyond_20_miles` | FLOAT64 | This is the population in the zip area living more than 20 miles by driving distance from a SNAP retailer and associated with SNAP benefits in the 2025 map. | not profiled | not profiled | — | nullable |
| `driving_low_access_veteran_population_beyond_20_miles` | FLOAT64 | The number of veterans living in low-access areas beyond 20 miles from a SNAP-authorized retailer, measured using driving distance. | not profiled | not profiled | — | nullable |
| `straight_line_low_access_population_beyond_1_or_10_miles` | FLOAT64 | This estimates the number of ZCTA residents living more than 1 mile from a SNAP-authorized retailer in urban areas or more than 10 miles away in rural areas, using straight-line distance and 2020 Census and 2020–2024 ACS data. | not profiled | not profiled | — | nullable |
| `straight_line_low_access_population_beyond_half_or_10_miles` | FLOAT64 | This estimates the number of ZCTA residents living more than half a mile from a SNAP-authorized retailer in urban areas or more than 10 miles away in rural areas, using straight-line distance and 2020 Census and 2020–2024 ACS data. | not profiled | not profiled | — | nullable |
| `straight_line_low_access_population_beyond_1_or_20_miles` | FLOAT64 | This estimates the number of ZCTA residents living more than 1 mile from a SNAP-authorized retailer in urban areas or more than 20 miles away in rural areas, using straight-line distance and 2020 Census and 2020–2024 ACS data. | not profiled | not profiled | — | nullable |
| `straight_line_low_income_population_beyond_1_mile_or_10_miles` | FLOAT64 | The estimated number of low-income ZIP-area residents more than 1 mile in urban areas or 10 miles in rural areas from a retailer that accepts SNAP benefits by straight-line distance. | not profiled | not profiled | — | nullable |
| `straight_line_low_income_population_beyond_half_a_mile_or_10_miles` | FLOAT64 | The estimated number of low-income ZIP-area residents more than half a mile in urban areas or 10 miles in rural areas from a retailer that accepts SNAP benefits by straight-line distance. | not profiled | not profiled | — | nullable |
| `straight_line_low_income_population_beyond_1_mile_or_20_miles` | FLOAT64 | The estimated number of low-income ZIP-area residents more than 1 mile in urban areas or 20 miles in rural areas from a retailer that accepts SNAP benefits by straight-line distance. | not profiled | not profiled | — | nullable |
| `straight_line_low_access_population_within_half_mile` | FLOAT64 | The number of people classified as having low access to SNAP-authorized retailers using the half-mile straight-line distance threshold. | not profiled | not profiled | — | nullable |
| `straight_line_low_access_low_income_population_over_half_mile` | FLOAT64 | The number of low-income residents in the ZCTA who live more than half a mile from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `straight_line_low_access_children_within_half_mile` | FLOAT64 | For the ZCTA, this counts children classified as having low access to SNAP-authorized retailers using a half-mile straight-line distance criterion. | not profiled | not profiled | — | nullable |
| `straight_line_low_access_seniors_count_within_half_mile` | FLOAT64 | For each ZCTA, this is the estimated number of seniors classified as having low access to a SNAP-authorized retailer under the half-mile straight-line distance threshold. | not profiled | not profiled | — | nullable |
| `straight_line_white_population_beyond_half_a_mile` | FLOAT64 | The estimated number of White residents in the ZIP area more than half a mile from a retailer that accepts SNAP benefits by straight-line distance. | not profiled | not profiled | — | nullable |
| `straight_line_black_population_beyond_half_a_mile` | FLOAT64 | The estimated number of Black residents in the ZIP area more than half a mile from a retailer that accepts SNAP benefits by straight-line distance. | not profiled | not profiled | — | nullable |
| `straight_line_asian_population_beyond_half_a_mile` | FLOAT64 | The estimated number of Asian residents in the ZIP area more than half a mile from a retailer that accepts SNAP benefits by straight-line distance. | not profiled | not profiled | — | nullable |
| `straight_line_native_hawaiian_and_pacific_islander_low_access_population_over_half_mile` | FLOAT64 | The number of Native Hawaiian and Pacific Islander residents in the ZCTA who live more than half a mile from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `straight_line_low_access_american_indian_alaska_native_half_mile` | FLOAT64 | This is the estimated American Indian and Alaska Native population classified as low access to SNAP-authorized retailers under the half-mile straight-line criterion. | not profiled | not profiled | — | nullable |
| `straight_line_low_access_other_multiple_races_within_half_mile` | FLOAT64 | The number of people of other or multiple races classified as having low access to SNAP-authorized retailers using straight-line distance within the half-mile threshold. | not profiled | not profiled | — | nullable |
| `straight_line_low_access_hispanic_within_half_mile` | FLOAT64 | For the ZCTA, this counts Hispanic residents classified as having low access to SNAP-authorized retailers using a half-mile straight-line distance criterion. | not profiled | not profiled | — | nullable |
| `straight_line_low_access_no_vehicle_households_within_half_mile` | FLOAT64 | For the ZCTA, this counts households without a vehicle classified as having low access to SNAP-authorized retailers using a half-mile straight-line distance criterion. | not profiled | not profiled | — | nullable |
| `straight_line_low_access_snap_population_count_within_half_mile` | FLOAT64 | For each ZCTA, this is the estimated number of people receiving SNAP benefits who are classified as having low access to a SNAP-authorized retailer under the half-mile straight-line distance threshold. | not profiled | not profiled | — | nullable |
| `straight_line_veteran_population_beyond_half_a_mile` | FLOAT64 | The estimated number of veterans in the ZIP area more than half a mile from a retailer that accepts SNAP benefits by straight-line distance. | not profiled | not profiled | — | nullable |
| `straight_line_low_access_population_beyond_1_mile` | FLOAT64 | This estimates the number of ZCTA residents living more than 1 mile from a SNAP-authorized retailer, measured using straight-line distance and 2020 Census and 2020–2024 ACS data. | not profiled | not profiled | — | nullable |
| `straight_line_low_income_population_beyond_1_mile` | FLOAT64 | The number of low-income people living more than 1 mile from a SNAP retailer by straight-line distance. | not profiled | not profiled | — | nullable |
| `straight_line_children_population_count_beyond_1_mile` | FLOAT64 | This is the number of children living more than 1 mile in straight-line distance from a SNAP retailer. | not profiled | not profiled | — | nullable |
| `straight_line_senior_population_beyond_1_mile` | FLOAT64 | It counts zip-area seniors living more than 1 mile from a SNAP-authorized retailer in the 2025 access map. | not profiled | not profiled | — | nullable |
| `straight_line_white_population_beyond_1_mile` | FLOAT64 | This is the number of white residents living more than 1 mile from a SNAP-authorized retailer by straight-line distance, based on the 2020 tract data. | not profiled | not profiled | — | nullable |
| `straight_line_black_population_beyond_1_mile` | FLOAT64 | The estimated number of Black residents in the ZCTA living more than 1 mile from a SNAP-authorized retailer by straight-line distance, based on the 2020 Census and 2020–2024 ACS. | not profiled | not profiled | — | nullable |
| `straight_line_asian_population_beyond_1_mile` | FLOAT64 | The estimated number of Asian residents in the ZCTA living more than 1 mile from a SNAP-authorized retailer by straight-line distance, based on the 2020 Census and 2020–2024 ACS. | not profiled | not profiled | — | nullable |
| `straight_line_native_hawaiian_and_pacific_islander_population_beyond_1_mile` | FLOAT64 | The number of Native Hawaiian and Pacific Islander people living more than 1 mile from a SNAP retailer by straight-line distance. | not profiled | not profiled | — | nullable |
| `straight_line_american_indian_alaska_native_population_beyond_1_mile` | FLOAT64 | This is the American Indian and Alaska Native population living more than 1 mile from a SNAP retailer, measured using straight-line distance. | not profiled | not profiled | — | nullable |
| `straight_line_other_and_multiple_races_population_beyond_1_mile` | FLOAT64 | This is the number of residents of other or multiple races in the ZCTA living more than 1 mile from a SNAP-authorized retailer, measured using straight-line distance and 2020 Census and 2020–2024 ACS data. | not profiled | not profiled | — | nullable |
| `straight_line_hispanic_population_count_beyond_1_mile` | FLOAT64 | This is the number of Hispanic people living more than 1 mile in straight-line distance from a SNAP retailer. | not profiled | not profiled | — | nullable |
| `straight_line_households_without_vehicle_count_beyond_1_mile` | FLOAT64 | This is the number of households without a vehicle living more than 1 mile in straight-line distance from a SNAP retailer. | not profiled | not profiled | — | nullable |
| `straight_line_snap_benefit_population_beyond_1_mile` | FLOAT64 | It counts zip-area residents receiving SNAP benefits who live more than 1 mile from a SNAP-authorized retailer in the 2025 access map. | not profiled | not profiled | — | nullable |
| `straight_line_veteran_population_beyond_1_mile` | FLOAT64 | This is the number of veterans living more than 1 mile from a SNAP-authorized retailer by straight-line distance, based on the 2020 tract data. | not profiled | not profiled | — | nullable |
| `straight_line_low_access_population_beyond_10_miles` | FLOAT64 | This estimates the number of ZCTA residents living more than 10 miles from a SNAP-authorized retailer, measured using straight-line distance and 2020 Census and 2020–2024 ACS data. | not profiled | not profiled | — | nullable |
| `straight_line_low_income_population_beyond_10_miles` | FLOAT64 | The number of low-income people living more than 10 miles from a SNAP retailer by straight-line distance. | not profiled | not profiled | — | nullable |
| `straight_line_low_access_children_beyond_10_miles` | FLOAT64 | The number of children living more than 10 miles from a SNAP retailer by straight-line distance. | not profiled | not profiled | — | nullable |
| `straight_line_senior_population_beyond_10_miles` | FLOAT64 | It counts zip-area seniors living more than 10 miles from a SNAP-authorized retailer in the 2025 access map. | not profiled | not profiled | — | nullable |
| `straight_line_white_population_beyond_10_miles` | FLOAT64 | This is the number of white residents living more than 10 miles from a SNAP-authorized retailer by straight-line distance, based on the 2020 tract data. | not profiled | not profiled | — | nullable |
| `straight_line_black_population_beyond_10_miles` | FLOAT64 | The estimated number of Black residents in the ZCTA living more than 10 miles from a SNAP-authorized retailer by straight-line distance, based on the 2020 Census and 2020–2024 ACS. | not profiled | not profiled | — | nullable |
| `straight_line_asian_population_beyond_10_miles` | FLOAT64 | The estimated number of Asian residents in the ZCTA living more than 10 miles from a SNAP-authorized retailer by straight-line distance, based on the 2020 Census and 2020–2024 ACS. | not profiled | not profiled | — | nullable |
| `straight_line_native_hawaiian_and_pacific_islander_population_beyond_10_miles` | FLOAT64 | The number of Native Hawaiian and Pacific Islander people living more than 10 miles from a SNAP retailer by straight-line distance. | not profiled | not profiled | — | nullable |
| `straight_line_american_indian_alaska_native_population_beyond_10_miles` | FLOAT64 | This is the American Indian and Alaska Native population living more than 10 miles from a SNAP retailer, measured using straight-line distance. | not profiled | not profiled | — | nullable |
| `straight_line_other_and_multiple_races_population_beyond_10_miles` | FLOAT64 | This is the number of residents of other or multiple races in the ZCTA living more than 10 miles from a SNAP-authorized retailer, measured using straight-line distance and 2020 Census and 2020–2024 ACS data. | not profiled | not profiled | — | nullable |
| `straight_line_hispanic_population_count_beyond_10_miles` | FLOAT64 | This is the number of Hispanic people living more than 10 miles in straight-line distance from a SNAP retailer. | not profiled | not profiled | — | nullable |
| `straight_line_households_without_vehicle_count_beyond_10_miles` | FLOAT64 | This is the number of households without a vehicle living more than 10 miles in straight-line distance from a SNAP retailer. | not profiled | not profiled | — | nullable |
| `straight_line_snap_benefit_population_beyond_10_miles` | FLOAT64 | It counts zip-area residents receiving SNAP benefits who live more than 10 miles from a SNAP-authorized retailer in the 2025 access map. | not profiled | not profiled | — | nullable |
| `straight_line_veteran_population_beyond_10_miles` | FLOAT64 | This is the number of veterans living more than 10 miles from a SNAP-authorized retailer by straight-line distance, based on the 2020 tract data. | not profiled | not profiled | — | nullable |
| `straight_line_low_access_population_beyond_20_miles` | FLOAT64 | It counts zip-area residents living more than 20 miles from a SNAP-authorized retailer in the 2025 access map. | not profiled | not profiled | — | nullable |
| `straight_line_low_income_population_beyond_20_miles` | FLOAT64 | The number of low-income people living more than 20 miles from a SNAP retailer by straight-line distance. | not profiled | not profiled | — | nullable |
| `straight_line_low_access_children_beyond_20_miles` | FLOAT64 | The number of children living more than 20 miles from a SNAP retailer by straight-line distance. | not profiled | not profiled | — | nullable |
| `straight_line_senior_population_beyond_20_miles` | FLOAT64 | It counts zip-area seniors living more than 20 miles from a SNAP-authorized retailer in the 2025 access map. | not profiled | not profiled | — | nullable |
| `straight_line_white_population_beyond_20_miles` | FLOAT64 | This is the number of white residents living more than 20 miles from a SNAP-authorized retailer by straight-line distance, based on the 2020 tract data. | not profiled | not profiled | — | nullable |
| `straight_line_black_population_beyond_20_miles` | FLOAT64 | The estimated number of Black residents in the ZCTA living more than 20 miles from a SNAP-authorized retailer by straight-line distance, based on the 2020 Census and 2020–2024 ACS. | not profiled | not profiled | — | nullable |
| `straight_line_asian_population_beyond_20_miles` | FLOAT64 | The estimated number of Asian residents in the ZCTA living more than 20 miles from a SNAP-authorized retailer by straight-line distance, based on the 2020 Census and 2020–2024 ACS. | not profiled | not profiled | — | nullable |
| `straight_line_native_hawaiian_pacific_islander_population_beyond_20_miles` | FLOAT64 | This is the number of Native Hawaiian and Pacific Islander residents in the ZCTA living more than 20 miles from a SNAP-authorized retailer, measured using straight-line distance and 2020 Census and 2020–2024 ACS data. | not profiled | not profiled | — | nullable |
| `straight_line_american_indian_alaska_native_population_beyond_20_miles` | FLOAT64 | The estimated number of American Indian and Alaska Native residents in the ZCTA living more than 20 miles from a SNAP-authorized retailer by straight-line distance, based on the 2020 Census and 2020–2024 ACS. | not profiled | not profiled | — | nullable |
| `straight_line_other_and_multiple_races_population_beyond_20_miles` | FLOAT64 | This is the number of residents of other or multiple races in the ZCTA living more than 20 miles from a SNAP-authorized retailer, measured using straight-line distance and 2020 Census and 2020–2024 ACS data. | not profiled | not profiled | — | nullable |
| `straight_line_hispanic_population_count_beyond_20_miles` | FLOAT64 | This is the number of Hispanic people living more than 20 miles in straight-line distance from a SNAP retailer. | not profiled | not profiled | — | nullable |
| `straight_line_households_without_vehicle_count_beyond_20_miles` | FLOAT64 | This is the number of households without a vehicle living more than 20 miles in straight-line distance from a SNAP retailer. | not profiled | not profiled | — | nullable |
| `straight_line_snap_benefit_population_beyond_20_miles` | FLOAT64 | It counts zip-area residents receiving SNAP benefits who live more than 20 miles from a SNAP-authorized retailer in the 2025 access map. | not profiled | not profiled | — | nullable |
| `straight_line_veteran_population_beyond_20_miles` | FLOAT64 | This is the number of veterans living more than 20 miles from a SNAP-authorized retailer by straight-line distance, based on the 2020 tract data. | not profiled | not profiled | — | nullable |
| `driving_distance_low_access_population_share_beyond_half_mile` | FLOAT64 | This is the share of ZIP Code Tabulation Area residents living beyond a half-mile driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `driving_low_income_population_share_beyond_half_a_mile` | FLOAT64 | The estimated share of ZIP-area residents represented by low-income residents more than half a mile from a retailer that accepts SNAP benefits by driving distance. | not profiled | not profiled | — | nullable |
| `driving_child_population_share_beyond_half_a_mile` | FLOAT64 | The estimated share of ZIP-area residents represented by children more than half a mile from a retailer that accepts SNAP benefits by driving distance. | not profiled | not profiled | — | nullable |
| `driving_distance_low_access_senior_population_share_beyond_half_mile` | FLOAT64 | This is the share of older ZIP Code Tabulation Area residents living beyond a half-mile driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `driving_distance_low_access_white_share_within_half_mile` | FLOAT64 | This measures the share of the population represented by white residents in low-access areas within a half-mile driving-distance threshold for each ZIP Code Tabulation Area, using 2020 tract data. | not profiled | not profiled | — | nullable |
| `driving_black_population_share_beyond_half_a_mile` | FLOAT64 | The estimated share of ZIP-area residents represented by Black residents more than half a mile from a retailer that accepts SNAP benefits by driving distance. | not profiled | not profiled | — | nullable |
| `driving_low_access_asian_within_half_mile_population_share` | FLOAT64 | The share of Asian residents in the ZCTA classified as having low access to SNAP-authorized retailers using a half-mile driving-distance threshold. | not profiled | not profiled | — | nullable |
| `driving_native_hawaiian_pacific_islander_share_beyond_half_a_mile` | FLOAT64 | The estimated share of ZIP-area residents represented by Native Hawaiian or Pacific Islander residents more than half a mile from a retailer that accepts SNAP benefits by driving distance. | not profiled | not profiled | — | nullable |
| `driving_low_access_american_indian_alaska_native_within_half_mile_population_share` | FLOAT64 | The share of American Indian and Alaska Native residents in the ZCTA classified as having low access to SNAP-authorized retailers using a half-mile driving-distance threshold. | not profiled | not profiled | — | nullable |
| `driving_other_and_multiple_races_share_beyond_half_a_mile` | FLOAT64 | The estimated share of ZIP-area residents represented by residents of other or multiple races more than half a mile from a retailer that accepts SNAP benefits by driving distance. | not profiled | not profiled | — | nullable |
| `driving_hispanic_population_share_beyond_half_a_mile` | FLOAT64 | The estimated share of ZIP-area residents represented by Hispanic residents more than half a mile from a retailer that accepts SNAP benefits by driving distance. | not profiled | not profiled | — | nullable |
| `driving_households_without_vehicle_share_beyond_half_a_mile` | FLOAT64 | The estimated share of ZIP-area households represented by households without a vehicle more than half a mile from a retailer that accepts SNAP benefits by driving distance. | not profiled | not profiled | — | nullable |
| `driving_food_benefit_households_share_beyond_half_a_mile` | FLOAT64 | The estimated share of ZIP-area households represented by households receiving SNAP benefits more than half a mile from a retailer that accepts SNAP benefits by driving distance. | not profiled | not profiled | — | nullable |
| `driving_veteran_population_share_beyond_half_a_mile` | FLOAT64 | The estimated share of ZIP-area residents represented by veterans more than half a mile from a retailer that accepts SNAP benefits by driving distance. | not profiled | not profiled | — | nullable |
| `driving_low_access_population_beyond_1_mile_share` | FLOAT64 | The share of the population living more than 1 mile by driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `driving_low_income_population_share_beyond_1_mile` | FLOAT64 | This is the share of low-income people in the zip area living more than 1 mile away by driving distance from a SNAP retailer. | not profiled | not profiled | — | nullable |
| `driving_kids_population_beyond_1_mile_share` | FLOAT64 | The estimated share of the population represented by children living more than 1 mile from a SNAP-authorized retailer, based on 2020 Census and 2020–24 ACS data. | not profiled | not profiled | — | nullable |
| `driving_senior_population_share_beyond_1_mile` | FLOAT64 | This is the share of the senior population in the zip area living more than 1 mile by driving distance from a SNAP retailer in the 2025 map. | not profiled | not profiled | — | nullable |
| `driving_low_access_white_population_share_beyond_1_mile` | FLOAT64 | The share of white residents living in low-access areas beyond 1 mile from a SNAP-authorized retailer, measured using driving distance. | not profiled | not profiled | — | nullable |
| `driving_black_population_beyond_1_mile_share` | FLOAT64 | This is the share of the population that is Black and lives more than 1 mile away by driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `driving_asian_population_beyond_1_mile_share` | FLOAT64 | This is the share of the population that is Asian and lives more than 1 mile away by driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `driving_native_hawaiian_and_pacific_islander_population_share_beyond_1_mile` | FLOAT64 | This is the share of Native Hawaiian and Pacific Islander people in the zip area living more than 1 mile away by driving distance from a SNAP retailer. | not profiled | not profiled | — | nullable |
| `driving_american_indian_and_alaska_native_population_beyond_1_mile_share` | FLOAT64 | This is the share of the zip-area population that is American Indian and Alaska Native and lives more than 1 mile from a SNAP retailer by driving distance. | not profiled | not profiled | — | nullable |
| `driving_low_access_other_and_multiple_races_population_beyond_1_mile_share` | FLOAT64 | The share of people of other or multiple races living more than 1 mile by driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `driving_hispanic_population_beyond_1_mile_share` | FLOAT64 | The estimated share of the population represented by Hispanic people living more than 1 mile from a SNAP-authorized retailer, based on 2020 Census and 2020–24 ACS data. | not profiled | not profiled | — | nullable |
| `driving_households_without_vehicle_beyond_1_mile_share` | FLOAT64 | The estimated share of the population represented by households without a vehicle living more than 1 mile from a SNAP-authorized retailer, based on 2020 Census and 2020–24 ACS data. | not profiled | not profiled | — | nullable |
| `driving_snap_benefit_recipient_population_share_beyond_1_mile` | FLOAT64 | This is the share of the SNAP benefit recipient population in the zip area living more than 1 mile by driving distance from a SNAP retailer in the 2025 map. | not profiled | not profiled | — | nullable |
| `driving_low_access_veteran_population_share_beyond_1_mile` | FLOAT64 | The share of veterans living in low-access areas beyond 1 mile from a SNAP-authorized retailer, measured using driving distance. | not profiled | not profiled | — | nullable |
| `driving_low_access_population_beyond_10_miles_share` | FLOAT64 | The share of the population living more than 10 miles by driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `driving_low_income_population_share_beyond_10_miles` | FLOAT64 | This is the share of low-income people in the zip area living more than 10 miles away by driving distance from a SNAP retailer. | not profiled | not profiled | — | nullable |
| `driving_kids_population_beyond_10_miles_share` | FLOAT64 | The estimated share of the population represented by children living more than 10 miles from a SNAP-authorized retailer, based on 2020 Census and 2020–24 ACS data. | not profiled | not profiled | — | nullable |
| `driving_senior_population_share_beyond_10_miles` | FLOAT64 | This is the share of the senior population in the zip area living more than 10 miles by driving distance from a SNAP retailer in the 2025 map. | not profiled | not profiled | — | nullable |
| `driving_low_access_white_population_share_beyond_10_miles` | FLOAT64 | The share of white residents living in low-access areas beyond 10 miles from a SNAP-authorized retailer, measured using driving distance. | not profiled | not profiled | — | nullable |
| `driving_black_population_beyond_10_miles_share` | FLOAT64 | This is the share of the population that is Black and lives more than 10 miles away by driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `driving_asian_population_beyond_10_miles_share` | FLOAT64 | This is the share of the population that is Asian and lives more than 10 miles away by driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `driving_native_hawaiian_and_pacific_islander_population_share_beyond_10_miles` | FLOAT64 | This is the share of Native Hawaiian and Pacific Islander people in the zip area living more than 10 miles away by driving distance from a SNAP retailer. | not profiled | not profiled | — | nullable |
| `driving_american_indian_and_alaska_native_population_beyond_10_miles_share` | FLOAT64 | This is the share of the zip-area population that is American Indian and Alaska Native and lives more than 10 miles from a SNAP retailer by driving distance. | not profiled | not profiled | — | nullable |
| `driving_low_access_other_and_multiple_races_population_beyond_10_miles_share` | FLOAT64 | The share of people of other or multiple races living more than 10 miles by driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `driving_hispanic_population_beyond_10_miles_share` | FLOAT64 | The estimated share of the population represented by Hispanic people living more than 10 miles from a SNAP-authorized retailer, based on 2020 Census and 2020–24 ACS data. | not profiled | not profiled | — | nullable |
| `driving_households_without_vehicle_beyond_10_miles_share` | FLOAT64 | The estimated share of the population represented by households without a vehicle living more than 10 miles from a SNAP-authorized retailer, based on 2020 Census and 2020–24 ACS data. | not profiled | not profiled | — | nullable |
| `driving_snap_benefit_recipient_population_share_beyond_10_miles` | FLOAT64 | This is the share of the SNAP benefit recipient population in the zip area living more than 10 miles by driving distance from a SNAP retailer in the 2025 map. | not profiled | not profiled | — | nullable |
| `driving_low_access_veteran_population_share_beyond_10_miles` | FLOAT64 | The share of veterans living in low-access areas beyond 10 miles from a SNAP-authorized retailer, measured using driving distance. | not profiled | not profiled | — | nullable |
| `driving_low_access_population_beyond_20_miles_share` | FLOAT64 | The share of the population living more than 20 miles by driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `driving_low_income_population_share_beyond_20_miles` | FLOAT64 | This is the share of low-income people in the zip area living more than 20 miles away by driving distance from a SNAP retailer. | not profiled | not profiled | — | nullable |
| `driving_children_population_share_beyond_20_miles` | FLOAT64 | This is the share of children in the zip area living more than 20 miles away by driving distance from a SNAP retailer. | not profiled | not profiled | — | nullable |
| `driving_senior_population_share_beyond_20_miles` | FLOAT64 | This is the share of the senior population in the zip area living more than 20 miles by driving distance from a SNAP retailer in the 2025 map. | not profiled | not profiled | — | nullable |
| `driving_low_access_white_population_share_beyond_20_miles` | FLOAT64 | The share of white residents living in low-access areas beyond 20 miles from a SNAP-authorized retailer, measured using driving distance. | not profiled | not profiled | — | nullable |
| `driving_black_population_beyond_20_miles_share` | FLOAT64 | This is the share of the population that is Black and lives more than 20 miles away by driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `driving_asian_population_beyond_20_miles_share` | FLOAT64 | This is the share of the population that is Asian and lives more than 20 miles away by driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `driving_low_access_native_hawaiian_and_pacific_islander_population_beyond_20_miles_share` | FLOAT64 | The share of the Native Hawaiian and Pacific Islander population living more than 20 miles by driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `driving_american_indian_and_alaska_native_population_beyond_20_miles_share` | FLOAT64 | This is the share of the population identified as American Indian and Alaska Native living more than 20 miles away by driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `driving_low_access_other_and_multiple_races_population_beyond_20_miles_share` | FLOAT64 | The share of people of other or multiple races living more than 20 miles by driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `driving_hispanic_population_beyond_20_miles_share` | FLOAT64 | The estimated share of the population represented by Hispanic people living more than 20 miles from a SNAP-authorized retailer, based on 2020 Census and 2020–24 ACS data. | not profiled | not profiled | — | nullable |
| `driving_households_without_vehicle_beyond_20_miles_share` | FLOAT64 | The estimated share of the population represented by households without a vehicle living more than 20 miles from a SNAP-authorized retailer, based on 2020 Census and 2020–24 ACS data. | not profiled | not profiled | — | nullable |
| `driving_snap_benefit_recipient_population_share_beyond_20_miles` | FLOAT64 | This is the share of the SNAP benefit recipient population in the zip area living more than 20 miles by driving distance from a SNAP retailer in the 2025 map. | not profiled | not profiled | — | nullable |
| `driving_low_access_veteran_population_share_beyond_20_miles` | FLOAT64 | The share of veterans living in low-access areas beyond 20 miles from a SNAP-authorized retailer, measured using driving distance. | not profiled | not profiled | — | nullable |
| `straight_line_low_access_population_within_half_mile_share` | FLOAT64 | The share of people classified as having low access to SNAP-authorized retailers using the half-mile straight-line distance threshold. | not profiled | not profiled | — | nullable |
| `straight_line_low_access_low_income_population_share_over_half_mile` | FLOAT64 | The share of ZCTA residents who are low-income and live more than half a mile from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `straight_line_low_access_children_within_half_mile_share` | FLOAT64 | For the ZCTA, this is the share of children classified as having low access to SNAP-authorized retailers using a half-mile straight-line distance criterion. | not profiled | not profiled | — | nullable |
| `straight_line_low_access_seniors_share_within_half_mile` | FLOAT64 | For each ZCTA, this is the share of seniors classified as having low access to a SNAP-authorized retailer under the half-mile straight-line distance threshold, based on Census and ACS estimates. | not profiled | not profiled | — | nullable |
| `straight_line_white_population_share_beyond_half_a_mile` | FLOAT64 | The estimated share of ZIP-area residents represented by White residents more than half a mile from a retailer that accepts SNAP benefits by straight-line distance. | not profiled | not profiled | — | nullable |
| `straight_line_black_population_share_beyond_half_a_mile` | FLOAT64 | The estimated share of ZIP-area residents represented by Black residents more than half a mile from a retailer that accepts SNAP benefits by straight-line distance. | not profiled | not profiled | — | nullable |
| `straight_line_asian_population_share_beyond_half_a_mile` | FLOAT64 | The estimated share of ZIP-area residents represented by Asian residents more than half a mile from a retailer that accepts SNAP benefits by straight-line distance. | not profiled | not profiled | — | nullable |
| `straight_line_native_hawaiian_and_pacific_islander_low_access_population_share_over_half_mile` | FLOAT64 | The share of ZCTA residents who are Native Hawaiian or Pacific Islander and live more than half a mile from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `straight_line_low_access_american_indian_alaska_native_half_mile_share` | FLOAT64 | This is the share of the American Indian and Alaska Native population classified as low access to SNAP-authorized retailers under the half-mile straight-line criterion. | not profiled | not profiled | — | nullable |
| `straight_line_low_access_other_multiple_races_within_half_mile_share` | FLOAT64 | The share of people of other or multiple races classified as having low access to SNAP-authorized retailers using straight-line distance within the half-mile threshold. | not profiled | not profiled | — | nullable |
| `straight_line_low_access_hispanic_within_half_mile_share` | FLOAT64 | For the ZCTA, this is the share of Hispanic residents classified as having low access to SNAP-authorized retailers using a half-mile straight-line distance criterion. | not profiled | not profiled | — | nullable |
| `straight_line_low_access_no_vehicle_households_within_half_mile_share` | FLOAT64 | For the ZCTA, this is the share of households without a vehicle classified as having low access to SNAP-authorized retailers using a half-mile straight-line distance criterion. | not profiled | not profiled | — | nullable |
| `straight_line_low_access_snap_population_share_within_half_mile` | FLOAT64 | For each ZCTA, this is the share of the SNAP population classified as having low access to a SNAP-authorized retailer under the half-mile straight-line distance threshold. | not profiled | not profiled | — | nullable |
| `straight_line_veteran_population_share_beyond_half_a_mile` | FLOAT64 | The estimated share of ZIP-area residents represented by veterans more than half a mile from a retailer that accepts SNAP benefits by straight-line distance. | not profiled | not profiled | — | nullable |
| `straight_line_low_access_population_beyond_1_mile_share` | FLOAT64 | It is the share of the zip-area population living more than 1 mile from a SNAP-authorized retailer in the 2025 access map. | not profiled | not profiled | — | nullable |
| `straight_line_low_income_population_beyond_1_mile_share` | FLOAT64 | The share of the population represented by low-income people living more than 1 mile from a SNAP retailer by straight-line distance. | not profiled | not profiled | — | nullable |
| `straight_line_low_access_children_beyond_1_mile_share` | FLOAT64 | The share of the population represented by children living more than 1 mile from a SNAP retailer by straight-line distance. | not profiled | not profiled | — | nullable |
| `straight_line_senior_population_beyond_1_mile_share` | FLOAT64 | It is the share of the zip-area population who are seniors living more than 1 mile from a SNAP-authorized retailer in the 2025 access map. | not profiled | not profiled | — | nullable |
| `straight_line_white_population_beyond_1_mile_share` | FLOAT64 | This is the share of the white population living more than 1 mile from a SNAP-authorized retailer by straight-line distance, based on the 2020 tract data. | not profiled | not profiled | — | nullable |
| `straight_line_black_population_share_beyond_1_mile` | FLOAT64 | The share of the Black population in the ZCTA living more than 1 mile from a SNAP-authorized retailer by straight-line distance, based on the 2020 Census and 2020–2024 ACS. | not profiled | not profiled | — | nullable |
| `straight_line_asian_population_share_beyond_1_mile` | FLOAT64 | The share of the Asian population in the ZCTA living more than 1 mile from a SNAP-authorized retailer by straight-line distance, based on the 2020 Census and 2020–2024 ACS. | not profiled | not profiled | — | nullable |
| `straight_line_native_hawaiian_pacific_islander_share_beyond_1_mile` | FLOAT64 | This is the share of Native Hawaiian and Pacific Islander residents in the ZCTA living more than 1 mile from a SNAP-authorized retailer, measured using straight-line distance and 2020 Census and 2020–2024 ACS data. | not profiled | not profiled | — | nullable |
| `straight_line_american_indian_alaska_native_population_share_beyond_1_mile` | FLOAT64 | The share of the American Indian and Alaska Native population in the ZCTA living more than 1 mile from a SNAP-authorized retailer by straight-line distance, based on the 2020 Census and 2020–2024 ACS. | not profiled | not profiled | — | nullable |
| `straight_line_other_and_multiple_races_share_beyond_1_mile` | FLOAT64 | This is the share of residents of other or multiple races in the ZCTA living more than 1 mile from a SNAP-authorized retailer, measured using straight-line distance and 2020 Census and 2020–2024 ACS data. | not profiled | not profiled | — | nullable |
| `straight_line_hispanic_population_share_beyond_1_mile` | FLOAT64 | This is the share of the Hispanic population living more than 1 mile in straight-line distance from a SNAP retailer. | not profiled | not profiled | — | nullable |
| `straight_line_households_without_vehicle_share_beyond_1_mile` | FLOAT64 | This is the share of households without a vehicle living more than 1 mile in straight-line distance from a SNAP retailer. | not profiled | not profiled | — | nullable |
| `straight_line_snap_benefit_population_beyond_1_mile_share` | FLOAT64 | It is the share of the zip-area population receiving SNAP benefits who live more than 1 mile from a SNAP-authorized retailer in the 2025 access map. | not profiled | not profiled | — | nullable |
| `straight_line_veteran_population_beyond_1_mile_share` | FLOAT64 | This is the share of the veteran population living more than 1 mile from a SNAP-authorized retailer by straight-line distance, based on the 2020 tract data. | not profiled | not profiled | — | nullable |
| `straight_line_low_access_population_share_beyond_10_miles` | FLOAT64 | This is the share of ZCTA residents living more than 10 miles from a SNAP-authorized retailer, measured using straight-line distance and 2020 Census and 2020–2024 ACS data. | not profiled | not profiled | — | nullable |
| `straight_line_low_income_population_beyond_10_miles_share` | FLOAT64 | The share of the population represented by low-income people living more than 10 miles from a SNAP retailer by straight-line distance. | not profiled | not profiled | — | nullable |
| `straight_line_low_access_children_beyond_10_miles_share` | FLOAT64 | The share of the population represented by children living more than 10 miles from a SNAP retailer by straight-line distance. | not profiled | not profiled | — | nullable |
| `straight_line_senior_population_beyond_10_miles_share` | FLOAT64 | It is the share of the zip-area population who are seniors living more than 10 miles from a SNAP-authorized retailer in the 2025 access map. | not profiled | not profiled | — | nullable |
| `straight_line_white_population_beyond_10_miles_share` | FLOAT64 | This is the share of the white population living more than 10 miles from a SNAP-authorized retailer by straight-line distance, based on the 2020 tract data. | not profiled | not profiled | — | nullable |
| `straight_line_black_population_share_beyond_10_miles` | FLOAT64 | The share of the Black population in the ZCTA living more than 10 miles from a SNAP-authorized retailer by straight-line distance, based on the 2020 Census and 2020–2024 ACS. | not profiled | not profiled | — | nullable |
| `straight_line_asian_population_share_beyond_10_miles` | FLOAT64 | The share of the Asian population in the ZCTA living more than 10 miles from a SNAP-authorized retailer by straight-line distance, based on the 2020 Census and 2020–2024 ACS. | not profiled | not profiled | — | nullable |
| `straight_line_native_hawaiian_pacific_islander_share_beyond_10_miles` | FLOAT64 | This is the share of Native Hawaiian and Pacific Islander residents in the ZCTA living more than 10 miles from a SNAP-authorized retailer, measured using straight-line distance and 2020 Census and 2020–2024 ACS data. | not profiled | not profiled | — | nullable |
| `straight_line_american_indian_alaska_native_population_share_beyond_10_miles` | FLOAT64 | The share of the American Indian and Alaska Native population in the ZCTA living more than 10 miles from a SNAP-authorized retailer by straight-line distance, based on the 2020 Census and 2020–2024 ACS. | not profiled | not profiled | — | nullable |
| `straight_line_other_and_multiple_races_share_beyond_10_miles` | FLOAT64 | This is the share of residents of other or multiple races in the ZCTA living more than 10 miles from a SNAP-authorized retailer, measured using straight-line distance and 2020 Census and 2020–2024 ACS data. | not profiled | not profiled | — | nullable |
| `straight_line_hispanic_population_share_beyond_10_miles` | FLOAT64 | This is the share of the Hispanic population living more than 10 miles in straight-line distance from a SNAP retailer. | not profiled | not profiled | — | nullable |
| `straight_line_households_without_vehicle_share_beyond_10_miles` | FLOAT64 | This is the share of households without a vehicle living more than 10 miles in straight-line distance from a SNAP retailer. | not profiled | not profiled | — | nullable |
| `straight_line_snap_benefit_population_beyond_10_miles_share` | FLOAT64 | It is the share of the zip-area population receiving SNAP benefits who live more than 10 miles from a SNAP-authorized retailer in the 2025 access map. | not profiled | not profiled | — | nullable |
| `straight_line_veteran_population_beyond_10_miles_share` | FLOAT64 | This is the share of the veteran population living more than 10 miles from a SNAP-authorized retailer by straight-line distance, based on the 2020 tract data. | not profiled | not profiled | — | nullable |
| `straight_line_low_access_population_beyond_20_miles_share` | FLOAT64 | It is the share of the zip-area population living more than 20 miles from a SNAP-authorized retailer in the 2025 access map. | not profiled | not profiled | — | nullable |
| `straight_line_low_income_population_beyond_20_miles_share` | FLOAT64 | The share of the population represented by low-income people living more than 20 miles from a SNAP retailer by straight-line distance. | not profiled | not profiled | — | nullable |
| `straight_line_low_access_children_beyond_20_miles_share` | FLOAT64 | The share of the population represented by children living more than 20 miles from a SNAP retailer by straight-line distance. | not profiled | not profiled | — | nullable |
| `straight_line_senior_population_beyond_20_miles_share` | FLOAT64 | It is the share of the zip-area population who are seniors living more than 20 miles from a SNAP-authorized retailer in the 2025 access map. | not profiled | not profiled | — | nullable |
| `straight_line_white_population_beyond_20_miles_share` | FLOAT64 | This is the share of the white population living more than 20 miles from a SNAP-authorized retailer by straight-line distance, based on the 2020 tract data. | not profiled | not profiled | — | nullable |
| `straight_line_black_population_share_beyond_20_miles` | FLOAT64 | The share of the Black population in the ZCTA living more than 20 miles from a SNAP-authorized retailer by straight-line distance, based on the 2020 Census and 2020–2024 ACS. | not profiled | not profiled | — | nullable |
| `straight_line_asian_population_share_beyond_20_miles` | FLOAT64 | The share of the Asian population in the ZCTA living more than 20 miles from a SNAP-authorized retailer by straight-line distance, based on the 2020 Census and 2020–2024 ACS. | not profiled | not profiled | — | nullable |
| `straight_line_native_hawaiian_pacific_islander_share_beyond_20_miles` | FLOAT64 | This is the share of Native Hawaiian and Pacific Islander residents in the ZCTA living more than 20 miles from a SNAP-authorized retailer, measured using straight-line distance and 2020 Census and 2020–2024 ACS data. | not profiled | not profiled | — | nullable |
| `straight_line_american_indian_alaska_native_population_share_beyond_20_miles` | FLOAT64 | The share of the American Indian and Alaska Native population in the ZCTA living more than 20 miles from a SNAP-authorized retailer by straight-line distance, based on the 2020 Census and 2020–2024 ACS. | not profiled | not profiled | — | nullable |
| `straight_line_other_and_multiple_races_share_beyond_20_miles` | FLOAT64 | This is the share of residents of other or multiple races in the ZCTA living more than 20 miles from a SNAP-authorized retailer, measured using straight-line distance and 2020 Census and 2020–2024 ACS data. | not profiled | not profiled | — | nullable |
| `straight_line_hispanic_population_share_beyond_20_miles` | FLOAT64 | This is the share of the Hispanic population living more than 20 miles in straight-line distance from a SNAP retailer. | not profiled | not profiled | — | nullable |
| `straight_line_households_without_vehicle_share_beyond_20_miles` | FLOAT64 | This is the share of households without a vehicle living more than 20 miles in straight-line distance from a SNAP retailer. | not profiled | not profiled | — | nullable |
| `straight_line_snap_benefit_population_beyond_20_miles_share` | FLOAT64 | It is the share of the zip-area population receiving SNAP benefits who live more than 20 miles from a SNAP-authorized retailer in the 2025 access map. | not profiled | not profiled | — | nullable |
| `straight_line_veteran_population_beyond_20_miles_share` | FLOAT64 | This is the share of the veteran population living more than 20 miles from a SNAP-authorized retailer by straight-line distance, based on the 2020 tract data. | not profiled | not profiled | — | nullable |
| `group_quarters_percent` | FLOAT64 | This is the percentage of the area's population living in group quarters in the source census data. | not profiled | not profiled | — | nullable |
| `poverty_rate` | FLOAT64 | This is the share of the area’s population living below the poverty threshold. | not profiled | not profiled | — | nullable |
| `median_family_income` | FLOAT64 | This gives the median income of families in the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `tribal_area_tract_population_share` | FLOAT64 | Population-weighted average, over the census tracts in this ZIP area, of the Food Access Research Atlas tribal-area tract flag (the share of people living in tribal-area tracts). | not profiled | not profiled | — | nullable |
| `urban_population_share` | FLOAT64 | Measures the share of the population classified as urban. | not profiled | not profiled | — | nullable |
| `group_quarters_population_share` | FLOAT64 | This is the share of the population living in group quarters. | not profiled | not profiled | — | nullable |
| `low_income_tract_population_share` | FLOAT64 | This is the share of the ZCTA population living in low-income census tracts. | not profiled | not profiled | — | nullable |
| `driving_low_income_low_access_tract_population_share_beyond_1_and_10_miles` | FLOAT64 | The share of the population in low-income, low-access tracts beyond the 1-mile and 10-mile distance thresholds, measured using driving distance. | not profiled | not profiled | — | nullable |
| `driving_low_income_low_access_population_share_beyond_half_and_10_miles` | FLOAT64 | The share of the ZCTA population in low-income, low-access tracts living beyond half a mile in urban areas or 10 miles in rural areas from a SNAP retailer, measured by driving distance. | not profiled | not profiled | — | nullable |
| `driving_low_income_low_access_population_share_beyond_1_and_20_miles` | FLOAT64 | The share of the ZCTA population in low-income, low-access tracts living beyond 1 mile in urban areas or 20 miles in rural areas from a SNAP retailer, measured by driving distance. | not profiled | not profiled | — | nullable |
| `driving_low_income_vehicle_access_tract_population_share` | FLOAT64 | The share of ZIP-area residents in low-income census tracts flagged for low access under the vehicle-access rule by driving distance. | not profiled | not profiled | — | nullable |
| `driving_households_without_vehicle_population_share` | FLOAT64 | This is the share of the zip-area population associated with households without a vehicle in the driving-distance food-access data. | not profiled | not profiled | — | nullable |
| `driving_population_beyond_1_and_10_miles_share` | FLOAT64 | This is the share of the zip-area population living beyond the combined 1-mile and 10-mile low-access thresholds for SNAP retailers, measured by driving distance. | not profiled | not profiled | — | nullable |
| `driving_tract_population_share_beyond_half_a_mile_or_10_miles` | FLOAT64 | The share of ZIP-area residents in census tracts flagged for low access using half a mile in urban areas or 10 miles in rural areas by driving distance. | not profiled | not profiled | — | nullable |
| `driving_population_beyond_1_and_20_miles_share` | FLOAT64 | This is the share of the zip-area population living beyond the combined 1-mile and 20-mile low-access thresholds for SNAP retailers, measured by driving distance. | not profiled | not profiled | — | nullable |
| `driving_low_access_tract_population_share_beyond_half_a_mile` | FLOAT64 | The share of ZIP-area residents in census tracts flagged for low access using a half-mile threshold to a retailer that accepts SNAP benefits by driving distance. | not profiled | not profiled | — | nullable |
| `driving_low_access_tract_population_share_beyond_1_mile` | FLOAT64 | This is the share of the zip-area population in tracts classified as low access because they are more than 1 mile by driving distance from a SNAP retailer in the 2025 map. | not profiled | not profiled | — | nullable |
| `driving_low_access_tract_population_share_beyond_10_miles` | FLOAT64 | This is the share of the zip-area population in tracts classified as low access because they are more than 10 miles by driving distance from a SNAP retailer in the 2025 map. | not profiled | not profiled | — | nullable |
| `driving_low_access_tract_population_share_beyond_20_miles` | FLOAT64 | The share of the population in low-access tracts located beyond 20 miles from a SNAP-authorized retailer, measured using driving distance. | not profiled | not profiled | — | nullable |
| `driving_vehicle_access_tract_population_share_beyond_20_miles` | FLOAT64 | The share of ZIP-area residents in census tracts flagged under the vehicle-access rule that includes a 20-mile threshold by driving distance. | not profiled | not profiled | — | nullable |
| `straight_line_low_income_low_access_population_share_1_and_10_miles` | FLOAT64 | The share of the zip-area population living in low-income, low-access tracts using the 1-mile and 10-mile thresholds for straight-line distance. | not profiled | not profiled | — | nullable |
| `straight_line_low_income_low_access_share_half_and_10_miles` | FLOAT64 | The share of the zip-area population living in low-income, low-access tracts using the half-mile and 10-mile thresholds for straight-line distance. | not profiled | not profiled | — | nullable |
| `straight_line_low_income_low_access_population_share_1_and_20_miles` | FLOAT64 | The share of the zip-area population living in low-income, low-access tracts using the 1-mile and 20-mile thresholds for straight-line distance. | not profiled | not profiled | — | nullable |
| `straight_line_low_income_vehicle_access_tract_population_share` | FLOAT64 | The share of ZIP-area residents in low-income census tracts flagged for low access under the vehicle-access rule by straight-line distance. | not profiled | not profiled | — | nullable |
| `straight_line_households_without_vehicle_population_share` | FLOAT64 | This is the share of the population associated with households without a vehicle, using straight-line distance data. | not profiled | not profiled | — | nullable |
| `straight_line_low_access_population_beyond_1_and_10_miles_share` | FLOAT64 | This is the population share classified as having low access to a SNAP retailer under the 1-mile and 10-mile distance criteria, using straight-line distance. | not profiled | not profiled | — | nullable |
| `straight_line_tract_population_share_beyond_half_a_mile_or_10_miles` | FLOAT64 | The share of ZIP-area residents in census tracts flagged for low access using half a mile in urban areas or 10 miles in rural areas by straight-line distance. | not profiled | not profiled | — | nullable |
| `straight_line_low_access_population_beyond_1_and_20_miles_share` | FLOAT64 | This is the population share classified as having low access to a SNAP retailer under the 1-mile and 20-mile distance criteria, using straight-line distance. | not profiled | not profiled | — | nullable |
| `straight_line_low_access_tract_population_share_within_half_mile` | FLOAT64 | For each ZCTA, this is the share of residents living in tracts classified as low access under the half-mile straight-line distance threshold. | not profiled | not profiled | — | nullable |
| `straight_line_low_access_tract_population_beyond_1_mile_share` | FLOAT64 | This is the share of the mapped population in low-access tracts more than 1 mile from a SNAP-authorized retailer by straight-line distance, based on the 2020 tract data. | not profiled | not profiled | — | nullable |
| `straight_line_low_access_tract_population_beyond_10_miles_share` | FLOAT64 | This is the share of the mapped population in low-access tracts more than 10 miles from a SNAP-authorized retailer by straight-line distance, based on the 2020 tract data. | not profiled | not profiled | — | nullable |
| `straight_line_low_access_tract_population_beyond_20_miles_share` | FLOAT64 | This is the share of the mapped population in low-access tracts more than 20 miles from a SNAP-authorized retailer by straight-line distance, based on the 2020 tract data. | not profiled | not profiled | — | nullable |
| `straight_line_vehicle_access_tract_population_share_beyond_20_miles` | FLOAT64 | The share of ZIP-area residents in census tracts flagged under the vehicle-access rule that includes a 20-mile threshold by straight-line distance. | not profiled | not profiled | — | nullable |
| `food_access_research_atlas_release` | STRING | This identifies the release of the Food Access Research Atlas data used for the record. | not profiled | not profiled | — | nullable |
| `weighting` | STRING | Weighting | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false): a copy-only table; the runner never writes it and the migrated v1 table is not replaced.
- The tract column `tractlowi` looks wrong in the source: it adds up to 70.8 percent of people, but low income should be about 30 percent. The low-income counts and shares built from it are suspect. The flags, `lowincometracts`, and the low-access counts look normal.
- This map counts every SNAP-authorized store (dollar stores, pharmacies too), so low access is much rarer than in the classic atlas. It does not compare with published food-desert figures.
- Tracts are split over ZCTAs by land area, and `medianfamilyincome` is an average of tract medians, not a true median.
- No Puerto Rico rows; 57 tracts (88 people) have no ZCTA.
- The old scratch table was loaded with an explicit expiry of 2027-05-31 00:00 UTC. Whether the migrated copy in campaign_raw kept it was not checked here (no table metadata was read). Project rules say none of our tables expires; check the copy's expiry before relying on it.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `zip_code_tabulation_area_5_id` | syn_zip_code_tab_1 | syn_zip_code_tab_2 | syn_zip_code_tab_3 |
| `tract_count` | 1 | 3 | 0 |
| `population_2020` | 12.48 | 3.97 | 0.0 |
| `occupied_housing_units_2020` | 12.48 | 3.97 | 0.0 |
| `group_quarters_count` | 12.48 | 3.97 | 0.0 |
| `census_tract_low_income_population` | 12.48 | 3.97 | 0.0 |
| `census_tract_child_population` | 12.48 | 3.97 | 0.0 |
| `census_tract_senior_population` | 12.48 | 3.97 | 0.0 |
| `census_tract_white_population` | 12.48 | 3.97 | 0.0 |
| `census_tract_black_population` | 12.48 | 3.97 | 0.0 |
| `census_tract_asian_population` | 12.48 | 3.97 | 0.0 |
| `census_tract_native_hawaiian_and_pacific_islander_population` | 12.48 | 3.97 | 0.0 |
| `census_tract_american_indian_and_alaska_native_population` | 12.48 | 3.97 | 0.0 |
| `census_tract_other_and_multiple_races_population` | 12.48 | 3.97 | 0.0 |
| `census_tract_hispanic_population` | 12.48 | 3.97 | 0.0 |
| `census_tract_households_without_vehicle` | 12.48 | 3.97 | 0.0 |
| `census_tract_snap_households` | 12.48 | 3.97 | 0.0 |
| `census_tract_veteran_population` | 12.48 | 3.97 | 0.0 |
| `driving_low_access_population_beyond_1_or_10_miles` | 12.48 | 3.97 | 0.0 |
| `driving_low_access_population_beyond_half_or_10_miles` | 12.48 | 3.97 | 0.0 |
| `driving_low_access_population_beyond_1_or_20_miles` | 12.48 | 3.97 | 0.0 |
| `driving_low_income_population_beyond_1_mile_or_10_miles` | 12.48 | 3.97 | 0.0 |
| `driving_low_income_population_beyond_half_mile_or_10_miles` | 12.48 | 3.97 | 0.0 |
| `driving_low_income_population_beyond_1_mile_or_20_miles` | 12.48 | 3.97 | 0.0 |
| `driving_distance_low_access_population_beyond_half_mile` | 12.48 | 3.97 | 0.0 |
| `driving_low_income_population_beyond_half_a_mile` | 12.48 | 3.97 | 0.0 |
| `driving_child_population_beyond_half_a_mile` | 12.48 | 3.97 | 0.0 |
| `driving_distance_low_access_senior_population_beyond_half_mile` | 12.48 | 3.97 | 0.0 |
| `driving_distance_low_access_white_population_within_half_mile` | 12.48 | 3.97 | 0.0 |
| `driving_black_population_beyond_half_a_mile` | 12.48 | 3.97 | 0.0 |
| `driving_low_access_asian_within_half_mile_population` | 12.48 | 3.97 | 0.0 |
| `driving_native_hawaiian_pacific_islander_beyond_half_a_mile` | 12.48 | 3.97 | 0.0 |
| `driving_low_access_american_indian_alaska_native_within_half_mile_population` | 12.48 | 3.97 | 0.0 |
| `driving_other_and_multiple_races_beyond_half_a_mile` | 12.48 | 3.97 | 0.0 |
| `driving_hispanic_population_beyond_half_a_mile` | 12.48 | 3.97 | 0.0 |
| `driving_households_without_vehicle_beyond_half_a_mile` | 12.48 | 3.97 | 0.0 |
| `driving_food_benefit_households_beyond_half_a_mile` | 12.48 | 3.97 | 0.0 |
| `driving_veteran_population_beyond_half_a_mile` | 12.48 | 3.97 | 0.0 |
| `driving_low_access_population_beyond_1_mile` | 12.48 | 3.97 | 0.0 |
| `driving_low_income_population_beyond_1_mile` | 12.48 | 3.97 | 0.0 |
| `driving_kids_population_beyond_1_mile` | 12.48 | 3.97 | 0.0 |
| `driving_senior_population_beyond_1_mile` | 12.48 | 3.97 | 0.0 |
| `driving_low_access_white_population_beyond_1_mile` | 12.48 | 3.97 | 0.0 |
| `driving_black_population_beyond_1_mile` | 12.48 | 3.97 | 0.0 |
| `driving_asian_population_beyond_1_mile` | 12.48 | 3.97 | 0.0 |
| `driving_native_hawaiian_and_pacific_islander_population_beyond_1_mile` | 12.48 | 3.97 | 0.0 |
| `driving_american_indian_and_alaska_native_population_beyond_1_mile` | 12.48 | 3.97 | 0.0 |
| `driving_low_access_other_and_multiple_races_population_beyond_1_mile` | 12.48 | 3.97 | 0.0 |
| `driving_hispanic_population_beyond_1_mile` | 12.48 | 3.97 | 0.0 |
| `driving_households_without_vehicle_beyond_1_mile` | 12.48 | 3.97 | 0.0 |
| `driving_snap_benefit_recipient_population_beyond_1_mile` | 12.48 | 3.97 | 0.0 |
| `driving_low_access_veteran_population_beyond_1_mile` | 12.48 | 3.97 | 0.0 |
| `driving_low_access_population_beyond_10_miles` | 12.48 | 3.97 | 0.0 |
| `driving_low_income_population_beyond_10_miles` | 12.48 | 3.97 | 0.0 |
| `driving_kids_population_beyond_10_miles` | 12.48 | 3.97 | 0.0 |
| `driving_senior_population_beyond_10_miles` | 12.48 | 3.97 | 0.0 |
| `driving_low_access_white_population_beyond_10_miles` | 12.48 | 3.97 | 0.0 |
| `driving_black_population_beyond_10_miles` | 12.48 | 3.97 | 0.0 |
| `driving_asian_population_beyond_10_miles` | 12.48 | 3.97 | 0.0 |
| `driving_native_hawaiian_and_pacific_islander_population_beyond_10_miles` | 12.48 | 3.97 | 0.0 |
| `driving_american_indian_and_alaska_native_population_beyond_10_miles` | 12.48 | 3.97 | 0.0 |
| `driving_low_access_other_and_multiple_races_population_beyond_10_miles` | 12.48 | 3.97 | 0.0 |
| `driving_hispanic_population_beyond_10_miles` | 12.48 | 3.97 | 0.0 |
| `driving_households_without_vehicle_beyond_10_miles` | 12.48 | 3.97 | 0.0 |
| `driving_snap_benefit_recipient_population_beyond_10_miles` | 12.48 | 3.97 | 0.0 |
| `driving_low_access_veteran_population_beyond_10_miles` | 12.48 | 3.97 | 0.0 |
| `driving_low_access_population_beyond_20_miles` | 12.48 | 3.97 | 0.0 |
| `driving_low_income_population_beyond_20_miles` | 12.48 | 3.97 | 0.0 |
| `driving_children_population_beyond_20_miles` | 12.48 | 3.97 | 0.0 |
| `driving_senior_population_beyond_20_miles` | 12.48 | 3.97 | 0.0 |
| `driving_low_access_white_population_beyond_20_miles` | 12.48 | 3.97 | 0.0 |
| `driving_black_population_beyond_20_miles` | 12.48 | 3.97 | 0.0 |
| `driving_asian_population_beyond_20_miles` | 12.48 | 3.97 | 0.0 |
| `driving_native_hawaiian_and_pacific_islander_population_beyond_20_miles` | 12.48 | 3.97 | 0.0 |
| `driving_american_indian_and_alaska_native_population_beyond_20_miles` | 12.48 | 3.97 | 0.0 |
| `driving_low_access_other_and_multiple_races_population_beyond_20_miles` | 12.48 | 3.97 | 0.0 |
| `driving_hispanic_population_beyond_20_miles` | 12.48 | 3.97 | 0.0 |
| `driving_households_without_vehicle_beyond_20_miles` | 12.48 | 3.97 | 0.0 |
| `driving_snap_benefit_recipient_population_beyond_20_miles` | 12.48 | 3.97 | 0.0 |
| `driving_low_access_veteran_population_beyond_20_miles` | 12.48 | 3.97 | 0.0 |
| `straight_line_low_access_population_beyond_1_or_10_miles` | 12.48 | 3.97 | 0.0 |
| `straight_line_low_access_population_beyond_half_or_10_miles` | 12.48 | 3.97 | 0.0 |
| `straight_line_low_access_population_beyond_1_or_20_miles` | 12.48 | 3.97 | 0.0 |
| `straight_line_low_income_population_beyond_1_mile_or_10_miles` | 12.48 | 3.97 | 0.0 |
| `straight_line_low_income_population_beyond_half_a_mile_or_10_miles` | 12.48 | 3.97 | 0.0 |
| `straight_line_low_income_population_beyond_1_mile_or_20_miles` | 12.48 | 3.97 | 0.0 |
| `straight_line_low_access_population_within_half_mile` | 12.48 | 3.97 | 0.0 |
| `straight_line_low_access_low_income_population_over_half_mile` | 12.48 | 3.97 | 0.0 |
| `straight_line_low_access_children_within_half_mile` | 12.48 | 3.97 | 0.0 |
| `straight_line_low_access_seniors_count_within_half_mile` | 12.48 | 3.97 | 0.0 |
| `straight_line_white_population_beyond_half_a_mile` | 12.48 | 3.97 | 0.0 |
| `straight_line_black_population_beyond_half_a_mile` | 12.48 | 3.97 | 0.0 |
| `straight_line_asian_population_beyond_half_a_mile` | 12.48 | 3.97 | 0.0 |
| `straight_line_native_hawaiian_and_pacific_islander_low_access_population_over_half_mile` | 12.48 | 3.97 | 0.0 |
| `straight_line_low_access_american_indian_alaska_native_half_mile` | 12.48 | 3.97 | 0.0 |
| `straight_line_low_access_other_multiple_races_within_half_mile` | 12.48 | 3.97 | 0.0 |
| `straight_line_low_access_hispanic_within_half_mile` | 12.48 | 3.97 | 0.0 |
| `straight_line_low_access_no_vehicle_households_within_half_mile` | 12.48 | 3.97 | 0.0 |
| `straight_line_low_access_snap_population_count_within_half_mile` | 12.48 | 3.97 | 0.0 |
| `straight_line_veteran_population_beyond_half_a_mile` | 12.48 | 3.97 | 0.0 |
| `straight_line_low_access_population_beyond_1_mile` | 12.48 | 3.97 | 0.0 |
| `straight_line_low_income_population_beyond_1_mile` | 12.48 | 3.97 | 0.0 |
| `straight_line_children_population_count_beyond_1_mile` | 12.48 | 3.97 | 0.0 |
| `straight_line_senior_population_beyond_1_mile` | 12.48 | 3.97 | 0.0 |
| `straight_line_white_population_beyond_1_mile` | 12.48 | 3.97 | 0.0 |
| `straight_line_black_population_beyond_1_mile` | 12.48 | 3.97 | 0.0 |
| `straight_line_asian_population_beyond_1_mile` | 12.48 | 3.97 | 0.0 |
| `straight_line_native_hawaiian_and_pacific_islander_population_beyond_1_mile` | 12.48 | 3.97 | 0.0 |
| `straight_line_american_indian_alaska_native_population_beyond_1_mile` | 12.48 | 3.97 | 0.0 |
| `straight_line_other_and_multiple_races_population_beyond_1_mile` | 12.48 | 3.97 | 0.0 |
| `straight_line_hispanic_population_count_beyond_1_mile` | 12.48 | 3.97 | 0.0 |
| `straight_line_households_without_vehicle_count_beyond_1_mile` | 12.48 | 3.97 | 0.0 |
| `straight_line_snap_benefit_population_beyond_1_mile` | 12.48 | 3.97 | 0.0 |
| `straight_line_veteran_population_beyond_1_mile` | 12.48 | 3.97 | 0.0 |
| `straight_line_low_access_population_beyond_10_miles` | 12.48 | 3.97 | 0.0 |
| `straight_line_low_income_population_beyond_10_miles` | 12.48 | 3.97 | 0.0 |
| `straight_line_low_access_children_beyond_10_miles` | 12.48 | 3.97 | 0.0 |
| `straight_line_senior_population_beyond_10_miles` | 12.48 | 3.97 | 0.0 |
| `straight_line_white_population_beyond_10_miles` | 12.48 | 3.97 | 0.0 |
| `straight_line_black_population_beyond_10_miles` | 12.48 | 3.97 | 0.0 |
| `straight_line_asian_population_beyond_10_miles` | 12.48 | 3.97 | 0.0 |
| `straight_line_native_hawaiian_and_pacific_islander_population_beyond_10_miles` | 12.48 | 3.97 | 0.0 |
| `straight_line_american_indian_alaska_native_population_beyond_10_miles` | 12.48 | 3.97 | 0.0 |
| `straight_line_other_and_multiple_races_population_beyond_10_miles` | 12.48 | 3.97 | 0.0 |
| `straight_line_hispanic_population_count_beyond_10_miles` | 12.48 | 3.97 | 0.0 |
| `straight_line_households_without_vehicle_count_beyond_10_miles` | 12.48 | 3.97 | 0.0 |
| `straight_line_snap_benefit_population_beyond_10_miles` | 12.48 | 3.97 | 0.0 |
| `straight_line_veteran_population_beyond_10_miles` | 12.48 | 3.97 | 0.0 |
| `straight_line_low_access_population_beyond_20_miles` | 12.48 | 3.97 | 0.0 |
| `straight_line_low_income_population_beyond_20_miles` | 12.48 | 3.97 | 0.0 |
| `straight_line_low_access_children_beyond_20_miles` | 12.48 | 3.97 | 0.0 |
| `straight_line_senior_population_beyond_20_miles` | 12.48 | 3.97 | 0.0 |
| `straight_line_white_population_beyond_20_miles` | 12.48 | 3.97 | 0.0 |
| `straight_line_black_population_beyond_20_miles` | 12.48 | 3.97 | 0.0 |
| `straight_line_asian_population_beyond_20_miles` | 12.48 | 3.97 | 0.0 |
| `straight_line_native_hawaiian_pacific_islander_population_beyond_20_miles` | 12.48 | 3.97 | 0.0 |
| `straight_line_american_indian_alaska_native_population_beyond_20_miles` | 12.48 | 3.97 | 0.0 |
| `straight_line_other_and_multiple_races_population_beyond_20_miles` | 12.48 | 3.97 | 0.0 |
| `straight_line_hispanic_population_count_beyond_20_miles` | 12.48 | 3.97 | 0.0 |
| `straight_line_households_without_vehicle_count_beyond_20_miles` | 12.48 | 3.97 | 0.0 |
| `straight_line_snap_benefit_population_beyond_20_miles` | 12.48 | 3.97 | 0.0 |
| `straight_line_veteran_population_beyond_20_miles` | 12.48 | 3.97 | 0.0 |
| `driving_distance_low_access_population_share_beyond_half_mile` | 12.48 | 3.97 | 0.0 |
| `driving_low_income_population_share_beyond_half_a_mile` | 12.48 | 3.97 | 0.0 |
| `driving_child_population_share_beyond_half_a_mile` | 12.48 | 3.97 | 0.0 |
| `driving_distance_low_access_senior_population_share_beyond_half_mile` | 12.48 | 3.97 | 0.0 |
| `driving_distance_low_access_white_share_within_half_mile` | 12.48 | 3.97 | 0.0 |
| `driving_black_population_share_beyond_half_a_mile` | 12.48 | 3.97 | 0.0 |
| `driving_low_access_asian_within_half_mile_population_share` | 12.48 | 3.97 | 0.0 |
| `driving_native_hawaiian_pacific_islander_share_beyond_half_a_mile` | 12.48 | 3.97 | 0.0 |
| `driving_low_access_american_indian_alaska_native_within_half_mile_population_share` | 12.48 | 3.97 | 0.0 |
| `driving_other_and_multiple_races_share_beyond_half_a_mile` | 12.48 | 3.97 | 0.0 |
| `driving_hispanic_population_share_beyond_half_a_mile` | 12.48 | 3.97 | 0.0 |
| `driving_households_without_vehicle_share_beyond_half_a_mile` | 12.48 | 3.97 | 0.0 |
| `driving_food_benefit_households_share_beyond_half_a_mile` | 12.48 | 3.97 | 0.0 |
| `driving_veteran_population_share_beyond_half_a_mile` | 12.48 | 3.97 | 0.0 |
| `driving_low_access_population_beyond_1_mile_share` | 12.48 | 3.97 | 0.0 |
| `driving_low_income_population_share_beyond_1_mile` | 12.48 | 3.97 | 0.0 |
| `driving_kids_population_beyond_1_mile_share` | 12.48 | 3.97 | 0.0 |
| `driving_senior_population_share_beyond_1_mile` | 12.48 | 3.97 | 0.0 |
| `driving_low_access_white_population_share_beyond_1_mile` | 12.48 | 3.97 | 0.0 |
| `driving_black_population_beyond_1_mile_share` | 12.48 | 3.97 | 0.0 |
| `driving_asian_population_beyond_1_mile_share` | 12.48 | 3.97 | 0.0 |
| `driving_native_hawaiian_and_pacific_islander_population_share_beyond_1_mile` | 12.48 | 3.97 | 0.0 |
| `driving_american_indian_and_alaska_native_population_beyond_1_mile_share` | 12.48 | 3.97 | 0.0 |
| `driving_low_access_other_and_multiple_races_population_beyond_1_mile_share` | 12.48 | 3.97 | 0.0 |
| `driving_hispanic_population_beyond_1_mile_share` | 12.48 | 3.97 | 0.0 |
| `driving_households_without_vehicle_beyond_1_mile_share` | 12.48 | 3.97 | 0.0 |
| `driving_snap_benefit_recipient_population_share_beyond_1_mile` | 12.48 | 3.97 | 0.0 |
| `driving_low_access_veteran_population_share_beyond_1_mile` | 12.48 | 3.97 | 0.0 |
| `driving_low_access_population_beyond_10_miles_share` | 12.48 | 3.97 | 0.0 |
| `driving_low_income_population_share_beyond_10_miles` | 12.48 | 3.97 | 0.0 |
| `driving_kids_population_beyond_10_miles_share` | 12.48 | 3.97 | 0.0 |
| `driving_senior_population_share_beyond_10_miles` | 12.48 | 3.97 | 0.0 |
| `driving_low_access_white_population_share_beyond_10_miles` | 12.48 | 3.97 | 0.0 |
| `driving_black_population_beyond_10_miles_share` | 12.48 | 3.97 | 0.0 |
| `driving_asian_population_beyond_10_miles_share` | 12.48 | 3.97 | 0.0 |
| `driving_native_hawaiian_and_pacific_islander_population_share_beyond_10_miles` | 12.48 | 3.97 | 0.0 |
| `driving_american_indian_and_alaska_native_population_beyond_10_miles_share` | 12.48 | 3.97 | 0.0 |
| `driving_low_access_other_and_multiple_races_population_beyond_10_miles_share` | 12.48 | 3.97 | 0.0 |
| `driving_hispanic_population_beyond_10_miles_share` | 12.48 | 3.97 | 0.0 |
| `driving_households_without_vehicle_beyond_10_miles_share` | 12.48 | 3.97 | 0.0 |
| `driving_snap_benefit_recipient_population_share_beyond_10_miles` | 12.48 | 3.97 | 0.0 |
| `driving_low_access_veteran_population_share_beyond_10_miles` | 12.48 | 3.97 | 0.0 |
| `driving_low_access_population_beyond_20_miles_share` | 12.48 | 3.97 | 0.0 |
| `driving_low_income_population_share_beyond_20_miles` | 12.48 | 3.97 | 0.0 |
| `driving_children_population_share_beyond_20_miles` | 12.48 | 3.97 | 0.0 |
| `driving_senior_population_share_beyond_20_miles` | 12.48 | 3.97 | 0.0 |
| `driving_low_access_white_population_share_beyond_20_miles` | 12.48 | 3.97 | 0.0 |
| `driving_black_population_beyond_20_miles_share` | 12.48 | 3.97 | 0.0 |
| `driving_asian_population_beyond_20_miles_share` | 12.48 | 3.97 | 0.0 |
| `driving_low_access_native_hawaiian_and_pacific_islander_population_beyond_20_miles_share` | 12.48 | 3.97 | 0.0 |
| `driving_american_indian_and_alaska_native_population_beyond_20_miles_share` | 12.48 | 3.97 | 0.0 |
| `driving_low_access_other_and_multiple_races_population_beyond_20_miles_share` | 12.48 | 3.97 | 0.0 |
| `driving_hispanic_population_beyond_20_miles_share` | 12.48 | 3.97 | 0.0 |
| `driving_households_without_vehicle_beyond_20_miles_share` | 12.48 | 3.97 | 0.0 |
| `driving_snap_benefit_recipient_population_share_beyond_20_miles` | 12.48 | 3.97 | 0.0 |
| `driving_low_access_veteran_population_share_beyond_20_miles` | 12.48 | 3.97 | 0.0 |
| `straight_line_low_access_population_within_half_mile_share` | 12.48 | 3.97 | 0.0 |
| `straight_line_low_access_low_income_population_share_over_half_mile` | 12.48 | 3.97 | 0.0 |
| `straight_line_low_access_children_within_half_mile_share` | 12.48 | 3.97 | 0.0 |
| `straight_line_low_access_seniors_share_within_half_mile` | 12.48 | 3.97 | 0.0 |
| `straight_line_white_population_share_beyond_half_a_mile` | 12.48 | 3.97 | 0.0 |
| `straight_line_black_population_share_beyond_half_a_mile` | 12.48 | 3.97 | 0.0 |
| `straight_line_asian_population_share_beyond_half_a_mile` | 12.48 | 3.97 | 0.0 |
| `straight_line_native_hawaiian_and_pacific_islander_low_access_population_share_over_half_mile` | 12.48 | 3.97 | 0.0 |
| `straight_line_low_access_american_indian_alaska_native_half_mile_share` | 12.48 | 3.97 | 0.0 |
| `straight_line_low_access_other_multiple_races_within_half_mile_share` | 12.48 | 3.97 | 0.0 |
| `straight_line_low_access_hispanic_within_half_mile_share` | 12.48 | 3.97 | 0.0 |
| `straight_line_low_access_no_vehicle_households_within_half_mile_share` | 12.48 | 3.97 | 0.0 |
| `straight_line_low_access_snap_population_share_within_half_mile` | 12.48 | 3.97 | 0.0 |
| `straight_line_veteran_population_share_beyond_half_a_mile` | 12.48 | 3.97 | 0.0 |
| `straight_line_low_access_population_beyond_1_mile_share` | 12.48 | 3.97 | 0.0 |
| `straight_line_low_income_population_beyond_1_mile_share` | 12.48 | 3.97 | 0.0 |
| `straight_line_low_access_children_beyond_1_mile_share` | 12.48 | 3.97 | 0.0 |
| `straight_line_senior_population_beyond_1_mile_share` | 12.48 | 3.97 | 0.0 |
| `straight_line_white_population_beyond_1_mile_share` | 12.48 | 3.97 | 0.0 |
| `straight_line_black_population_share_beyond_1_mile` | 12.48 | 3.97 | 0.0 |
| `straight_line_asian_population_share_beyond_1_mile` | 12.48 | 3.97 | 0.0 |
| `straight_line_native_hawaiian_pacific_islander_share_beyond_1_mile` | 12.48 | 3.97 | 0.0 |
| `straight_line_american_indian_alaska_native_population_share_beyond_1_mile` | 12.48 | 3.97 | 0.0 |
| `straight_line_other_and_multiple_races_share_beyond_1_mile` | 12.48 | 3.97 | 0.0 |
| `straight_line_hispanic_population_share_beyond_1_mile` | 12.48 | 3.97 | 0.0 |
| `straight_line_households_without_vehicle_share_beyond_1_mile` | 12.48 | 3.97 | 0.0 |
| `straight_line_snap_benefit_population_beyond_1_mile_share` | 12.48 | 3.97 | 0.0 |
| `straight_line_veteran_population_beyond_1_mile_share` | 12.48 | 3.97 | 0.0 |
| `straight_line_low_access_population_share_beyond_10_miles` | 12.48 | 3.97 | 0.0 |
| `straight_line_low_income_population_beyond_10_miles_share` | 12.48 | 3.97 | 0.0 |
| `straight_line_low_access_children_beyond_10_miles_share` | 12.48 | 3.97 | 0.0 |
| `straight_line_senior_population_beyond_10_miles_share` | 12.48 | 3.97 | 0.0 |
| `straight_line_white_population_beyond_10_miles_share` | 12.48 | 3.97 | 0.0 |
| `straight_line_black_population_share_beyond_10_miles` | 12.48 | 3.97 | 0.0 |
| `straight_line_asian_population_share_beyond_10_miles` | 12.48 | 3.97 | 0.0 |
| `straight_line_native_hawaiian_pacific_islander_share_beyond_10_miles` | 12.48 | 3.97 | 0.0 |
| `straight_line_american_indian_alaska_native_population_share_beyond_10_miles` | 12.48 | 3.97 | 0.0 |
| `straight_line_other_and_multiple_races_share_beyond_10_miles` | 12.48 | 3.97 | 0.0 |
| `straight_line_hispanic_population_share_beyond_10_miles` | 12.48 | 3.97 | 0.0 |
| `straight_line_households_without_vehicle_share_beyond_10_miles` | 12.48 | 3.97 | 0.0 |
| `straight_line_snap_benefit_population_beyond_10_miles_share` | 12.48 | 3.97 | 0.0 |
| `straight_line_veteran_population_beyond_10_miles_share` | 12.48 | 3.97 | 0.0 |
| `straight_line_low_access_population_beyond_20_miles_share` | 12.48 | 3.97 | 0.0 |
| `straight_line_low_income_population_beyond_20_miles_share` | 12.48 | 3.97 | 0.0 |
| `straight_line_low_access_children_beyond_20_miles_share` | 12.48 | 3.97 | 0.0 |
| `straight_line_senior_population_beyond_20_miles_share` | 12.48 | 3.97 | 0.0 |
| `straight_line_white_population_beyond_20_miles_share` | 12.48 | 3.97 | 0.0 |
| `straight_line_black_population_share_beyond_20_miles` | 12.48 | 3.97 | 0.0 |
| `straight_line_asian_population_share_beyond_20_miles` | 12.48 | 3.97 | 0.0 |
| `straight_line_native_hawaiian_pacific_islander_share_beyond_20_miles` | 12.48 | 3.97 | 0.0 |
| `straight_line_american_indian_alaska_native_population_share_beyond_20_miles` | 12.48 | 3.97 | 0.0 |
| `straight_line_other_and_multiple_races_share_beyond_20_miles` | 12.48 | 3.97 | 0.0 |
| `straight_line_hispanic_population_share_beyond_20_miles` | 12.48 | 3.97 | 0.0 |
| `straight_line_households_without_vehicle_share_beyond_20_miles` | 12.48 | 3.97 | 0.0 |
| `straight_line_snap_benefit_population_beyond_20_miles_share` | 12.48 | 3.97 | 0.0 |
| `straight_line_veteran_population_beyond_20_miles_share` | 12.48 | 3.97 | 0.0 |
| `group_quarters_percent` | 12.48 | 3.97 | 0.0 |
| `poverty_rate` | 12.48 | 3.97 | 0.0 |
| `median_family_income` | 12.48 | 3.97 | 0.0 |
| `tribal_area_tract_population_share` | 12.48 | 3.97 | 0.0 |
| `urban_population_share` | 12.48 | 3.97 | 0.0 |
| `group_quarters_population_share` | 12.48 | 3.97 | 0.0 |
| `low_income_tract_population_share` | 12.48 | 3.97 | 0.0 |
| `driving_low_income_low_access_tract_population_share_beyond_1_and_10_miles` | 12.48 | 3.97 | 0.0 |
| `driving_low_income_low_access_population_share_beyond_half_and_10_miles` | 12.48 | 3.97 | 0.0 |
| `driving_low_income_low_access_population_share_beyond_1_and_20_miles` | 12.48 | 3.97 | 0.0 |
| `driving_low_income_vehicle_access_tract_population_share` | 12.48 | 3.97 | 0.0 |
| `driving_households_without_vehicle_population_share` | 12.48 | 3.97 | 0.0 |
| `driving_population_beyond_1_and_10_miles_share` | 12.48 | 3.97 | 0.0 |
| `driving_tract_population_share_beyond_half_a_mile_or_10_miles` | 12.48 | 3.97 | 0.0 |
| `driving_population_beyond_1_and_20_miles_share` | 12.48 | 3.97 | 0.0 |
| `driving_low_access_tract_population_share_beyond_half_a_mile` | 12.48 | 3.97 | 0.0 |
| `driving_low_access_tract_population_share_beyond_1_mile` | 12.48 | 3.97 | 0.0 |
| `driving_low_access_tract_population_share_beyond_10_miles` | 12.48 | 3.97 | 0.0 |
| `driving_low_access_tract_population_share_beyond_20_miles` | 12.48 | 3.97 | 0.0 |
| `driving_vehicle_access_tract_population_share_beyond_20_miles` | 12.48 | 3.97 | 0.0 |
| `straight_line_low_income_low_access_population_share_1_and_10_miles` | 12.48 | 3.97 | 0.0 |
| `straight_line_low_income_low_access_share_half_and_10_miles` | 12.48 | 3.97 | 0.0 |
| `straight_line_low_income_low_access_population_share_1_and_20_miles` | 12.48 | 3.97 | 0.0 |
| `straight_line_low_income_vehicle_access_tract_population_share` | 12.48 | 3.97 | 0.0 |
| `straight_line_households_without_vehicle_population_share` | 12.48 | 3.97 | 0.0 |
| `straight_line_low_access_population_beyond_1_and_10_miles_share` | 12.48 | 3.97 | 0.0 |
| `straight_line_tract_population_share_beyond_half_a_mile_or_10_miles` | 12.48 | 3.97 | 0.0 |
| `straight_line_low_access_population_beyond_1_and_20_miles_share` | 12.48 | 3.97 | 0.0 |
| `straight_line_low_access_tract_population_share_within_half_mile` | 12.48 | 3.97 | 0.0 |
| `straight_line_low_access_tract_population_beyond_1_mile_share` | 12.48 | 3.97 | 0.0 |
| `straight_line_low_access_tract_population_beyond_10_miles_share` | 12.48 | 3.97 | 0.0 |
| `straight_line_low_access_tract_population_beyond_20_miles_share` | 12.48 | 3.97 | 0.0 |
| `straight_line_vehicle_access_tract_population_share_beyond_20_miles` | 12.48 | 3.97 | 0.0 |
| `food_access_research_atlas_release` | syn_food_access__1 | syn_food_access__2 | syn_food_access__3 |
| `weighting` | syn_weighting_1 | syn_weighting_2 | syn_weighting_3 |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
