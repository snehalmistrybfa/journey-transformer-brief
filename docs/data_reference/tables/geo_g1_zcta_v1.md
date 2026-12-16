# wmt-rev-cdi-prod.campaign_raw.geo_g1_zcta_v1

- **Logical names:** `geo_g1_zcta@1`
- **Layer/status:** raw / migrated_copy_only; BigQuery: **CLONE**.
- **What a row means:** The G1 area vector: one row for each ZIP area (ZCTA) with about 120 area facts (census, income, rural-urban, business counts, food access, hazard risk, unemployment, climate, store competition), built as of 2026-08-31.
- **Declared grain:** zip_code_tabulation_area_5_id. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2026-06-30 to 2026-06-30, one date only (distinct values of `max_date_used`). Gaps: not applicable (one date).
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 33,791 rows, 41.2 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/geo_g1_zcta/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2026-06-30 (column `max_date_used`) |
| Last date | 2026-06-30 |
| Cadence | one date only (distinct values of `max_date_used`) |
| Gaps | not applicable (one date) |
| Size of the date range | 1 distinct dates; about 33,800 rows; NULL dates in 0 rows |
| Other date columns | `as_of` runs 2026-08-31 to 2026-08-31 |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | aggregate query job 65774520-fec1-4957-9e45-5e580d46b519 |

## Lineage

BigQuery description: "G02 G1 static area vector per ZCTA: 16 PCA comps (g1_*) + scaled fields (z_*), fit on A-weighted ZCTAs, as_of 2026-08-31, column dates in cce_geo_g1_columns_v1; sensitive columns not included; GP P1"

- Upstream: [wmt-rev-cdi-prod.persona_labeling_scratch.cce_geo_g1_zcta_v1](cce_geo_g1_zcta_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `zip_code_tabulation_area_5_id` | STRING | The five-digit identifier for the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `state_fips` | STRING | State fips | not profiled | not profiled | — | nullable |
| `county_fips` | STRING | County fips | not profiled | not profiled | — | nullable |
| `training_customer_count` | INT64 | The number of training customers whose home ZIP code matched this ZIP area, used as its model weight. | not profiled | not profiled | — | nullable |
| `principal_component_1_score` | FLOAT64 | The ZIP area’s score on principal component 1 of the customer-weighted area model. | not profiled | not profiled | — | nullable |
| `principal_component_2_score` | FLOAT64 | The ZIP area’s score on principal component 2 of the customer-weighted area model. | not profiled | not profiled | — | nullable |
| `principal_component_3_score` | FLOAT64 | The ZIP area’s score on principal component 3 of the customer-weighted area model. | not profiled | not profiled | — | nullable |
| `principal_component_4_score` | FLOAT64 | The ZIP area’s score on principal component 4 of the customer-weighted area model. | not profiled | not profiled | — | nullable |
| `principal_component_5_score` | FLOAT64 | The ZIP area’s score on principal component 5 of the customer-weighted area model. | not profiled | not profiled | — | nullable |
| `principal_component_6_score` | FLOAT64 | The ZIP area’s score on principal component 6 of the customer-weighted area model. | not profiled | not profiled | — | nullable |
| `principal_component_7_score` | FLOAT64 | The ZIP area’s score on principal component 7 of the customer-weighted area model. | not profiled | not profiled | — | nullable |
| `principal_component_8_score` | FLOAT64 | The ZIP area’s score on principal component 8 of the customer-weighted area model. | not profiled | not profiled | — | nullable |
| `principal_component_9_score` | FLOAT64 | The ZIP area’s score on principal component 9 of the customer-weighted area model. | not profiled | not profiled | — | nullable |
| `principal_component_10_score` | FLOAT64 | The ZIP area’s score on principal component 10 of the customer-weighted area model. | not profiled | not profiled | — | nullable |
| `principal_component_11_score` | FLOAT64 | The ZIP area’s score on principal component 11 of the customer-weighted area model. | not profiled | not profiled | — | nullable |
| `principal_component_12_score` | FLOAT64 | The ZIP area’s score on principal component 12 of the customer-weighted area model. | not profiled | not profiled | — | nullable |
| `principal_component_13_score` | FLOAT64 | The ZIP area’s score on principal component 13 of the customer-weighted area model. | not profiled | not profiled | — | nullable |
| `principal_component_14_score` | FLOAT64 | The ZIP area’s score on principal component 14 of the customer-weighted area model. | not profiled | not profiled | — | nullable |
| `principal_component_15_score` | FLOAT64 | The ZIP area’s score on principal component 15 of the customer-weighted area model. | not profiled | not profiled | — | nullable |
| `principal_component_16_score` | FLOAT64 | The ZIP area’s score on principal component 16 of the customer-weighted area model. | not profiled | not profiled | — | nullable |
| `standardized_dollar_and_variety_store_count_within_10_miles` | FLOAT64 | The standardized count of dollar and variety store establishments in ZIP areas within 10 miles from 2023 ZIP Business Patterns. | not profiled | not profiled | — | nullable |
| `zip_area_census_median_household_income` | FLOAT64 | For each zip code area, this is the median income of households. | not profiled | not profiled | — | nullable |
| `zip_area_census_median_gross_rent` | FLOAT64 | For each zip code area, this is the median gross rent paid by renter households. | not profiled | not profiled | — | nullable |
| `zip_area_census_average_household_size` | FLOAT64 | For each zip code area, this is the average number of people per household. | not profiled | not profiled | — | nullable |
| `zip_area_census_household_count` | FLOAT64 | For each zip code area, this is the number of households. | not profiled | not profiled | — | nullable |
| `zip_area_census_population_count` | FLOAT64 | For each zip code area, this is the total population. | not profiled | not profiled | — | nullable |
| `zip_area_census_population_below_poverty_percent` | FLOAT64 | For each zip code area, this is the percentage of the population below the poverty level. | not profiled | not profiled | — | nullable |
| `standardized_census_bachelors_degree_or_higher_percent` | FLOAT64 | The standardized census percentage of ZIP-area residents with a bachelor’s degree or higher. | not profiled | not profiled | — | nullable |
| `zip_area_unemployment_rate` | FLOAT64 | This is the unemployment rate among people in the zip code tabulation area. | not profiled | not profiled | — | nullable |
| `zip_area_census_households_with_children_percent` | FLOAT64 | For each zip code area, this is the percentage of households that include children. | not profiled | not profiled | — | nullable |
| `zip_area_census_owner_occupied_housing_percent` | FLOAT64 | For each zip code area, this is the percentage of occupied housing units that are owner-occupied. | not profiled | not profiled | — | nullable |
| `zip_area_census_same_house_one_year_ago_percent` | FLOAT64 | For each zip code area, this is the percentage of people who lived in the same house one year earlier. | not profiled | not profiled | — | nullable |
| `zip_area_census_households_with_internet_percent` | FLOAT64 | For each zip code area, this is the percentage of households with internet access. | not profiled | not profiled | — | nullable |
| `zip_area_census_households_with_broadband_percent` | FLOAT64 | For each zip code area, this is the percentage of households with a broadband internet subscription. | not profiled | not profiled | — | nullable |
| `zip_area_census_workers_commuting_by_car_percent` | FLOAT64 | For each zip code area, this is the percentage of workers who commute by car. | not profiled | not profiled | — | nullable |
| `zip_area_census_workers_commuting_by_transit_percent` | FLOAT64 | For each zip code area, this is the percentage of workers who commute by public transportation. | not profiled | not profiled | — | nullable |
| `zip_area_census_workers_working_from_home_percent` | FLOAT64 | For each zip code area, this is the percentage of workers who work from home. | not profiled | not profiled | — | nullable |
| `zip_area_census_population_under_18_percent` | FLOAT64 | For each zip code area, this is the percentage of the population younger than 18. | not profiled | not profiled | — | nullable |
| `zip_area_census_population_age_18_to_34_percent` | FLOAT64 | For each zip code area, this is the percentage of the population aged 18 to 34. | not profiled | not profiled | — | nullable |
| `zip_area_census_population_age_35_to_54_percent` | FLOAT64 | For each zip code area, this is the percentage of the population aged 35 to 54. | not profiled | not profiled | — | nullable |
| `zip_area_age_55_plus_percent` | FLOAT64 | This is the percentage of the zip code area's population aged 55 and older. | not profiled | not profiled | — | nullable |
| `irs_mean_adjusted_gross_income_thousands` | FLOAT64 | This is the mean adjusted gross income reported on tax returns for the ZIP Code Tabulation Area, in thousands of dollars. | not profiled | not profiled | — | nullable |
| `standardized_tax_return_share_income_group_1` | FLOAT64 | The standardized share of 2023 tax returns for this ZIP area reporting adjusted gross income of $1 to under $25,000. | not profiled | not profiled | — | nullable |
| `standardized_tax_return_share_income_group_2` | FLOAT64 | The standardized share of 2023 tax returns for this ZIP area reporting adjusted gross income of $25,000 to under $50,000. | not profiled | not profiled | — | nullable |
| `standardized_tax_return_share_income_group_3` | FLOAT64 | The standardized share of 2023 tax returns for this ZIP area reporting adjusted gross income of $50,000 to under $75,000. | not profiled | not profiled | — | nullable |
| `standardized_tax_return_share_income_group_4` | FLOAT64 | The standardized share of 2023 tax returns for this ZIP area reporting adjusted gross income of $75,000 to under $100,000. | not profiled | not profiled | — | nullable |
| `standardized_tax_return_share_income_group_5` | FLOAT64 | The standardized share of 2023 tax returns for this ZIP area reporting adjusted gross income of $100,000 to under $200,000. | not profiled | not profiled | — | nullable |
| `standardized_tax_return_share_income_group_6` | FLOAT64 | The standardized share of 2023 tax returns for this ZIP area reporting adjusted gross income of $200,000 or more. | not profiled | not profiled | — | nullable |
| `irs_return_count` | FLOAT64 | This is the number of IRS tax returns for the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `zcta_business_patterns_total_establishments` | FLOAT64 | The total number of establishments reported in ZIP Business Patterns data for the ZCTA. | not profiled | not profiled | — | nullable |
| `zip_business_employee_count` | FLOAT64 | This counts employees reported for businesses in the ZCTA in the Census business patterns data. | not profiled | not profiled | — | nullable |
| `low_access_population_share_beyond_1_or_10_miles` | FLOAT64 | This is the share of the ZIP Code Tabulation Area population living more than 1 mile from food retailers in urban areas or more than 10 miles away in rural areas. | not profiled | not profiled | — | nullable |
| `low_income_low_access_population_share_beyond_1_or_10_miles` | FLOAT64 | This is the share of the ZIP Code Tabulation Area population that is both low income and living more than 1 mile from food retailers in urban areas or more than 10 miles away in rural areas. | not profiled | not profiled | — | nullable |
| `snap_household_share` | FLOAT64 | This is the share of households in the ZIP Code Tabulation Area receiving SNAP benefits. | not profiled | not profiled | — | nullable |
| `zcta_national_risk_index_risk_score` | FLOAT64 | The National Risk Index risk score for the ZCTA. | not profiled | not profiled | — | nullable |
| `zcta_national_risk_index_expected_annual_loss_score` | FLOAT64 | The National Risk Index score for expected annual loss in the ZCTA. | not profiled | not profiled | — | nullable |
| `zcta_national_risk_index_resilience_score` | FLOAT64 | The National Risk Index resilience score for the ZCTA. | not profiled | not profiled | — | nullable |
| `zcta_national_risk_index_expected_annual_loss_per_capita` | FLOAT64 | The National Risk Index estimate of expected annual loss per person in the ZCTA. | not profiled | not profiled | — | nullable |
| `june_unemployment_rate` | FLOAT64 | This is the estimated unemployment rate for June in the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `june_labor_force` | FLOAT64 | This is the estimated labor force for June in the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `annual_heating_degree_days_fahrenheit` | FLOAT64 | This measures annual heating degree days in the ZIP Code Tabulation Area using Fahrenheit-based temperature data. | not profiled | not profiled | — | nullable |
| `zip_area_annual_cooling_degree_days_fahrenheit` | FLOAT64 | This is the annual total of cooling degree days, calculated using Fahrenheit temperatures, for the zip code tabulation area. | not profiled | not profiled | — | nullable |
| `zcta_annual_snowfall_inches` | FLOAT64 | The annual snowfall amount in inches for the ZCTA. | not profiled | not profiled | — | nullable |
| `zip_area_days_at_least_90_fahrenheit` | FLOAT64 | This is the number of days with temperatures at or above 90 degrees Fahrenheit in the zip code tabulation area. | not profiled | not profiled | — | nullable |
| `standardized_tropical_storm_count_within_50_miles_1990_2025` | FLOAT64 | The standardized count of distinct storms reaching at least tropical storm strength within 50 miles of the ZIP-area center from 1990 through 2025. | not profiled | not profiled | — | nullable |
| `standardized_hurricane_count_within_50_miles_1990_2025` | FLOAT64 | The standardized count of distinct storms reaching at least hurricane strength within 50 miles of the ZIP-area center from 1990 through 2025. | not profiled | not profiled | — | nullable |
| `standardized_primary_rural_urban_commuting_area_code` | FLOAT64 | The standardized primary rural–urban commuting area code matched to the ZIP area. | not profiled | not profiled | — | nullable |
| `zcta_population` | FLOAT64 | The population of the ZCTA. | not profiled | not profiled | — | nullable |
| `zcta_population_within_10_miles` | FLOAT64 | The population within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `walmart_supercenter_store_count_within_10_miles` | FLOAT64 | The number of Walmart Supercenter stores located within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `nearest_walmart_supercenter_distance_miles` | FLOAT64 | This is the distance in miles from the ZIP Code Tabulation Area to the nearest Walmart Supercenter. | not profiled | not profiled | — | nullable |
| `walmart_neighborhood_market_store_count_within_10_miles` | FLOAT64 | The number of Walmart Neighborhood Market stores located within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `nearest_walmart_neighborhood_market_distance_miles` | FLOAT64 | This is the distance in miles from the ZCTA to the nearest Walmart Neighborhood Market. | not profiled | not profiled | — | nullable |
| `other_walmart_store_count_within_10_miles` | FLOAT64 | The number of Walmart stores in the other store-type category located within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `nearest_walmart_other_store_distance_miles` | FLOAT64 | This is the distance in miles from the ZIP Code Tabulation Area to the nearest Walmart store classified as other. | not profiled | not profiled | — | nullable |
| `sams_club_store_count_within_10_miles` | FLOAT64 | The number of Sam's Club stores located within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `nearest_sams_club_store_distance_miles` | FLOAT64 | This is the distance in miles from the ZCTA to the nearest Sam's Club store. | not profiled | not profiled | — | nullable |
| `costco_store_count_within_10_miles` | FLOAT64 | The count of Costco stores within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `zip_area_distance_to_costco_miles` | FLOAT64 | This is the distance in miles from the zip code tabulation area to the nearest Costco store. | not profiled | not profiled | — | nullable |
| `bjs_store_count_within_10_miles` | FLOAT64 | The count of BJ's stores within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `zip_area_distance_to_bjs_miles` | FLOAT64 | This is the distance in miles from the zip code tabulation area to the nearest BJ's store. | not profiled | not profiled | — | nullable |
| `target_store_count_within_10_miles` | FLOAT64 | The number of Target stores located within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `nearest_target_store_distance_miles` | FLOAT64 | This is the distance in miles from the ZCTA to the nearest Target store. | not profiled | not profiled | — | nullable |
| `meijer_store_count_within_10_miles` | FLOAT64 | The number of Meijer stores located within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `nearest_meijer_store_distance_miles` | FLOAT64 | This is the distance in miles from the ZCTA to the nearest Meijer store. | not profiled | not profiled | — | nullable |
| `kroger_family_store_count_within_10_miles` | FLOAT64 | The number of Kroger family stores located within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `nearest_kroger_family_store_distance_miles` | FLOAT64 | This is the distance in miles from the ZCTA to the nearest Kroger family store. | not profiled | not profiled | — | nullable |
| `albertsons_family_store_count_within_10_miles` | FLOAT64 | The count of Albertsons Family stores within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `zip_area_distance_to_albertsons_family_miles` | FLOAT64 | This is the distance in miles from the zip code tabulation area to the nearest store in the Albertsons family. | not profiled | not profiled | — | nullable |
| `publix_store_count_within_10_miles` | FLOAT64 | The number of Publix stores located within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `nearest_publix_store_distance_miles` | FLOAT64 | This is the distance in miles from the ZCTA to the nearest Publix store. | not profiled | not profiled | — | nullable |
| `heb_store_count_within_10_miles` | FLOAT64 | The number of H-E-B stores located within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `nearest_heb_store_distance_miles` | FLOAT64 | This is the distance in miles from the ZCTA to the nearest H-E-B store. | not profiled | not profiled | — | nullable |
| `amazon_fresh_store_count_within_10_miles` | FLOAT64 | The count of Amazon Fresh stores within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `zip_area_distance_to_amazon_fresh_miles` | FLOAT64 | This is the distance in miles from the zip code tabulation area to the nearest Amazon Fresh store. | not profiled | not profiled | — | nullable |
| `other_chain_supermarket_store_count_within_10_miles` | FLOAT64 | The number of other chain supermarkets located within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `nearest_other_chain_supermarket_distance_miles` | FLOAT64 | This is the distance in miles from the ZCTA to the nearest supermarket in the other-chain group. | not profiled | not profiled | — | nullable |
| `aldi_store_count_within_10_miles` | FLOAT64 | The count of Aldi stores within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `zip_area_distance_to_aldi_miles` | FLOAT64 | This is the distance in miles from the zip code tabulation area to the nearest Aldi store. | not profiled | not profiled | — | nullable |
| `lidl_store_count_within_10_miles` | FLOAT64 | The number of Lidl stores located within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `nearest_lidl_store_distance_miles` | FLOAT64 | This is the distance in miles from the ZCTA to the nearest Lidl store. | not profiled | not profiled | — | nullable |
| `standardized_save_a_lot_store_count_within_10_miles` | FLOAT64 | The standardized log-transformed count of Save A Lot stores within 10 miles of the ZIP-area center. | not profiled | not profiled | — | nullable |
| `standardized_nearest_save_a_lot_distance_miles` | FLOAT64 | The standardized log-transformed distance in miles from the ZIP-area center to the nearest Save A Lot store. | not profiled | not profiled | — | nullable |
| `grocery_outlet_store_count_within_10_miles` | FLOAT64 | The count of Grocery Outlet stores within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `zip_area_distance_to_grocery_outlet_miles` | FLOAT64 | This is the distance in miles from the zip code tabulation area to the nearest Grocery Outlet store. | not profiled | not profiled | — | nullable |
| `zcta_winco_store_count_within_10_miles` | FLOAT64 | The number of WinCo stores within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `nearest_winco_store_distance_miles` | FLOAT64 | This is the distance in miles from the ZIP Code Tabulation Area to the nearest WinCo store. | not profiled | not profiled | — | nullable |
| `zcta_whole_foods_store_count_within_10_miles` | FLOAT64 | The number of Whole Foods stores within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `nearest_whole_foods_store_distance_miles` | FLOAT64 | This is the distance in miles from the ZIP Code Tabulation Area to the nearest Whole Foods store. | not profiled | not profiled | — | nullable |
| `trader_joes_store_count_within_10_miles` | FLOAT64 | The number of Trader Joe's stores located within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `nearest_trader_joes_store_distance_miles` | FLOAT64 | This is the distance in miles from the ZCTA to the nearest Trader Joe's store. | not profiled | not profiled | — | nullable |
| `sprouts_store_count_within_10_miles` | FLOAT64 | The number of Sprouts stores located within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `nearest_sprouts_store_distance_miles` | FLOAT64 | This is the distance in miles from the ZCTA to the nearest Sprouts store. | not profiled | not profiled | — | nullable |
| `fresh_market_store_count_within_10_miles` | FLOAT64 | The count of Fresh Market stores within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `zip_area_distance_to_fresh_market_miles` | FLOAT64 | This is the distance in miles from the zip code tabulation area to the nearest Fresh Market store. | not profiled | not profiled | — | nullable |
| `natural_grocers_store_count_within_10_miles` | FLOAT64 | The number of Natural Grocers stores located within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `nearest_natural_grocers_store_distance_miles` | FLOAT64 | This is the distance in miles from the ZCTA to the nearest Natural Grocers store. | not profiled | not profiled | — | nullable |
| `dollar_general_store_count_within_10_miles` | FLOAT64 | The count of Dollar General stores within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `zip_area_distance_to_dollar_general_miles` | FLOAT64 | This is the distance in miles from the zip code tabulation area to the nearest Dollar General store. | not profiled | not profiled | — | nullable |
| `dollar_tree_store_count_within_10_miles` | FLOAT64 | The count of Dollar Tree stores within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `zip_area_distance_to_dollar_tree_miles` | FLOAT64 | This is the distance in miles from the zip code tabulation area to the nearest Dollar Tree store. | not profiled | not profiled | — | nullable |
| `family_dollar_store_count_within_10_miles` | FLOAT64 | The count of Family Dollar stores within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `zip_area_distance_to_family_dollar_miles` | FLOAT64 | This is the distance in miles from the zip code tabulation area to the nearest Family Dollar store. | not profiled | not profiled | — | nullable |
| `cvs_store_count_within_10_miles` | FLOAT64 | The count of CVS stores within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `zip_area_distance_to_cvs_miles` | FLOAT64 | This is the distance in miles from the zip code tabulation area to the nearest CVS store. | not profiled | not profiled | — | nullable |
| `walgreens_store_count_within_10_miles` | FLOAT64 | The number of Walgreens stores located within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `nearest_walgreens_store_distance_miles` | FLOAT64 | This is the distance in miles from the ZCTA to the nearest Walgreens store. | not profiled | not profiled | — | nullable |
| `rite_aid_store_count_within_10_miles` | FLOAT64 | The number of Rite Aid stores located within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `nearest_rite_aid_store_distance_miles` | FLOAT64 | This is the distance in miles from the ZCTA to the nearest Rite Aid store. | not profiled | not profiled | — | nullable |
| `other_supermarket_store_count_within_10_miles` | FLOAT64 | The number of other supermarkets located within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `nearest_other_supermarket_distance_miles` | FLOAT64 | This is the distance in miles from the ZCTA to the nearest supermarket in the other-supermarket group. | not profiled | not profiled | — | nullable |
| `walmart_any_store_count_within_10_miles` | FLOAT64 | The number of Walmart stores of any type located within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `nearest_walmart_store_any_format_distance_miles` | FLOAT64 | This is the distance in miles from the ZCTA to the nearest Walmart store of any format. | not profiled | not profiled | — | nullable |
| `nearest_warehouse_club_distance_miles` | FLOAT64 | This is the distance in miles from the ZCTA to the nearest warehouse club store. | not profiled | not profiled | — | nullable |
| `zip_area_distance_to_mass_merchant_miles` | FLOAT64 | This is the distance in miles from the zip code tabulation area to the nearest mass merchant. | not profiled | not profiled | — | nullable |
| `nearest_premium_grocery_store_distance_miles` | FLOAT64 | This is the distance in miles from the ZCTA to the nearest premium grocery store. | not profiled | not profiled | — | nullable |
| `zip_area_distance_to_discount_grocer_miles` | FLOAT64 | This is the distance in miles from the zip code tabulation area to the nearest discount grocery store. | not profiled | not profiled | — | nullable |
| `zip_area_distance_to_conventional_grocer_miles` | FLOAT64 | This is the distance in miles from the zip code tabulation area to the nearest conventional grocery store. | not profiled | not profiled | — | nullable |
| `zip_area_distance_to_dollar_store_miles` | FLOAT64 | This is the distance in miles from the zip code tabulation area to the nearest dollar store. | not profiled | not profiled | — | nullable |
| `zip_area_distance_to_pharmacy_miles` | FLOAT64 | This is the distance in miles from the zip code tabulation area to the nearest pharmacy. | not profiled | not profiled | — | nullable |
| `zip_area_distance_to_other_retailer_miles` | FLOAT64 | This is the distance in miles from the zip code tabulation area to the nearest retailer in the other-store group. | not profiled | not profiled | — | nullable |
| `nearest_mass_grocery_competitor_distance_miles` | FLOAT64 | This is the distance in miles from the ZCTA to the nearest store classified as a mass grocery competitor. | not profiled | not profiled | — | nullable |
| `group_warehouse_club_store_count_within_10_miles` | FLOAT64 | The number of warehouse club stores in the grouped retailer category located within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `mass_retail_store_count_within_10_miles` | FLOAT64 | The count of stores in the mass retail group within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `premium_grocer_store_count_within_10_miles` | FLOAT64 | The count of premium grocer stores within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `discount_grocer_store_count_within_10_miles` | FLOAT64 | The count of discount grocer stores within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `conventional_grocer_store_count_within_10_miles` | FLOAT64 | The count of conventional grocer stores within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `dollar_store_count_within_10_miles` | FLOAT64 | The count of dollar stores within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `pharmacy_store_count_within_10_miles` | FLOAT64 | The count of pharmacy stores within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `other_retail_store_count_within_10_miles` | FLOAT64 | The count of stores in the other retail group within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `competitor_store_count_within_10_miles` | FLOAT64 | The count of competitor stores within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `grocery_store_count_within_10_miles` | FLOAT64 | The count of grocery stores within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `standardized_4_group_commuting_class_1_indicator` | FLOAT64 | The standardized indicator intended for commuting class 1 in the four-group scheme, stored as zero throughout this build because the input class labels are not numeric. | not profiled | not profiled | — | nullable |
| `standardized_4_group_commuting_class_2_indicator` | FLOAT64 | The standardized indicator intended for commuting class 2 in the four-group scheme, stored as zero throughout this build because the input class labels are not numeric. | not profiled | not profiled | — | nullable |
| `standardized_4_group_commuting_class_3_indicator` | FLOAT64 | The standardized indicator intended for commuting class 3 in the four-group scheme, stored as zero throughout this build because the input class labels are not numeric. | not profiled | not profiled | — | nullable |
| `standardized_4_group_commuting_class_4_indicator` | FLOAT64 | The standardized indicator intended for commuting class 4 in the four-group scheme, stored as zero throughout this build because the input class labels are not numeric. | not profiled | not profiled | — | nullable |
| `level` | STRING | Level | not profiled | not profiled | — | nullable |
| `missing_input_field_count` | INT64 | The number of model inputs missing for this ZIP area before missing values were filled. | not profiled | not profiled | — | nullable |
| `max_date_used` | DATE | Max date used | not profiled | not profiled | — | nullable |
| `version` | STRING | Version | not profiled | not profiled | — | nullable |
| `as_of` | DATE | As of | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false): a copy-only table; the runner never writes it and the migrated v1 table is not replaced.
- Built partly in Python on a local CSV, so the steps from BigQuery to the table cannot be repeated by a query.
- The store competition inputs are a late-2021 OpenStreetMap picture (stale; dollar stores and pharmacies are under-covered). The input manifest says so.
- Sensitive columns (race, language, CDC PLACES, FEMA social vulnerability) are not in this table by design.
- Reads other raw-5 tables, so it cannot be rebuilt before they are; some of those are themselves copies.
- The old scratch table was loaded with an explicit expiry of 2027-05-31 00:00 UTC. Whether the migrated copy in campaign_raw kept it was not checked here (no table metadata was read). Project rules say none of our tables expires; check the copy's expiry before relying on it.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `zip_code_tabulation_area_5_id` | syn_zip_code_tab_1 | syn_zip_code_tab_2 | syn_zip_code_tab_3 |
| `state_fips` | syn_state_fips_1 | syn_state_fips_2 | syn_state_fips_3 |
| `county_fips` | syn_county_fips_1 | syn_county_fips_2 | syn_county_fips_3 |
| `training_customer_count` | 1 | 3 | 0 |
| `principal_component_1_score` | 12.48 | 3.97 | 0.0 |
| `principal_component_2_score` | 12.48 | 3.97 | 0.0 |
| `principal_component_3_score` | 12.48 | 3.97 | 0.0 |
| `principal_component_4_score` | 12.48 | 3.97 | 0.0 |
| `principal_component_5_score` | 12.48 | 3.97 | 0.0 |
| `principal_component_6_score` | 12.48 | 3.97 | 0.0 |
| `principal_component_7_score` | 12.48 | 3.97 | 0.0 |
| `principal_component_8_score` | 12.48 | 3.97 | 0.0 |
| `principal_component_9_score` | 12.48 | 3.97 | 0.0 |
| `principal_component_10_score` | 12.48 | 3.97 | 0.0 |
| `principal_component_11_score` | 12.48 | 3.97 | 0.0 |
| `principal_component_12_score` | 12.48 | 3.97 | 0.0 |
| `principal_component_13_score` | 12.48 | 3.97 | 0.0 |
| `principal_component_14_score` | 12.48 | 3.97 | 0.0 |
| `principal_component_15_score` | 12.48 | 3.97 | 0.0 |
| `principal_component_16_score` | 12.48 | 3.97 | 0.0 |
| `standardized_dollar_and_variety_store_count_within_10_miles` | 12.48 | 3.97 | 0.0 |
| `zip_area_census_median_household_income` | 12.48 | 3.97 | 0.0 |
| `zip_area_census_median_gross_rent` | 12.48 | 3.97 | 0.0 |
| `zip_area_census_average_household_size` | 12.48 | 3.97 | 0.0 |
| `zip_area_census_household_count` | 12.48 | 3.97 | 0.0 |
| `zip_area_census_population_count` | 12.48 | 3.97 | 0.0 |
| `zip_area_census_population_below_poverty_percent` | 12.48 | 3.97 | 0.0 |
| `standardized_census_bachelors_degree_or_higher_percent` | 12.48 | 3.97 | 0.0 |
| `zip_area_unemployment_rate` | 12.48 | 3.97 | 0.0 |
| `zip_area_census_households_with_children_percent` | 12.48 | 3.97 | 0.0 |
| `zip_area_census_owner_occupied_housing_percent` | 12.48 | 3.97 | 0.0 |
| `zip_area_census_same_house_one_year_ago_percent` | 12.48 | 3.97 | 0.0 |
| `zip_area_census_households_with_internet_percent` | 12.48 | 3.97 | 0.0 |
| `zip_area_census_households_with_broadband_percent` | 12.48 | 3.97 | 0.0 |
| `zip_area_census_workers_commuting_by_car_percent` | 12.48 | 3.97 | 0.0 |
| `zip_area_census_workers_commuting_by_transit_percent` | 12.48 | 3.97 | 0.0 |
| `zip_area_census_workers_working_from_home_percent` | 12.48 | 3.97 | 0.0 |
| `zip_area_census_population_under_18_percent` | 12.48 | 3.97 | 0.0 |
| `zip_area_census_population_age_18_to_34_percent` | 12.48 | 3.97 | 0.0 |
| `zip_area_census_population_age_35_to_54_percent` | 12.48 | 3.97 | 0.0 |
| `zip_area_age_55_plus_percent` | 12.48 | 3.97 | 0.0 |
| `irs_mean_adjusted_gross_income_thousands` | 12.48 | 3.97 | 0.0 |
| `standardized_tax_return_share_income_group_1` | 12.48 | 3.97 | 0.0 |
| `standardized_tax_return_share_income_group_2` | 12.48 | 3.97 | 0.0 |
| `standardized_tax_return_share_income_group_3` | 12.48 | 3.97 | 0.0 |
| `standardized_tax_return_share_income_group_4` | 12.48 | 3.97 | 0.0 |
| `standardized_tax_return_share_income_group_5` | 12.48 | 3.97 | 0.0 |
| `standardized_tax_return_share_income_group_6` | 12.48 | 3.97 | 0.0 |
| `irs_return_count` | 12.48 | 3.97 | 0.0 |
| `zcta_business_patterns_total_establishments` | 12.48 | 3.97 | 0.0 |
| `zip_business_employee_count` | 12.48 | 3.97 | 0.0 |
| `low_access_population_share_beyond_1_or_10_miles` | 12.48 | 3.97 | 0.0 |
| `low_income_low_access_population_share_beyond_1_or_10_miles` | 12.48 | 3.97 | 0.0 |
| `snap_household_share` | 12.48 | 3.97 | 0.0 |
| `zcta_national_risk_index_risk_score` | 12.48 | 3.97 | 0.0 |
| `zcta_national_risk_index_expected_annual_loss_score` | 12.48 | 3.97 | 0.0 |
| `zcta_national_risk_index_resilience_score` | 12.48 | 3.97 | 0.0 |
| `zcta_national_risk_index_expected_annual_loss_per_capita` | 12.48 | 3.97 | 0.0 |
| `june_unemployment_rate` | 12.48 | 3.97 | 0.0 |
| `june_labor_force` | 12.48 | 3.97 | 0.0 |
| `annual_heating_degree_days_fahrenheit` | 12.48 | 3.97 | 0.0 |
| `zip_area_annual_cooling_degree_days_fahrenheit` | 12.48 | 3.97 | 0.0 |
| `zcta_annual_snowfall_inches` | 12.48 | 3.97 | 0.0 |
| `zip_area_days_at_least_90_fahrenheit` | 12.48 | 3.97 | 0.0 |
| `standardized_tropical_storm_count_within_50_miles_1990_2025` | 12.48 | 3.97 | 0.0 |
| `standardized_hurricane_count_within_50_miles_1990_2025` | 12.48 | 3.97 | 0.0 |
| `standardized_primary_rural_urban_commuting_area_code` | 12.48 | 3.97 | 0.0 |
| `zcta_population` | 12.48 | 3.97 | 0.0 |
| `zcta_population_within_10_miles` | 12.48 | 3.97 | 0.0 |
| `walmart_supercenter_store_count_within_10_miles` | 12.48 | 3.97 | 0.0 |
| `nearest_walmart_supercenter_distance_miles` | 12.48 | 3.97 | 0.0 |
| `walmart_neighborhood_market_store_count_within_10_miles` | 12.48 | 3.97 | 0.0 |
| `nearest_walmart_neighborhood_market_distance_miles` | 12.48 | 3.97 | 0.0 |
| `other_walmart_store_count_within_10_miles` | 12.48 | 3.97 | 0.0 |
| `nearest_walmart_other_store_distance_miles` | 12.48 | 3.97 | 0.0 |
| `sams_club_store_count_within_10_miles` | 12.48 | 3.97 | 0.0 |
| `nearest_sams_club_store_distance_miles` | 12.48 | 3.97 | 0.0 |
| `costco_store_count_within_10_miles` | 12.48 | 3.97 | 0.0 |
| `zip_area_distance_to_costco_miles` | 12.48 | 3.97 | 0.0 |
| `bjs_store_count_within_10_miles` | 12.48 | 3.97 | 0.0 |
| `zip_area_distance_to_bjs_miles` | 12.48 | 3.97 | 0.0 |
| `target_store_count_within_10_miles` | 12.48 | 3.97 | 0.0 |
| `nearest_target_store_distance_miles` | 12.48 | 3.97 | 0.0 |
| `meijer_store_count_within_10_miles` | 12.48 | 3.97 | 0.0 |
| `nearest_meijer_store_distance_miles` | 12.48 | 3.97 | 0.0 |
| `kroger_family_store_count_within_10_miles` | 12.48 | 3.97 | 0.0 |
| `nearest_kroger_family_store_distance_miles` | 12.48 | 3.97 | 0.0 |
| `albertsons_family_store_count_within_10_miles` | 12.48 | 3.97 | 0.0 |
| `zip_area_distance_to_albertsons_family_miles` | 12.48 | 3.97 | 0.0 |
| `publix_store_count_within_10_miles` | 12.48 | 3.97 | 0.0 |
| `nearest_publix_store_distance_miles` | 12.48 | 3.97 | 0.0 |
| `heb_store_count_within_10_miles` | 12.48 | 3.97 | 0.0 |
| `nearest_heb_store_distance_miles` | 12.48 | 3.97 | 0.0 |
| `amazon_fresh_store_count_within_10_miles` | 12.48 | 3.97 | 0.0 |
| `zip_area_distance_to_amazon_fresh_miles` | 12.48 | 3.97 | 0.0 |
| `other_chain_supermarket_store_count_within_10_miles` | 12.48 | 3.97 | 0.0 |
| `nearest_other_chain_supermarket_distance_miles` | 12.48 | 3.97 | 0.0 |
| `aldi_store_count_within_10_miles` | 12.48 | 3.97 | 0.0 |
| `zip_area_distance_to_aldi_miles` | 12.48 | 3.97 | 0.0 |
| `lidl_store_count_within_10_miles` | 12.48 | 3.97 | 0.0 |
| `nearest_lidl_store_distance_miles` | 12.48 | 3.97 | 0.0 |
| `standardized_save_a_lot_store_count_within_10_miles` | 12.48 | 3.97 | 0.0 |
| `standardized_nearest_save_a_lot_distance_miles` | 12.48 | 3.97 | 0.0 |
| `grocery_outlet_store_count_within_10_miles` | 12.48 | 3.97 | 0.0 |
| `zip_area_distance_to_grocery_outlet_miles` | 12.48 | 3.97 | 0.0 |
| `zcta_winco_store_count_within_10_miles` | 12.48 | 3.97 | 0.0 |
| `nearest_winco_store_distance_miles` | 12.48 | 3.97 | 0.0 |
| `zcta_whole_foods_store_count_within_10_miles` | 12.48 | 3.97 | 0.0 |
| `nearest_whole_foods_store_distance_miles` | 12.48 | 3.97 | 0.0 |
| `trader_joes_store_count_within_10_miles` | 12.48 | 3.97 | 0.0 |
| `nearest_trader_joes_store_distance_miles` | 12.48 | 3.97 | 0.0 |
| `sprouts_store_count_within_10_miles` | 12.48 | 3.97 | 0.0 |
| `nearest_sprouts_store_distance_miles` | 12.48 | 3.97 | 0.0 |
| `fresh_market_store_count_within_10_miles` | 12.48 | 3.97 | 0.0 |
| `zip_area_distance_to_fresh_market_miles` | 12.48 | 3.97 | 0.0 |
| `natural_grocers_store_count_within_10_miles` | 12.48 | 3.97 | 0.0 |
| `nearest_natural_grocers_store_distance_miles` | 12.48 | 3.97 | 0.0 |
| `dollar_general_store_count_within_10_miles` | 12.48 | 3.97 | 0.0 |
| `zip_area_distance_to_dollar_general_miles` | 12.48 | 3.97 | 0.0 |
| `dollar_tree_store_count_within_10_miles` | 12.48 | 3.97 | 0.0 |
| `zip_area_distance_to_dollar_tree_miles` | 12.48 | 3.97 | 0.0 |
| `family_dollar_store_count_within_10_miles` | 12.48 | 3.97 | 0.0 |
| `zip_area_distance_to_family_dollar_miles` | 12.48 | 3.97 | 0.0 |
| `cvs_store_count_within_10_miles` | 12.48 | 3.97 | 0.0 |
| `zip_area_distance_to_cvs_miles` | 12.48 | 3.97 | 0.0 |
| `walgreens_store_count_within_10_miles` | 12.48 | 3.97 | 0.0 |
| `nearest_walgreens_store_distance_miles` | 12.48 | 3.97 | 0.0 |
| `rite_aid_store_count_within_10_miles` | 12.48 | 3.97 | 0.0 |
| `nearest_rite_aid_store_distance_miles` | 12.48 | 3.97 | 0.0 |
| `other_supermarket_store_count_within_10_miles` | 12.48 | 3.97 | 0.0 |
| `nearest_other_supermarket_distance_miles` | 12.48 | 3.97 | 0.0 |
| `walmart_any_store_count_within_10_miles` | 12.48 | 3.97 | 0.0 |
| `nearest_walmart_store_any_format_distance_miles` | 12.48 | 3.97 | 0.0 |
| `nearest_warehouse_club_distance_miles` | 12.48 | 3.97 | 0.0 |
| `zip_area_distance_to_mass_merchant_miles` | 12.48 | 3.97 | 0.0 |
| `nearest_premium_grocery_store_distance_miles` | 12.48 | 3.97 | 0.0 |
| `zip_area_distance_to_discount_grocer_miles` | 12.48 | 3.97 | 0.0 |
| `zip_area_distance_to_conventional_grocer_miles` | 12.48 | 3.97 | 0.0 |
| `zip_area_distance_to_dollar_store_miles` | 12.48 | 3.97 | 0.0 |
| `zip_area_distance_to_pharmacy_miles` | 12.48 | 3.97 | 0.0 |
| `zip_area_distance_to_other_retailer_miles` | 12.48 | 3.97 | 0.0 |
| `nearest_mass_grocery_competitor_distance_miles` | 12.48 | 3.97 | 0.0 |
| `group_warehouse_club_store_count_within_10_miles` | 12.48 | 3.97 | 0.0 |
| `mass_retail_store_count_within_10_miles` | 12.48 | 3.97 | 0.0 |
| `premium_grocer_store_count_within_10_miles` | 12.48 | 3.97 | 0.0 |
| `discount_grocer_store_count_within_10_miles` | 12.48 | 3.97 | 0.0 |
| `conventional_grocer_store_count_within_10_miles` | 12.48 | 3.97 | 0.0 |
| `dollar_store_count_within_10_miles` | 12.48 | 3.97 | 0.0 |
| `pharmacy_store_count_within_10_miles` | 12.48 | 3.97 | 0.0 |
| `other_retail_store_count_within_10_miles` | 12.48 | 3.97 | 0.0 |
| `competitor_store_count_within_10_miles` | 12.48 | 3.97 | 0.0 |
| `grocery_store_count_within_10_miles` | 12.48 | 3.97 | 0.0 |
| `standardized_4_group_commuting_class_1_indicator` | 12.48 | 3.97 | 0.0 |
| `standardized_4_group_commuting_class_2_indicator` | 12.48 | 3.97 | 0.0 |
| `standardized_4_group_commuting_class_3_indicator` | 12.48 | 3.97 | 0.0 |
| `standardized_4_group_commuting_class_4_indicator` | 12.48 | 3.97 | 0.0 |
| `level` | syn_level_1 | syn_level_2 | syn_level_3 |
| `missing_input_field_count` | 1 | 3 | 0 |
| `max_date_used` | 2026-06-30 | 2026-06-30 | 2026-06-30 |
| `version` | syn_version_1 | syn_version_2 | syn_version_3 |
| `as_of` | 2026-06-30 | 2026-06-30 | 2026-06-30 |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
