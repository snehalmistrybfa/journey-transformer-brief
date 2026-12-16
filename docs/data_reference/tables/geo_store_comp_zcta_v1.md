# wmt-rev-cdi-prod.campaign_raw.geo_store_comp_zcta_v1

- **Logical names:** `geo_store_comp_zcta@1`
- **Layer/status:** raw / migrated_copy_only; BigQuery: **CLONE**.
- **What a row means:** Store access and competition for each ZIP area (ZCTA): counts of stores within 5, 10 and 20 miles and distance to the nearest store, by brand and by store group (Walmart, Sam's, Costco, Target, grocers, dollar stores, pharmacies), from the ZCTA population centre.
- **Declared grain:** zip_code_tabulation_area_5_id. This is not a uniqueness test.
- **Partition / cluster:** — / zip_code_tabulation_area_5_id.
- **Coverage:** no date column to no date column, static table, written once (see Created date). Gaps: not applicable.
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 33,791 rows, 46.5 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/geo_store_comp_zcta/spec.yaml` (see sibling README and SQL)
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

BigQuery description: "wmt-rev-cdi-prod.persona_labeling_scratch.cce_geo_store_points_v1, wmt-rev-cdi-prod.persona_labeling_scratch.cce_geo_zcta_popcentroid_v1, wmt-rev-cdi-prod.persona_labeling_scratch.cce_geo_zbp_zip_v1 (OSM ODbL, (c) OpenStreetMap contributors); sql=geo_store_comp_zcta.sql; as_of=2026-08-31; slice_max_bucket=99; built=2026-12-03T06:14:44Z"

- Upstream: [wmt-rev-cdi-prod.persona_labeling_scratch.cce_geo_store_comp_zcta_v1](cce_geo_store_comp_zcta_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `zip_code_tabulation_area_5_id` | STRING | The five-digit identifier for the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable, cluster column 1 |
| `state_fips` | STRING | State fips | not profiled | not profiled | — | nullable |
| `centroid` | GEOGRAPHY | Centroid | not profiled | not profiled | — | nullable |
| `centroid_method` | STRING | Centroid method | not profiled | not profiled | — | nullable |
| `in_store_extract` | BOOL | In store extract | not profiled | not profiled | — | nullable |
| `population` | INT64 | Population | not profiled | not profiled | — | nullable |
| `population_within_10_miles` | INT64 | This is the population within 10 miles of the area’s population centroid. | not profiled | not profiled | — | nullable |
| `walmart_supercenter_count_within_5_miles` | INT64 | This is the number of Walmart Supercenters within 5 miles of the zip area centroid. | not profiled | not profiled | — | nullable |
| `walmart_supercenter_count_within_10_miles` | INT64 | This is the number of Walmart Supercenters within 10 miles of the zip area centroid. | not profiled | not profiled | — | nullable |
| `walmart_supercenter_count_within_20_miles` | INT64 | This is the number of Walmart Supercenters within 20 miles of the zip area centroid. | not profiled | not profiled | — | nullable |
| `distance_to_nearest_walmart_supercenter_miles` | FLOAT64 | This is the distance in miles from the zip area population centroid to the nearest Walmart Supercenter. | not profiled | not profiled | — | nullable |
| `walmart_neighborhood_market_count_within_5_miles` | INT64 | This is the number of Walmart Neighborhood Market stores within 5 miles of the zip area centroid. | not profiled | not profiled | — | nullable |
| `walmart_neighborhood_market_count_within_10_miles` | INT64 | This is the number of Walmart Neighborhood Market stores within 10 miles of the zip area centroid. | not profiled | not profiled | — | nullable |
| `walmart_neighborhood_market_count_within_20_miles` | INT64 | This is the number of Walmart Neighborhood Market stores within 20 miles of the zip area centroid. | not profiled | not profiled | — | nullable |
| `distance_to_nearest_walmart_neighborhood_market_miles` | FLOAT64 | This is the distance in miles from the zip area population centroid to the nearest Walmart Neighborhood Market. | not profiled | not profiled | — | nullable |
| `other_walmart_store_count_within_5_miles` | INT64 | This is the number of Walmart stores classified as other within 5 miles of the zip area centroid. | not profiled | not profiled | — | nullable |
| `other_walmart_store_count_within_10_miles` | INT64 | This is the number of Walmart stores classified as other within 10 miles of the zip area centroid. | not profiled | not profiled | — | nullable |
| `other_walmart_store_count_within_20_miles` | INT64 | This is the number of Walmart stores classified as other within 20 miles of the zip area centroid. | not profiled | not profiled | — | nullable |
| `distance_to_nearest_other_walmart_store_miles` | FLOAT64 | This is the distance in miles from the zip area population centroid to the nearest Walmart store classified as another type. | not profiled | not profiled | — | nullable |
| `sams_club_store_count_within_5_miles` | INT64 | This is the number of Sam's Club stores within 5 miles of the zip-area location. | not profiled | not profiled | — | nullable |
| `sams_club_store_count_within_10_miles` | INT64 | This is the number of Sam's Club stores within 10 miles of the zip-area location. | not profiled | not profiled | — | nullable |
| `sams_club_store_count_within_20_miles` | INT64 | This is the number of Sam's Club stores within 20 miles of the zip-area location. | not profiled | not profiled | — | nullable |
| `distance_to_nearest_sams_club_miles` | FLOAT64 | This measures the distance in miles from the zip-area population centroid to the nearest Sam's Club store. | not profiled | not profiled | — | nullable |
| `costco_store_count_within_5_miles` | INT64 | This counts Costco stores within 5 miles of the ZCTA reference point. | not profiled | not profiled | — | nullable |
| `costco_store_count_within_10_miles` | INT64 | The value counts Costco stores within ten miles of the zip-area population centroid. | not profiled | not profiled | — | nullable |
| `costco_store_count_within_20_miles` | INT64 | This counts Costco stores within 20 miles of the ZCTA reference point. | not profiled | not profiled | — | nullable |
| `distance_to_nearest_costco_store_miles` | FLOAT64 | The distance in miles from the ZCTA population centroid to the nearest Costco store. | not profiled | not profiled | — | nullable |
| `bjs_store_count_within_5_miles` | INT64 | The value counts BJ's stores within five miles of the zip-area population centroid. | not profiled | not profiled | — | nullable |
| `bjs_store_count_within_10_miles` | INT64 | The number of BJ's stores within 10 miles of the zip-area population centroid. | not profiled | not profiled | — | nullable |
| `bjs_store_count_within_20_miles` | INT64 | The number of BJ's stores within 20 miles of the zip-area population centroid. | not profiled | not profiled | — | nullable |
| `distance_to_nearest_bjs_store_miles` | FLOAT64 | The distance in miles from the ZCTA population centroid to the nearest BJ's store. | not profiled | not profiled | — | nullable |
| `target_store_count_within_5_miles` | INT64 | Counts Target stores within 5 miles of the ZCTA population-weighted centroid. | not profiled | not profiled | — | nullable |
| `target_store_count_within_10_miles` | INT64 | Counts Target stores within 10 miles of the ZCTA population-weighted centroid. | not profiled | not profiled | — | nullable |
| `target_store_count_within_20_miles` | INT64 | Counts Target stores within 20 miles of the ZCTA population-weighted centroid. | not profiled | not profiled | — | nullable |
| `distance_to_nearest_target_store_miles` | FLOAT64 | This is the distance in miles from the zip area population centroid to the nearest Target store. | not profiled | not profiled | — | nullable |
| `meijer_store_count_within_5_miles` | INT64 | This is the number of Meijer stores within five miles of the zip-area population centroid. | not profiled | not profiled | — | nullable |
| `meijer_store_count_within_10_miles` | INT64 | This is the number of Meijer stores within ten miles of the zip-area population centroid. | not profiled | not profiled | — | nullable |
| `meijer_store_count_within_20_miles` | INT64 | This is the number of Meijer stores within twenty miles of the zip-area population centroid. | not profiled | not profiled | — | nullable |
| `distance_to_nearest_meijer_miles` | FLOAT64 | This measures the distance in miles from the zip-area population centroid to the nearest Meijer store. | not profiled | not profiled | — | nullable |
| `kroger_family_store_count_within_5_miles` | INT64 | This is the number of Kroger Family stores within five miles of the zip-area population centroid. | not profiled | not profiled | — | nullable |
| `kroger_family_store_count_within_10_miles` | INT64 | This is the number of Kroger Family stores within ten miles of the zip-area population centroid. | not profiled | not profiled | — | nullable |
| `kroger_family_store_count_within_20_miles` | INT64 | This is the number of Kroger Family stores within twenty miles of the zip-area population centroid. | not profiled | not profiled | — | nullable |
| `distance_to_nearest_kroger_family_store_miles` | FLOAT64 | This measures the distance in miles from the zip-area population centroid to the nearest Kroger family store. | not profiled | not profiled | — | nullable |
| `albertsons_family_store_count_within_5_miles` | INT64 | The number of Albertsons Family stores within 5 miles of the zip-area population centroid. | not profiled | not profiled | — | nullable |
| `albertsons_family_store_count_within_10_miles` | INT64 | The number of Albertsons Family stores within 10 miles of the zip-area population centroid. | not profiled | not profiled | — | nullable |
| `albertsons_family_store_count_within_20_miles` | INT64 | The number of Albertsons Family stores within 20 miles of the zip-area population centroid. | not profiled | not profiled | — | nullable |
| `distance_to_nearest_albertsons_family_store_miles` | FLOAT64 | The distance in miles from the ZCTA population centroid to the nearest Albertsons Family store. | not profiled | not profiled | — | nullable |
| `publix_store_count_within_5_miles` | INT64 | This counts Publix stores within 5 miles of the zip-area center. | not profiled | not profiled | — | nullable |
| `publix_store_count_within_10_miles` | INT64 | This counts Publix stores within 10 miles of the zip-area center. | not profiled | not profiled | — | nullable |
| `publix_store_count_within_20_miles` | INT64 | This counts Publix stores within 20 miles of the zip-area center. | not profiled | not profiled | — | nullable |
| `distance_to_nearest_publix_miles` | FLOAT64 | This measures the distance in miles from the zip-area population centroid to the nearest Publix store. | not profiled | not profiled | — | nullable |
| `heb_store_count_within_5_miles` | INT64 | This is the number of HEB stores within five miles of the zip-area population centroid. | not profiled | not profiled | — | nullable |
| `heb_store_count_within_10_miles` | INT64 | This counts H-E-B stores within 10 miles of the ZCTA population centroid. | not profiled | not profiled | — | nullable |
| `heb_store_count_within_20_miles` | INT64 | This counts H-E-B stores within 20 miles of the ZCTA population centroid. | not profiled | not profiled | — | nullable |
| `distance_to_nearest_heb_miles` | FLOAT64 | This measures the distance in miles from the zip-area population centroid to the nearest H-E-B store. | not profiled | not profiled | — | nullable |
| `amazon_fresh_store_count_within_5_miles` | INT64 | The number of Amazon Fresh stores within 5 miles of the zip-area population centroid. | not profiled | not profiled | — | nullable |
| `amazon_fresh_store_count_within_10_miles` | INT64 | The number of Amazon Fresh stores within 10 miles of the zip-area population centroid. | not profiled | not profiled | — | nullable |
| `amazon_fresh_store_count_within_20_miles` | INT64 | The number of Amazon Fresh stores within 20 miles of the zip-area population centroid. | not profiled | not profiled | — | nullable |
| `distance_to_nearest_amazon_fresh_store_miles` | FLOAT64 | The distance in miles from the ZCTA population centroid to the nearest Amazon Fresh store. | not profiled | not profiled | — | nullable |
| `other_chain_supermarket_store_count_within_5_miles` | INT64 | This counts stores belonging to other supermarket chains within 5 miles of the zip-area center. | not profiled | not profiled | — | nullable |
| `other_chain_supermarket_store_count_within_10_miles` | INT64 | This counts stores belonging to other supermarket chains within 10 miles of the zip-area center. | not profiled | not profiled | — | nullable |
| `other_chain_supermarket_store_count_within_20_miles` | INT64 | This counts stores belonging to other supermarket chains within 20 miles of the zip-area center. | not profiled | not profiled | — | nullable |
| `distance_to_nearest_other_chain_supermarket_miles` | FLOAT64 | This measures the distance in miles from the zip-area population centroid to the nearest other chain supermarket. | not profiled | not profiled | — | nullable |
| `aldi_store_count_within_5_miles` | INT64 | The number of Aldi stores within 5 miles of the zip-area population centroid. | not profiled | not profiled | — | nullable |
| `aldi_store_count_within_10_miles` | INT64 | The number of Aldi stores within 10 miles of the zip-area population centroid. | not profiled | not profiled | — | nullable |
| `aldi_store_count_within_20_miles` | INT64 | The number of Aldi stores within 20 miles of the zip-area population centroid. | not profiled | not profiled | — | nullable |
| `distance_to_nearest_aldi_store_miles` | FLOAT64 | The distance in miles from the ZCTA population centroid to the nearest Aldi store. | not profiled | not profiled | — | nullable |
| `lidl_store_count_within_5_miles` | INT64 | This is the number of Lidl stores within five miles of the zip-area population centroid. | not profiled | not profiled | — | nullable |
| `lidl_store_count_within_10_miles` | INT64 | This is the number of Lidl stores within ten miles of the zip-area population centroid. | not profiled | not profiled | — | nullable |
| `lidl_store_count_within_20_miles` | INT64 | This is the number of Lidl stores within twenty miles of the zip-area population centroid. | not profiled | not profiled | — | nullable |
| `distance_to_nearest_lidl_miles` | FLOAT64 | This measures the distance in miles from the zip-area population centroid to the nearest Lidl store. | not profiled | not profiled | — | nullable |
| `save_a_lot_store_count_within_5_miles` | INT64 | The number of Save A Lot stores within 5 straight-line miles of the ZIP-area center. | not profiled | not profiled | — | nullable |
| `save_a_lot_store_count_within_10_miles` | INT64 | The number of Save A Lot stores within 10 straight-line miles of the ZIP-area center. | not profiled | not profiled | — | nullable |
| `save_a_lot_store_count_within_20_miles` | INT64 | The number of Save A Lot stores within 20 straight-line miles of the ZIP-area center. | not profiled | not profiled | — | nullable |
| `nearest_save_a_lot_store_distance_miles` | FLOAT64 | The straight-line distance in miles from the ZIP-area center to the nearest Save A Lot store. | not profiled | not profiled | — | nullable |
| `grocery_outlet_store_count_within_5_miles` | INT64 | The number of Grocery Outlet stores within 5 miles of the ZIP code area population centroid. | not profiled | not profiled | — | nullable |
| `grocery_outlet_store_count_within_10_miles` | INT64 | The number of Grocery Outlet stores within 10 miles of the ZIP code area population centroid. | not profiled | not profiled | — | nullable |
| `grocery_outlet_store_count_within_20_miles` | INT64 | The number of Grocery Outlet stores within 20 miles of the ZIP code area population centroid. | not profiled | not profiled | — | nullable |
| `distance_to_nearest_grocery_outlet_store_miles` | FLOAT64 | The distance in miles from the ZCTA population centroid to the nearest Grocery Outlet store. | not profiled | not profiled | — | nullable |
| `winco_store_count_within_5_miles` | INT64 | Counts WinCo stores within 5 miles of the ZIP area. | not profiled | not profiled | — | nullable |
| `winco_store_count_within_10_miles` | INT64 | Counts WinCo stores within 10 miles of the ZIP area. | not profiled | not profiled | — | nullable |
| `winco_store_count_within_20_miles` | INT64 | Counts WinCo stores within 20 miles of the ZIP area. | not profiled | not profiled | — | nullable |
| `distance_to_nearest_winco_store_miles` | FLOAT64 | This is the distance in miles from the zip area population centroid to the nearest WinCo store. | not profiled | not profiled | — | nullable |
| `whole_foods_store_count_within_5_miles` | INT64 | Counts Whole Foods stores within 5 miles of the ZIP area. | not profiled | not profiled | — | nullable |
| `whole_foods_store_count_within_10_miles` | INT64 | This is the number of Whole Foods stores within 10 miles of the zip area centroid. | not profiled | not profiled | — | nullable |
| `whole_foods_store_count_within_20_miles` | INT64 | This is the number of Whole Foods stores within 20 miles of the zip area centroid. | not profiled | not profiled | — | nullable |
| `distance_to_nearest_whole_foods_store_miles` | FLOAT64 | This is the distance in miles from the zip area population centroid to the nearest Whole Foods store. | not profiled | not profiled | — | nullable |
| `trader_joes_store_count_within_5_miles` | INT64 | Counts Trader Joe's stores within 5 miles of the ZCTA population-weighted centroid. | not profiled | not profiled | — | nullable |
| `trader_joes_store_count_within_10_miles` | INT64 | Counts Trader Joe's stores within 10 miles of the ZCTA population-weighted centroid. | not profiled | not profiled | — | nullable |
| `trader_joes_store_count_within_20_miles` | INT64 | Counts Trader Joe's stores within 20 miles of the ZCTA population-weighted centroid. | not profiled | not profiled | — | nullable |
| `distance_to_nearest_trader_joes_store_miles` | FLOAT64 | This is the distance in miles from the zip area population centroid to the nearest Trader Joe's store. | not profiled | not profiled | — | nullable |
| `sprouts_store_count_within_5_miles` | INT64 | This is the number of Sprouts stores within 5 miles of the zip-area location. | not profiled | not profiled | — | nullable |
| `sprouts_store_count_within_10_miles` | INT64 | This is the number of Sprouts stores within 10 miles of the zip-area location. | not profiled | not profiled | — | nullable |
| `sprouts_store_count_within_20_miles` | INT64 | This is the number of Sprouts stores within 20 miles of the zip-area location. | not profiled | not profiled | — | nullable |
| `distance_to_nearest_sprouts_store_miles` | FLOAT64 | This is the distance in miles from the zip area population centroid to the nearest Sprouts store. | not profiled | not profiled | — | nullable |
| `fresh_market_store_count_within_5_miles` | INT64 | The number of Fresh Market stores within 5 miles of the ZIP code area population centroid. | not profiled | not profiled | — | nullable |
| `fresh_market_store_count_within_10_miles` | INT64 | The number of Fresh Market stores within 10 miles of the ZIP code area population centroid. | not profiled | not profiled | — | nullable |
| `fresh_market_store_count_within_20_miles` | INT64 | The number of Fresh Market stores within 20 miles of the ZIP code area population centroid. | not profiled | not profiled | — | nullable |
| `distance_to_nearest_fresh_market_store_miles` | FLOAT64 | The distance in miles from the ZCTA population centroid to the nearest Fresh Market store. | not profiled | not profiled | — | nullable |
| `natural_grocers_store_count_within_5_miles` | INT64 | This counts Natural Grocers stores within 5 miles of the zip-area center. | not profiled | not profiled | — | nullable |
| `natural_grocers_store_count_within_10_miles` | INT64 | This is the number of Natural Grocers stores within ten miles of the zip-area population centroid. | not profiled | not profiled | — | nullable |
| `natural_grocers_store_count_within_20_miles` | INT64 | This counts Natural Grocers stores within 20 miles of the zip-area center. | not profiled | not profiled | — | nullable |
| `distance_to_nearest_natural_grocers_miles` | FLOAT64 | This measures the distance in miles from the zip-area population centroid to the nearest Natural Grocers store. | not profiled | not profiled | — | nullable |
| `dollar_general_store_count_within_5_miles` | INT64 | This counts Dollar General stores within 5 miles of the ZCTA reference point. | not profiled | not profiled | — | nullable |
| `dollar_general_store_count_within_10_miles` | INT64 | This counts Dollar General stores within 10 miles of the ZCTA reference point. | not profiled | not profiled | — | nullable |
| `dollar_general_store_count_within_20_miles` | INT64 | This counts Dollar General stores within 20 miles of the ZCTA reference point. | not profiled | not profiled | — | nullable |
| `distance_to_nearest_dollar_general_store_miles` | FLOAT64 | The distance in miles from the ZCTA population centroid to the nearest Dollar General store. | not profiled | not profiled | — | nullable |
| `dollar_tree_store_count_within_5_miles` | INT64 | This counts Dollar Tree stores within 5 miles of the ZCTA reference point. | not profiled | not profiled | — | nullable |
| `dollar_tree_store_count_within_10_miles` | INT64 | This counts Dollar Tree stores within 10 miles of the ZCTA reference point. | not profiled | not profiled | — | nullable |
| `dollar_tree_store_count_within_20_miles` | INT64 | This counts Dollar Tree stores within 20 miles of the ZCTA reference point. | not profiled | not profiled | — | nullable |
| `distance_to_nearest_dollar_tree_store_miles` | FLOAT64 | The distance in miles from the ZCTA population centroid to the nearest Dollar Tree store. | not profiled | not profiled | — | nullable |
| `family_dollar_store_count_within_5_miles` | INT64 | The number of Family Dollar stores within 5 miles of the ZIP code area population centroid. | not profiled | not profiled | — | nullable |
| `family_dollar_store_count_within_10_miles` | INT64 | The number of Family Dollar stores within 10 miles of the ZIP code area population centroid. | not profiled | not profiled | — | nullable |
| `family_dollar_store_count_within_20_miles` | INT64 | The number of Family Dollar stores within 20 miles of the ZIP code area population centroid. | not profiled | not profiled | — | nullable |
| `distance_to_nearest_family_dollar_store_miles` | FLOAT64 | The distance in miles from the ZCTA population centroid to the nearest Family Dollar store. | not profiled | not profiled | — | nullable |
| `cvs_store_count_within_5_miles` | INT64 | This counts CVS stores within 5 miles of the ZCTA reference point. | not profiled | not profiled | — | nullable |
| `cvs_store_count_within_10_miles` | INT64 | This counts CVS stores within 10 miles of the ZCTA reference point. | not profiled | not profiled | — | nullable |
| `cvs_store_count_within_20_miles` | INT64 | This counts CVS stores within 20 miles of the ZCTA reference point. | not profiled | not profiled | — | nullable |
| `distance_to_nearest_cvs_store_miles` | FLOAT64 | The distance in miles from the ZCTA population centroid to the nearest CVS store. | not profiled | not profiled | — | nullable |
| `walgreens_store_count_within_5_miles` | INT64 | This is the number of Walgreens stores within 5 miles of the zip area centroid. | not profiled | not profiled | — | nullable |
| `walgreens_store_count_within_10_miles` | INT64 | This is the number of Walgreens stores within 10 miles of the zip area centroid. | not profiled | not profiled | — | nullable |
| `walgreens_store_count_within_20_miles` | INT64 | This is the number of Walgreens stores within 20 miles of the zip area centroid. | not profiled | not profiled | — | nullable |
| `distance_to_nearest_walgreens_store_miles` | FLOAT64 | This is the distance in miles from the zip area population centroid to the nearest Walgreens store. | not profiled | not profiled | — | nullable |
| `rite_aid_store_count_within_5_miles` | INT64 | This is the number of Rite Aid stores within 5 miles of the zip-area location. | not profiled | not profiled | — | nullable |
| `rite_aid_store_count_within_10_miles` | INT64 | This is the number of Rite Aid stores within 10 miles of the zip-area location. | not profiled | not profiled | — | nullable |
| `rite_aid_store_count_within_20_miles` | INT64 | This is the number of Rite Aid stores within 20 miles of the zip-area location. | not profiled | not profiled | — | nullable |
| `distance_to_nearest_rite_aid_miles` | FLOAT64 | This measures the distance in miles from the zip-area population centroid to the nearest Rite Aid store. | not profiled | not profiled | — | nullable |
| `other_supermarket_store_count_within_5_miles` | INT64 | This counts other supermarket stores within 5 miles of the zip-area center. | not profiled | not profiled | — | nullable |
| `other_supermarket_store_count_within_10_miles` | INT64 | This counts other supermarket stores within 10 miles of the zip-area center. | not profiled | not profiled | — | nullable |
| `other_supermarket_store_count_within_20_miles` | INT64 | This counts other supermarket stores within 20 miles of the zip-area center. | not profiled | not profiled | — | nullable |
| `distance_to_nearest_other_supermarket_miles` | FLOAT64 | This measures the distance in miles from the zip-area population centroid to the nearest other supermarket. | not profiled | not profiled | — | nullable |
| `any_walmart_store_count_within_5_miles` | INT64 | This is the number of Walmart stores of any type within 5 miles of the zip area centroid. | not profiled | not profiled | — | nullable |
| `any_walmart_store_count_within_10_miles` | INT64 | This is the number of Walmart stores of any type within 10 miles of the zip area centroid. | not profiled | not profiled | — | nullable |
| `any_walmart_store_count_within_20_miles` | INT64 | This is the number of Walmart stores of any type within 20 miles of the zip area centroid. | not profiled | not profiled | — | nullable |
| `distance_to_nearest_walmart_store_miles` | FLOAT64 | This is the distance in miles from the zip area population centroid to the nearest Walmart store of any type. | not profiled | not profiled | — | nullable |
| `distance_to_nearest_warehouse_club_miles` | FLOAT64 | This measures the distance in miles from the zip-area population centroid to the nearest warehouse club. | not profiled | not profiled | — | nullable |
| `distance_to_nearest_mass_retailer_miles` | FLOAT64 | This measures the distance in miles from the zip-area population centroid to the nearest mass retailer. | not profiled | not profiled | — | nullable |
| `distance_to_nearest_premium_grocer_miles` | FLOAT64 | This measures the distance in miles from the zip-area population centroid to the nearest premium grocer. | not profiled | not profiled | — | nullable |
| `distance_to_nearest_discount_grocer_miles` | FLOAT64 | This measures the distance in miles from the zip-area population centroid to the nearest discount grocer. | not profiled | not profiled | — | nullable |
| `distance_to_nearest_conventional_grocer_miles` | FLOAT64 | This measures the distance in miles from the zip-area population centroid to the nearest conventional grocer. | not profiled | not profiled | — | nullable |
| `distance_to_nearest_dollar_store_miles` | FLOAT64 | This measures the distance in miles from the zip-area population centroid to the nearest dollar store. | not profiled | not profiled | — | nullable |
| `distance_to_nearest_pharmacy_miles` | FLOAT64 | This measures the distance in miles from the zip-area population centroid to the nearest pharmacy. | not profiled | not profiled | — | nullable |
| `distance_to_nearest_other_store_miles` | FLOAT64 | This measures the distance in miles from the zip-area population centroid to the nearest store in the other retailer group. | not profiled | not profiled | — | nullable |
| `distance_to_nearest_mass_grocery_competitor_miles` | FLOAT64 | This measures the distance in miles from the zip-area population centroid to the nearest store classified as a mass-grocery competitor. | not profiled | not profiled | — | nullable |
| `warehouse_club_store_count_within_5_miles` | INT64 | This counts warehouse club stores within 5 miles of the ZCTA population centroid. | not profiled | not profiled | — | nullable |
| `warehouse_club_store_count_within_10_miles` | INT64 | This counts warehouse club stores within 10 miles of the ZCTA population centroid. | not profiled | not profiled | — | nullable |
| `warehouse_club_store_count_within_20_miles` | INT64 | This counts warehouse club stores within 20 miles of the ZCTA population centroid. | not profiled | not profiled | — | nullable |
| `mass_merchant_store_count_within_5_miles` | INT64 | This counts stores classified in the mass merchant group within 5 miles of the ZCTA population centroid. | not profiled | not profiled | — | nullable |
| `mass_merchant_store_count_within_10_miles` | INT64 | This counts stores classified in the mass merchant group within 10 miles of the ZCTA population centroid. | not profiled | not profiled | — | nullable |
| `mass_merchant_store_count_within_20_miles` | INT64 | This counts stores classified in the mass merchant group within 20 miles of the ZCTA population centroid. | not profiled | not profiled | — | nullable |
| `premium_grocery_store_count_within_5_miles` | INT64 | This counts premium grocery stores within 5 miles of the ZCTA population centroid. | not profiled | not profiled | — | nullable |
| `premium_grocery_store_count_within_10_miles` | INT64 | This counts premium grocery stores within 10 miles of the ZCTA population centroid. | not profiled | not profiled | — | nullable |
| `premium_grocery_store_count_within_20_miles` | INT64 | This counts premium grocery stores within 20 miles of the ZCTA population centroid. | not profiled | not profiled | — | nullable |
| `discount_grocer_store_count_within_5_miles` | INT64 | The number of stores in the discount grocer group within 5 miles of the ZIP code area population centroid. | not profiled | not profiled | — | nullable |
| `discount_grocer_store_count_within_10_miles` | INT64 | The number of stores in the discount grocer group within 10 miles of the ZIP code area population centroid. | not profiled | not profiled | — | nullable |
| `discount_grocer_store_count_within_20_miles` | INT64 | The number of stores in the discount grocer group within 20 miles of the ZIP code area population centroid. | not profiled | not profiled | — | nullable |
| `conventional_grocer_store_count_within_5_miles` | INT64 | The number of stores in the conventional grocer group within 5 miles of the ZIP code area population centroid. | not profiled | not profiled | — | nullable |
| `conventional_grocer_store_count_within_10_miles` | INT64 | The number of stores in the conventional grocer group within 10 miles of the ZIP code area population centroid. | not profiled | not profiled | — | nullable |
| `conventional_grocer_store_count_within_20_miles` | INT64 | The number of stores in the conventional grocer group within 20 miles of the ZIP code area population centroid. | not profiled | not profiled | — | nullable |
| `dollar_store_count_within_5_miles` | INT64 | This counts stores classified in the dollar store group within 5 miles of the ZCTA population centroid. | not profiled | not profiled | — | nullable |
| `dollar_store_count_within_10_miles` | INT64 | This counts stores classified in the dollar store group within 10 miles of the ZCTA population centroid. | not profiled | not profiled | — | nullable |
| `dollar_store_count_within_20_miles` | INT64 | This counts stores classified in the dollar store group within 20 miles of the ZCTA population centroid. | not profiled | not profiled | — | nullable |
| `pharmacy_store_count_within_5_miles` | INT64 | This counts pharmacies within 5 miles of the ZCTA population centroid. | not profiled | not profiled | — | nullable |
| `pharmacy_store_count_within_10_miles` | INT64 | This counts pharmacies within 10 miles of the ZCTA population centroid. | not profiled | not profiled | — | nullable |
| `pharmacy_store_count_within_20_miles` | INT64 | This counts pharmacies within 20 miles of the ZCTA population centroid. | not profiled | not profiled | — | nullable |
| `other_group_store_count_within_5_miles` | INT64 | The number of stores in the other group, such as unbranded supermarkets within 5 straight-line miles of the ZIP-area center. | not profiled | not profiled | — | nullable |
| `other_group_store_count_within_10_miles` | INT64 | The number of stores in the other group, such as unbranded supermarkets within 10 straight-line miles of the ZIP-area center. | not profiled | not profiled | — | nullable |
| `other_group_store_count_within_20_miles` | INT64 | The number of stores in the other group, such as unbranded supermarkets within 20 straight-line miles of the ZIP-area center. | not profiled | not profiled | — | nullable |
| `competitor_store_count_within_5_miles` | INT64 | The value counts competitor stores within five miles of the zip-area population centroid. | not profiled | not profiled | — | nullable |
| `competitor_store_count_within_10_miles` | INT64 | The value counts competitor stores within ten miles of the zip-area population centroid. | not profiled | not profiled | — | nullable |
| `competitor_store_count_within_20_miles` | INT64 | The value counts competitor stores within twenty miles of the zip-area population centroid. | not profiled | not profiled | — | nullable |
| `competitors_per_walmart_store_within_10_miles` | FLOAT64 | The number of competing stores per Walmart store within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `grocery_store_count_within_10_miles` | INT64 | The number of grocery stores within 10 miles of the ZIP code area population centroid. | not profiled | not profiled | — | nullable |
| `premium_grocery_store_share_within_10_miles` | FLOAT64 | This is the share of grocery stores within 10 miles classified as premium. | not profiled | not profiled | — | nullable |
| `competing_clubs_per_sams_club_within_20_miles` | FLOAT64 | The combined count of Costco and BJ’s stores divided by the count of Sam’s Club stores within 20 miles of the ZIP-area center. | not profiled | not profiled | — | nullable |
| `club_store_share_of_non_walmart_stores_within_20_miles` | FLOAT64 | This is the share of non-Walmart stores within 20 miles of the ZCTA that are club-format stores. | not profiled | not profiled | — | nullable |
| `mapped_dollar_stores_per_10000_people_within_10_miles` | FLOAT64 | The number of OpenStreetMap dollar stores per 10,000 residents within 10 miles of the ZIP-area center. | not profiled | not profiled | — | nullable |
| `dollar_and_variety_store_count_within_10_miles` | INT64 | The number of dollar and variety store establishments from 2023 ZIP Business Patterns in ZIP areas within 10 miles of the ZIP-area center. | not profiled | not profiled | — | nullable |
| `dollar_and_variety_stores_per_10000_people_within_10_miles` | FLOAT64 | The number of 2023 ZIP Business Patterns dollar and variety store establishments per 10,000 residents within 10 miles of the ZIP-area center. | not profiled | not profiled | — | nullable |
| `walmart_is_nearest` | BOOL | Walmart is nearest | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false): a copy-only table; the runner never writes it and the migrated v1 table is not replaced.
- STALE: stores as mapped in late 2021. Openings after that are missing and closures (Rite Aid, CVS, Walgreens) are still there. `geo_comp_refresh_zcta` adds openings up to the cut date.
- OpenStreetMap is crowd-sourced. Dollar stores (25 to 37 percent of the real count) and pharmacies (56 to 66 percent) are badly under-covered, so their nearest distances are too long.
- The Walmart store format comes from the store name only; 414 stores have no format.
- Reads `cce_geo_zcta_popcentroid_v1`, which has no folder in this plan (see the report).
- In the Guam, Northern Mariana, American Samoa and US Virgin Islands rows `in_store_extract` is FALSE and the values mean nothing.
- The old scratch table was loaded with an explicit expiry of 2027-05-31 00:00 UTC. Whether the migrated copy in campaign_raw kept it was not checked here (no table metadata was read). Project rules say none of our tables expires; check the copy's expiry before relying on it.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `zip_code_tabulation_area_5_id` | syn_zip_code_tab_1 | syn_zip_code_tab_2 | syn_zip_code_tab_3 |
| `state_fips` | syn_state_fips_1 | syn_state_fips_2 | syn_state_fips_3 |
| `centroid` | syn_centroid_1 | syn_centroid_2 | syn_centroid_3 |
| `centroid_method` | syn_centroid_met_1 | syn_centroid_met_2 | syn_centroid_met_3 |
| `in_store_extract` | true | false | false |
| `population` | 1 | 3 | 0 |
| `population_within_10_miles` | 1 | 3 | 0 |
| `walmart_supercenter_count_within_5_miles` | 1 | 3 | 0 |
| `walmart_supercenter_count_within_10_miles` | 1 | 3 | 0 |
| `walmart_supercenter_count_within_20_miles` | 1 | 3 | 0 |
| `distance_to_nearest_walmart_supercenter_miles` | 12.48 | 3.97 | 0.0 |
| `walmart_neighborhood_market_count_within_5_miles` | 1 | 3 | 0 |
| `walmart_neighborhood_market_count_within_10_miles` | 1 | 3 | 0 |
| `walmart_neighborhood_market_count_within_20_miles` | 1 | 3 | 0 |
| `distance_to_nearest_walmart_neighborhood_market_miles` | 12.48 | 3.97 | 0.0 |
| `other_walmart_store_count_within_5_miles` | 1 | 3 | 0 |
| `other_walmart_store_count_within_10_miles` | 1 | 3 | 0 |
| `other_walmart_store_count_within_20_miles` | 1 | 3 | 0 |
| `distance_to_nearest_other_walmart_store_miles` | 12.48 | 3.97 | 0.0 |
| `sams_club_store_count_within_5_miles` | 1 | 3 | 0 |
| `sams_club_store_count_within_10_miles` | 1 | 3 | 0 |
| `sams_club_store_count_within_20_miles` | 1 | 3 | 0 |
| `distance_to_nearest_sams_club_miles` | 12.48 | 3.97 | 0.0 |
| `costco_store_count_within_5_miles` | 1 | 3 | 0 |
| `costco_store_count_within_10_miles` | 1 | 3 | 0 |
| `costco_store_count_within_20_miles` | 1 | 3 | 0 |
| `distance_to_nearest_costco_store_miles` | 12.48 | 3.97 | 0.0 |
| `bjs_store_count_within_5_miles` | 1 | 3 | 0 |
| `bjs_store_count_within_10_miles` | 1 | 3 | 0 |
| `bjs_store_count_within_20_miles` | 1 | 3 | 0 |
| `distance_to_nearest_bjs_store_miles` | 12.48 | 3.97 | 0.0 |
| `target_store_count_within_5_miles` | 1 | 3 | 0 |
| `target_store_count_within_10_miles` | 1 | 3 | 0 |
| `target_store_count_within_20_miles` | 1 | 3 | 0 |
| `distance_to_nearest_target_store_miles` | 12.48 | 3.97 | 0.0 |
| `meijer_store_count_within_5_miles` | 1 | 3 | 0 |
| `meijer_store_count_within_10_miles` | 1 | 3 | 0 |
| `meijer_store_count_within_20_miles` | 1 | 3 | 0 |
| `distance_to_nearest_meijer_miles` | 12.48 | 3.97 | 0.0 |
| `kroger_family_store_count_within_5_miles` | 1 | 3 | 0 |
| `kroger_family_store_count_within_10_miles` | 1 | 3 | 0 |
| `kroger_family_store_count_within_20_miles` | 1 | 3 | 0 |
| `distance_to_nearest_kroger_family_store_miles` | 12.48 | 3.97 | 0.0 |
| `albertsons_family_store_count_within_5_miles` | 1 | 3 | 0 |
| `albertsons_family_store_count_within_10_miles` | 1 | 3 | 0 |
| `albertsons_family_store_count_within_20_miles` | 1 | 3 | 0 |
| `distance_to_nearest_albertsons_family_store_miles` | 12.48 | 3.97 | 0.0 |
| `publix_store_count_within_5_miles` | 1 | 3 | 0 |
| `publix_store_count_within_10_miles` | 1 | 3 | 0 |
| `publix_store_count_within_20_miles` | 1 | 3 | 0 |
| `distance_to_nearest_publix_miles` | 12.48 | 3.97 | 0.0 |
| `heb_store_count_within_5_miles` | 1 | 3 | 0 |
| `heb_store_count_within_10_miles` | 1 | 3 | 0 |
| `heb_store_count_within_20_miles` | 1 | 3 | 0 |
| `distance_to_nearest_heb_miles` | 12.48 | 3.97 | 0.0 |
| `amazon_fresh_store_count_within_5_miles` | 1 | 3 | 0 |
| `amazon_fresh_store_count_within_10_miles` | 1 | 3 | 0 |
| `amazon_fresh_store_count_within_20_miles` | 1 | 3 | 0 |
| `distance_to_nearest_amazon_fresh_store_miles` | 12.48 | 3.97 | 0.0 |
| `other_chain_supermarket_store_count_within_5_miles` | 1 | 3 | 0 |
| `other_chain_supermarket_store_count_within_10_miles` | 1 | 3 | 0 |
| `other_chain_supermarket_store_count_within_20_miles` | 1 | 3 | 0 |
| `distance_to_nearest_other_chain_supermarket_miles` | 12.48 | 3.97 | 0.0 |
| `aldi_store_count_within_5_miles` | 1 | 3 | 0 |
| `aldi_store_count_within_10_miles` | 1 | 3 | 0 |
| `aldi_store_count_within_20_miles` | 1 | 3 | 0 |
| `distance_to_nearest_aldi_store_miles` | 12.48 | 3.97 | 0.0 |
| `lidl_store_count_within_5_miles` | 1 | 3 | 0 |
| `lidl_store_count_within_10_miles` | 1 | 3 | 0 |
| `lidl_store_count_within_20_miles` | 1 | 3 | 0 |
| `distance_to_nearest_lidl_miles` | 12.48 | 3.97 | 0.0 |
| `save_a_lot_store_count_within_5_miles` | 1 | 3 | 0 |
| `save_a_lot_store_count_within_10_miles` | 1 | 3 | 0 |
| `save_a_lot_store_count_within_20_miles` | 1 | 3 | 0 |
| `nearest_save_a_lot_store_distance_miles` | 12.48 | 3.97 | 0.0 |
| `grocery_outlet_store_count_within_5_miles` | 1 | 3 | 0 |
| `grocery_outlet_store_count_within_10_miles` | 1 | 3 | 0 |
| `grocery_outlet_store_count_within_20_miles` | 1 | 3 | 0 |
| `distance_to_nearest_grocery_outlet_store_miles` | 12.48 | 3.97 | 0.0 |
| `winco_store_count_within_5_miles` | 1 | 3 | 0 |
| `winco_store_count_within_10_miles` | 1 | 3 | 0 |
| `winco_store_count_within_20_miles` | 1 | 3 | 0 |
| `distance_to_nearest_winco_store_miles` | 12.48 | 3.97 | 0.0 |
| `whole_foods_store_count_within_5_miles` | 1 | 3 | 0 |
| `whole_foods_store_count_within_10_miles` | 1 | 3 | 0 |
| `whole_foods_store_count_within_20_miles` | 1 | 3 | 0 |
| `distance_to_nearest_whole_foods_store_miles` | 12.48 | 3.97 | 0.0 |
| `trader_joes_store_count_within_5_miles` | 1 | 3 | 0 |
| `trader_joes_store_count_within_10_miles` | 1 | 3 | 0 |
| `trader_joes_store_count_within_20_miles` | 1 | 3 | 0 |
| `distance_to_nearest_trader_joes_store_miles` | 12.48 | 3.97 | 0.0 |
| `sprouts_store_count_within_5_miles` | 1 | 3 | 0 |
| `sprouts_store_count_within_10_miles` | 1 | 3 | 0 |
| `sprouts_store_count_within_20_miles` | 1 | 3 | 0 |
| `distance_to_nearest_sprouts_store_miles` | 12.48 | 3.97 | 0.0 |
| `fresh_market_store_count_within_5_miles` | 1 | 3 | 0 |
| `fresh_market_store_count_within_10_miles` | 1 | 3 | 0 |
| `fresh_market_store_count_within_20_miles` | 1 | 3 | 0 |
| `distance_to_nearest_fresh_market_store_miles` | 12.48 | 3.97 | 0.0 |
| `natural_grocers_store_count_within_5_miles` | 1 | 3 | 0 |
| `natural_grocers_store_count_within_10_miles` | 1 | 3 | 0 |
| `natural_grocers_store_count_within_20_miles` | 1 | 3 | 0 |
| `distance_to_nearest_natural_grocers_miles` | 12.48 | 3.97 | 0.0 |
| `dollar_general_store_count_within_5_miles` | 1 | 3 | 0 |
| `dollar_general_store_count_within_10_miles` | 1 | 3 | 0 |
| `dollar_general_store_count_within_20_miles` | 1 | 3 | 0 |
| `distance_to_nearest_dollar_general_store_miles` | 12.48 | 3.97 | 0.0 |
| `dollar_tree_store_count_within_5_miles` | 1 | 3 | 0 |
| `dollar_tree_store_count_within_10_miles` | 1 | 3 | 0 |
| `dollar_tree_store_count_within_20_miles` | 1 | 3 | 0 |
| `distance_to_nearest_dollar_tree_store_miles` | 12.48 | 3.97 | 0.0 |
| `family_dollar_store_count_within_5_miles` | 1 | 3 | 0 |
| `family_dollar_store_count_within_10_miles` | 1 | 3 | 0 |
| `family_dollar_store_count_within_20_miles` | 1 | 3 | 0 |
| `distance_to_nearest_family_dollar_store_miles` | 12.48 | 3.97 | 0.0 |
| `cvs_store_count_within_5_miles` | 1 | 3 | 0 |
| `cvs_store_count_within_10_miles` | 1 | 3 | 0 |
| `cvs_store_count_within_20_miles` | 1 | 3 | 0 |
| `distance_to_nearest_cvs_store_miles` | 12.48 | 3.97 | 0.0 |
| `walgreens_store_count_within_5_miles` | 1 | 3 | 0 |
| `walgreens_store_count_within_10_miles` | 1 | 3 | 0 |
| `walgreens_store_count_within_20_miles` | 1 | 3 | 0 |
| `distance_to_nearest_walgreens_store_miles` | 12.48 | 3.97 | 0.0 |
| `rite_aid_store_count_within_5_miles` | 1 | 3 | 0 |
| `rite_aid_store_count_within_10_miles` | 1 | 3 | 0 |
| `rite_aid_store_count_within_20_miles` | 1 | 3 | 0 |
| `distance_to_nearest_rite_aid_miles` | 12.48 | 3.97 | 0.0 |
| `other_supermarket_store_count_within_5_miles` | 1 | 3 | 0 |
| `other_supermarket_store_count_within_10_miles` | 1 | 3 | 0 |
| `other_supermarket_store_count_within_20_miles` | 1 | 3 | 0 |
| `distance_to_nearest_other_supermarket_miles` | 12.48 | 3.97 | 0.0 |
| `any_walmart_store_count_within_5_miles` | 1 | 3 | 0 |
| `any_walmart_store_count_within_10_miles` | 1 | 3 | 0 |
| `any_walmart_store_count_within_20_miles` | 1 | 3 | 0 |
| `distance_to_nearest_walmart_store_miles` | 12.48 | 3.97 | 0.0 |
| `distance_to_nearest_warehouse_club_miles` | 12.48 | 3.97 | 0.0 |
| `distance_to_nearest_mass_retailer_miles` | 12.48 | 3.97 | 0.0 |
| `distance_to_nearest_premium_grocer_miles` | 12.48 | 3.97 | 0.0 |
| `distance_to_nearest_discount_grocer_miles` | 12.48 | 3.97 | 0.0 |
| `distance_to_nearest_conventional_grocer_miles` | 12.48 | 3.97 | 0.0 |
| `distance_to_nearest_dollar_store_miles` | 12.48 | 3.97 | 0.0 |
| `distance_to_nearest_pharmacy_miles` | 12.48 | 3.97 | 0.0 |
| `distance_to_nearest_other_store_miles` | 12.48 | 3.97 | 0.0 |
| `distance_to_nearest_mass_grocery_competitor_miles` | 12.48 | 3.97 | 0.0 |
| `warehouse_club_store_count_within_5_miles` | 1 | 3 | 0 |
| `warehouse_club_store_count_within_10_miles` | 1 | 3 | 0 |
| `warehouse_club_store_count_within_20_miles` | 1 | 3 | 0 |
| `mass_merchant_store_count_within_5_miles` | 1 | 3 | 0 |
| `mass_merchant_store_count_within_10_miles` | 1 | 3 | 0 |
| `mass_merchant_store_count_within_20_miles` | 1 | 3 | 0 |
| `premium_grocery_store_count_within_5_miles` | 1 | 3 | 0 |
| `premium_grocery_store_count_within_10_miles` | 1 | 3 | 0 |
| `premium_grocery_store_count_within_20_miles` | 1 | 3 | 0 |
| `discount_grocer_store_count_within_5_miles` | 1 | 3 | 0 |
| `discount_grocer_store_count_within_10_miles` | 1 | 3 | 0 |
| `discount_grocer_store_count_within_20_miles` | 1 | 3 | 0 |
| `conventional_grocer_store_count_within_5_miles` | 1 | 3 | 0 |
| `conventional_grocer_store_count_within_10_miles` | 1 | 3 | 0 |
| `conventional_grocer_store_count_within_20_miles` | 1 | 3 | 0 |
| `dollar_store_count_within_5_miles` | 1 | 3 | 0 |
| `dollar_store_count_within_10_miles` | 1 | 3 | 0 |
| `dollar_store_count_within_20_miles` | 1 | 3 | 0 |
| `pharmacy_store_count_within_5_miles` | 1 | 3 | 0 |
| `pharmacy_store_count_within_10_miles` | 1 | 3 | 0 |
| `pharmacy_store_count_within_20_miles` | 1 | 3 | 0 |
| `other_group_store_count_within_5_miles` | 1 | 3 | 0 |
| `other_group_store_count_within_10_miles` | 1 | 3 | 0 |
| `other_group_store_count_within_20_miles` | 1 | 3 | 0 |
| `competitor_store_count_within_5_miles` | 1 | 3 | 0 |
| `competitor_store_count_within_10_miles` | 1 | 3 | 0 |
| `competitor_store_count_within_20_miles` | 1 | 3 | 0 |
| `competitors_per_walmart_store_within_10_miles` | 12.48 | 3.97 | 0.0 |
| `grocery_store_count_within_10_miles` | 1 | 3 | 0 |
| `premium_grocery_store_share_within_10_miles` | 12.48 | 3.97 | 0.0 |
| `competing_clubs_per_sams_club_within_20_miles` | 12.48 | 3.97 | 0.0 |
| `club_store_share_of_non_walmart_stores_within_20_miles` | 12.48 | 3.97 | 0.0 |
| `mapped_dollar_stores_per_10000_people_within_10_miles` | 12.48 | 3.97 | 0.0 |
| `dollar_and_variety_store_count_within_10_miles` | 1 | 3 | 0 |
| `dollar_and_variety_stores_per_10000_people_within_10_miles` | 12.48 | 3.97 | 0.0 |
| `walmart_is_nearest` | true | false | false |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
