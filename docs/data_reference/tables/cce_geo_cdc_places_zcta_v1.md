# wmt-rev-cdi-prod.persona_labeling_scratch.cce_geo_cdc_places_zcta_v1

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** no date column to no date column, static table, written once (see Created date). Gaps: not applicable.
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 32,520 rows, 28.2 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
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

- Downstream: [wmt-rev-cdi-prod.campaign_raw.geo_cdc_places_zcta_v1](geo_cdc_places_zcta_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `zcta5` | STRING | The five-digit identifier for the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `totalpopulation` | INT64 | This is the total number of people in the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `totalpop18plus` | INT64 | This is the total number of people aged 18 or older in the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `access2_crudeprev` | FLOAT64 | The crude percentage of adults aged 18 to 64 in the ZCTA who lack health insurance. | not profiled | not profiled | — | nullable |
| `access2_crude95ci_low` | FLOAT64 | The low end of the 95 percent confidence interval for crude lack-of-health-insurance prevalence among adults aged 18 to 64 in the ZCTA. | not profiled | not profiled | — | nullable |
| `access2_crude95ci_high` | FLOAT64 | The high end of the 95 percent confidence interval for crude lack-of-health-insurance prevalence among adults aged 18 to 64 in the ZCTA. | not profiled | not profiled | — | nullable |
| `arthritis_crudeprev` | FLOAT64 | This estimates the crude percentage of people with arthritis in the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `arthritis_crude95ci_low` | FLOAT64 | This estimates the low end of the 95 percent confidence interval for crude arthritis prevalence in the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `arthritis_crude95ci_high` | FLOAT64 | This estimates the high end of the 95 percent confidence interval for crude arthritis prevalence in the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `binge_crudeprev` | FLOAT64 | Measures estimated crude binge-drinking prevalence among people in the ZCTA. | not profiled | not profiled | — | nullable |
| `binge_crude95ci_low` | FLOAT64 | Gives the lower end of the 95 percent confidence interval for estimated crude binge-drinking prevalence among people in the ZCTA. | not profiled | not profiled | — | nullable |
| `binge_crude95ci_high` | FLOAT64 | Gives the upper end of the 95 percent confidence interval for estimated crude binge-drinking prevalence among people in the ZCTA. | not profiled | not profiled | — | nullable |
| `bphigh_crudeprev` | FLOAT64 | Measures estimated crude high blood pressure prevalence among people in the ZCTA. | not profiled | not profiled | — | nullable |
| `bphigh_crude95ci_low` | FLOAT64 | Gives the lower end of the 95 percent confidence interval for estimated crude high blood pressure prevalence among people in the ZCTA. | not profiled | not profiled | — | nullable |
| `bphigh_crude95ci_high` | FLOAT64 | Gives the upper end of the 95 percent confidence interval for estimated crude high blood pressure prevalence among people in the ZCTA. | not profiled | not profiled | — | nullable |
| `bpmed_crudeprev` | FLOAT64 | Measures estimated crude prevalence of blood pressure medication use among people in the ZCTA. | not profiled | not profiled | — | nullable |
| `bpmed_crude95ci_low` | FLOAT64 | Gives the lower end of the 95 percent confidence interval for estimated crude prevalence of blood pressure medication use among people in the ZCTA. | not profiled | not profiled | — | nullable |
| `bpmed_crude95ci_high` | FLOAT64 | Gives the upper end of the 95 percent confidence interval for estimated crude prevalence of blood pressure medication use among people in the ZCTA. | not profiled | not profiled | — | nullable |
| `cancer_crudeprev` | FLOAT64 | This is the estimated crude prevalence of cancer in the ZCTA, expressed as a percent. | not profiled | not profiled | — | nullable |
| `cancer_crude95ci_low` | FLOAT64 | This is the low end of the 95 percent confidence interval for crude cancer prevalence in the ZCTA, expressed as a percent. | not profiled | not profiled | — | nullable |
| `cancer_crude95ci_high` | FLOAT64 | This is the high end of the 95 percent confidence interval for crude cancer prevalence in the ZCTA, expressed as a percent. | not profiled | not profiled | — | nullable |
| `casthma_crudeprev` | FLOAT64 | The estimated crude prevalence of asthma, as a percentage of people in the zip area. | not profiled | not profiled | — | nullable |
| `casthma_crude95ci_low` | FLOAT64 | The low end of the 95 percent confidence interval for crude asthma prevalence in the zip area. | not profiled | not profiled | — | nullable |
| `casthma_crude95ci_high` | FLOAT64 | The high end of the 95 percent confidence interval for crude asthma prevalence in the zip area. | not profiled | not profiled | — | nullable |
| `chd_crudeprev` | FLOAT64 | This is the CDC estimate of crude coronary heart disease prevalence in the ZCTA, expressed as a percent. | not profiled | not profiled | — | nullable |
| `chd_crude95ci_low` | FLOAT64 | This is the lower end of the 95 percent confidence interval for crude coronary heart disease prevalence in the ZCTA. | not profiled | not profiled | — | nullable |
| `chd_crude95ci_high` | FLOAT64 | This is the upper end of the 95 percent confidence interval for crude coronary heart disease prevalence in the ZCTA. | not profiled | not profiled | — | nullable |
| `checkup_crudeprev` | FLOAT64 | This is the estimated crude percentage of adults in the ZCTA who had a routine checkup. | not profiled | not profiled | — | nullable |
| `checkup_crude95ci_low` | FLOAT64 | This is the lower end of the 95 percent confidence interval for the crude percentage of adults in the ZCTA who had a routine checkup. | not profiled | not profiled | — | nullable |
| `checkup_crude95ci_high` | FLOAT64 | This is the upper end of the 95 percent confidence interval for the crude percentage of adults in the ZCTA who had a routine checkup. | not profiled | not profiled | — | nullable |
| `cholscreen_crudeprev` | FLOAT64 | This is the estimated crude percentage of adults in the ZCTA who received cholesterol screening. | not profiled | not profiled | — | nullable |
| `cholscreen_crude95ci_low` | FLOAT64 | This is the lower end of the 95 percent confidence interval for the crude percentage of adults in the ZCTA who received cholesterol screening. | not profiled | not profiled | — | nullable |
| `cholscreen_crude95ci_high` | FLOAT64 | This is the upper end of the 95 percent confidence interval for the crude percentage of adults in the ZCTA who received cholesterol screening. | not profiled | not profiled | — | nullable |
| `colon_screen_crudeprev` | FLOAT64 | The estimated crude percentage of adults in the ZCTA who received colorectal cancer screening. | not profiled | not profiled | — | nullable |
| `colon_screen_crude95ci_low` | FLOAT64 | The lower bound of the 95 percent confidence interval for the estimated crude percentage of adults in the ZCTA who received colorectal cancer screening. | not profiled | not profiled | — | nullable |
| `colon_screen_crude95ci_high` | FLOAT64 | The upper bound of the 95 percent confidence interval for the estimated crude percentage of adults in the ZCTA who received colorectal cancer screening. | not profiled | not profiled | — | nullable |
| `copd_crudeprev` | FLOAT64 | The estimated crude percentage of adults with chronic obstructive pulmonary disease in the ZIP area in the 2025 CDC PLACES release. | not profiled | not profiled | — | nullable |
| `copd_crude95ci_low` | FLOAT64 | The lower end of the 95 percent confidence interval for the crude percentage of adults with chronic obstructive pulmonary disease in the ZIP area in the 2025 CDC PLACES release. | not profiled | not profiled | — | nullable |
| `copd_crude95ci_high` | FLOAT64 | The upper end of the 95 percent confidence interval for the crude percentage of adults with chronic obstructive pulmonary disease in the ZIP area in the 2025 CDC PLACES release. | not profiled | not profiled | — | nullable |
| `csmoking_crudeprev` | FLOAT64 | This is the estimated crude prevalence of current smoking among adults in the ZCTA. | not profiled | not profiled | — | nullable |
| `csmoking_crude95ci_low` | FLOAT64 | This is the lower end of the 95 percent confidence interval for estimated crude current-smoking prevalence among adults in the ZCTA. | not profiled | not profiled | — | nullable |
| `csmoking_crude95ci_high` | FLOAT64 | This is the upper end of the 95 percent confidence interval for estimated crude current-smoking prevalence among adults in the ZCTA. | not profiled | not profiled | — | nullable |
| `dental_crudeprev` | FLOAT64 | The estimated crude prevalence of the dental-related health measure in the ZCTA. | not profiled | not profiled | — | nullable |
| `dental_crude95ci_low` | FLOAT64 | The lower end of the 95 percent confidence interval for the crude percentage of adults who visited a dentist or dental clinic in the past year in the ZIP area in the 2025 CDC PLACES release. | not profiled | not profiled | — | nullable |
| `dental_crude95ci_high` | FLOAT64 | The upper end of the 95 percent confidence interval for the crude percentage of adults who visited a dentist or dental clinic in the past year in the ZIP area in the 2025 CDC PLACES release. | not profiled | not profiled | — | nullable |
| `depression_crudeprev` | FLOAT64 | The estimated crude prevalence of depression in the ZCTA. | not profiled | not profiled | — | nullable |
| `depression_crude95ci_low` | FLOAT64 | This is the low end of the 95 percent confidence interval for crude depression prevalence among residents in the 2025 geographic estimate. | not profiled | not profiled | — | nullable |
| `depression_crude95ci_high` | FLOAT64 | This is the high end of the 95 percent confidence interval for crude depression prevalence among residents in the 2025 geographic estimate. | not profiled | not profiled | — | nullable |
| `diabetes_crudeprev` | FLOAT64 | The estimated crude percentage of people in the ZCTA with diabetes. | not profiled | not profiled | — | nullable |
| `diabetes_crude95ci_low` | FLOAT64 | The lower end of the 95 percent confidence interval for the crude percentage of people in the ZCTA with diabetes. | not profiled | not profiled | — | nullable |
| `diabetes_crude95ci_high` | FLOAT64 | The upper end of the 95 percent confidence interval for the crude percentage of people in the ZCTA with diabetes. | not profiled | not profiled | — | nullable |
| `ghlth_crudeprev` | FLOAT64 | The estimated crude percentage of adults in the ZCTA reporting fair or poor general health. | not profiled | not profiled | — | nullable |
| `ghlth_crude95ci_low` | FLOAT64 | The lower end of the 95 percent confidence interval for estimated crude prevalence of fair or poor general health among adults in the ZCTA. | not profiled | not profiled | — | nullable |
| `ghlth_crude95ci_high` | FLOAT64 | The upper end of the 95 percent confidence interval for estimated crude prevalence of fair or poor general health among adults in the ZCTA. | not profiled | not profiled | — | nullable |
| `highchol_crudeprev` | FLOAT64 | Measures crude high cholesterol prevalence as a percent of the ZCTA population. | not profiled | not profiled | — | nullable |
| `highchol_crude95ci_low` | FLOAT64 | Holds the lower end of the 95 percent confidence interval for crude high cholesterol prevalence in the ZCTA population. | not profiled | not profiled | — | nullable |
| `highchol_crude95ci_high` | FLOAT64 | Holds the upper end of the 95 percent confidence interval for crude high cholesterol prevalence in the ZCTA population. | not profiled | not profiled | — | nullable |
| `lpa_crudeprev` | FLOAT64 | This is the estimated crude percentage of adults in the ZCTA reporting no leisure-time physical activity. | not profiled | not profiled | — | nullable |
| `lpa_crude95ci_low` | FLOAT64 | This is the lower end of the 95 percent confidence interval for estimated crude prevalence of no leisure-time physical activity among adults in the ZCTA. | not profiled | not profiled | — | nullable |
| `lpa_crude95ci_high` | FLOAT64 | This is the upper end of the 95 percent confidence interval for estimated crude prevalence of no leisure-time physical activity among adults in the ZCTA. | not profiled | not profiled | — | nullable |
| `mammouse_crudeprev` | FLOAT64 | This is the estimated crude percentage of women in the ZCTA reporting mammography use. | not profiled | not profiled | — | nullable |
| `mammouse_crude95ci_low` | FLOAT64 | This is the lower end of the 95 percent confidence interval for estimated crude mammography-use prevalence among women in the ZCTA. | not profiled | not profiled | — | nullable |
| `mammouse_crude95ci_high` | FLOAT64 | This is the upper end of the 95 percent confidence interval for estimated crude mammography-use prevalence among women in the ZCTA. | not profiled | not profiled | — | nullable |
| `mhlth_crudeprev` | FLOAT64 | The estimated crude percentage of adults reporting poor mental health on at least 14 of the past 30 days in the ZIP area in the 2025 CDC PLACES release. | not profiled | not profiled | — | nullable |
| `mhlth_crude95ci_low` | FLOAT64 | The lower end of the 95 percent confidence interval for the crude percentage of adults reporting poor mental health on at least 14 of the past 30 days in the ZIP area in the 2025 CDC PLACES release. | not profiled | not profiled | — | nullable |
| `mhlth_crude95ci_high` | FLOAT64 | The upper end of the 95 percent confidence interval for the crude percentage of adults reporting poor mental health on at least 14 of the past 30 days in the ZIP area in the 2025 CDC PLACES release. | not profiled | not profiled | — | nullable |
| `obesity_crudeprev` | FLOAT64 | Estimates the crude prevalence of obesity among people in the zip area. | not profiled | not profiled | — | nullable |
| `obesity_crude95ci_low` | FLOAT64 | Gives the low end of the 95 percent confidence interval for the crude obesity prevalence estimate in the zip area. | not profiled | not profiled | — | nullable |
| `obesity_crude95ci_high` | FLOAT64 | Gives the high end of the 95 percent confidence interval for the crude obesity prevalence estimate in the zip area. | not profiled | not profiled | — | nullable |
| `phlth_crudeprev` | FLOAT64 | This is the estimated percentage of adults in the ZCTA reporting poor physical health. | not profiled | not profiled | — | nullable |
| `phlth_crude95ci_low` | FLOAT64 | This is the low end of the 95 percent confidence interval for estimated crude prevalence of poor physical health among adults in the ZCTA in the 2025 CDC PLACES release. | not profiled | not profiled | — | nullable |
| `phlth_crude95ci_high` | FLOAT64 | This is the high end of the 95 percent confidence interval for estimated crude prevalence of poor physical health among adults in the ZCTA in the 2025 CDC PLACES release. | not profiled | not profiled | — | nullable |
| `sleep_crudeprev` | FLOAT64 | This is the estimated crude percentage of adults in the ZCTA with the sleep-related health measure. | not profiled | not profiled | — | nullable |
| `sleep_crude95ci_low` | FLOAT64 | This is the lower end of the 95 percent confidence interval for the estimated crude prevalence of the sleep-related health measure among adults in the ZCTA. | not profiled | not profiled | — | nullable |
| `sleep_crude95ci_high` | FLOAT64 | This is the upper end of the 95 percent confidence interval for the estimated crude prevalence of the sleep-related health measure among adults in the ZCTA. | not profiled | not profiled | — | nullable |
| `stroke_crudeprev` | FLOAT64 | This is the estimated crude prevalence of stroke among adults in the ZCTA, expressed as a percent. | not profiled | not profiled | — | nullable |
| `stroke_crude95ci_low` | FLOAT64 | This is the lower 95 percent confidence bound for the estimated crude stroke prevalence among adults in the ZCTA. | not profiled | not profiled | — | nullable |
| `stroke_crude95ci_high` | FLOAT64 | This is the upper 95 percent confidence bound for the estimated crude stroke prevalence among adults in the ZCTA. | not profiled | not profiled | — | nullable |
| `teethlost_crudeprev` | FLOAT64 | This is the estimated crude percentage of adults in the ZIP area who lost six or more teeth. | not profiled | not profiled | — | nullable |
| `teethlost_crude95ci_low` | FLOAT64 | This is the lower end of the 95 percent confidence interval for the crude prevalence of adults who lost six or more teeth in the ZIP area. | not profiled | not profiled | — | nullable |
| `teethlost_crude95ci_high` | FLOAT64 | This is the upper end of the 95 percent confidence interval for the crude prevalence of adults who lost six or more teeth in the ZIP area. | not profiled | not profiled | — | nullable |
| `hearing_crudeprev` | FLOAT64 | Measures crude hearing-related prevalence as a percent of the ZCTA population. | not profiled | not profiled | — | nullable |
| `hearing_crude95ci_low` | FLOAT64 | Holds the lower end of the 95 percent confidence interval for crude hearing-related prevalence in the ZCTA population. | not profiled | not profiled | — | nullable |
| `hearing_crude95ci_high` | FLOAT64 | Holds the upper end of the 95 percent confidence interval for crude hearing-related prevalence in the ZCTA population. | not profiled | not profiled | — | nullable |
| `vision_crudeprev` | FLOAT64 | Gives the estimated crude prevalence of vision difficulty in the ZCTA. | not profiled | not profiled | — | nullable |
| `vision_crude95ci_low` | FLOAT64 | Gives the low end of the 95 percent confidence interval for crude vision-difficulty prevalence in the ZCTA. | not profiled | not profiled | — | nullable |
| `vision_crude95ci_high` | FLOAT64 | Gives the high end of the 95 percent confidence interval for crude vision-difficulty prevalence in the ZCTA. | not profiled | not profiled | — | nullable |
| `cognition_crudeprev` | FLOAT64 | The estimated crude percentage of adults in the ZCTA with cognitive disability. | not profiled | not profiled | — | nullable |
| `cognition_crude95ci_low` | FLOAT64 | The lower bound of the 95 percent confidence interval for the estimated crude percentage of adults in the ZCTA with cognitive disability. | not profiled | not profiled | — | nullable |
| `cognition_crude95ci_high` | FLOAT64 | The upper bound of the 95 percent confidence interval for the estimated crude percentage of adults in the ZCTA with cognitive disability. | not profiled | not profiled | — | nullable |
| `mobility_crudeprev` | FLOAT64 | This is the estimated crude percentage of adults in the ZIP Code Tabulation Area with a mobility disability. | not profiled | not profiled | — | nullable |
| `mobility_crude95ci_low` | FLOAT64 | The lower end of the 95 percent confidence interval for the crude percentage of adults with serious difficulty walking or climbing stairs in the ZIP area in the 2025 CDC PLACES release. | not profiled | not profiled | — | nullable |
| `mobility_crude95ci_high` | FLOAT64 | The upper end of the 95 percent confidence interval for the crude percentage of adults with serious difficulty walking or climbing stairs in the ZIP area in the 2025 CDC PLACES release. | not profiled | not profiled | — | nullable |
| `selfcare_crudeprev` | FLOAT64 | The estimated percentage of adults in the zip area who have difficulty with self-care. | not profiled | not profiled | — | nullable |
| `selfcare_crude95ci_low` | FLOAT64 | The lower end of the 95 percent confidence interval for the estimated percentage of adults in the zip area who have difficulty with self-care. | not profiled | not profiled | — | nullable |
| `selfcare_crude95ci_high` | FLOAT64 | The upper end of the 95 percent confidence interval for the estimated percentage of adults in the zip area who have difficulty with self-care. | not profiled | not profiled | — | nullable |
| `indeplive_crudeprev` | FLOAT64 | The estimated crude percentage of ZCTA residents experiencing independent living difficulty. | not profiled | not profiled | — | nullable |
| `indeplive_crude95ci_low` | FLOAT64 | The lower 95 percent confidence limit for the estimated crude prevalence of independent living difficulty among residents of the ZCTA. | not profiled | not profiled | — | nullable |
| `indeplive_crude95ci_high` | FLOAT64 | The upper 95 percent confidence limit for the estimated crude prevalence of independent living difficulty among residents of the ZCTA. | not profiled | not profiled | — | nullable |
| `disability_crudeprev` | FLOAT64 | The estimated crude percentage of people in the ZCTA with a disability. | not profiled | not profiled | — | nullable |
| `disability_crude95ci_low` | FLOAT64 | The lower end of the 95 percent confidence interval for the crude percentage of people in the ZCTA with a disability. | not profiled | not profiled | — | nullable |
| `disability_crude95ci_high` | FLOAT64 | The upper end of the 95 percent confidence interval for the crude percentage of people in the ZCTA with a disability. | not profiled | not profiled | — | nullable |
| `loneliness_crudeprev` | FLOAT64 | This is the estimated crude percentage of people in the ZCTA experiencing loneliness. | not profiled | not profiled | — | nullable |
| `loneliness_crude95ci_low` | FLOAT64 | This is the lower end of the 95 percent confidence interval for estimated crude loneliness prevalence among people in the ZCTA. | not profiled | not profiled | — | nullable |
| `loneliness_crude95ci_high` | FLOAT64 | This is the upper end of the 95 percent confidence interval for estimated crude loneliness prevalence among people in the ZCTA. | not profiled | not profiled | — | nullable |
| `foodstamp_crudeprev` | FLOAT64 | This is the estimated crude percentage of people in the ZCTA using food stamps. | not profiled | not profiled | — | nullable |
| `foodstamp_crude95ci_low` | FLOAT64 | This is the lower end of the 95 percent confidence interval for the crude prevalence of food stamp use among people in the ZCTA. | not profiled | not profiled | — | nullable |
| `foodstamp_crude95ci_high` | FLOAT64 | This is the upper end of the 95 percent confidence interval for the crude prevalence of food stamp use among people in the ZCTA. | not profiled | not profiled | — | nullable |
| `foodinsecu_crudeprev` | FLOAT64 | This is the estimated crude percentage of people in the ZCTA experiencing food insecurity. | not profiled | not profiled | — | nullable |
| `foodinsecu_crude95ci_low` | FLOAT64 | This is the lower end of the 95 percent confidence interval for the crude prevalence of food insecurity among people in the ZCTA. | not profiled | not profiled | — | nullable |
| `foodinsecu_crude95ci_high` | FLOAT64 | This is the upper end of the 95 percent confidence interval for the crude prevalence of food insecurity among people in the ZCTA. | not profiled | not profiled | — | nullable |
| `housinsecu_crudeprev` | FLOAT64 | This is the estimated percent of adults experiencing housing insecurity in the ZCTA. | not profiled | not profiled | — | nullable |
| `housinsecu_crude95ci_low` | FLOAT64 | This is the lower endpoint of the 95 percent confidence interval for the estimated percent of adults experiencing housing insecurity in the ZCTA. | not profiled | not profiled | — | nullable |
| `housinsecu_crude95ci_high` | FLOAT64 | Holds the upper end of the 95 percent confidence interval for crude housing insecurity prevalence in the ZCTA population. | not profiled | not profiled | — | nullable |
| `shututility_crudeprev` | FLOAT64 | This is the estimated crude percentage of adults in the ZCTA affected by utility shutoff. | not profiled | not profiled | — | nullable |
| `shututility_crude95ci_low` | FLOAT64 | This is the lower end of the 95 percent confidence interval for the estimated crude prevalence of utility shutoff among adults in the ZCTA. | not profiled | not profiled | — | nullable |
| `shututility_crude95ci_high` | FLOAT64 | This is the upper end of the 95 percent confidence interval for the estimated crude prevalence of utility shutoff among adults in the ZCTA. | not profiled | not profiled | — | nullable |
| `lacktrpt_crudeprev` | FLOAT64 | This is the estimated crude prevalence of adults lacking transportation in the zip area. | not profiled | not profiled | — | nullable |
| `lacktrpt_crude95ci_low` | FLOAT64 | This is the lower endpoint of the 95 percent confidence interval for the crude prevalence of adults lacking transportation in the zip area. | not profiled | not profiled | — | nullable |
| `lacktrpt_crude95ci_high` | FLOAT64 | This is the upper endpoint of the 95 percent confidence interval for the crude prevalence of adults lacking transportation in the zip area. | not profiled | not profiled | — | nullable |
| `emotionspt_crudeprev` | FLOAT64 | This is the estimated percentage of adults in the ZCTA lacking social or emotional support, without age adjustment. | not profiled | not profiled | — | nullable |
| `emotionspt_crude95ci_low` | FLOAT64 | This is the lower end of the 95 percent confidence interval for the estimated percentage of adults in the ZCTA lacking social or emotional support. | not profiled | not profiled | — | nullable |
| `emotionspt_crude95ci_high` | FLOAT64 | This is the upper end of the 95 percent confidence interval for the estimated percentage of adults in the ZCTA lacking social or emotional support. | not profiled | not profiled | — | nullable |
| `longitude` | FLOAT64 | Longitude | not profiled | not profiled | — | nullable |
| `latitude` | FLOAT64 | Latitude | not profiled | not profiled | — | nullable |
| `places_release` | STRING | Places release | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `zcta5` | syn_zcta5_1 | syn_zcta5_2 | syn_zcta5_3 |
| `totalpopulation` | 1 | 3 | 0 |
| `totalpop18plus` | 1 | 3 | 0 |
| `access2_crudeprev` | 12.48 | 3.97 | 0.0 |
| `access2_crude95ci_low` | 12.48 | 3.97 | 0.0 |
| `access2_crude95ci_high` | 12.48 | 3.97 | 0.0 |
| `arthritis_crudeprev` | 12.48 | 3.97 | 0.0 |
| `arthritis_crude95ci_low` | 12.48 | 3.97 | 0.0 |
| `arthritis_crude95ci_high` | 12.48 | 3.97 | 0.0 |
| `binge_crudeprev` | 12.48 | 3.97 | 0.0 |
| `binge_crude95ci_low` | 12.48 | 3.97 | 0.0 |
| `binge_crude95ci_high` | 12.48 | 3.97 | 0.0 |
| `bphigh_crudeprev` | 12.48 | 3.97 | 0.0 |
| `bphigh_crude95ci_low` | 12.48 | 3.97 | 0.0 |
| `bphigh_crude95ci_high` | 12.48 | 3.97 | 0.0 |
| `bpmed_crudeprev` | 12.48 | 3.97 | 0.0 |
| `bpmed_crude95ci_low` | 12.48 | 3.97 | 0.0 |
| `bpmed_crude95ci_high` | 12.48 | 3.97 | 0.0 |
| `cancer_crudeprev` | 12.48 | 3.97 | 0.0 |
| `cancer_crude95ci_low` | 12.48 | 3.97 | 0.0 |
| `cancer_crude95ci_high` | 12.48 | 3.97 | 0.0 |
| `casthma_crudeprev` | 12.48 | 3.97 | 0.0 |
| `casthma_crude95ci_low` | 12.48 | 3.97 | 0.0 |
| `casthma_crude95ci_high` | 12.48 | 3.97 | 0.0 |
| `chd_crudeprev` | 12.48 | 3.97 | 0.0 |
| `chd_crude95ci_low` | 12.48 | 3.97 | 0.0 |
| `chd_crude95ci_high` | 12.48 | 3.97 | 0.0 |
| `checkup_crudeprev` | 12.48 | 3.97 | 0.0 |
| `checkup_crude95ci_low` | 12.48 | 3.97 | 0.0 |
| `checkup_crude95ci_high` | 12.48 | 3.97 | 0.0 |
| `cholscreen_crudeprev` | 12.48 | 3.97 | 0.0 |
| `cholscreen_crude95ci_low` | 12.48 | 3.97 | 0.0 |
| `cholscreen_crude95ci_high` | 12.48 | 3.97 | 0.0 |
| `colon_screen_crudeprev` | 12.48 | 3.97 | 0.0 |
| `colon_screen_crude95ci_low` | 12.48 | 3.97 | 0.0 |
| `colon_screen_crude95ci_high` | 12.48 | 3.97 | 0.0 |
| `copd_crudeprev` | 12.48 | 3.97 | 0.0 |
| `copd_crude95ci_low` | 12.48 | 3.97 | 0.0 |
| `copd_crude95ci_high` | 12.48 | 3.97 | 0.0 |
| `csmoking_crudeprev` | 12.48 | 3.97 | 0.0 |
| `csmoking_crude95ci_low` | 12.48 | 3.97 | 0.0 |
| `csmoking_crude95ci_high` | 12.48 | 3.97 | 0.0 |
| `dental_crudeprev` | 12.48 | 3.97 | 0.0 |
| `dental_crude95ci_low` | 12.48 | 3.97 | 0.0 |
| `dental_crude95ci_high` | 12.48 | 3.97 | 0.0 |
| `depression_crudeprev` | 12.48 | 3.97 | 0.0 |
| `depression_crude95ci_low` | 12.48 | 3.97 | 0.0 |
| `depression_crude95ci_high` | 12.48 | 3.97 | 0.0 |
| `diabetes_crudeprev` | 12.48 | 3.97 | 0.0 |
| `diabetes_crude95ci_low` | 12.48 | 3.97 | 0.0 |
| `diabetes_crude95ci_high` | 12.48 | 3.97 | 0.0 |
| `ghlth_crudeprev` | 12.48 | 3.97 | 0.0 |
| `ghlth_crude95ci_low` | 12.48 | 3.97 | 0.0 |
| `ghlth_crude95ci_high` | 12.48 | 3.97 | 0.0 |
| `highchol_crudeprev` | 12.48 | 3.97 | 0.0 |
| `highchol_crude95ci_low` | 12.48 | 3.97 | 0.0 |
| `highchol_crude95ci_high` | 12.48 | 3.97 | 0.0 |
| `lpa_crudeprev` | 12.48 | 3.97 | 0.0 |
| `lpa_crude95ci_low` | 12.48 | 3.97 | 0.0 |
| `lpa_crude95ci_high` | 12.48 | 3.97 | 0.0 |
| `mammouse_crudeprev` | 12.48 | 3.97 | 0.0 |
| `mammouse_crude95ci_low` | 12.48 | 3.97 | 0.0 |
| `mammouse_crude95ci_high` | 12.48 | 3.97 | 0.0 |
| `mhlth_crudeprev` | 12.48 | 3.97 | 0.0 |
| `mhlth_crude95ci_low` | 12.48 | 3.97 | 0.0 |
| `mhlth_crude95ci_high` | 12.48 | 3.97 | 0.0 |
| `obesity_crudeprev` | 12.48 | 3.97 | 0.0 |
| `obesity_crude95ci_low` | 12.48 | 3.97 | 0.0 |
| `obesity_crude95ci_high` | 12.48 | 3.97 | 0.0 |
| `phlth_crudeprev` | 12.48 | 3.97 | 0.0 |
| `phlth_crude95ci_low` | 12.48 | 3.97 | 0.0 |
| `phlth_crude95ci_high` | 12.48 | 3.97 | 0.0 |
| `sleep_crudeprev` | 12.48 | 3.97 | 0.0 |
| `sleep_crude95ci_low` | 12.48 | 3.97 | 0.0 |
| `sleep_crude95ci_high` | 12.48 | 3.97 | 0.0 |
| `stroke_crudeprev` | 12.48 | 3.97 | 0.0 |
| `stroke_crude95ci_low` | 12.48 | 3.97 | 0.0 |
| `stroke_crude95ci_high` | 12.48 | 3.97 | 0.0 |
| `teethlost_crudeprev` | 12.48 | 3.97 | 0.0 |
| `teethlost_crude95ci_low` | 12.48 | 3.97 | 0.0 |
| `teethlost_crude95ci_high` | 12.48 | 3.97 | 0.0 |
| `hearing_crudeprev` | 12.48 | 3.97 | 0.0 |
| `hearing_crude95ci_low` | 12.48 | 3.97 | 0.0 |
| `hearing_crude95ci_high` | 12.48 | 3.97 | 0.0 |
| `vision_crudeprev` | 12.48 | 3.97 | 0.0 |
| `vision_crude95ci_low` | 12.48 | 3.97 | 0.0 |
| `vision_crude95ci_high` | 12.48 | 3.97 | 0.0 |
| `cognition_crudeprev` | 12.48 | 3.97 | 0.0 |
| `cognition_crude95ci_low` | 12.48 | 3.97 | 0.0 |
| `cognition_crude95ci_high` | 12.48 | 3.97 | 0.0 |
| `mobility_crudeprev` | 12.48 | 3.97 | 0.0 |
| `mobility_crude95ci_low` | 12.48 | 3.97 | 0.0 |
| `mobility_crude95ci_high` | 12.48 | 3.97 | 0.0 |
| `selfcare_crudeprev` | 12.48 | 3.97 | 0.0 |
| `selfcare_crude95ci_low` | 12.48 | 3.97 | 0.0 |
| `selfcare_crude95ci_high` | 12.48 | 3.97 | 0.0 |
| `indeplive_crudeprev` | 12.48 | 3.97 | 0.0 |
| `indeplive_crude95ci_low` | 12.48 | 3.97 | 0.0 |
| `indeplive_crude95ci_high` | 12.48 | 3.97 | 0.0 |
| `disability_crudeprev` | 12.48 | 3.97 | 0.0 |
| `disability_crude95ci_low` | 12.48 | 3.97 | 0.0 |
| `disability_crude95ci_high` | 12.48 | 3.97 | 0.0 |
| `loneliness_crudeprev` | 12.48 | 3.97 | 0.0 |
| `loneliness_crude95ci_low` | 12.48 | 3.97 | 0.0 |
| `loneliness_crude95ci_high` | 12.48 | 3.97 | 0.0 |
| `foodstamp_crudeprev` | 12.48 | 3.97 | 0.0 |
| `foodstamp_crude95ci_low` | 12.48 | 3.97 | 0.0 |
| `foodstamp_crude95ci_high` | 12.48 | 3.97 | 0.0 |
| `foodinsecu_crudeprev` | 12.48 | 3.97 | 0.0 |
| `foodinsecu_crude95ci_low` | 12.48 | 3.97 | 0.0 |
| `foodinsecu_crude95ci_high` | 12.48 | 3.97 | 0.0 |
| `housinsecu_crudeprev` | 12.48 | 3.97 | 0.0 |
| `housinsecu_crude95ci_low` | 12.48 | 3.97 | 0.0 |
| `housinsecu_crude95ci_high` | 12.48 | 3.97 | 0.0 |
| `shututility_crudeprev` | 12.48 | 3.97 | 0.0 |
| `shututility_crude95ci_low` | 12.48 | 3.97 | 0.0 |
| `shututility_crude95ci_high` | 12.48 | 3.97 | 0.0 |
| `lacktrpt_crudeprev` | 12.48 | 3.97 | 0.0 |
| `lacktrpt_crude95ci_low` | 12.48 | 3.97 | 0.0 |
| `lacktrpt_crude95ci_high` | 12.48 | 3.97 | 0.0 |
| `emotionspt_crudeprev` | 12.48 | 3.97 | 0.0 |
| `emotionspt_crude95ci_low` | 12.48 | 3.97 | 0.0 |
| `emotionspt_crude95ci_high` | 12.48 | 3.97 | 0.0 |
| `longitude` | 12.48 | 3.97 | 0.0 |
| `latitude` | 12.48 | 3.97 | 0.0 |
| `places_release` | syn_places_relea_1 | syn_places_relea_2 | syn_places_relea_3 |

## Evidence

- TABLES: `53c20673-5f52-4102-be31-dfa9978fb3ab` (dataset metadata query).
- COLUMNS: `ab39b48f-ec9b-4ddc-934e-d32be7f163fc` (dataset metadata query).
- COLUMN_FIELD_PATHS: `b0f5b017-5b37-4dab-9cf8-35f60c13d479` (dataset metadata query).
- TABLE_OPTIONS: `ea3f37c6-3f9a-4ab3-92a5-3684662d06ce` (dataset metadata query).
- PARTITIONS: `2fcf07ef-538b-48b8-80e6-dd1c1485e50c` (dataset metadata query).
- VIEWS: `58bea679-7087-4bf1-97bb-b2b8f777ed73` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
