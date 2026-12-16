# wmt-rev-cdi-prod.campaign_raw.geo_fema_nri_zcta_v1

- **Logical names:** `geo_fema_nri_zcta@1`
- **Layer/status:** raw / migrated_copy_only; BigQuery: **CLONE**.
- **What a row means:** FEMA National Risk Index rolled up from census tracts to ZIP areas (ZCTA): expected yearly loss, risk and resilience scores, and per-hazard loss for 18 hazards.
- **Declared grain:** zip_code_tabulation_area_5_id. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** no date column to no date column, static table, written once (see Created date). Gaps: not applicable.
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 33,791 rows, 20.4 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/geo_fema_nri_zcta/spec.yaml` (see sibling README and SQL)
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

BigQuery description: "FEMA National Risk Index v1.20 (December 2025), table format (files dated 2025-12-18). Source: https://www.fema.gov/about/reports-and-data/openfema/nri/v120/ (page https://www.fema.gov/about/openfema/data-sets/national-risk-index-data). Downloaded 2026-12-02. Licence: public OpenFEMA data; cite FEMA NRI v1.20 and the download date; required notice: not endorsed by FEMA. as_of=2025-12; tract table rolled up to 2020 ZCTA with cce_geo_census_zcta_tract_v1: dollars and population split by tract land share; scores = land-split-population-weighted mean of tract scores (tract-level percentiles, not ZCTA percentiles). script=geo/scripts/parse_g2.py + load_g2.sh; built=2026-12-03T05:45:08Z; see geo/SOURCES.md"

- Upstream: [wmt-rev-cdi-prod.persona_labeling_scratch.cce_geo_fema_nri_zcta_v1](cce_geo_fema_nri_zcta_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `zip_code_tabulation_area_5_id` | STRING | The five-digit identifier for the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `tract_count` | INT64 | Counts the census tracts represented in the ZCTA-level data. | not profiled | not profiled | — | nullable |
| `population` | FLOAT64 | Population | not profiled | not profiled | — | nullable |
| `building_value` | FLOAT64 | This is the FEMA-reported value of buildings in the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `agricultural_value` | FLOAT64 | This gives the agricultural value represented in the FEMA risk data for the ZIP area. | not profiled | not profiled | — | nullable |
| `area_square_miles` | FLOAT64 | This records the area of the ZIP Code Tabulation Area in square miles. | not profiled | not profiled | — | nullable |
| `risk_value` | FLOAT64 | Risk value | not profiled | not profiled | — | nullable |
| `expected_annual_loss_total_amount` | FLOAT64 | Measures total annualized expected natural-hazard losses in the zip area. | not profiled | not profiled | — | nullable |
| `expected_annual_loss_building_amount` | FLOAT64 | Measures annualized expected natural-hazard losses to buildings in the zip area. | not profiled | not profiled | — | nullable |
| `expected_annual_loss_population_amount` | FLOAT64 | Measures annualized expected natural-hazard losses associated with the population in the zip area. | not profiled | not profiled | — | nullable |
| `expected_annual_loss_population_equivalence_amount` | FLOAT64 | Expresses the zip area's annualized expected natural-hazard loss using the population-equivalence measure. | not profiled | not profiled | — | nullable |
| `expected_annual_loss_agriculture_amount` | FLOAT64 | Measures annualized expected natural-hazard losses to agriculture in the zip area. | not profiled | not profiled | — | nullable |
| `avalanche_expected_annual_loss_total` | FLOAT64 | This records the FEMA estimate of total expected annual loss from avalanches in the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `coastal_flooding_expected_annual_loss_total` | FLOAT64 | This is the FEMA estimate of total expected annual loss from coastal flooding in the ZCTA. | not profiled | not profiled | — | nullable |
| `coastal_wave_expected_annual_loss_total` | FLOAT64 | This is the total expected annual loss attributed to coastal wave hazards in the zip area. | not profiled | not profiled | — | nullable |
| `drought_expected_annual_loss_total` | FLOAT64 | This is the FEMA estimate of total expected annual loss from drought in the zip area. | not profiled | not profiled | — | nullable |
| `earthquake_expected_annual_loss_total` | FLOAT64 | This is FEMA's estimate of total annualized expected loss from earthquakes for the ZCTA. | not profiled | not profiled | — | nullable |
| `hail_expected_annual_loss_total` | FLOAT64 | This is the FEMA estimate of total expected annual loss from hail in the zip area. | not profiled | not profiled | — | nullable |
| `heat_wave_expected_annual_loss_amount` | FLOAT64 | This is the FEMA-estimated total annual loss from heat waves for the ZCTA. | not profiled | not profiled | — | nullable |
| `hurricane_expected_annual_loss_amount` | FLOAT64 | This is the FEMA-estimated total annual loss from hurricanes for the ZCTA. | not profiled | not profiled | — | nullable |
| `ice_storm_expected_annual_loss_total` | FLOAT64 | The FEMA estimate of total expected annual loss from ice storms for the ZCTA. | not profiled | not profiled | — | nullable |
| `inland_flooding_expected_annual_loss_amount` | FLOAT64 | This is the FEMA-estimated total annual loss from inland flooding for the ZCTA. | not profiled | not profiled | — | nullable |
| `landslide_expected_annual_loss_total` | FLOAT64 | This is the FEMA estimated total annual loss from landslides for the ZCTA. | not profiled | not profiled | — | nullable |
| `lightning_expected_annual_loss_total` | FLOAT64 | This is the FEMA estimated total annual loss from lightning for the ZCTA. | not profiled | not profiled | — | nullable |
| `strong_wind_expected_annual_loss_amount` | FLOAT64 | This is the expected annual loss amount attributed to strong wind risk for the ZCTA. | not profiled | not profiled | — | nullable |
| `tornado_expected_annual_loss_total` | FLOAT64 | This is FEMA's estimated total annual loss associated with tornado hazards in the zip area. | not profiled | not profiled | — | nullable |
| `tsunami_expected_annual_loss_total` | FLOAT64 | This is FEMA's estimated total annual loss associated with tsunami hazards in the zip area. | not profiled | not profiled | — | nullable |
| `volcanic_hazard_expected_annual_loss` | FLOAT64 | Measures expected annual loss from volcanic hazards for the ZCTA. | not profiled | not profiled | — | nullable |
| `wildfire_expected_annual_loss_total` | FLOAT64 | This estimates the total expected annual loss from wildfire for the zip code area. | not profiled | not profiled | — | nullable |
| `winter_weather_expected_annual_loss_total` | FLOAT64 | This estimates the total expected annual loss from winter weather for the zip code area. | not profiled | not profiled | — | nullable |
| `risk_score` | FLOAT64 | Risk score | not profiled | not profiled | — | nullable |
| `expected_annual_loss_risk_score` | FLOAT64 | Gives the zip area a score based on its expected annual loss from natural hazards. | not profiled | not profiled | — | nullable |
| `annualized_loss_rate_building_value` | FLOAT64 | This gives the annualized loss rate associated with building value in the ZIP area. | not profiled | not profiled | — | nullable |
| `annualized_loss_rate_population` | FLOAT64 | This records the FEMA annualized loss rate associated with population in each ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `annualized_loss_rate_national_percentile` | FLOAT64 | This gives the ZIP area's national percentile for its annualized loss rate. | not profiled | not profiled | — | nullable |
| `social_vulnerability_score` | FLOAT64 | This is the FEMA social vulnerability score for the ZCTA. | not profiled | not profiled | — | nullable |
| `community_resilience_score` | FLOAT64 | This is the FEMA community resilience score for the zip area. | not profiled | not profiled | — | nullable |
| `community_resilience_value` | FLOAT64 | This is the FEMA community resilience value for the zip area. | not profiled | not profiled | — | nullable |
| `community_risk_factor_value` | FLOAT64 | The average community risk factor across census tract portions in the ZIP area weighted by their allocated populations. | not profiled | not profiled | — | nullable |
| `avalanche_risk_score` | FLOAT64 | This records the FEMA avalanche risk score for the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `coastal_flooding_risk_score` | FLOAT64 | This is the FEMA risk score for coastal flooding in the ZCTA. | not profiled | not profiled | — | nullable |
| `coastal_wave_risk_score` | FLOAT64 | This is the FEMA risk score for coastal wave hazards in the zip area. | not profiled | not profiled | — | nullable |
| `drought_risk_measure` | FLOAT64 | This is a FEMA drought-risk measure for the zip area. | not profiled | not profiled | — | nullable |
| `earthquake_risk_score` | FLOAT64 | This is the FEMA National Risk Index risk score for earthquake hazards in the zip area. | not profiled | not profiled | — | nullable |
| `hail_risks` | FLOAT64 | Hail risks | not profiled | not profiled | — | nullable |
| `heat_wave_risk_score` | FLOAT64 | This is the FEMA National Risk Index score for heat-wave risk in the ZCTA. | not profiled | not profiled | — | nullable |
| `hurricane_risk_score` | FLOAT64 | This is the FEMA National Risk Index score for hurricane risk in the ZCTA. | not profiled | not profiled | — | nullable |
| `ice_storm_risk_score` | FLOAT64 | The FEMA risk score for ice storms in the ZCTA. | not profiled | not profiled | — | nullable |
| `inland_flooding_risk_score` | FLOAT64 | This is the FEMA National Risk Index score for inland-flooding risk in the ZCTA. | not profiled | not profiled | — | nullable |
| `landslide_risk_score` | FLOAT64 | This is the FEMA landslide risk score for the ZCTA. | not profiled | not profiled | — | nullable |
| `lightning_risk_score` | FLOAT64 | This is the FEMA lightning risk score for the ZCTA. | not profiled | not profiled | — | nullable |
| `strong_wind_risk_score` | FLOAT64 | This is the FEMA risk score for strong wind hazards in the ZCTA. | not profiled | not profiled | — | nullable |
| `tornado_risk_score` | FLOAT64 | This is FEMA's risk score for tornado hazards in the zip area. | not profiled | not profiled | — | nullable |
| `tsunami_risk_score` | FLOAT64 | This is FEMA's risk score for tsunami hazards in the zip area. | not profiled | not profiled | — | nullable |
| `volcanic_hazard_risk_score` | FLOAT64 | Gives the FEMA risk score for volcanic hazards in the ZCTA. | not profiled | not profiled | — | nullable |
| `wildfire_risk_score` | FLOAT64 | This holds the FEMA National Risk Index wildfire risk score for the zip code area. | not profiled | not profiled | — | nullable |
| `winter_weather_risk_score` | FLOAT64 | This holds the FEMA National Risk Index winter weather risk score for the zip code area. | not profiled | not profiled | — | nullable |
| `risk_rating_of_largest_tract` | STRING | This gives the FEMA risk rating for the most populous census tract in the zip area. | not profiled | not profiled | — | nullable |
| `social_vulnerability_rating_of_largest_tract` | STRING | This is the FEMA social vulnerability rating for the largest census tract associated with the ZCTA. | not profiled | not profiled | — | nullable |
| `community_resilience_rating_of_largest_tract` | STRING | This gives the FEMA resilience rating for the most populous census tract in the zip area. | not profiled | not profiled | — | nullable |
| `expected_annual_loss_per_person` | FLOAT64 | The estimated annual dollar loss from natural hazards in the ZIP area divided by its allocated population. | not profiled | not profiled | — | nullable |
| `expected_annual_loss_building_rate` | FLOAT64 | Measures the expected annual loss rate associated with buildings in the zip area. | not profiled | not profiled | — | nullable |
| `national_risk_index_version` | STRING | Identifies the version of the FEMA National Risk Index used for the geographic data. | not profiled | not profiled | — | nullable |
| `weighting` | STRING | Weighting | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false): a copy-only table; the runner never writes it and the migrated v1 table is not replaced.
- A ZCTA score is a population-weighted average of tract percentile ranks, not a ZCTA percentile. Do not compare it with county scores. Use dollar measures such as expected loss per person to compare ZCTAs.
- Tracts are split over ZCTAs by land area, not by people, so counts in split rural ZCTAs are approximate.
- Puerto Rico and the island areas have loss values but no composite scores: 149 ZCTAs (132 in Puerto Rico) have an empty risk score.
- The download happened after the 2026-08-31 cut. The content is dated 2025-12-18, which is what the as-of check uses.
- Keep the FEMA notice on any output that uses these columns.
- The old scratch table was loaded with an explicit expiry of 2027-05-31 00:00 UTC. Whether the migrated copy in campaign_raw kept it was not checked here (no table metadata was read). Project rules say none of our tables expires; check the copy's expiry before relying on it.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `zip_code_tabulation_area_5_id` | syn_zip_code_tab_1 | syn_zip_code_tab_2 | syn_zip_code_tab_3 |
| `tract_count` | 1 | 3 | 0 |
| `population` | 12.48 | 3.97 | 0.0 |
| `building_value` | 12.48 | 3.97 | 0.0 |
| `agricultural_value` | 12.48 | 3.97 | 0.0 |
| `area_square_miles` | 12.48 | 3.97 | 0.0 |
| `risk_value` | 12.48 | 3.97 | 0.0 |
| `expected_annual_loss_total_amount` | 12.48 | 3.97 | 0.0 |
| `expected_annual_loss_building_amount` | 12.48 | 3.97 | 0.0 |
| `expected_annual_loss_population_amount` | 12.48 | 3.97 | 0.0 |
| `expected_annual_loss_population_equivalence_amount` | 12.48 | 3.97 | 0.0 |
| `expected_annual_loss_agriculture_amount` | 12.48 | 3.97 | 0.0 |
| `avalanche_expected_annual_loss_total` | 12.48 | 3.97 | 0.0 |
| `coastal_flooding_expected_annual_loss_total` | 12.48 | 3.97 | 0.0 |
| `coastal_wave_expected_annual_loss_total` | 12.48 | 3.97 | 0.0 |
| `drought_expected_annual_loss_total` | 12.48 | 3.97 | 0.0 |
| `earthquake_expected_annual_loss_total` | 12.48 | 3.97 | 0.0 |
| `hail_expected_annual_loss_total` | 12.48 | 3.97 | 0.0 |
| `heat_wave_expected_annual_loss_amount` | 12.48 | 3.97 | 0.0 |
| `hurricane_expected_annual_loss_amount` | 12.48 | 3.97 | 0.0 |
| `ice_storm_expected_annual_loss_total` | 12.48 | 3.97 | 0.0 |
| `inland_flooding_expected_annual_loss_amount` | 12.48 | 3.97 | 0.0 |
| `landslide_expected_annual_loss_total` | 12.48 | 3.97 | 0.0 |
| `lightning_expected_annual_loss_total` | 12.48 | 3.97 | 0.0 |
| `strong_wind_expected_annual_loss_amount` | 12.48 | 3.97 | 0.0 |
| `tornado_expected_annual_loss_total` | 12.48 | 3.97 | 0.0 |
| `tsunami_expected_annual_loss_total` | 12.48 | 3.97 | 0.0 |
| `volcanic_hazard_expected_annual_loss` | 12.48 | 3.97 | 0.0 |
| `wildfire_expected_annual_loss_total` | 12.48 | 3.97 | 0.0 |
| `winter_weather_expected_annual_loss_total` | 12.48 | 3.97 | 0.0 |
| `risk_score` | 12.48 | 3.97 | 0.0 |
| `expected_annual_loss_risk_score` | 12.48 | 3.97 | 0.0 |
| `annualized_loss_rate_building_value` | 12.48 | 3.97 | 0.0 |
| `annualized_loss_rate_population` | 12.48 | 3.97 | 0.0 |
| `annualized_loss_rate_national_percentile` | 12.48 | 3.97 | 0.0 |
| `social_vulnerability_score` | 12.48 | 3.97 | 0.0 |
| `community_resilience_score` | 12.48 | 3.97 | 0.0 |
| `community_resilience_value` | 12.48 | 3.97 | 0.0 |
| `community_risk_factor_value` | 12.48 | 3.97 | 0.0 |
| `avalanche_risk_score` | 12.48 | 3.97 | 0.0 |
| `coastal_flooding_risk_score` | 12.48 | 3.97 | 0.0 |
| `coastal_wave_risk_score` | 12.48 | 3.97 | 0.0 |
| `drought_risk_measure` | 12.48 | 3.97 | 0.0 |
| `earthquake_risk_score` | 12.48 | 3.97 | 0.0 |
| `hail_risks` | 12.48 | 3.97 | 0.0 |
| `heat_wave_risk_score` | 12.48 | 3.97 | 0.0 |
| `hurricane_risk_score` | 12.48 | 3.97 | 0.0 |
| `ice_storm_risk_score` | 12.48 | 3.97 | 0.0 |
| `inland_flooding_risk_score` | 12.48 | 3.97 | 0.0 |
| `landslide_risk_score` | 12.48 | 3.97 | 0.0 |
| `lightning_risk_score` | 12.48 | 3.97 | 0.0 |
| `strong_wind_risk_score` | 12.48 | 3.97 | 0.0 |
| `tornado_risk_score` | 12.48 | 3.97 | 0.0 |
| `tsunami_risk_score` | 12.48 | 3.97 | 0.0 |
| `volcanic_hazard_risk_score` | 12.48 | 3.97 | 0.0 |
| `wildfire_risk_score` | 12.48 | 3.97 | 0.0 |
| `winter_weather_risk_score` | 12.48 | 3.97 | 0.0 |
| `risk_rating_of_largest_tract` | syn_risk_rating__1 | syn_risk_rating__2 | syn_risk_rating__3 |
| `social_vulnerability_rating_of_largest_tract` | syn_social_vulne_1 | syn_social_vulne_2 | syn_social_vulne_3 |
| `community_resilience_rating_of_largest_tract` | syn_community_re_1 | syn_community_re_2 | syn_community_re_3 |
| `expected_annual_loss_per_person` | 12.48 | 3.97 | 0.0 |
| `expected_annual_loss_building_rate` | 12.48 | 3.97 | 0.0 |
| `national_risk_index_version` | syn_national_ris_1 | syn_national_ris_2 | syn_national_ris_3 |
| `weighting` | syn_weighting_1 | syn_weighting_2 | syn_weighting_3 |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
