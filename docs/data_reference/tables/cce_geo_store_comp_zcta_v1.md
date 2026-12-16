# wmt-rev-cdi-prod.persona_labeling_scratch.cce_geo_store_comp_zcta_v1

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** no date column to no date column, static table, written once (see Created date). Gaps: not applicable.
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 33,791 rows, 46.5 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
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

- Downstream: [wmt-rev-cdi-prod.campaign_raw.geo_store_comp_zcta_v1](geo_store_comp_zcta_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `zcta5` | STRING | The five-digit identifier for the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable, cluster column 1 |
| `state_fips` | STRING | State fips | not profiled | not profiled | — | nullable |
| `centroid` | GEOGRAPHY | Centroid | not profiled | not profiled | — | nullable |
| `centroid_method` | STRING | Centroid method | not profiled | not profiled | — | nullable |
| `in_store_extract` | BOOL | In store extract | not profiled | not profiled | — | nullable |
| `population` | INT64 | Population | not profiled | not profiled | — | nullable |
| `pop_10mi` | INT64 | This is the population within 10 miles of the area’s population centroid. | not profiled | not profiled | — | nullable |
| `n_walmart_supercenter_5mi` | INT64 | This is the number of Walmart Supercenters within 5 miles of the zip area centroid. | not profiled | not profiled | — | nullable |
| `n_walmart_supercenter_10mi` | INT64 | This is the number of Walmart Supercenters within 10 miles of the zip area centroid. | not profiled | not profiled | — | nullable |
| `n_walmart_supercenter_20mi` | INT64 | This is the number of Walmart Supercenters within 20 miles of the zip area centroid. | not profiled | not profiled | — | nullable |
| `dist_walmart_supercenter_mi` | FLOAT64 | This is the distance in miles from the zip area population centroid to the nearest Walmart Supercenter. | not profiled | not profiled | — | nullable |
| `n_walmart_neighborhood_market_5mi` | INT64 | This is the number of Walmart Neighborhood Market stores within 5 miles of the zip area centroid. | not profiled | not profiled | — | nullable |
| `n_walmart_neighborhood_market_10mi` | INT64 | This is the number of Walmart Neighborhood Market stores within 10 miles of the zip area centroid. | not profiled | not profiled | — | nullable |
| `n_walmart_neighborhood_market_20mi` | INT64 | This is the number of Walmart Neighborhood Market stores within 20 miles of the zip area centroid. | not profiled | not profiled | — | nullable |
| `dist_walmart_neighborhood_market_mi` | FLOAT64 | This is the distance in miles from the zip area population centroid to the nearest Walmart Neighborhood Market. | not profiled | not profiled | — | nullable |
| `n_walmart_other_5mi` | INT64 | This is the number of Walmart stores classified as other within 5 miles of the zip area centroid. | not profiled | not profiled | — | nullable |
| `n_walmart_other_10mi` | INT64 | This is the number of Walmart stores classified as other within 10 miles of the zip area centroid. | not profiled | not profiled | — | nullable |
| `n_walmart_other_20mi` | INT64 | This is the number of Walmart stores classified as other within 20 miles of the zip area centroid. | not profiled | not profiled | — | nullable |
| `dist_walmart_other_mi` | FLOAT64 | This is the distance in miles from the zip area population centroid to the nearest Walmart store classified as another type. | not profiled | not profiled | — | nullable |
| `n_sams_club_5mi` | INT64 | This is the number of Sam's Club stores within 5 miles of the zip-area location. | not profiled | not profiled | — | nullable |
| `n_sams_club_10mi` | INT64 | This is the number of Sam's Club stores within 10 miles of the zip-area location. | not profiled | not profiled | — | nullable |
| `n_sams_club_20mi` | INT64 | This is the number of Sam's Club stores within 20 miles of the zip-area location. | not profiled | not profiled | — | nullable |
| `dist_sams_club_mi` | FLOAT64 | This measures the distance in miles from the zip-area population centroid to the nearest Sam's Club store. | not profiled | not profiled | — | nullable |
| `n_costco_5mi` | INT64 | This counts Costco stores within 5 miles of the ZCTA reference point. | not profiled | not profiled | — | nullable |
| `n_costco_10mi` | INT64 | The value counts Costco stores within ten miles of the zip-area population centroid. | not profiled | not profiled | — | nullable |
| `n_costco_20mi` | INT64 | This counts Costco stores within 20 miles of the ZCTA reference point. | not profiled | not profiled | — | nullable |
| `dist_costco_mi` | FLOAT64 | The distance in miles from the ZCTA population centroid to the nearest Costco store. | not profiled | not profiled | — | nullable |
| `n_bjs_5mi` | INT64 | The value counts BJ's stores within five miles of the zip-area population centroid. | not profiled | not profiled | — | nullable |
| `n_bjs_10mi` | INT64 | The number of BJ's stores within 10 miles of the zip-area population centroid. | not profiled | not profiled | — | nullable |
| `n_bjs_20mi` | INT64 | The number of BJ's stores within 20 miles of the zip-area population centroid. | not profiled | not profiled | — | nullable |
| `dist_bjs_mi` | FLOAT64 | The distance in miles from the ZCTA population centroid to the nearest BJ's store. | not profiled | not profiled | — | nullable |
| `n_target_5mi` | INT64 | Counts Target stores within 5 miles of the ZCTA population-weighted centroid. | not profiled | not profiled | — | nullable |
| `n_target_10mi` | INT64 | Counts Target stores within 10 miles of the ZCTA population-weighted centroid. | not profiled | not profiled | — | nullable |
| `n_target_20mi` | INT64 | Counts Target stores within 20 miles of the ZCTA population-weighted centroid. | not profiled | not profiled | — | nullable |
| `dist_target_mi` | FLOAT64 | This is the distance in miles from the zip area population centroid to the nearest Target store. | not profiled | not profiled | — | nullable |
| `n_meijer_5mi` | INT64 | This is the number of Meijer stores within five miles of the zip-area population centroid. | not profiled | not profiled | — | nullable |
| `n_meijer_10mi` | INT64 | This is the number of Meijer stores within ten miles of the zip-area population centroid. | not profiled | not profiled | — | nullable |
| `n_meijer_20mi` | INT64 | This is the number of Meijer stores within twenty miles of the zip-area population centroid. | not profiled | not profiled | — | nullable |
| `dist_meijer_mi` | FLOAT64 | This measures the distance in miles from the zip-area population centroid to the nearest Meijer store. | not profiled | not profiled | — | nullable |
| `n_kroger_family_5mi` | INT64 | This is the number of Kroger Family stores within five miles of the zip-area population centroid. | not profiled | not profiled | — | nullable |
| `n_kroger_family_10mi` | INT64 | This is the number of Kroger Family stores within ten miles of the zip-area population centroid. | not profiled | not profiled | — | nullable |
| `n_kroger_family_20mi` | INT64 | This is the number of Kroger Family stores within twenty miles of the zip-area population centroid. | not profiled | not profiled | — | nullable |
| `dist_kroger_family_mi` | FLOAT64 | This measures the distance in miles from the zip-area population centroid to the nearest Kroger family store. | not profiled | not profiled | — | nullable |
| `n_albertsons_family_5mi` | INT64 | The number of Albertsons Family stores within 5 miles of the zip-area population centroid. | not profiled | not profiled | — | nullable |
| `n_albertsons_family_10mi` | INT64 | The number of Albertsons Family stores within 10 miles of the zip-area population centroid. | not profiled | not profiled | — | nullable |
| `n_albertsons_family_20mi` | INT64 | The number of Albertsons Family stores within 20 miles of the zip-area population centroid. | not profiled | not profiled | — | nullable |
| `dist_albertsons_family_mi` | FLOAT64 | The distance in miles from the ZCTA population centroid to the nearest Albertsons Family store. | not profiled | not profiled | — | nullable |
| `n_publix_5mi` | INT64 | This counts Publix stores within 5 miles of the zip-area center. | not profiled | not profiled | — | nullable |
| `n_publix_10mi` | INT64 | This counts Publix stores within 10 miles of the zip-area center. | not profiled | not profiled | — | nullable |
| `n_publix_20mi` | INT64 | This counts Publix stores within 20 miles of the zip-area center. | not profiled | not profiled | — | nullable |
| `dist_publix_mi` | FLOAT64 | This measures the distance in miles from the zip-area population centroid to the nearest Publix store. | not profiled | not profiled | — | nullable |
| `n_heb_5mi` | INT64 | This is the number of HEB stores within five miles of the zip-area population centroid. | not profiled | not profiled | — | nullable |
| `n_heb_10mi` | INT64 | This counts H-E-B stores within 10 miles of the ZCTA population centroid. | not profiled | not profiled | — | nullable |
| `n_heb_20mi` | INT64 | This counts H-E-B stores within 20 miles of the ZCTA population centroid. | not profiled | not profiled | — | nullable |
| `dist_heb_mi` | FLOAT64 | This measures the distance in miles from the zip-area population centroid to the nearest H-E-B store. | not profiled | not profiled | — | nullable |
| `n_amazon_fresh_5mi` | INT64 | The number of Amazon Fresh stores within 5 miles of the zip-area population centroid. | not profiled | not profiled | — | nullable |
| `n_amazon_fresh_10mi` | INT64 | The number of Amazon Fresh stores within 10 miles of the zip-area population centroid. | not profiled | not profiled | — | nullable |
| `n_amazon_fresh_20mi` | INT64 | The number of Amazon Fresh stores within 20 miles of the zip-area population centroid. | not profiled | not profiled | — | nullable |
| `dist_amazon_fresh_mi` | FLOAT64 | The distance in miles from the ZCTA population centroid to the nearest Amazon Fresh store. | not profiled | not profiled | — | nullable |
| `n_other_chain_supermarket_5mi` | INT64 | This counts stores belonging to other supermarket chains within 5 miles of the zip-area center. | not profiled | not profiled | — | nullable |
| `n_other_chain_supermarket_10mi` | INT64 | This counts stores belonging to other supermarket chains within 10 miles of the zip-area center. | not profiled | not profiled | — | nullable |
| `n_other_chain_supermarket_20mi` | INT64 | This counts stores belonging to other supermarket chains within 20 miles of the zip-area center. | not profiled | not profiled | — | nullable |
| `dist_other_chain_supermarket_mi` | FLOAT64 | This measures the distance in miles from the zip-area population centroid to the nearest other chain supermarket. | not profiled | not profiled | — | nullable |
| `n_aldi_5mi` | INT64 | The number of Aldi stores within 5 miles of the zip-area population centroid. | not profiled | not profiled | — | nullable |
| `n_aldi_10mi` | INT64 | The number of Aldi stores within 10 miles of the zip-area population centroid. | not profiled | not profiled | — | nullable |
| `n_aldi_20mi` | INT64 | The number of Aldi stores within 20 miles of the zip-area population centroid. | not profiled | not profiled | — | nullable |
| `dist_aldi_mi` | FLOAT64 | The distance in miles from the ZCTA population centroid to the nearest Aldi store. | not profiled | not profiled | — | nullable |
| `n_lidl_5mi` | INT64 | This is the number of Lidl stores within five miles of the zip-area population centroid. | not profiled | not profiled | — | nullable |
| `n_lidl_10mi` | INT64 | This is the number of Lidl stores within ten miles of the zip-area population centroid. | not profiled | not profiled | — | nullable |
| `n_lidl_20mi` | INT64 | This is the number of Lidl stores within twenty miles of the zip-area population centroid. | not profiled | not profiled | — | nullable |
| `dist_lidl_mi` | FLOAT64 | This measures the distance in miles from the zip-area population centroid to the nearest Lidl store. | not profiled | not profiled | — | nullable |
| `n_save_a_lot_5mi` | INT64 | The number of Save A Lot stores within 5 straight-line miles of the ZIP-area center. | not profiled | not profiled | — | nullable |
| `n_save_a_lot_10mi` | INT64 | The number of Save A Lot stores within 10 straight-line miles of the ZIP-area center. | not profiled | not profiled | — | nullable |
| `n_save_a_lot_20mi` | INT64 | The number of Save A Lot stores within 20 straight-line miles of the ZIP-area center. | not profiled | not profiled | — | nullable |
| `dist_save_a_lot_mi` | FLOAT64 | The straight-line distance in miles from the ZIP-area center to the nearest Save A Lot store. | not profiled | not profiled | — | nullable |
| `n_grocery_outlet_5mi` | INT64 | The number of Grocery Outlet stores within 5 miles of the ZIP code area population centroid. | not profiled | not profiled | — | nullable |
| `n_grocery_outlet_10mi` | INT64 | The number of Grocery Outlet stores within 10 miles of the ZIP code area population centroid. | not profiled | not profiled | — | nullable |
| `n_grocery_outlet_20mi` | INT64 | The number of Grocery Outlet stores within 20 miles of the ZIP code area population centroid. | not profiled | not profiled | — | nullable |
| `dist_grocery_outlet_mi` | FLOAT64 | The distance in miles from the ZCTA population centroid to the nearest Grocery Outlet store. | not profiled | not profiled | — | nullable |
| `n_winco_5mi` | INT64 | Counts WinCo stores within 5 miles of the ZIP area. | not profiled | not profiled | — | nullable |
| `n_winco_10mi` | INT64 | Counts WinCo stores within 10 miles of the ZIP area. | not profiled | not profiled | — | nullable |
| `n_winco_20mi` | INT64 | Counts WinCo stores within 20 miles of the ZIP area. | not profiled | not profiled | — | nullable |
| `dist_winco_mi` | FLOAT64 | This is the distance in miles from the zip area population centroid to the nearest WinCo store. | not profiled | not profiled | — | nullable |
| `n_whole_foods_5mi` | INT64 | Counts Whole Foods stores within 5 miles of the ZIP area. | not profiled | not profiled | — | nullable |
| `n_whole_foods_10mi` | INT64 | This is the number of Whole Foods stores within 10 miles of the zip area centroid. | not profiled | not profiled | — | nullable |
| `n_whole_foods_20mi` | INT64 | This is the number of Whole Foods stores within 20 miles of the zip area centroid. | not profiled | not profiled | — | nullable |
| `dist_whole_foods_mi` | FLOAT64 | This is the distance in miles from the zip area population centroid to the nearest Whole Foods store. | not profiled | not profiled | — | nullable |
| `n_trader_joes_5mi` | INT64 | Counts Trader Joe's stores within 5 miles of the ZCTA population-weighted centroid. | not profiled | not profiled | — | nullable |
| `n_trader_joes_10mi` | INT64 | Counts Trader Joe's stores within 10 miles of the ZCTA population-weighted centroid. | not profiled | not profiled | — | nullable |
| `n_trader_joes_20mi` | INT64 | Counts Trader Joe's stores within 20 miles of the ZCTA population-weighted centroid. | not profiled | not profiled | — | nullable |
| `dist_trader_joes_mi` | FLOAT64 | This is the distance in miles from the zip area population centroid to the nearest Trader Joe's store. | not profiled | not profiled | — | nullable |
| `n_sprouts_5mi` | INT64 | This is the number of Sprouts stores within 5 miles of the zip-area location. | not profiled | not profiled | — | nullable |
| `n_sprouts_10mi` | INT64 | This is the number of Sprouts stores within 10 miles of the zip-area location. | not profiled | not profiled | — | nullable |
| `n_sprouts_20mi` | INT64 | This is the number of Sprouts stores within 20 miles of the zip-area location. | not profiled | not profiled | — | nullable |
| `dist_sprouts_mi` | FLOAT64 | This is the distance in miles from the zip area population centroid to the nearest Sprouts store. | not profiled | not profiled | — | nullable |
| `n_fresh_market_5mi` | INT64 | The number of Fresh Market stores within 5 miles of the ZIP code area population centroid. | not profiled | not profiled | — | nullable |
| `n_fresh_market_10mi` | INT64 | The number of Fresh Market stores within 10 miles of the ZIP code area population centroid. | not profiled | not profiled | — | nullable |
| `n_fresh_market_20mi` | INT64 | The number of Fresh Market stores within 20 miles of the ZIP code area population centroid. | not profiled | not profiled | — | nullable |
| `dist_fresh_market_mi` | FLOAT64 | The distance in miles from the ZCTA population centroid to the nearest Fresh Market store. | not profiled | not profiled | — | nullable |
| `n_natural_grocers_5mi` | INT64 | This counts Natural Grocers stores within 5 miles of the zip-area center. | not profiled | not profiled | — | nullable |
| `n_natural_grocers_10mi` | INT64 | This is the number of Natural Grocers stores within ten miles of the zip-area population centroid. | not profiled | not profiled | — | nullable |
| `n_natural_grocers_20mi` | INT64 | This counts Natural Grocers stores within 20 miles of the zip-area center. | not profiled | not profiled | — | nullable |
| `dist_natural_grocers_mi` | FLOAT64 | This measures the distance in miles from the zip-area population centroid to the nearest Natural Grocers store. | not profiled | not profiled | — | nullable |
| `n_dollar_general_5mi` | INT64 | This counts Dollar General stores within 5 miles of the ZCTA reference point. | not profiled | not profiled | — | nullable |
| `n_dollar_general_10mi` | INT64 | This counts Dollar General stores within 10 miles of the ZCTA reference point. | not profiled | not profiled | — | nullable |
| `n_dollar_general_20mi` | INT64 | This counts Dollar General stores within 20 miles of the ZCTA reference point. | not profiled | not profiled | — | nullable |
| `dist_dollar_general_mi` | FLOAT64 | The distance in miles from the ZCTA population centroid to the nearest Dollar General store. | not profiled | not profiled | — | nullable |
| `n_dollar_tree_5mi` | INT64 | This counts Dollar Tree stores within 5 miles of the ZCTA reference point. | not profiled | not profiled | — | nullable |
| `n_dollar_tree_10mi` | INT64 | This counts Dollar Tree stores within 10 miles of the ZCTA reference point. | not profiled | not profiled | — | nullable |
| `n_dollar_tree_20mi` | INT64 | This counts Dollar Tree stores within 20 miles of the ZCTA reference point. | not profiled | not profiled | — | nullable |
| `dist_dollar_tree_mi` | FLOAT64 | The distance in miles from the ZCTA population centroid to the nearest Dollar Tree store. | not profiled | not profiled | — | nullable |
| `n_family_dollar_5mi` | INT64 | The number of Family Dollar stores within 5 miles of the ZIP code area population centroid. | not profiled | not profiled | — | nullable |
| `n_family_dollar_10mi` | INT64 | The number of Family Dollar stores within 10 miles of the ZIP code area population centroid. | not profiled | not profiled | — | nullable |
| `n_family_dollar_20mi` | INT64 | The number of Family Dollar stores within 20 miles of the ZIP code area population centroid. | not profiled | not profiled | — | nullable |
| `dist_family_dollar_mi` | FLOAT64 | The distance in miles from the ZCTA population centroid to the nearest Family Dollar store. | not profiled | not profiled | — | nullable |
| `n_cvs_5mi` | INT64 | This counts CVS stores within 5 miles of the ZCTA reference point. | not profiled | not profiled | — | nullable |
| `n_cvs_10mi` | INT64 | This counts CVS stores within 10 miles of the ZCTA reference point. | not profiled | not profiled | — | nullable |
| `n_cvs_20mi` | INT64 | This counts CVS stores within 20 miles of the ZCTA reference point. | not profiled | not profiled | — | nullable |
| `dist_cvs_mi` | FLOAT64 | The distance in miles from the ZCTA population centroid to the nearest CVS store. | not profiled | not profiled | — | nullable |
| `n_walgreens_5mi` | INT64 | This is the number of Walgreens stores within 5 miles of the zip area centroid. | not profiled | not profiled | — | nullable |
| `n_walgreens_10mi` | INT64 | This is the number of Walgreens stores within 10 miles of the zip area centroid. | not profiled | not profiled | — | nullable |
| `n_walgreens_20mi` | INT64 | This is the number of Walgreens stores within 20 miles of the zip area centroid. | not profiled | not profiled | — | nullable |
| `dist_walgreens_mi` | FLOAT64 | This is the distance in miles from the zip area population centroid to the nearest Walgreens store. | not profiled | not profiled | — | nullable |
| `n_rite_aid_5mi` | INT64 | This is the number of Rite Aid stores within 5 miles of the zip-area location. | not profiled | not profiled | — | nullable |
| `n_rite_aid_10mi` | INT64 | This is the number of Rite Aid stores within 10 miles of the zip-area location. | not profiled | not profiled | — | nullable |
| `n_rite_aid_20mi` | INT64 | This is the number of Rite Aid stores within 20 miles of the zip-area location. | not profiled | not profiled | — | nullable |
| `dist_rite_aid_mi` | FLOAT64 | This measures the distance in miles from the zip-area population centroid to the nearest Rite Aid store. | not profiled | not profiled | — | nullable |
| `n_other_supermarket_5mi` | INT64 | This counts other supermarket stores within 5 miles of the zip-area center. | not profiled | not profiled | — | nullable |
| `n_other_supermarket_10mi` | INT64 | This counts other supermarket stores within 10 miles of the zip-area center. | not profiled | not profiled | — | nullable |
| `n_other_supermarket_20mi` | INT64 | This counts other supermarket stores within 20 miles of the zip-area center. | not profiled | not profiled | — | nullable |
| `dist_other_supermarket_mi` | FLOAT64 | This measures the distance in miles from the zip-area population centroid to the nearest other supermarket. | not profiled | not profiled | — | nullable |
| `n_walmart_any_5mi` | INT64 | This is the number of Walmart stores of any type within 5 miles of the zip area centroid. | not profiled | not profiled | — | nullable |
| `n_walmart_any_10mi` | INT64 | This is the number of Walmart stores of any type within 10 miles of the zip area centroid. | not profiled | not profiled | — | nullable |
| `n_walmart_any_20mi` | INT64 | This is the number of Walmart stores of any type within 20 miles of the zip area centroid. | not profiled | not profiled | — | nullable |
| `dist_walmart_any_mi` | FLOAT64 | This is the distance in miles from the zip area population centroid to the nearest Walmart store of any type. | not profiled | not profiled | — | nullable |
| `dist_grp_warehouse_club_mi` | FLOAT64 | This measures the distance in miles from the zip-area population centroid to the nearest warehouse club. | not profiled | not profiled | — | nullable |
| `dist_grp_mass_mi` | FLOAT64 | This measures the distance in miles from the zip-area population centroid to the nearest mass retailer. | not profiled | not profiled | — | nullable |
| `dist_grp_premium_grocer_mi` | FLOAT64 | This measures the distance in miles from the zip-area population centroid to the nearest premium grocer. | not profiled | not profiled | — | nullable |
| `dist_grp_discount_grocer_mi` | FLOAT64 | This measures the distance in miles from the zip-area population centroid to the nearest discount grocer. | not profiled | not profiled | — | nullable |
| `dist_grp_conventional_grocer_mi` | FLOAT64 | This measures the distance in miles from the zip-area population centroid to the nearest conventional grocer. | not profiled | not profiled | — | nullable |
| `dist_grp_dollar_mi` | FLOAT64 | This measures the distance in miles from the zip-area population centroid to the nearest dollar store. | not profiled | not profiled | — | nullable |
| `dist_grp_pharmacy_mi` | FLOAT64 | This measures the distance in miles from the zip-area population centroid to the nearest pharmacy. | not profiled | not profiled | — | nullable |
| `dist_grp_other_mi` | FLOAT64 | This measures the distance in miles from the zip-area population centroid to the nearest store in the other retailer group. | not profiled | not profiled | — | nullable |
| `dist_mass_grocer_comp_mi` | FLOAT64 | This measures the distance in miles from the zip-area population centroid to the nearest store classified as a mass-grocery competitor. | not profiled | not profiled | — | nullable |
| `n_grp_warehouse_club_5mi` | INT64 | This counts warehouse club stores within 5 miles of the ZCTA population centroid. | not profiled | not profiled | — | nullable |
| `n_grp_warehouse_club_10mi` | INT64 | This counts warehouse club stores within 10 miles of the ZCTA population centroid. | not profiled | not profiled | — | nullable |
| `n_grp_warehouse_club_20mi` | INT64 | This counts warehouse club stores within 20 miles of the ZCTA population centroid. | not profiled | not profiled | — | nullable |
| `n_grp_mass_5mi` | INT64 | This counts stores classified in the mass merchant group within 5 miles of the ZCTA population centroid. | not profiled | not profiled | — | nullable |
| `n_grp_mass_10mi` | INT64 | This counts stores classified in the mass merchant group within 10 miles of the ZCTA population centroid. | not profiled | not profiled | — | nullable |
| `n_grp_mass_20mi` | INT64 | This counts stores classified in the mass merchant group within 20 miles of the ZCTA population centroid. | not profiled | not profiled | — | nullable |
| `n_grp_premium_grocer_5mi` | INT64 | This counts premium grocery stores within 5 miles of the ZCTA population centroid. | not profiled | not profiled | — | nullable |
| `n_grp_premium_grocer_10mi` | INT64 | This counts premium grocery stores within 10 miles of the ZCTA population centroid. | not profiled | not profiled | — | nullable |
| `n_grp_premium_grocer_20mi` | INT64 | This counts premium grocery stores within 20 miles of the ZCTA population centroid. | not profiled | not profiled | — | nullable |
| `n_grp_discount_grocer_5mi` | INT64 | The number of stores in the discount grocer group within 5 miles of the ZIP code area population centroid. | not profiled | not profiled | — | nullable |
| `n_grp_discount_grocer_10mi` | INT64 | The number of stores in the discount grocer group within 10 miles of the ZIP code area population centroid. | not profiled | not profiled | — | nullable |
| `n_grp_discount_grocer_20mi` | INT64 | The number of stores in the discount grocer group within 20 miles of the ZIP code area population centroid. | not profiled | not profiled | — | nullable |
| `n_grp_conventional_grocer_5mi` | INT64 | The number of stores in the conventional grocer group within 5 miles of the ZIP code area population centroid. | not profiled | not profiled | — | nullable |
| `n_grp_conventional_grocer_10mi` | INT64 | The number of stores in the conventional grocer group within 10 miles of the ZIP code area population centroid. | not profiled | not profiled | — | nullable |
| `n_grp_conventional_grocer_20mi` | INT64 | The number of stores in the conventional grocer group within 20 miles of the ZIP code area population centroid. | not profiled | not profiled | — | nullable |
| `n_grp_dollar_5mi` | INT64 | This counts stores classified in the dollar store group within 5 miles of the ZCTA population centroid. | not profiled | not profiled | — | nullable |
| `n_grp_dollar_10mi` | INT64 | This counts stores classified in the dollar store group within 10 miles of the ZCTA population centroid. | not profiled | not profiled | — | nullable |
| `n_grp_dollar_20mi` | INT64 | This counts stores classified in the dollar store group within 20 miles of the ZCTA population centroid. | not profiled | not profiled | — | nullable |
| `n_grp_pharmacy_5mi` | INT64 | This counts pharmacies within 5 miles of the ZCTA population centroid. | not profiled | not profiled | — | nullable |
| `n_grp_pharmacy_10mi` | INT64 | This counts pharmacies within 10 miles of the ZCTA population centroid. | not profiled | not profiled | — | nullable |
| `n_grp_pharmacy_20mi` | INT64 | This counts pharmacies within 20 miles of the ZCTA population centroid. | not profiled | not profiled | — | nullable |
| `n_grp_other_5mi` | INT64 | The number of stores in the other group, such as unbranded supermarkets within 5 straight-line miles of the ZIP-area center. | not profiled | not profiled | — | nullable |
| `n_grp_other_10mi` | INT64 | The number of stores in the other group, such as unbranded supermarkets within 10 straight-line miles of the ZIP-area center. | not profiled | not profiled | — | nullable |
| `n_grp_other_20mi` | INT64 | The number of stores in the other group, such as unbranded supermarkets within 20 straight-line miles of the ZIP-area center. | not profiled | not profiled | — | nullable |
| `n_comp_5mi` | INT64 | The value counts competitor stores within five miles of the zip-area population centroid. | not profiled | not profiled | — | nullable |
| `n_comp_10mi` | INT64 | The value counts competitor stores within ten miles of the zip-area population centroid. | not profiled | not profiled | — | nullable |
| `n_comp_20mi` | INT64 | The value counts competitor stores within twenty miles of the zip-area population centroid. | not profiled | not profiled | — | nullable |
| `comp_per_wmt_10mi` | FLOAT64 | The number of competing stores per Walmart store within 10 miles of the ZCTA. | not profiled | not profiled | — | nullable |
| `n_grocery_10mi` | INT64 | The number of grocery stores within 10 miles of the ZIP code area population centroid. | not profiled | not profiled | — | nullable |
| `premium_share_grocery_10mi` | FLOAT64 | This is the share of grocery stores within 10 miles classified as premium. | not profiled | not profiled | — | nullable |
| `club_ratio_20mi` | FLOAT64 | The combined count of Costco and BJ’s stores divided by the count of Sam’s Club stores within 20 miles of the ZIP-area center. | not profiled | not profiled | — | nullable |
| `club_share_nonwmt_20mi` | FLOAT64 | This is the share of non-Walmart stores within 20 miles of the ZCTA that are club-format stores. | not profiled | not profiled | — | nullable |
| `dollar_per_10k_10mi` | FLOAT64 | The number of OpenStreetMap dollar stores per 10,000 residents within 10 miles of the ZIP-area center. | not profiled | not profiled | — | nullable |
| `zbp_dollar_10mi` | INT64 | The number of dollar and variety store establishments from 2023 ZIP Business Patterns in ZIP areas within 10 miles of the ZIP-area center. | not profiled | not profiled | — | nullable |
| `dollar_zbp_per_10k_10mi` | FLOAT64 | The number of 2023 ZIP Business Patterns dollar and variety store establishments per 10,000 residents within 10 miles of the ZIP-area center. | not profiled | not profiled | — | nullable |
| `walmart_is_nearest` | BOOL | Walmart is nearest | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `zcta5` | syn_zcta5_1 | syn_zcta5_2 | syn_zcta5_3 |
| `state_fips` | syn_state_fips_1 | syn_state_fips_2 | syn_state_fips_3 |
| `centroid` | syn_centroid_1 | syn_centroid_2 | syn_centroid_3 |
| `centroid_method` | syn_centroid_met_1 | syn_centroid_met_2 | syn_centroid_met_3 |
| `in_store_extract` | true | false | false |
| `population` | 1 | 3 | 0 |
| `pop_10mi` | 1 | 3 | 0 |
| `n_walmart_supercenter_5mi` | 1 | 3 | 0 |
| `n_walmart_supercenter_10mi` | 1 | 3 | 0 |
| `n_walmart_supercenter_20mi` | 1 | 3 | 0 |
| `dist_walmart_supercenter_mi` | 12.48 | 3.97 | 0.0 |
| `n_walmart_neighborhood_market_5mi` | 1 | 3 | 0 |
| `n_walmart_neighborhood_market_10mi` | 1 | 3 | 0 |
| `n_walmart_neighborhood_market_20mi` | 1 | 3 | 0 |
| `dist_walmart_neighborhood_market_mi` | 12.48 | 3.97 | 0.0 |
| `n_walmart_other_5mi` | 1 | 3 | 0 |
| `n_walmart_other_10mi` | 1 | 3 | 0 |
| `n_walmart_other_20mi` | 1 | 3 | 0 |
| `dist_walmart_other_mi` | 12.48 | 3.97 | 0.0 |
| `n_sams_club_5mi` | 1 | 3 | 0 |
| `n_sams_club_10mi` | 1 | 3 | 0 |
| `n_sams_club_20mi` | 1 | 3 | 0 |
| `dist_sams_club_mi` | 12.48 | 3.97 | 0.0 |
| `n_costco_5mi` | 1 | 3 | 0 |
| `n_costco_10mi` | 1 | 3 | 0 |
| `n_costco_20mi` | 1 | 3 | 0 |
| `dist_costco_mi` | 12.48 | 3.97 | 0.0 |
| `n_bjs_5mi` | 1 | 3 | 0 |
| `n_bjs_10mi` | 1 | 3 | 0 |
| `n_bjs_20mi` | 1 | 3 | 0 |
| `dist_bjs_mi` | 12.48 | 3.97 | 0.0 |
| `n_target_5mi` | 1 | 3 | 0 |
| `n_target_10mi` | 1 | 3 | 0 |
| `n_target_20mi` | 1 | 3 | 0 |
| `dist_target_mi` | 12.48 | 3.97 | 0.0 |
| `n_meijer_5mi` | 1 | 3 | 0 |
| `n_meijer_10mi` | 1 | 3 | 0 |
| `n_meijer_20mi` | 1 | 3 | 0 |
| `dist_meijer_mi` | 12.48 | 3.97 | 0.0 |
| `n_kroger_family_5mi` | 1 | 3 | 0 |
| `n_kroger_family_10mi` | 1 | 3 | 0 |
| `n_kroger_family_20mi` | 1 | 3 | 0 |
| `dist_kroger_family_mi` | 12.48 | 3.97 | 0.0 |
| `n_albertsons_family_5mi` | 1 | 3 | 0 |
| `n_albertsons_family_10mi` | 1 | 3 | 0 |
| `n_albertsons_family_20mi` | 1 | 3 | 0 |
| `dist_albertsons_family_mi` | 12.48 | 3.97 | 0.0 |
| `n_publix_5mi` | 1 | 3 | 0 |
| `n_publix_10mi` | 1 | 3 | 0 |
| `n_publix_20mi` | 1 | 3 | 0 |
| `dist_publix_mi` | 12.48 | 3.97 | 0.0 |
| `n_heb_5mi` | 1 | 3 | 0 |
| `n_heb_10mi` | 1 | 3 | 0 |
| `n_heb_20mi` | 1 | 3 | 0 |
| `dist_heb_mi` | 12.48 | 3.97 | 0.0 |
| `n_amazon_fresh_5mi` | 1 | 3 | 0 |
| `n_amazon_fresh_10mi` | 1 | 3 | 0 |
| `n_amazon_fresh_20mi` | 1 | 3 | 0 |
| `dist_amazon_fresh_mi` | 12.48 | 3.97 | 0.0 |
| `n_other_chain_supermarket_5mi` | 1 | 3 | 0 |
| `n_other_chain_supermarket_10mi` | 1 | 3 | 0 |
| `n_other_chain_supermarket_20mi` | 1 | 3 | 0 |
| `dist_other_chain_supermarket_mi` | 12.48 | 3.97 | 0.0 |
| `n_aldi_5mi` | 1 | 3 | 0 |
| `n_aldi_10mi` | 1 | 3 | 0 |
| `n_aldi_20mi` | 1 | 3 | 0 |
| `dist_aldi_mi` | 12.48 | 3.97 | 0.0 |
| `n_lidl_5mi` | 1 | 3 | 0 |
| `n_lidl_10mi` | 1 | 3 | 0 |
| `n_lidl_20mi` | 1 | 3 | 0 |
| `dist_lidl_mi` | 12.48 | 3.97 | 0.0 |
| `n_save_a_lot_5mi` | 1 | 3 | 0 |
| `n_save_a_lot_10mi` | 1 | 3 | 0 |
| `n_save_a_lot_20mi` | 1 | 3 | 0 |
| `dist_save_a_lot_mi` | 12.48 | 3.97 | 0.0 |
| `n_grocery_outlet_5mi` | 1 | 3 | 0 |
| `n_grocery_outlet_10mi` | 1 | 3 | 0 |
| `n_grocery_outlet_20mi` | 1 | 3 | 0 |
| `dist_grocery_outlet_mi` | 12.48 | 3.97 | 0.0 |
| `n_winco_5mi` | 1 | 3 | 0 |
| `n_winco_10mi` | 1 | 3 | 0 |
| `n_winco_20mi` | 1 | 3 | 0 |
| `dist_winco_mi` | 12.48 | 3.97 | 0.0 |
| `n_whole_foods_5mi` | 1 | 3 | 0 |
| `n_whole_foods_10mi` | 1 | 3 | 0 |
| `n_whole_foods_20mi` | 1 | 3 | 0 |
| `dist_whole_foods_mi` | 12.48 | 3.97 | 0.0 |
| `n_trader_joes_5mi` | 1 | 3 | 0 |
| `n_trader_joes_10mi` | 1 | 3 | 0 |
| `n_trader_joes_20mi` | 1 | 3 | 0 |
| `dist_trader_joes_mi` | 12.48 | 3.97 | 0.0 |
| `n_sprouts_5mi` | 1 | 3 | 0 |
| `n_sprouts_10mi` | 1 | 3 | 0 |
| `n_sprouts_20mi` | 1 | 3 | 0 |
| `dist_sprouts_mi` | 12.48 | 3.97 | 0.0 |
| `n_fresh_market_5mi` | 1 | 3 | 0 |
| `n_fresh_market_10mi` | 1 | 3 | 0 |
| `n_fresh_market_20mi` | 1 | 3 | 0 |
| `dist_fresh_market_mi` | 12.48 | 3.97 | 0.0 |
| `n_natural_grocers_5mi` | 1 | 3 | 0 |
| `n_natural_grocers_10mi` | 1 | 3 | 0 |
| `n_natural_grocers_20mi` | 1 | 3 | 0 |
| `dist_natural_grocers_mi` | 12.48 | 3.97 | 0.0 |
| `n_dollar_general_5mi` | 1 | 3 | 0 |
| `n_dollar_general_10mi` | 1 | 3 | 0 |
| `n_dollar_general_20mi` | 1 | 3 | 0 |
| `dist_dollar_general_mi` | 12.48 | 3.97 | 0.0 |
| `n_dollar_tree_5mi` | 1 | 3 | 0 |
| `n_dollar_tree_10mi` | 1 | 3 | 0 |
| `n_dollar_tree_20mi` | 1 | 3 | 0 |
| `dist_dollar_tree_mi` | 12.48 | 3.97 | 0.0 |
| `n_family_dollar_5mi` | 1 | 3 | 0 |
| `n_family_dollar_10mi` | 1 | 3 | 0 |
| `n_family_dollar_20mi` | 1 | 3 | 0 |
| `dist_family_dollar_mi` | 12.48 | 3.97 | 0.0 |
| `n_cvs_5mi` | 1 | 3 | 0 |
| `n_cvs_10mi` | 1 | 3 | 0 |
| `n_cvs_20mi` | 1 | 3 | 0 |
| `dist_cvs_mi` | 12.48 | 3.97 | 0.0 |
| `n_walgreens_5mi` | 1 | 3 | 0 |
| `n_walgreens_10mi` | 1 | 3 | 0 |
| `n_walgreens_20mi` | 1 | 3 | 0 |
| `dist_walgreens_mi` | 12.48 | 3.97 | 0.0 |
| `n_rite_aid_5mi` | 1 | 3 | 0 |
| `n_rite_aid_10mi` | 1 | 3 | 0 |
| `n_rite_aid_20mi` | 1 | 3 | 0 |
| `dist_rite_aid_mi` | 12.48 | 3.97 | 0.0 |
| `n_other_supermarket_5mi` | 1 | 3 | 0 |
| `n_other_supermarket_10mi` | 1 | 3 | 0 |
| `n_other_supermarket_20mi` | 1 | 3 | 0 |
| `dist_other_supermarket_mi` | 12.48 | 3.97 | 0.0 |
| `n_walmart_any_5mi` | 1 | 3 | 0 |
| `n_walmart_any_10mi` | 1 | 3 | 0 |
| `n_walmart_any_20mi` | 1 | 3 | 0 |
| `dist_walmart_any_mi` | 12.48 | 3.97 | 0.0 |
| `dist_grp_warehouse_club_mi` | 12.48 | 3.97 | 0.0 |
| `dist_grp_mass_mi` | 12.48 | 3.97 | 0.0 |
| `dist_grp_premium_grocer_mi` | 12.48 | 3.97 | 0.0 |
| `dist_grp_discount_grocer_mi` | 12.48 | 3.97 | 0.0 |
| `dist_grp_conventional_grocer_mi` | 12.48 | 3.97 | 0.0 |
| `dist_grp_dollar_mi` | 12.48 | 3.97 | 0.0 |
| `dist_grp_pharmacy_mi` | 12.48 | 3.97 | 0.0 |
| `dist_grp_other_mi` | 12.48 | 3.97 | 0.0 |
| `dist_mass_grocer_comp_mi` | 12.48 | 3.97 | 0.0 |
| `n_grp_warehouse_club_5mi` | 1 | 3 | 0 |
| `n_grp_warehouse_club_10mi` | 1 | 3 | 0 |
| `n_grp_warehouse_club_20mi` | 1 | 3 | 0 |
| `n_grp_mass_5mi` | 1 | 3 | 0 |
| `n_grp_mass_10mi` | 1 | 3 | 0 |
| `n_grp_mass_20mi` | 1 | 3 | 0 |
| `n_grp_premium_grocer_5mi` | 1 | 3 | 0 |
| `n_grp_premium_grocer_10mi` | 1 | 3 | 0 |
| `n_grp_premium_grocer_20mi` | 1 | 3 | 0 |
| `n_grp_discount_grocer_5mi` | 1 | 3 | 0 |
| `n_grp_discount_grocer_10mi` | 1 | 3 | 0 |
| `n_grp_discount_grocer_20mi` | 1 | 3 | 0 |
| `n_grp_conventional_grocer_5mi` | 1 | 3 | 0 |
| `n_grp_conventional_grocer_10mi` | 1 | 3 | 0 |
| `n_grp_conventional_grocer_20mi` | 1 | 3 | 0 |
| `n_grp_dollar_5mi` | 1 | 3 | 0 |
| `n_grp_dollar_10mi` | 1 | 3 | 0 |
| `n_grp_dollar_20mi` | 1 | 3 | 0 |
| `n_grp_pharmacy_5mi` | 1 | 3 | 0 |
| `n_grp_pharmacy_10mi` | 1 | 3 | 0 |
| `n_grp_pharmacy_20mi` | 1 | 3 | 0 |
| `n_grp_other_5mi` | 1 | 3 | 0 |
| `n_grp_other_10mi` | 1 | 3 | 0 |
| `n_grp_other_20mi` | 1 | 3 | 0 |
| `n_comp_5mi` | 1 | 3 | 0 |
| `n_comp_10mi` | 1 | 3 | 0 |
| `n_comp_20mi` | 1 | 3 | 0 |
| `comp_per_wmt_10mi` | 12.48 | 3.97 | 0.0 |
| `n_grocery_10mi` | 1 | 3 | 0 |
| `premium_share_grocery_10mi` | 12.48 | 3.97 | 0.0 |
| `club_ratio_20mi` | 12.48 | 3.97 | 0.0 |
| `club_share_nonwmt_20mi` | 12.48 | 3.97 | 0.0 |
| `dollar_per_10k_10mi` | 12.48 | 3.97 | 0.0 |
| `zbp_dollar_10mi` | 1 | 3 | 0 |
| `dollar_zbp_per_10k_10mi` | 12.48 | 3.97 | 0.0 |
| `walmart_is_nearest` | true | false | false |

## Evidence

- TABLES: `53c20673-5f52-4102-be31-dfa9978fb3ab` (dataset metadata query).
- COLUMNS: `ab39b48f-ec9b-4ddc-934e-d32be7f163fc` (dataset metadata query).
- COLUMN_FIELD_PATHS: `b0f5b017-5b37-4dab-9cf8-35f60c13d479` (dataset metadata query).
- TABLE_OPTIONS: `ea3f37c6-3f9a-4ab3-92a5-3684662d06ce` (dataset metadata query).
- PARTITIONS: `2fcf07ef-538b-48b8-80e6-dd1c1485e50c` (dataset metadata query).
- VIEWS: `58bea679-7087-4bf1-97bb-b2b8f777ed73` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
