# wmt-rev-cdi-prod.persona_labeling_scratch.cce_geo_fema_nri_zcta_v1

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** no date column to no date column, static table, written once (see Created date). Gaps: not applicable.
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 33,791 rows, 20.4 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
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

- Downstream: [wmt-rev-cdi-prod.campaign_raw.geo_fema_nri_zcta_v1](geo_fema_nri_zcta_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `zcta5` | STRING | The five-digit identifier for the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `n_tracts` | INT64 | Counts the census tracts represented in the ZCTA-level data. | not profiled | not profiled | — | nullable |
| `population` | FLOAT64 | Population | not profiled | not profiled | — | nullable |
| `buildvalue` | FLOAT64 | This is the FEMA-reported value of buildings in the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `agrivalue` | FLOAT64 | This gives the agricultural value represented in the FEMA risk data for the ZIP area. | not profiled | not profiled | — | nullable |
| `area_sqmi` | FLOAT64 | This records the area of the ZIP Code Tabulation Area in square miles. | not profiled | not profiled | — | nullable |
| `risk_value` | FLOAT64 | Risk value | not profiled | not profiled | — | nullable |
| `eal_valt` | FLOAT64 | Measures total annualized expected natural-hazard losses in the zip area. | not profiled | not profiled | — | nullable |
| `eal_valb` | FLOAT64 | Measures annualized expected natural-hazard losses to buildings in the zip area. | not profiled | not profiled | — | nullable |
| `eal_valp` | FLOAT64 | Measures annualized expected natural-hazard losses associated with the population in the zip area. | not profiled | not profiled | — | nullable |
| `eal_valpe` | FLOAT64 | Expresses the zip area's annualized expected natural-hazard loss using the population-equivalence measure. | not profiled | not profiled | — | nullable |
| `eal_vala` | FLOAT64 | Measures annualized expected natural-hazard losses to agriculture in the zip area. | not profiled | not profiled | — | nullable |
| `avln_ealt` | FLOAT64 | This records the FEMA estimate of total expected annual loss from avalanches in the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `cfld_ealt` | FLOAT64 | This is the FEMA estimate of total expected annual loss from coastal flooding in the ZCTA. | not profiled | not profiled | — | nullable |
| `cwav_ealt` | FLOAT64 | This is the total expected annual loss attributed to coastal wave hazards in the zip area. | not profiled | not profiled | — | nullable |
| `drgt_ealt` | FLOAT64 | This is the FEMA estimate of total expected annual loss from drought in the zip area. | not profiled | not profiled | — | nullable |
| `erqk_ealt` | FLOAT64 | This is FEMA's estimate of total annualized expected loss from earthquakes for the ZCTA. | not profiled | not profiled | — | nullable |
| `hail_ealt` | FLOAT64 | This is the FEMA estimate of total expected annual loss from hail in the zip area. | not profiled | not profiled | — | nullable |
| `hwav_ealt` | FLOAT64 | This is the FEMA-estimated total annual loss from heat waves for the ZCTA. | not profiled | not profiled | — | nullable |
| `hrcn_ealt` | FLOAT64 | This is the FEMA-estimated total annual loss from hurricanes for the ZCTA. | not profiled | not profiled | — | nullable |
| `istm_ealt` | FLOAT64 | The FEMA estimate of total expected annual loss from ice storms for the ZCTA. | not profiled | not profiled | — | nullable |
| `ifld_ealt` | FLOAT64 | This is the FEMA-estimated total annual loss from inland flooding for the ZCTA. | not profiled | not profiled | — | nullable |
| `lnds_ealt` | FLOAT64 | This is the FEMA estimated total annual loss from landslides for the ZCTA. | not profiled | not profiled | — | nullable |
| `ltng_ealt` | FLOAT64 | This is the FEMA estimated total annual loss from lightning for the ZCTA. | not profiled | not profiled | — | nullable |
| `swnd_ealt` | FLOAT64 | This is the expected annual loss amount attributed to strong wind risk for the ZCTA. | not profiled | not profiled | — | nullable |
| `trnd_ealt` | FLOAT64 | This is FEMA's estimated total annual loss associated with tornado hazards in the zip area. | not profiled | not profiled | — | nullable |
| `tsun_ealt` | FLOAT64 | This is FEMA's estimated total annual loss associated with tsunami hazards in the zip area. | not profiled | not profiled | — | nullable |
| `vlcn_ealt` | FLOAT64 | Measures expected annual loss from volcanic hazards for the ZCTA. | not profiled | not profiled | — | nullable |
| `wfir_ealt` | FLOAT64 | This estimates the total expected annual loss from wildfire for the zip code area. | not profiled | not profiled | — | nullable |
| `wntw_ealt` | FLOAT64 | This estimates the total expected annual loss from winter weather for the zip code area. | not profiled | not profiled | — | nullable |
| `risk_score` | FLOAT64 | Risk score | not profiled | not profiled | — | nullable |
| `eal_score` | FLOAT64 | Gives the zip area a score based on its expected annual loss from natural hazards. | not profiled | not profiled | — | nullable |
| `alr_valb` | FLOAT64 | This gives the annualized loss rate associated with building value in the ZIP area. | not profiled | not profiled | — | nullable |
| `alr_valp` | FLOAT64 | This records the FEMA annualized loss rate associated with population in each ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `alr_npctl` | FLOAT64 | This gives the ZIP area's national percentile for its annualized loss rate. | not profiled | not profiled | — | nullable |
| `sovi_score` | FLOAT64 | This is the FEMA social vulnerability score for the ZCTA. | not profiled | not profiled | — | nullable |
| `resl_score` | FLOAT64 | This is the FEMA community resilience score for the zip area. | not profiled | not profiled | — | nullable |
| `resl_value` | FLOAT64 | This is the FEMA community resilience value for the zip area. | not profiled | not profiled | — | nullable |
| `crf_value` | FLOAT64 | The average community risk factor across census tract portions in the ZIP area weighted by their allocated populations. | not profiled | not profiled | — | nullable |
| `avln_risks` | FLOAT64 | This records the FEMA avalanche risk score for the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `cfld_risks` | FLOAT64 | This is the FEMA risk score for coastal flooding in the ZCTA. | not profiled | not profiled | — | nullable |
| `cwav_risks` | FLOAT64 | This is the FEMA risk score for coastal wave hazards in the zip area. | not profiled | not profiled | — | nullable |
| `drgt_risks` | FLOAT64 | This is a FEMA drought-risk measure for the zip area. | not profiled | not profiled | — | nullable |
| `erqk_risks` | FLOAT64 | This is the FEMA National Risk Index risk score for earthquake hazards in the zip area. | not profiled | not profiled | — | nullable |
| `hail_risks` | FLOAT64 | Hail risks | not profiled | not profiled | — | nullable |
| `hwav_risks` | FLOAT64 | This is the FEMA National Risk Index score for heat-wave risk in the ZCTA. | not profiled | not profiled | — | nullable |
| `hrcn_risks` | FLOAT64 | This is the FEMA National Risk Index score for hurricane risk in the ZCTA. | not profiled | not profiled | — | nullable |
| `istm_risks` | FLOAT64 | The FEMA risk score for ice storms in the ZCTA. | not profiled | not profiled | — | nullable |
| `ifld_risks` | FLOAT64 | This is the FEMA National Risk Index score for inland-flooding risk in the ZCTA. | not profiled | not profiled | — | nullable |
| `lnds_risks` | FLOAT64 | This is the FEMA landslide risk score for the ZCTA. | not profiled | not profiled | — | nullable |
| `ltng_risks` | FLOAT64 | This is the FEMA lightning risk score for the ZCTA. | not profiled | not profiled | — | nullable |
| `swnd_risks` | FLOAT64 | This is the FEMA risk score for strong wind hazards in the ZCTA. | not profiled | not profiled | — | nullable |
| `trnd_risks` | FLOAT64 | This is FEMA's risk score for tornado hazards in the zip area. | not profiled | not profiled | — | nullable |
| `tsun_risks` | FLOAT64 | This is FEMA's risk score for tsunami hazards in the zip area. | not profiled | not profiled | — | nullable |
| `vlcn_risks` | FLOAT64 | Gives the FEMA risk score for volcanic hazards in the ZCTA. | not profiled | not profiled | — | nullable |
| `wfir_risks` | FLOAT64 | This holds the FEMA National Risk Index wildfire risk score for the zip code area. | not profiled | not profiled | — | nullable |
| `wntw_risks` | FLOAT64 | This holds the FEMA National Risk Index winter weather risk score for the zip code area. | not profiled | not profiled | — | nullable |
| `risk_ratng_of_largest_tract` | STRING | This gives the FEMA risk rating for the most populous census tract in the zip area. | not profiled | not profiled | — | nullable |
| `sovi_ratng_of_largest_tract` | STRING | This is the FEMA social vulnerability rating for the largest census tract associated with the ZCTA. | not profiled | not profiled | — | nullable |
| `resl_ratng_of_largest_tract` | STRING | This gives the FEMA resilience rating for the most populous census tract in the zip area. | not profiled | not profiled | — | nullable |
| `eal_valt_per_capita` | FLOAT64 | The estimated annual dollar loss from natural hazards in the ZIP area divided by its allocated population. | not profiled | not profiled | — | nullable |
| `eal_rate_building` | FLOAT64 | Measures the expected annual loss rate associated with buildings in the zip area. | not profiled | not profiled | — | nullable |
| `nri_version` | STRING | Identifies the version of the FEMA National Risk Index used for the geographic data. | not profiled | not profiled | — | nullable |
| `weighting` | STRING | Weighting | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `zcta5` | syn_zcta5_1 | syn_zcta5_2 | syn_zcta5_3 |
| `n_tracts` | 1 | 3 | 0 |
| `population` | 12.48 | 3.97 | 0.0 |
| `buildvalue` | 12.48 | 3.97 | 0.0 |
| `agrivalue` | 12.48 | 3.97 | 0.0 |
| `area_sqmi` | 12.48 | 3.97 | 0.0 |
| `risk_value` | 12.48 | 3.97 | 0.0 |
| `eal_valt` | 12.48 | 3.97 | 0.0 |
| `eal_valb` | 12.48 | 3.97 | 0.0 |
| `eal_valp` | 12.48 | 3.97 | 0.0 |
| `eal_valpe` | 12.48 | 3.97 | 0.0 |
| `eal_vala` | 12.48 | 3.97 | 0.0 |
| `avln_ealt` | 12.48 | 3.97 | 0.0 |
| `cfld_ealt` | 12.48 | 3.97 | 0.0 |
| `cwav_ealt` | 12.48 | 3.97 | 0.0 |
| `drgt_ealt` | 12.48 | 3.97 | 0.0 |
| `erqk_ealt` | 12.48 | 3.97 | 0.0 |
| `hail_ealt` | 12.48 | 3.97 | 0.0 |
| `hwav_ealt` | 12.48 | 3.97 | 0.0 |
| `hrcn_ealt` | 12.48 | 3.97 | 0.0 |
| `istm_ealt` | 12.48 | 3.97 | 0.0 |
| `ifld_ealt` | 12.48 | 3.97 | 0.0 |
| `lnds_ealt` | 12.48 | 3.97 | 0.0 |
| `ltng_ealt` | 12.48 | 3.97 | 0.0 |
| `swnd_ealt` | 12.48 | 3.97 | 0.0 |
| `trnd_ealt` | 12.48 | 3.97 | 0.0 |
| `tsun_ealt` | 12.48 | 3.97 | 0.0 |
| `vlcn_ealt` | 12.48 | 3.97 | 0.0 |
| `wfir_ealt` | 12.48 | 3.97 | 0.0 |
| `wntw_ealt` | 12.48 | 3.97 | 0.0 |
| `risk_score` | 12.48 | 3.97 | 0.0 |
| `eal_score` | 12.48 | 3.97 | 0.0 |
| `alr_valb` | 12.48 | 3.97 | 0.0 |
| `alr_valp` | 12.48 | 3.97 | 0.0 |
| `alr_npctl` | 12.48 | 3.97 | 0.0 |
| `sovi_score` | 12.48 | 3.97 | 0.0 |
| `resl_score` | 12.48 | 3.97 | 0.0 |
| `resl_value` | 12.48 | 3.97 | 0.0 |
| `crf_value` | 12.48 | 3.97 | 0.0 |
| `avln_risks` | 12.48 | 3.97 | 0.0 |
| `cfld_risks` | 12.48 | 3.97 | 0.0 |
| `cwav_risks` | 12.48 | 3.97 | 0.0 |
| `drgt_risks` | 12.48 | 3.97 | 0.0 |
| `erqk_risks` | 12.48 | 3.97 | 0.0 |
| `hail_risks` | 12.48 | 3.97 | 0.0 |
| `hwav_risks` | 12.48 | 3.97 | 0.0 |
| `hrcn_risks` | 12.48 | 3.97 | 0.0 |
| `istm_risks` | 12.48 | 3.97 | 0.0 |
| `ifld_risks` | 12.48 | 3.97 | 0.0 |
| `lnds_risks` | 12.48 | 3.97 | 0.0 |
| `ltng_risks` | 12.48 | 3.97 | 0.0 |
| `swnd_risks` | 12.48 | 3.97 | 0.0 |
| `trnd_risks` | 12.48 | 3.97 | 0.0 |
| `tsun_risks` | 12.48 | 3.97 | 0.0 |
| `vlcn_risks` | 12.48 | 3.97 | 0.0 |
| `wfir_risks` | 12.48 | 3.97 | 0.0 |
| `wntw_risks` | 12.48 | 3.97 | 0.0 |
| `risk_ratng_of_largest_tract` | syn_risk_ratng_o_1 | syn_risk_ratng_o_2 | syn_risk_ratng_o_3 |
| `sovi_ratng_of_largest_tract` | syn_sovi_ratng_o_1 | syn_sovi_ratng_o_2 | syn_sovi_ratng_o_3 |
| `resl_ratng_of_largest_tract` | syn_resl_ratng_o_1 | syn_resl_ratng_o_2 | syn_resl_ratng_o_3 |
| `eal_valt_per_capita` | 12.48 | 3.97 | 0.0 |
| `eal_rate_building` | 12.48 | 3.97 | 0.0 |
| `nri_version` | syn_nri_version_1 | syn_nri_version_2 | syn_nri_version_3 |
| `weighting` | syn_weighting_1 | syn_weighting_2 | syn_weighting_3 |

## Evidence

- TABLES: `53c20673-5f52-4102-be31-dfa9978fb3ab` (dataset metadata query).
- COLUMNS: `ab39b48f-ec9b-4ddc-934e-d32be7f163fc` (dataset metadata query).
- COLUMN_FIELD_PATHS: `b0f5b017-5b37-4dab-9cf8-35f60c13d479` (dataset metadata query).
- TABLE_OPTIONS: `ea3f37c6-3f9a-4ab3-92a5-3684662d06ce` (dataset metadata query).
- PARTITIONS: `2fcf07ef-538b-48b8-80e6-dd1c1485e50c` (dataset metadata query).
- VIEWS: `58bea679-7087-4bf1-97bb-b2b8f777ed73` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
