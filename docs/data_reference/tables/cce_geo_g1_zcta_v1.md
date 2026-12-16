# wmt-rev-cdi-prod.persona_labeling_scratch.cce_geo_g1_zcta_v1

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2026-06-30 to 2026-06-30, one date only (distinct values of `max_date_used`). Gaps: not applicable (one date).
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 33,791 rows, 41.2 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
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
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-12-07 |
| Last changed in BigQuery | 2026-12-12 |
| Evidence | aggregate query job 11951a69-e74a-4b03-a28b-fc7097f99031 |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_raw.geo_g1_zcta_v1](geo_g1_zcta_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `zcta5` | STRING | The five-digit identifier for the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `state_fips` | STRING | State fips | not profiled | not profiled | — | nullable |
| `county_fips` | STRING | County fips | not profiled | not profiled | — | nullable |
| `n_a_customers` | INT64 | The number of training customers whose home ZIP code matched this ZIP area, used as its model weight. | not profiled | not profiled | — | nullable |
| `g1_01` | FLOAT64 | The ZIP area’s score on principal component 1 of the customer-weighted area model. | not profiled | not profiled | — | nullable |
| `g1_02` | FLOAT64 | The ZIP area’s score on principal component 2 of the customer-weighted area model. | not profiled | not profiled | — | nullable |
| `g1_03` | FLOAT64 | The ZIP area’s score on principal component 3 of the customer-weighted area model. | not profiled | not profiled | — | nullable |
| `g1_04` | FLOAT64 | The ZIP area’s score on principal component 4 of the customer-weighted area model. | not profiled | not profiled | — | nullable |
| `g1_05` | FLOAT64 | The ZIP area’s score on principal component 5 of the customer-weighted area model. | not profiled | not profiled | — | nullable |
| `g1_06` | FLOAT64 | The ZIP area’s score on principal component 6 of the customer-weighted area model. | not profiled | not profiled | — | nullable |
| `g1_07` | FLOAT64 | The ZIP area’s score on principal component 7 of the customer-weighted area model. | not profiled | not profiled | — | nullable |
| `g1_08` | FLOAT64 | The ZIP area’s score on principal component 8 of the customer-weighted area model. | not profiled | not profiled | — | nullable |
| `g1_09` | FLOAT64 | The ZIP area’s score on principal component 9 of the customer-weighted area model. | not profiled | not profiled | — | nullable |
| `g1_10` | FLOAT64 | The ZIP area’s score on principal component 10 of the customer-weighted area model. | not profiled | not profiled | — | nullable |
| `g1_11` | FLOAT64 | The ZIP area’s score on principal component 11 of the customer-weighted area model. | not profiled | not profiled | — | nullable |
| `g1_12` | FLOAT64 | The ZIP area’s score on principal component 12 of the customer-weighted area model. | not profiled | not profiled | — | nullable |
| `g1_13` | FLOAT64 | The ZIP area’s score on principal component 13 of the customer-weighted area model. | not profiled | not profiled | — | nullable |
| `g1_14` | FLOAT64 | The ZIP area’s score on principal component 14 of the customer-weighted area model. | not profiled | not profiled | — | nullable |
| `g1_15` | FLOAT64 | The ZIP area’s score on principal component 15 of the customer-weighted area model. | not profiled | not profiled | — | nullable |
| `g1_16` | FLOAT64 | The ZIP area’s score on principal component 16 of the customer-weighted area model. | not profiled | not profiled | — | nullable |
| `z_zbp_dollar_10mi` | FLOAT64 | The standardized count of dollar and variety store establishments in ZIP areas within 10 miles from 2023 ZIP Business Patterns. | not profiled | not profiled | — | nullable |
| `z_census_med_hh_income` | FLOAT64 | For each zip code area, this is the median income of households. | not profiled | not profiled | — | nullable |
| `z_census_med_gross_rent` | FLOAT64 | For each zip code area, this is the median gross rent paid by renter households. | not profiled | not profiled | — | nullable |
| `z_census_avg_hh_size` | FLOAT64 | For each zip code area, this is the average number of people per household. | not profiled | not profiled | — | nullable |
| `z_census_households` | FLOAT64 | For each zip code area, this is the number of households. | not profiled | not profiled | — | nullable |
| `z_census_total_pop` | FLOAT64 | For each zip code area, this is the total population. | not profiled | not profiled | — | nullable |
| `z_census_pct_poverty` | FLOAT64 | For each zip code area, this is the percentage of the population below the poverty level. | not profiled | not profiled | — | nullable |
| `z_census_pct_ba_plus` | FLOAT64 | The standardized census percentage of ZIP-area residents with a bachelor’s degree or higher. | not profiled | not profiled | — | nullable |
| `z_census_unemployment_rate` | FLOAT64 | This is the unemployment rate among people in the zip code tabulation area. | not profiled | not profiled | — | nullable |
| `z_census_pct_hh_with_kids` | FLOAT64 | For each zip code area, this is the percentage of households that include children. | not profiled | not profiled | — | nullable |
| `z_census_pct_owner` | FLOAT64 | For each zip code area, this is the percentage of occupied housing units that are owner-occupied. | not profiled | not profiled | — | nullable |
| `z_census_pct_same_house_1yr` | FLOAT64 | For each zip code area, this is the percentage of people who lived in the same house one year earlier. | not profiled | not profiled | — | nullable |
| `z_census_pct_internet` | FLOAT64 | For each zip code area, this is the percentage of households with internet access. | not profiled | not profiled | — | nullable |
| `z_census_pct_broadband` | FLOAT64 | For each zip code area, this is the percentage of households with a broadband internet subscription. | not profiled | not profiled | — | nullable |
| `z_census_pct_car_commute` | FLOAT64 | For each zip code area, this is the percentage of workers who commute by car. | not profiled | not profiled | — | nullable |
| `z_census_pct_transit_commute` | FLOAT64 | For each zip code area, this is the percentage of workers who commute by public transportation. | not profiled | not profiled | — | nullable |
| `z_census_pct_wfh` | FLOAT64 | For each zip code area, this is the percentage of workers who work from home. | not profiled | not profiled | — | nullable |
| `z_census_pct_under_18` | FLOAT64 | For each zip code area, this is the percentage of the population younger than 18. | not profiled | not profiled | — | nullable |
| `z_census_pct_18_34` | FLOAT64 | For each zip code area, this is the percentage of the population aged 18 to 34. | not profiled | not profiled | — | nullable |
| `z_census_pct_35_54` | FLOAT64 | For each zip code area, this is the percentage of the population aged 35 to 54. | not profiled | not profiled | — | nullable |
| `z_census_pct_55_plus` | FLOAT64 | This is the percentage of the zip code area's population aged 55 and older. | not profiled | not profiled | — | nullable |
| `z_irs_mean_agi_k` | FLOAT64 | This is the mean adjusted gross income reported on tax returns for the ZIP Code Tabulation Area, in thousands of dollars. | not profiled | not profiled | — | nullable |
| `z_irs_sh_stub1` | FLOAT64 | The standardized share of 2023 tax returns for this ZIP area reporting adjusted gross income of $1 to under $25,000. | not profiled | not profiled | — | nullable |
| `z_irs_sh_stub2` | FLOAT64 | The standardized share of 2023 tax returns for this ZIP area reporting adjusted gross income of $25,000 to under $50,000. | not profiled | not profiled | — | nullable |
| `z_irs_sh_stub3` | FLOAT64 | The standardized share of 2023 tax returns for this ZIP area reporting adjusted gross income of $50,000 to under $75,000. | not profiled | not profiled | — | nullable |
| `z_irs_sh_stub4` | FLOAT64 | The standardized share of 2023 tax returns for this ZIP area reporting adjusted gross income of $75,000 to under $100,000. | not profiled | not profiled | — | nullable |
| `z_irs_sh_stub5` | FLOAT64 | The standardized share of 2023 tax returns for this ZIP area reporting adjusted gross income of $100,000 to under $200,000. | not profiled | not profiled | — | nullable |
| `z_irs_sh_stub6` | FLOAT64 | The standardized share of 2023 tax returns for this ZIP area reporting adjusted gross income of $200,000 or more. | not profiled | not profiled | — | nullable |
| `z_irs_n_returns` | FLOAT64 | This is the number of IRS tax returns for the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `z_zbp_total_est` | FLOAT64 | The total number of establishments reported in ZIP Business Patterns data for the ZCTA. | not profiled | not profiled | — | nullable |
| `z_zbp_total_emp` | FLOAT64 | This counts employees reported for businesses in the ZCTA in the Census business patterns data. | not profiled | not profiled | — | nullable |
| `z_fa_sh_lowaccess_1_10` | FLOAT64 | This is the share of the ZIP Code Tabulation Area population living more than 1 mile from food retailers in urban areas or more than 10 miles away in rural areas. | not profiled | not profiled | — | nullable |
| `z_fa_sh_lowinc_lowaccess_1_10` | FLOAT64 | This is the share of the ZIP Code Tabulation Area population that is both low income and living more than 1 mile from food retailers in urban areas or more than 10 miles away in rural areas. | not profiled | not profiled | — | nullable |
| `z_fa_sh_snap_hh` | FLOAT64 | This is the share of households in the ZIP Code Tabulation Area receiving SNAP benefits. | not profiled | not profiled | — | nullable |
| `z_nri_risk_score` | FLOAT64 | The National Risk Index risk score for the ZCTA. | not profiled | not profiled | — | nullable |
| `z_nri_eal_score` | FLOAT64 | The National Risk Index score for expected annual loss in the ZCTA. | not profiled | not profiled | — | nullable |
| `z_nri_resl_score` | FLOAT64 | The National Risk Index resilience score for the ZCTA. | not profiled | not profiled | — | nullable |
| `z_nri_eal_per_capita` | FLOAT64 | The National Risk Index estimate of expected annual loss per person in the ZCTA. | not profiled | not profiled | — | nullable |
| `z_laus_ur_6m` | FLOAT64 | This is the estimated unemployment rate for June in the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `z_laus_labor_force_6m` | FLOAT64 | This is the estimated labor force for June in the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `z_htdd_ann_f` | FLOAT64 | This measures annual heating degree days in the ZIP Code Tabulation Area using Fahrenheit-based temperature data. | not profiled | not profiled | — | nullable |
| `z_cldd_ann_f` | FLOAT64 | This is the annual total of cooling degree days, calculated using Fahrenheit temperatures, for the zip code tabulation area. | not profiled | not profiled | — | nullable |
| `z_snow_ann_in` | FLOAT64 | The annual snowfall amount in inches for the ZCTA. | not profiled | not profiled | — | nullable |
| `z_days_ge90f` | FLOAT64 | This is the number of days with temperatures at or above 90 degrees Fahrenheit in the zip code tabulation area. | not profiled | not profiled | — | nullable |
| `z_hurr_ts_50mi_1990_2025` | FLOAT64 | The standardized count of distinct storms reaching at least tropical storm strength within 50 miles of the ZIP-area center from 1990 through 2025. | not profiled | not profiled | — | nullable |
| `z_hurr_hu_50mi_1990_2025` | FLOAT64 | The standardized count of distinct storms reaching at least hurricane strength within 50 miles of the ZIP-area center from 1990 through 2025. | not profiled | not profiled | — | nullable |
| `z_ruca_primary` | FLOAT64 | The standardized primary rural–urban commuting area code matched to the ZIP area. | not profiled | not profiled | — | nullable |
| `z_population` | FLOAT64 | The population of the ZCTA. | not profiled | not profiled | — | nullable |
| `z_pop_10mi` | FLOAT64 | The population within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `z_n_walmart_supercenter_10mi` | FLOAT64 | The number of Walmart Supercenter stores located within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `z_dist_walmart_supercenter_mi` | FLOAT64 | This is the distance in miles from the ZIP Code Tabulation Area to the nearest Walmart Supercenter. | not profiled | not profiled | — | nullable |
| `z_n_walmart_neighborhood_market_10mi` | FLOAT64 | The number of Walmart Neighborhood Market stores located within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `z_dist_walmart_neighborhood_market_mi` | FLOAT64 | This is the distance in miles from the ZCTA to the nearest Walmart Neighborhood Market. | not profiled | not profiled | — | nullable |
| `z_n_walmart_other_10mi` | FLOAT64 | The number of Walmart stores in the other store-type category located within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `z_dist_walmart_other_mi` | FLOAT64 | This is the distance in miles from the ZIP Code Tabulation Area to the nearest Walmart store classified as other. | not profiled | not profiled | — | nullable |
| `z_n_sams_club_10mi` | FLOAT64 | The number of Sam's Club stores located within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `z_dist_sams_club_mi` | FLOAT64 | This is the distance in miles from the ZCTA to the nearest Sam's Club store. | not profiled | not profiled | — | nullable |
| `z_n_costco_10mi` | FLOAT64 | The count of Costco stores within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `z_dist_costco_mi` | FLOAT64 | This is the distance in miles from the zip code tabulation area to the nearest Costco store. | not profiled | not profiled | — | nullable |
| `z_n_bjs_10mi` | FLOAT64 | The count of BJ's stores within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `z_dist_bjs_mi` | FLOAT64 | This is the distance in miles from the zip code tabulation area to the nearest BJ's store. | not profiled | not profiled | — | nullable |
| `z_n_target_10mi` | FLOAT64 | The number of Target stores located within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `z_dist_target_mi` | FLOAT64 | This is the distance in miles from the ZCTA to the nearest Target store. | not profiled | not profiled | — | nullable |
| `z_n_meijer_10mi` | FLOAT64 | The number of Meijer stores located within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `z_dist_meijer_mi` | FLOAT64 | This is the distance in miles from the ZCTA to the nearest Meijer store. | not profiled | not profiled | — | nullable |
| `z_n_kroger_family_10mi` | FLOAT64 | The number of Kroger family stores located within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `z_dist_kroger_family_mi` | FLOAT64 | This is the distance in miles from the ZCTA to the nearest Kroger family store. | not profiled | not profiled | — | nullable |
| `z_n_albertsons_family_10mi` | FLOAT64 | The count of Albertsons Family stores within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `z_dist_albertsons_family_mi` | FLOAT64 | This is the distance in miles from the zip code tabulation area to the nearest store in the Albertsons family. | not profiled | not profiled | — | nullable |
| `z_n_publix_10mi` | FLOAT64 | The number of Publix stores located within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `z_dist_publix_mi` | FLOAT64 | This is the distance in miles from the ZCTA to the nearest Publix store. | not profiled | not profiled | — | nullable |
| `z_n_heb_10mi` | FLOAT64 | The number of H-E-B stores located within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `z_dist_heb_mi` | FLOAT64 | This is the distance in miles from the ZCTA to the nearest H-E-B store. | not profiled | not profiled | — | nullable |
| `z_n_amazon_fresh_10mi` | FLOAT64 | The count of Amazon Fresh stores within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `z_dist_amazon_fresh_mi` | FLOAT64 | This is the distance in miles from the zip code tabulation area to the nearest Amazon Fresh store. | not profiled | not profiled | — | nullable |
| `z_n_other_chain_supermarket_10mi` | FLOAT64 | The number of other chain supermarkets located within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `z_dist_other_chain_supermarket_mi` | FLOAT64 | This is the distance in miles from the ZCTA to the nearest supermarket in the other-chain group. | not profiled | not profiled | — | nullable |
| `z_n_aldi_10mi` | FLOAT64 | The count of Aldi stores within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `z_dist_aldi_mi` | FLOAT64 | This is the distance in miles from the zip code tabulation area to the nearest Aldi store. | not profiled | not profiled | — | nullable |
| `z_n_lidl_10mi` | FLOAT64 | The number of Lidl stores located within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `z_dist_lidl_mi` | FLOAT64 | This is the distance in miles from the ZCTA to the nearest Lidl store. | not profiled | not profiled | — | nullable |
| `z_n_save_a_lot_10mi` | FLOAT64 | The standardized log-transformed count of Save A Lot stores within 10 miles of the ZIP-area center. | not profiled | not profiled | — | nullable |
| `z_dist_save_a_lot_mi` | FLOAT64 | The standardized log-transformed distance in miles from the ZIP-area center to the nearest Save A Lot store. | not profiled | not profiled | — | nullable |
| `z_n_grocery_outlet_10mi` | FLOAT64 | The count of Grocery Outlet stores within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `z_dist_grocery_outlet_mi` | FLOAT64 | This is the distance in miles from the zip code tabulation area to the nearest Grocery Outlet store. | not profiled | not profiled | — | nullable |
| `z_n_winco_10mi` | FLOAT64 | The number of WinCo stores within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `z_dist_winco_mi` | FLOAT64 | This is the distance in miles from the ZIP Code Tabulation Area to the nearest WinCo store. | not profiled | not profiled | — | nullable |
| `z_n_whole_foods_10mi` | FLOAT64 | The number of Whole Foods stores within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `z_dist_whole_foods_mi` | FLOAT64 | This is the distance in miles from the ZIP Code Tabulation Area to the nearest Whole Foods store. | not profiled | not profiled | — | nullable |
| `z_n_trader_joes_10mi` | FLOAT64 | The number of Trader Joe's stores located within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `z_dist_trader_joes_mi` | FLOAT64 | This is the distance in miles from the ZCTA to the nearest Trader Joe's store. | not profiled | not profiled | — | nullable |
| `z_n_sprouts_10mi` | FLOAT64 | The number of Sprouts stores located within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `z_dist_sprouts_mi` | FLOAT64 | This is the distance in miles from the ZCTA to the nearest Sprouts store. | not profiled | not profiled | — | nullable |
| `z_n_fresh_market_10mi` | FLOAT64 | The count of Fresh Market stores within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `z_dist_fresh_market_mi` | FLOAT64 | This is the distance in miles from the zip code tabulation area to the nearest Fresh Market store. | not profiled | not profiled | — | nullable |
| `z_n_natural_grocers_10mi` | FLOAT64 | The number of Natural Grocers stores located within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `z_dist_natural_grocers_mi` | FLOAT64 | This is the distance in miles from the ZCTA to the nearest Natural Grocers store. | not profiled | not profiled | — | nullable |
| `z_n_dollar_general_10mi` | FLOAT64 | The count of Dollar General stores within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `z_dist_dollar_general_mi` | FLOAT64 | This is the distance in miles from the zip code tabulation area to the nearest Dollar General store. | not profiled | not profiled | — | nullable |
| `z_n_dollar_tree_10mi` | FLOAT64 | The count of Dollar Tree stores within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `z_dist_dollar_tree_mi` | FLOAT64 | This is the distance in miles from the zip code tabulation area to the nearest Dollar Tree store. | not profiled | not profiled | — | nullable |
| `z_n_family_dollar_10mi` | FLOAT64 | The count of Family Dollar stores within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `z_dist_family_dollar_mi` | FLOAT64 | This is the distance in miles from the zip code tabulation area to the nearest Family Dollar store. | not profiled | not profiled | — | nullable |
| `z_n_cvs_10mi` | FLOAT64 | The count of CVS stores within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `z_dist_cvs_mi` | FLOAT64 | This is the distance in miles from the zip code tabulation area to the nearest CVS store. | not profiled | not profiled | — | nullable |
| `z_n_walgreens_10mi` | FLOAT64 | The number of Walgreens stores located within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `z_dist_walgreens_mi` | FLOAT64 | This is the distance in miles from the ZCTA to the nearest Walgreens store. | not profiled | not profiled | — | nullable |
| `z_n_rite_aid_10mi` | FLOAT64 | The number of Rite Aid stores located within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `z_dist_rite_aid_mi` | FLOAT64 | This is the distance in miles from the ZCTA to the nearest Rite Aid store. | not profiled | not profiled | — | nullable |
| `z_n_other_supermarket_10mi` | FLOAT64 | The number of other supermarkets located within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `z_dist_other_supermarket_mi` | FLOAT64 | This is the distance in miles from the ZCTA to the nearest supermarket in the other-supermarket group. | not profiled | not profiled | — | nullable |
| `z_n_walmart_any_10mi` | FLOAT64 | The number of Walmart stores of any type located within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `z_dist_walmart_any_mi` | FLOAT64 | This is the distance in miles from the ZCTA to the nearest Walmart store of any format. | not profiled | not profiled | — | nullable |
| `z_dist_grp_warehouse_club_mi` | FLOAT64 | This is the distance in miles from the ZCTA to the nearest warehouse club store. | not profiled | not profiled | — | nullable |
| `z_dist_grp_mass_mi` | FLOAT64 | This is the distance in miles from the zip code tabulation area to the nearest mass merchant. | not profiled | not profiled | — | nullable |
| `z_dist_grp_premium_grocer_mi` | FLOAT64 | This is the distance in miles from the ZCTA to the nearest premium grocery store. | not profiled | not profiled | — | nullable |
| `z_dist_grp_discount_grocer_mi` | FLOAT64 | This is the distance in miles from the zip code tabulation area to the nearest discount grocery store. | not profiled | not profiled | — | nullable |
| `z_dist_grp_conventional_grocer_mi` | FLOAT64 | This is the distance in miles from the zip code tabulation area to the nearest conventional grocery store. | not profiled | not profiled | — | nullable |
| `z_dist_grp_dollar_mi` | FLOAT64 | This is the distance in miles from the zip code tabulation area to the nearest dollar store. | not profiled | not profiled | — | nullable |
| `z_dist_grp_pharmacy_mi` | FLOAT64 | This is the distance in miles from the zip code tabulation area to the nearest pharmacy. | not profiled | not profiled | — | nullable |
| `z_dist_grp_other_mi` | FLOAT64 | This is the distance in miles from the zip code tabulation area to the nearest retailer in the other-store group. | not profiled | not profiled | — | nullable |
| `z_dist_mass_grocer_comp_mi` | FLOAT64 | This is the distance in miles from the ZCTA to the nearest store classified as a mass grocery competitor. | not profiled | not profiled | — | nullable |
| `z_n_grp_warehouse_club_10mi` | FLOAT64 | The number of warehouse club stores in the grouped retailer category located within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `z_n_grp_mass_10mi` | FLOAT64 | The count of stores in the mass retail group within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `z_n_grp_premium_grocer_10mi` | FLOAT64 | The count of premium grocer stores within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `z_n_grp_discount_grocer_10mi` | FLOAT64 | The count of discount grocer stores within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `z_n_grp_conventional_grocer_10mi` | FLOAT64 | The count of conventional grocer stores within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `z_n_grp_dollar_10mi` | FLOAT64 | The count of dollar stores within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `z_n_grp_pharmacy_10mi` | FLOAT64 | The count of pharmacy stores within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `z_n_grp_other_10mi` | FLOAT64 | The count of stores in the other retail group within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `z_n_comp_10mi` | FLOAT64 | The count of competitor stores within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `z_n_grocery_10mi` | FLOAT64 | The count of grocery stores within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `z_ruca_class4_1` | FLOAT64 | The standardized indicator intended for commuting class 1 in the four-group scheme, stored as zero throughout this build because the input class labels are not numeric. | not profiled | not profiled | — | nullable |
| `z_ruca_class4_2` | FLOAT64 | The standardized indicator intended for commuting class 2 in the four-group scheme, stored as zero throughout this build because the input class labels are not numeric. | not profiled | not profiled | — | nullable |
| `z_ruca_class4_3` | FLOAT64 | The standardized indicator intended for commuting class 3 in the four-group scheme, stored as zero throughout this build because the input class labels are not numeric. | not profiled | not profiled | — | nullable |
| `z_ruca_class4_4` | FLOAT64 | The standardized indicator intended for commuting class 4 in the four-group scheme, stored as zero throughout this build because the input class labels are not numeric. | not profiled | not profiled | — | nullable |
| `level` | STRING | Level | not profiled | not profiled | — | nullable |
| `n_fields_missing` | INT64 | The number of model inputs missing for this ZIP area before missing values were filled. | not profiled | not profiled | — | nullable |
| `max_date_used` | DATE | Max date used | not profiled | not profiled | — | nullable |
| `version` | STRING | Version | not profiled | not profiled | — | nullable |
| `as_of` | DATE | As of | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `zcta5` | syn_zcta5_1 | syn_zcta5_2 | syn_zcta5_3 |
| `state_fips` | syn_state_fips_1 | syn_state_fips_2 | syn_state_fips_3 |
| `county_fips` | syn_county_fips_1 | syn_county_fips_2 | syn_county_fips_3 |
| `n_a_customers` | 1 | 3 | 0 |
| `g1_01` | 12.48 | 3.97 | 0.0 |
| `g1_02` | 12.48 | 3.97 | 0.0 |
| `g1_03` | 12.48 | 3.97 | 0.0 |
| `g1_04` | 12.48 | 3.97 | 0.0 |
| `g1_05` | 12.48 | 3.97 | 0.0 |
| `g1_06` | 12.48 | 3.97 | 0.0 |
| `g1_07` | 12.48 | 3.97 | 0.0 |
| `g1_08` | 12.48 | 3.97 | 0.0 |
| `g1_09` | 12.48 | 3.97 | 0.0 |
| `g1_10` | 12.48 | 3.97 | 0.0 |
| `g1_11` | 12.48 | 3.97 | 0.0 |
| `g1_12` | 12.48 | 3.97 | 0.0 |
| `g1_13` | 12.48 | 3.97 | 0.0 |
| `g1_14` | 12.48 | 3.97 | 0.0 |
| `g1_15` | 12.48 | 3.97 | 0.0 |
| `g1_16` | 12.48 | 3.97 | 0.0 |
| `z_zbp_dollar_10mi` | 12.48 | 3.97 | 0.0 |
| `z_census_med_hh_income` | 12.48 | 3.97 | 0.0 |
| `z_census_med_gross_rent` | 12.48 | 3.97 | 0.0 |
| `z_census_avg_hh_size` | 12.48 | 3.97 | 0.0 |
| `z_census_households` | 12.48 | 3.97 | 0.0 |
| `z_census_total_pop` | 12.48 | 3.97 | 0.0 |
| `z_census_pct_poverty` | 12.48 | 3.97 | 0.0 |
| `z_census_pct_ba_plus` | 12.48 | 3.97 | 0.0 |
| `z_census_unemployment_rate` | 12.48 | 3.97 | 0.0 |
| `z_census_pct_hh_with_kids` | 12.48 | 3.97 | 0.0 |
| `z_census_pct_owner` | 12.48 | 3.97 | 0.0 |
| `z_census_pct_same_house_1yr` | 12.48 | 3.97 | 0.0 |
| `z_census_pct_internet` | 12.48 | 3.97 | 0.0 |
| `z_census_pct_broadband` | 12.48 | 3.97 | 0.0 |
| `z_census_pct_car_commute` | 12.48 | 3.97 | 0.0 |
| `z_census_pct_transit_commute` | 12.48 | 3.97 | 0.0 |
| `z_census_pct_wfh` | 12.48 | 3.97 | 0.0 |
| `z_census_pct_under_18` | 12.48 | 3.97 | 0.0 |
| `z_census_pct_18_34` | 12.48 | 3.97 | 0.0 |
| `z_census_pct_35_54` | 12.48 | 3.97 | 0.0 |
| `z_census_pct_55_plus` | 12.48 | 3.97 | 0.0 |
| `z_irs_mean_agi_k` | 12.48 | 3.97 | 0.0 |
| `z_irs_sh_stub1` | 12.48 | 3.97 | 0.0 |
| `z_irs_sh_stub2` | 12.48 | 3.97 | 0.0 |
| `z_irs_sh_stub3` | 12.48 | 3.97 | 0.0 |
| `z_irs_sh_stub4` | 12.48 | 3.97 | 0.0 |
| `z_irs_sh_stub5` | 12.48 | 3.97 | 0.0 |
| `z_irs_sh_stub6` | 12.48 | 3.97 | 0.0 |
| `z_irs_n_returns` | 12.48 | 3.97 | 0.0 |
| `z_zbp_total_est` | 12.48 | 3.97 | 0.0 |
| `z_zbp_total_emp` | 12.48 | 3.97 | 0.0 |
| `z_fa_sh_lowaccess_1_10` | 12.48 | 3.97 | 0.0 |
| `z_fa_sh_lowinc_lowaccess_1_10` | 12.48 | 3.97 | 0.0 |
| `z_fa_sh_snap_hh` | 12.48 | 3.97 | 0.0 |
| `z_nri_risk_score` | 12.48 | 3.97 | 0.0 |
| `z_nri_eal_score` | 12.48 | 3.97 | 0.0 |
| `z_nri_resl_score` | 12.48 | 3.97 | 0.0 |
| `z_nri_eal_per_capita` | 12.48 | 3.97 | 0.0 |
| `z_laus_ur_6m` | 12.48 | 3.97 | 0.0 |
| `z_laus_labor_force_6m` | 12.48 | 3.97 | 0.0 |
| `z_htdd_ann_f` | 12.48 | 3.97 | 0.0 |
| `z_cldd_ann_f` | 12.48 | 3.97 | 0.0 |
| `z_snow_ann_in` | 12.48 | 3.97 | 0.0 |
| `z_days_ge90f` | 12.48 | 3.97 | 0.0 |
| `z_hurr_ts_50mi_1990_2025` | 12.48 | 3.97 | 0.0 |
| `z_hurr_hu_50mi_1990_2025` | 12.48 | 3.97 | 0.0 |
| `z_ruca_primary` | 12.48 | 3.97 | 0.0 |
| `z_population` | 12.48 | 3.97 | 0.0 |
| `z_pop_10mi` | 12.48 | 3.97 | 0.0 |
| `z_n_walmart_supercenter_10mi` | 12.48 | 3.97 | 0.0 |
| `z_dist_walmart_supercenter_mi` | 12.48 | 3.97 | 0.0 |
| `z_n_walmart_neighborhood_market_10mi` | 12.48 | 3.97 | 0.0 |
| `z_dist_walmart_neighborhood_market_mi` | 12.48 | 3.97 | 0.0 |
| `z_n_walmart_other_10mi` | 12.48 | 3.97 | 0.0 |
| `z_dist_walmart_other_mi` | 12.48 | 3.97 | 0.0 |
| `z_n_sams_club_10mi` | 12.48 | 3.97 | 0.0 |
| `z_dist_sams_club_mi` | 12.48 | 3.97 | 0.0 |
| `z_n_costco_10mi` | 12.48 | 3.97 | 0.0 |
| `z_dist_costco_mi` | 12.48 | 3.97 | 0.0 |
| `z_n_bjs_10mi` | 12.48 | 3.97 | 0.0 |
| `z_dist_bjs_mi` | 12.48 | 3.97 | 0.0 |
| `z_n_target_10mi` | 12.48 | 3.97 | 0.0 |
| `z_dist_target_mi` | 12.48 | 3.97 | 0.0 |
| `z_n_meijer_10mi` | 12.48 | 3.97 | 0.0 |
| `z_dist_meijer_mi` | 12.48 | 3.97 | 0.0 |
| `z_n_kroger_family_10mi` | 12.48 | 3.97 | 0.0 |
| `z_dist_kroger_family_mi` | 12.48 | 3.97 | 0.0 |
| `z_n_albertsons_family_10mi` | 12.48 | 3.97 | 0.0 |
| `z_dist_albertsons_family_mi` | 12.48 | 3.97 | 0.0 |
| `z_n_publix_10mi` | 12.48 | 3.97 | 0.0 |
| `z_dist_publix_mi` | 12.48 | 3.97 | 0.0 |
| `z_n_heb_10mi` | 12.48 | 3.97 | 0.0 |
| `z_dist_heb_mi` | 12.48 | 3.97 | 0.0 |
| `z_n_amazon_fresh_10mi` | 12.48 | 3.97 | 0.0 |
| `z_dist_amazon_fresh_mi` | 12.48 | 3.97 | 0.0 |
| `z_n_other_chain_supermarket_10mi` | 12.48 | 3.97 | 0.0 |
| `z_dist_other_chain_supermarket_mi` | 12.48 | 3.97 | 0.0 |
| `z_n_aldi_10mi` | 12.48 | 3.97 | 0.0 |
| `z_dist_aldi_mi` | 12.48 | 3.97 | 0.0 |
| `z_n_lidl_10mi` | 12.48 | 3.97 | 0.0 |
| `z_dist_lidl_mi` | 12.48 | 3.97 | 0.0 |
| `z_n_save_a_lot_10mi` | 12.48 | 3.97 | 0.0 |
| `z_dist_save_a_lot_mi` | 12.48 | 3.97 | 0.0 |
| `z_n_grocery_outlet_10mi` | 12.48 | 3.97 | 0.0 |
| `z_dist_grocery_outlet_mi` | 12.48 | 3.97 | 0.0 |
| `z_n_winco_10mi` | 12.48 | 3.97 | 0.0 |
| `z_dist_winco_mi` | 12.48 | 3.97 | 0.0 |
| `z_n_whole_foods_10mi` | 12.48 | 3.97 | 0.0 |
| `z_dist_whole_foods_mi` | 12.48 | 3.97 | 0.0 |
| `z_n_trader_joes_10mi` | 12.48 | 3.97 | 0.0 |
| `z_dist_trader_joes_mi` | 12.48 | 3.97 | 0.0 |
| `z_n_sprouts_10mi` | 12.48 | 3.97 | 0.0 |
| `z_dist_sprouts_mi` | 12.48 | 3.97 | 0.0 |
| `z_n_fresh_market_10mi` | 12.48 | 3.97 | 0.0 |
| `z_dist_fresh_market_mi` | 12.48 | 3.97 | 0.0 |
| `z_n_natural_grocers_10mi` | 12.48 | 3.97 | 0.0 |
| `z_dist_natural_grocers_mi` | 12.48 | 3.97 | 0.0 |
| `z_n_dollar_general_10mi` | 12.48 | 3.97 | 0.0 |
| `z_dist_dollar_general_mi` | 12.48 | 3.97 | 0.0 |
| `z_n_dollar_tree_10mi` | 12.48 | 3.97 | 0.0 |
| `z_dist_dollar_tree_mi` | 12.48 | 3.97 | 0.0 |
| `z_n_family_dollar_10mi` | 12.48 | 3.97 | 0.0 |
| `z_dist_family_dollar_mi` | 12.48 | 3.97 | 0.0 |
| `z_n_cvs_10mi` | 12.48 | 3.97 | 0.0 |
| `z_dist_cvs_mi` | 12.48 | 3.97 | 0.0 |
| `z_n_walgreens_10mi` | 12.48 | 3.97 | 0.0 |
| `z_dist_walgreens_mi` | 12.48 | 3.97 | 0.0 |
| `z_n_rite_aid_10mi` | 12.48 | 3.97 | 0.0 |
| `z_dist_rite_aid_mi` | 12.48 | 3.97 | 0.0 |
| `z_n_other_supermarket_10mi` | 12.48 | 3.97 | 0.0 |
| `z_dist_other_supermarket_mi` | 12.48 | 3.97 | 0.0 |
| `z_n_walmart_any_10mi` | 12.48 | 3.97 | 0.0 |
| `z_dist_walmart_any_mi` | 12.48 | 3.97 | 0.0 |
| `z_dist_grp_warehouse_club_mi` | 12.48 | 3.97 | 0.0 |
| `z_dist_grp_mass_mi` | 12.48 | 3.97 | 0.0 |
| `z_dist_grp_premium_grocer_mi` | 12.48 | 3.97 | 0.0 |
| `z_dist_grp_discount_grocer_mi` | 12.48 | 3.97 | 0.0 |
| `z_dist_grp_conventional_grocer_mi` | 12.48 | 3.97 | 0.0 |
| `z_dist_grp_dollar_mi` | 12.48 | 3.97 | 0.0 |
| `z_dist_grp_pharmacy_mi` | 12.48 | 3.97 | 0.0 |
| `z_dist_grp_other_mi` | 12.48 | 3.97 | 0.0 |
| `z_dist_mass_grocer_comp_mi` | 12.48 | 3.97 | 0.0 |
| `z_n_grp_warehouse_club_10mi` | 12.48 | 3.97 | 0.0 |
| `z_n_grp_mass_10mi` | 12.48 | 3.97 | 0.0 |
| `z_n_grp_premium_grocer_10mi` | 12.48 | 3.97 | 0.0 |
| `z_n_grp_discount_grocer_10mi` | 12.48 | 3.97 | 0.0 |
| `z_n_grp_conventional_grocer_10mi` | 12.48 | 3.97 | 0.0 |
| `z_n_grp_dollar_10mi` | 12.48 | 3.97 | 0.0 |
| `z_n_grp_pharmacy_10mi` | 12.48 | 3.97 | 0.0 |
| `z_n_grp_other_10mi` | 12.48 | 3.97 | 0.0 |
| `z_n_comp_10mi` | 12.48 | 3.97 | 0.0 |
| `z_n_grocery_10mi` | 12.48 | 3.97 | 0.0 |
| `z_ruca_class4_1` | 12.48 | 3.97 | 0.0 |
| `z_ruca_class4_2` | 12.48 | 3.97 | 0.0 |
| `z_ruca_class4_3` | 12.48 | 3.97 | 0.0 |
| `z_ruca_class4_4` | 12.48 | 3.97 | 0.0 |
| `level` | syn_level_1 | syn_level_2 | syn_level_3 |
| `n_fields_missing` | 1 | 3 | 0 |
| `max_date_used` | 2026-06-30 | 2026-06-30 | 2026-06-30 |
| `version` | syn_version_1 | syn_version_2 | syn_version_3 |
| `as_of` | 2026-06-30 | 2026-06-30 | 2026-06-30 |

## Evidence

- TABLES: `53c20673-5f52-4102-be31-dfa9978fb3ab` (dataset metadata query).
- COLUMNS: `ab39b48f-ec9b-4ddc-934e-d32be7f163fc` (dataset metadata query).
- COLUMN_FIELD_PATHS: `b0f5b017-5b37-4dab-9cf8-35f60c13d479` (dataset metadata query).
- TABLE_OPTIONS: `ea3f37c6-3f9a-4ab3-92a5-3684662d06ce` (dataset metadata query).
- PARTITIONS: `2fcf07ef-538b-48b8-80e6-dd1c1485e50c` (dataset metadata query).
- VIEWS: `58bea679-7087-4bf1-97bb-b2b8f777ed73` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
