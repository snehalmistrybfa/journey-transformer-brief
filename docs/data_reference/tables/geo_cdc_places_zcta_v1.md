# wmt-rev-cdi-prod.campaign_raw.geo_cdc_places_zcta_v1

- **Logical names:** `geo_cdc_places_zcta@1`
- **Layer/status:** raw / migrated_copy_only; BigQuery: **CLONE**.
- **What a row means:** Estimated share of adults with each of 40 health conditions and risk factors, for each ZIP area (ZCTA), with 95 percent ranges.
- **Declared grain:** zip_code_tabulation_area_5_id. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** no date column to no date column, static table, written once (see Created date). Gaps: not applicable.
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 32,520 rows, 28.2 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/geo_cdc_places_zcta/spec.yaml` (see sibling README and SQL)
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

BigQuery description: "CDC PLACES: ZCTA Data (GIS Friendly Format), 2025 release (Socrata kee5-23sr), one row per ZCTA, model-based crude prevalence estimates (percent) with 95% CI split into _low/_high; geolocation split into latitude/longitude. Health measures are sensitive: keep in their own feature group. Source: https://data.cdc.gov/resource/kee5-23sr.csv (dataset page https://data.cdc.gov/d/kee5-23sr). Downloaded 2026-12-02. Licence: Public Domain (Socrata licence PUBLIC_DOMAIN); attribution CDC, National Center for Chronic Disease Prevention and Health Promotion, Division of Population Health."

- Upstream: [wmt-rev-cdi-prod.persona_labeling_scratch.cce_geo_cdc_places_zcta_v1](cce_geo_cdc_places_zcta_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `zip_code_tabulation_area_5_id` | STRING | The five-digit identifier for the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `total_population` | INT64 | This is the total number of people in the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `population_age_18_and_over` | INT64 | This is the total number of people aged 18 or older in the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `lack_of_health_insurance_crude_prevalence` | FLOAT64 | The crude percentage of adults aged 18 to 64 in the ZCTA who lack health insurance. | not profiled | not profiled | — | nullable |
| `lack_of_health_insurance_crude_prevalence_confidence_interval_low` | FLOAT64 | The low end of the 95 percent confidence interval for crude lack-of-health-insurance prevalence among adults aged 18 to 64 in the ZCTA. | not profiled | not profiled | — | nullable |
| `lack_of_health_insurance_crude_prevalence_confidence_interval_high` | FLOAT64 | The high end of the 95 percent confidence interval for crude lack-of-health-insurance prevalence among adults aged 18 to 64 in the ZCTA. | not profiled | not profiled | — | nullable |
| `arthritis_crude_prevalence` | FLOAT64 | This estimates the crude percentage of people with arthritis in the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `arthritis_crude_prevalence_95_percent_confidence_interval_low` | FLOAT64 | This estimates the low end of the 95 percent confidence interval for crude arthritis prevalence in the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `arthritis_crude_prevalence_95_percent_confidence_interval_high` | FLOAT64 | This estimates the high end of the 95 percent confidence interval for crude arthritis prevalence in the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `binge_drinking_crude_prevalence` | FLOAT64 | Measures estimated crude binge-drinking prevalence among people in the ZCTA. | not profiled | not profiled | — | nullable |
| `binge_drinking_crude_prevalence_confidence_interval_low` | FLOAT64 | Gives the lower end of the 95 percent confidence interval for estimated crude binge-drinking prevalence among people in the ZCTA. | not profiled | not profiled | — | nullable |
| `binge_drinking_crude_prevalence_confidence_interval_high` | FLOAT64 | Gives the upper end of the 95 percent confidence interval for estimated crude binge-drinking prevalence among people in the ZCTA. | not profiled | not profiled | — | nullable |
| `high_blood_pressure_crude_prevalence` | FLOAT64 | Measures estimated crude high blood pressure prevalence among people in the ZCTA. | not profiled | not profiled | — | nullable |
| `high_blood_pressure_crude_prevalence_confidence_interval_low` | FLOAT64 | Gives the lower end of the 95 percent confidence interval for estimated crude high blood pressure prevalence among people in the ZCTA. | not profiled | not profiled | — | nullable |
| `high_blood_pressure_crude_prevalence_confidence_interval_high` | FLOAT64 | Gives the upper end of the 95 percent confidence interval for estimated crude high blood pressure prevalence among people in the ZCTA. | not profiled | not profiled | — | nullable |
| `blood_pressure_medication_crude_prevalence` | FLOAT64 | Measures estimated crude prevalence of blood pressure medication use among people in the ZCTA. | not profiled | not profiled | — | nullable |
| `blood_pressure_medication_crude_prevalence_confidence_interval_low` | FLOAT64 | Gives the lower end of the 95 percent confidence interval for estimated crude prevalence of blood pressure medication use among people in the ZCTA. | not profiled | not profiled | — | nullable |
| `blood_pressure_medication_crude_prevalence_confidence_interval_high` | FLOAT64 | Gives the upper end of the 95 percent confidence interval for estimated crude prevalence of blood pressure medication use among people in the ZCTA. | not profiled | not profiled | — | nullable |
| `cancer_crude_prevalence` | FLOAT64 | This is the estimated crude prevalence of cancer in the ZCTA, expressed as a percent. | not profiled | not profiled | — | nullable |
| `cancer_crude_prevalence_95_percent_confidence_interval_low` | FLOAT64 | This is the low end of the 95 percent confidence interval for crude cancer prevalence in the ZCTA, expressed as a percent. | not profiled | not profiled | — | nullable |
| `cancer_crude_prevalence_95_percent_confidence_interval_high` | FLOAT64 | This is the high end of the 95 percent confidence interval for crude cancer prevalence in the ZCTA, expressed as a percent. | not profiled | not profiled | — | nullable |
| `asthma_crude_prevalence` | FLOAT64 | The estimated crude prevalence of asthma, as a percentage of people in the zip area. | not profiled | not profiled | — | nullable |
| `asthma_crude_prevalence_confidence_interval_low` | FLOAT64 | The low end of the 95 percent confidence interval for crude asthma prevalence in the zip area. | not profiled | not profiled | — | nullable |
| `asthma_crude_prevalence_confidence_interval_high` | FLOAT64 | The high end of the 95 percent confidence interval for crude asthma prevalence in the zip area. | not profiled | not profiled | — | nullable |
| `coronary_heart_disease_crude_prevalence` | FLOAT64 | This is the CDC estimate of crude coronary heart disease prevalence in the ZCTA, expressed as a percent. | not profiled | not profiled | — | nullable |
| `coronary_heart_disease_crude_prevalence_95_percent_confidence_interval_low` | FLOAT64 | This is the lower end of the 95 percent confidence interval for crude coronary heart disease prevalence in the ZCTA. | not profiled | not profiled | — | nullable |
| `coronary_heart_disease_crude_prevalence_95_percent_confidence_interval_high` | FLOAT64 | This is the upper end of the 95 percent confidence interval for crude coronary heart disease prevalence in the ZCTA. | not profiled | not profiled | — | nullable |
| `checkup_crude_prevalence_percent` | FLOAT64 | This is the estimated crude percentage of adults in the ZCTA who had a routine checkup. | not profiled | not profiled | — | nullable |
| `checkup_crude_prevalence_lower_95_percent_confidence_bound` | FLOAT64 | This is the lower end of the 95 percent confidence interval for the crude percentage of adults in the ZCTA who had a routine checkup. | not profiled | not profiled | — | nullable |
| `checkup_crude_prevalence_upper_95_percent_confidence_bound` | FLOAT64 | This is the upper end of the 95 percent confidence interval for the crude percentage of adults in the ZCTA who had a routine checkup. | not profiled | not profiled | — | nullable |
| `cholesterol_screening_crude_prevalence_percent` | FLOAT64 | This is the estimated crude percentage of adults in the ZCTA who received cholesterol screening. | not profiled | not profiled | — | nullable |
| `cholesterol_screening_crude_prevalence_lower_95_percent_confidence_bound` | FLOAT64 | This is the lower end of the 95 percent confidence interval for the crude percentage of adults in the ZCTA who received cholesterol screening. | not profiled | not profiled | — | nullable |
| `cholesterol_screening_crude_prevalence_upper_95_percent_confidence_bound` | FLOAT64 | This is the upper end of the 95 percent confidence interval for the crude percentage of adults in the ZCTA who received cholesterol screening. | not profiled | not profiled | — | nullable |
| `colorectal_screening_crude_prevalence_percent` | FLOAT64 | The estimated crude percentage of adults in the ZCTA who received colorectal cancer screening. | not profiled | not profiled | — | nullable |
| `colorectal_screening_crude_prevalence_95_percent_confidence_interval_low` | FLOAT64 | The lower bound of the 95 percent confidence interval for the estimated crude percentage of adults in the ZCTA who received colorectal cancer screening. | not profiled | not profiled | — | nullable |
| `colorectal_screening_crude_prevalence_95_percent_confidence_interval_high` | FLOAT64 | The upper bound of the 95 percent confidence interval for the estimated crude percentage of adults in the ZCTA who received colorectal cancer screening. | not profiled | not profiled | — | nullable |
| `chronic_obstructive_lung_disease_crude_prevalence_percent` | FLOAT64 | The estimated crude percentage of adults with chronic obstructive pulmonary disease in the ZIP area in the 2025 CDC PLACES release. | not profiled | not profiled | — | nullable |
| `chronic_obstructive_lung_disease_crude_95_percent_lower_bound` | FLOAT64 | The lower end of the 95 percent confidence interval for the crude percentage of adults with chronic obstructive pulmonary disease in the ZIP area in the 2025 CDC PLACES release. | not profiled | not profiled | — | nullable |
| `chronic_obstructive_lung_disease_crude_95_percent_upper_bound` | FLOAT64 | The upper end of the 95 percent confidence interval for the crude percentage of adults with chronic obstructive pulmonary disease in the ZIP area in the 2025 CDC PLACES release. | not profiled | not profiled | — | nullable |
| `current_smoking_crude_prevalence` | FLOAT64 | This is the estimated crude prevalence of current smoking among adults in the ZCTA. | not profiled | not profiled | — | nullable |
| `current_smoking_prevalence_95_percent_confidence_interval_low` | FLOAT64 | This is the lower end of the 95 percent confidence interval for estimated crude current-smoking prevalence among adults in the ZCTA. | not profiled | not profiled | — | nullable |
| `current_smoking_prevalence_95_percent_confidence_interval_high` | FLOAT64 | This is the upper end of the 95 percent confidence interval for estimated crude current-smoking prevalence among adults in the ZCTA. | not profiled | not profiled | — | nullable |
| `dental_crude_prevalence` | FLOAT64 | The estimated crude prevalence of the dental-related health measure in the ZCTA. | not profiled | not profiled | — | nullable |
| `dental_visit_crude_95_percent_lower_bound` | FLOAT64 | The lower end of the 95 percent confidence interval for the crude percentage of adults who visited a dentist or dental clinic in the past year in the ZIP area in the 2025 CDC PLACES release. | not profiled | not profiled | — | nullable |
| `dental_visit_crude_95_percent_upper_bound` | FLOAT64 | The upper end of the 95 percent confidence interval for the crude percentage of adults who visited a dentist or dental clinic in the past year in the ZIP area in the 2025 CDC PLACES release. | not profiled | not profiled | — | nullable |
| `depression_crude_prevalence` | FLOAT64 | The estimated crude prevalence of depression in the ZCTA. | not profiled | not profiled | — | nullable |
| `depression_crude_prevalence_95_percent_confidence_interval_low` | FLOAT64 | This is the low end of the 95 percent confidence interval for crude depression prevalence among residents in the 2025 geographic estimate. | not profiled | not profiled | — | nullable |
| `depression_crude_prevalence_95_percent_confidence_interval_high` | FLOAT64 | This is the high end of the 95 percent confidence interval for crude depression prevalence among residents in the 2025 geographic estimate. | not profiled | not profiled | — | nullable |
| `diabetes_crude_prevalence` | FLOAT64 | The estimated crude percentage of people in the ZCTA with diabetes. | not profiled | not profiled | — | nullable |
| `diabetes_crude_prevalence_95_percent_confidence_interval_low` | FLOAT64 | The lower end of the 95 percent confidence interval for the crude percentage of people in the ZCTA with diabetes. | not profiled | not profiled | — | nullable |
| `diabetes_crude_prevalence_95_percent_confidence_interval_high` | FLOAT64 | The upper end of the 95 percent confidence interval for the crude percentage of people in the ZCTA with diabetes. | not profiled | not profiled | — | nullable |
| `general_health_crude_prevalence_percent` | FLOAT64 | The estimated crude percentage of adults in the ZCTA reporting fair or poor general health. | not profiled | not profiled | — | nullable |
| `general_health_crude_prevalence_95_percent_confidence_interval_low` | FLOAT64 | The lower end of the 95 percent confidence interval for estimated crude prevalence of fair or poor general health among adults in the ZCTA. | not profiled | not profiled | — | nullable |
| `general_health_crude_prevalence_95_percent_confidence_interval_high` | FLOAT64 | The upper end of the 95 percent confidence interval for estimated crude prevalence of fair or poor general health among adults in the ZCTA. | not profiled | not profiled | — | nullable |
| `high_cholesterol_crude_prevalence` | FLOAT64 | Measures crude high cholesterol prevalence as a percent of the ZCTA population. | not profiled | not profiled | — | nullable |
| `high_cholesterol_crude_prevalence_95_percent_confidence_interval_low` | FLOAT64 | Holds the lower end of the 95 percent confidence interval for crude high cholesterol prevalence in the ZCTA population. | not profiled | not profiled | — | nullable |
| `high_cholesterol_crude_prevalence_95_percent_confidence_interval_high` | FLOAT64 | Holds the upper end of the 95 percent confidence interval for crude high cholesterol prevalence in the ZCTA population. | not profiled | not profiled | — | nullable |
| `leisure_time_physical_inactivity_crude_prevalence` | FLOAT64 | This is the estimated crude percentage of adults in the ZCTA reporting no leisure-time physical activity. | not profiled | not profiled | — | nullable |
| `leisure_time_physical_inactivity_prevalence_95_percent_confidence_interval_low` | FLOAT64 | This is the lower end of the 95 percent confidence interval for estimated crude prevalence of no leisure-time physical activity among adults in the ZCTA. | not profiled | not profiled | — | nullable |
| `leisure_time_physical_inactivity_prevalence_95_percent_confidence_interval_high` | FLOAT64 | This is the upper end of the 95 percent confidence interval for estimated crude prevalence of no leisure-time physical activity among adults in the ZCTA. | not profiled | not profiled | — | nullable |
| `mammography_use_crude_prevalence` | FLOAT64 | This is the estimated crude percentage of women in the ZCTA reporting mammography use. | not profiled | not profiled | — | nullable |
| `mammography_use_prevalence_95_percent_confidence_interval_low` | FLOAT64 | This is the lower end of the 95 percent confidence interval for estimated crude mammography-use prevalence among women in the ZCTA. | not profiled | not profiled | — | nullable |
| `mammography_use_prevalence_95_percent_confidence_interval_high` | FLOAT64 | This is the upper end of the 95 percent confidence interval for estimated crude mammography-use prevalence among women in the ZCTA. | not profiled | not profiled | — | nullable |
| `frequent_mental_distress_crude_prevalence_percent` | FLOAT64 | The estimated crude percentage of adults reporting poor mental health on at least 14 of the past 30 days in the ZIP area in the 2025 CDC PLACES release. | not profiled | not profiled | — | nullable |
| `frequent_mental_distress_crude_95_percent_lower_bound` | FLOAT64 | The lower end of the 95 percent confidence interval for the crude percentage of adults reporting poor mental health on at least 14 of the past 30 days in the ZIP area in the 2025 CDC PLACES release. | not profiled | not profiled | — | nullable |
| `frequent_mental_distress_crude_95_percent_upper_bound` | FLOAT64 | The upper end of the 95 percent confidence interval for the crude percentage of adults reporting poor mental health on at least 14 of the past 30 days in the ZIP area in the 2025 CDC PLACES release. | not profiled | not profiled | — | nullable |
| `obesity_crude_prevalence` | FLOAT64 | Estimates the crude prevalence of obesity among people in the zip area. | not profiled | not profiled | — | nullable |
| `obesity_crude_prevalence_95_percent_confidence_interval_low` | FLOAT64 | Gives the low end of the 95 percent confidence interval for the crude obesity prevalence estimate in the zip area. | not profiled | not profiled | — | nullable |
| `obesity_crude_prevalence_95_percent_confidence_interval_high` | FLOAT64 | Gives the high end of the 95 percent confidence interval for the crude obesity prevalence estimate in the zip area. | not profiled | not profiled | — | nullable |
| `poor_physical_health_crude_prevalence` | FLOAT64 | This is the estimated percentage of adults in the ZCTA reporting poor physical health. | not profiled | not profiled | — | nullable |
| `poor_physical_health_prevalence_95_percent_confidence_interval_low` | FLOAT64 | This is the low end of the 95 percent confidence interval for estimated crude prevalence of poor physical health among adults in the ZCTA in the 2025 CDC PLACES release. | not profiled | not profiled | — | nullable |
| `poor_physical_health_prevalence_95_percent_confidence_interval_high` | FLOAT64 | This is the high end of the 95 percent confidence interval for estimated crude prevalence of poor physical health among adults in the ZCTA in the 2025 CDC PLACES release. | not profiled | not profiled | — | nullable |
| `sleep_crude_prevalence_percent` | FLOAT64 | This is the estimated crude percentage of adults in the ZCTA with the sleep-related health measure. | not profiled | not profiled | — | nullable |
| `sleep_crude_prevalence_95_percent_confidence_interval_low` | FLOAT64 | This is the lower end of the 95 percent confidence interval for the estimated crude prevalence of the sleep-related health measure among adults in the ZCTA. | not profiled | not profiled | — | nullable |
| `sleep_crude_prevalence_95_percent_confidence_interval_high` | FLOAT64 | This is the upper end of the 95 percent confidence interval for the estimated crude prevalence of the sleep-related health measure among adults in the ZCTA. | not profiled | not profiled | — | nullable |
| `stroke_crude_prevalence` | FLOAT64 | This is the estimated crude prevalence of stroke among adults in the ZCTA, expressed as a percent. | not profiled | not profiled | — | nullable |
| `stroke_crude_prevalence_95_percent_confidence_interval_low` | FLOAT64 | This is the lower 95 percent confidence bound for the estimated crude stroke prevalence among adults in the ZCTA. | not profiled | not profiled | — | nullable |
| `stroke_crude_prevalence_95_percent_confidence_interval_high` | FLOAT64 | This is the upper 95 percent confidence bound for the estimated crude stroke prevalence among adults in the ZCTA. | not profiled | not profiled | — | nullable |
| `teeth_lost_crude_prevalence` | FLOAT64 | This is the estimated crude percentage of adults in the ZIP area who lost six or more teeth. | not profiled | not profiled | — | nullable |
| `teeth_lost_crude_prevalence_95_percent_confidence_interval_low` | FLOAT64 | This is the lower end of the 95 percent confidence interval for the crude prevalence of adults who lost six or more teeth in the ZIP area. | not profiled | not profiled | — | nullable |
| `teeth_lost_crude_prevalence_95_percent_confidence_interval_high` | FLOAT64 | This is the upper end of the 95 percent confidence interval for the crude prevalence of adults who lost six or more teeth in the ZIP area. | not profiled | not profiled | — | nullable |
| `hearing_crude_prevalence` | FLOAT64 | Measures crude hearing-related prevalence as a percent of the ZCTA population. | not profiled | not profiled | — | nullable |
| `hearing_crude_prevalence_95_percent_confidence_interval_low` | FLOAT64 | Holds the lower end of the 95 percent confidence interval for crude hearing-related prevalence in the ZCTA population. | not profiled | not profiled | — | nullable |
| `hearing_crude_prevalence_95_percent_confidence_interval_high` | FLOAT64 | Holds the upper end of the 95 percent confidence interval for crude hearing-related prevalence in the ZCTA population. | not profiled | not profiled | — | nullable |
| `vision_crude_prevalence` | FLOAT64 | Gives the estimated crude prevalence of vision difficulty in the ZCTA. | not profiled | not profiled | — | nullable |
| `vision_crude_prevalence_95_percent_confidence_interval_low` | FLOAT64 | Gives the low end of the 95 percent confidence interval for crude vision-difficulty prevalence in the ZCTA. | not profiled | not profiled | — | nullable |
| `vision_crude_prevalence_95_percent_confidence_interval_high` | FLOAT64 | Gives the high end of the 95 percent confidence interval for crude vision-difficulty prevalence in the ZCTA. | not profiled | not profiled | — | nullable |
| `cognitive_disability_crude_prevalence_percent` | FLOAT64 | The estimated crude percentage of adults in the ZCTA with cognitive disability. | not profiled | not profiled | — | nullable |
| `cognitive_disability_crude_prevalence_95_percent_confidence_interval_low` | FLOAT64 | The lower bound of the 95 percent confidence interval for the estimated crude percentage of adults in the ZCTA with cognitive disability. | not profiled | not profiled | — | nullable |
| `cognitive_disability_crude_prevalence_95_percent_confidence_interval_high` | FLOAT64 | The upper bound of the 95 percent confidence interval for the estimated crude percentage of adults in the ZCTA with cognitive disability. | not profiled | not profiled | — | nullable |
| `mobility_disability_prevalence` | FLOAT64 | This is the estimated crude percentage of adults in the ZIP Code Tabulation Area with a mobility disability. | not profiled | not profiled | — | nullable |
| `mobility_disability_crude_95_percent_lower_bound` | FLOAT64 | The lower end of the 95 percent confidence interval for the crude percentage of adults with serious difficulty walking or climbing stairs in the ZIP area in the 2025 CDC PLACES release. | not profiled | not profiled | — | nullable |
| `mobility_disability_crude_95_percent_upper_bound` | FLOAT64 | The upper end of the 95 percent confidence interval for the crude percentage of adults with serious difficulty walking or climbing stairs in the ZIP area in the 2025 CDC PLACES release. | not profiled | not profiled | — | nullable |
| `self_care_difficulty_prevalence` | FLOAT64 | The estimated percentage of adults in the zip area who have difficulty with self-care. | not profiled | not profiled | — | nullable |
| `self_care_difficulty_prevalence_confidence_interval_low` | FLOAT64 | The lower end of the 95 percent confidence interval for the estimated percentage of adults in the zip area who have difficulty with self-care. | not profiled | not profiled | — | nullable |
| `self_care_difficulty_prevalence_confidence_interval_high` | FLOAT64 | The upper end of the 95 percent confidence interval for the estimated percentage of adults in the zip area who have difficulty with self-care. | not profiled | not profiled | — | nullable |
| `independent_living_difficulty_crude_prevalence` | FLOAT64 | The estimated crude percentage of ZCTA residents experiencing independent living difficulty. | not profiled | not profiled | — | nullable |
| `independent_living_difficulty_crude_prevalence_95_percent_low` | FLOAT64 | The lower 95 percent confidence limit for the estimated crude prevalence of independent living difficulty among residents of the ZCTA. | not profiled | not profiled | — | nullable |
| `independent_living_difficulty_crude_prevalence_95_percent_high` | FLOAT64 | The upper 95 percent confidence limit for the estimated crude prevalence of independent living difficulty among residents of the ZCTA. | not profiled | not profiled | — | nullable |
| `disability_crude_prevalence` | FLOAT64 | The estimated crude percentage of people in the ZCTA with a disability. | not profiled | not profiled | — | nullable |
| `disability_crude_prevalence_95_percent_confidence_interval_low` | FLOAT64 | The lower end of the 95 percent confidence interval for the crude percentage of people in the ZCTA with a disability. | not profiled | not profiled | — | nullable |
| `disability_crude_prevalence_95_percent_confidence_interval_high` | FLOAT64 | The upper end of the 95 percent confidence interval for the crude percentage of people in the ZCTA with a disability. | not profiled | not profiled | — | nullable |
| `loneliness_crude_prevalence` | FLOAT64 | This is the estimated crude percentage of people in the ZCTA experiencing loneliness. | not profiled | not profiled | — | nullable |
| `loneliness_prevalence_95_percent_confidence_interval_low` | FLOAT64 | This is the lower end of the 95 percent confidence interval for estimated crude loneliness prevalence among people in the ZCTA. | not profiled | not profiled | — | nullable |
| `loneliness_prevalence_95_percent_confidence_interval_high` | FLOAT64 | This is the upper end of the 95 percent confidence interval for estimated crude loneliness prevalence among people in the ZCTA. | not profiled | not profiled | — | nullable |
| `food_stamp_crude_prevalence` | FLOAT64 | This is the estimated crude percentage of people in the ZCTA using food stamps. | not profiled | not profiled | — | nullable |
| `food_stamp_crude_prevalence_95_percent_confidence_interval_low` | FLOAT64 | This is the lower end of the 95 percent confidence interval for the crude prevalence of food stamp use among people in the ZCTA. | not profiled | not profiled | — | nullable |
| `food_stamp_crude_prevalence_95_percent_confidence_interval_high` | FLOAT64 | This is the upper end of the 95 percent confidence interval for the crude prevalence of food stamp use among people in the ZCTA. | not profiled | not profiled | — | nullable |
| `food_insecurity_crude_prevalence` | FLOAT64 | This is the estimated crude percentage of people in the ZCTA experiencing food insecurity. | not profiled | not profiled | — | nullable |
| `food_insecurity_crude_prevalence_95_percent_confidence_interval_low` | FLOAT64 | This is the lower end of the 95 percent confidence interval for the crude prevalence of food insecurity among people in the ZCTA. | not profiled | not profiled | — | nullable |
| `food_insecurity_crude_prevalence_95_percent_confidence_interval_high` | FLOAT64 | This is the upper end of the 95 percent confidence interval for the crude prevalence of food insecurity among people in the ZCTA. | not profiled | not profiled | — | nullable |
| `housing_insecurity_crude_prevalence` | FLOAT64 | This is the estimated percent of adults experiencing housing insecurity in the ZCTA. | not profiled | not profiled | — | nullable |
| `housing_insecurity_crude_95_percent_confidence_interval_low` | FLOAT64 | This is the lower endpoint of the 95 percent confidence interval for the estimated percent of adults experiencing housing insecurity in the ZCTA. | not profiled | not profiled | — | nullable |
| `housing_insecurity_crude_prevalence_95_percent_confidence_interval_high` | FLOAT64 | Holds the upper end of the 95 percent confidence interval for crude housing insecurity prevalence in the ZCTA population. | not profiled | not profiled | — | nullable |
| `utility_shutoff_crude_prevalence_percent` | FLOAT64 | This is the estimated crude percentage of adults in the ZCTA affected by utility shutoff. | not profiled | not profiled | — | nullable |
| `utility_shutoff_crude_prevalence_95_percent_confidence_interval_low` | FLOAT64 | This is the lower end of the 95 percent confidence interval for the estimated crude prevalence of utility shutoff among adults in the ZCTA. | not profiled | not profiled | — | nullable |
| `utility_shutoff_crude_prevalence_95_percent_confidence_interval_high` | FLOAT64 | This is the upper end of the 95 percent confidence interval for the estimated crude prevalence of utility shutoff among adults in the ZCTA. | not profiled | not profiled | — | nullable |
| `lack_of_transportation_crude_prevalence` | FLOAT64 | This is the estimated crude prevalence of adults lacking transportation in the zip area. | not profiled | not profiled | — | nullable |
| `lack_of_transportation_crude_prevalence_confidence_interval_low` | FLOAT64 | This is the lower endpoint of the 95 percent confidence interval for the crude prevalence of adults lacking transportation in the zip area. | not profiled | not profiled | — | nullable |
| `lack_of_transportation_crude_prevalence_confidence_interval_high` | FLOAT64 | This is the upper endpoint of the 95 percent confidence interval for the crude prevalence of adults lacking transportation in the zip area. | not profiled | not profiled | — | nullable |
| `emotional_support_crude_prevalence` | FLOAT64 | This is the estimated percentage of adults in the ZCTA lacking social or emotional support, without age adjustment. | not profiled | not profiled | — | nullable |
| `emotional_support_prevalence_95_percent_confidence_interval_low` | FLOAT64 | This is the lower end of the 95 percent confidence interval for the estimated percentage of adults in the ZCTA lacking social or emotional support. | not profiled | not profiled | — | nullable |
| `emotional_support_prevalence_95_percent_confidence_interval_high` | FLOAT64 | This is the upper end of the 95 percent confidence interval for the estimated percentage of adults in the ZCTA lacking social or emotional support. | not profiled | not profiled | — | nullable |
| `longitude` | FLOAT64 | Longitude | not profiled | not profiled | — | nullable |
| `latitude` | FLOAT64 | Latitude | not profiled | not profiled | — | nullable |
| `places_release` | STRING | Places release | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false): a copy-only table; the runner never writes it and the migrated v1 table is not replaced.
- Sensitive health data. The owner decided to keep it in a separate feature group, and the G1 area vector does not use it.
- Pennsylvania and Kentucky have no modelled measures in this release: 2,537 ZCTAs (17.5 million people) have empty measures. One measure (`emotionspt`) is empty for 8,286 ZCTAs.
- The values are model estimates for small areas, not surveys of the people who live there.
- The old scratch table was loaded with an explicit expiry of 2027-05-31 00:00 UTC. Whether the migrated copy in campaign_raw kept it was not checked here (no table metadata was read). Project rules say none of our tables expires; check the copy's expiry before relying on it.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `zip_code_tabulation_area_5_id` | syn_zip_code_tab_1 | syn_zip_code_tab_2 | syn_zip_code_tab_3 |
| `total_population` | 1 | 3 | 0 |
| `population_age_18_and_over` | 1 | 3 | 0 |
| `lack_of_health_insurance_crude_prevalence` | 12.48 | 3.97 | 0.0 |
| `lack_of_health_insurance_crude_prevalence_confidence_interval_low` | 12.48 | 3.97 | 0.0 |
| `lack_of_health_insurance_crude_prevalence_confidence_interval_high` | 12.48 | 3.97 | 0.0 |
| `arthritis_crude_prevalence` | 12.48 | 3.97 | 0.0 |
| `arthritis_crude_prevalence_95_percent_confidence_interval_low` | 12.48 | 3.97 | 0.0 |
| `arthritis_crude_prevalence_95_percent_confidence_interval_high` | 12.48 | 3.97 | 0.0 |
| `binge_drinking_crude_prevalence` | 12.48 | 3.97 | 0.0 |
| `binge_drinking_crude_prevalence_confidence_interval_low` | 12.48 | 3.97 | 0.0 |
| `binge_drinking_crude_prevalence_confidence_interval_high` | 12.48 | 3.97 | 0.0 |
| `high_blood_pressure_crude_prevalence` | 12.48 | 3.97 | 0.0 |
| `high_blood_pressure_crude_prevalence_confidence_interval_low` | 12.48 | 3.97 | 0.0 |
| `high_blood_pressure_crude_prevalence_confidence_interval_high` | 12.48 | 3.97 | 0.0 |
| `blood_pressure_medication_crude_prevalence` | 12.48 | 3.97 | 0.0 |
| `blood_pressure_medication_crude_prevalence_confidence_interval_low` | 12.48 | 3.97 | 0.0 |
| `blood_pressure_medication_crude_prevalence_confidence_interval_high` | 12.48 | 3.97 | 0.0 |
| `cancer_crude_prevalence` | 12.48 | 3.97 | 0.0 |
| `cancer_crude_prevalence_95_percent_confidence_interval_low` | 12.48 | 3.97 | 0.0 |
| `cancer_crude_prevalence_95_percent_confidence_interval_high` | 12.48 | 3.97 | 0.0 |
| `asthma_crude_prevalence` | 12.48 | 3.97 | 0.0 |
| `asthma_crude_prevalence_confidence_interval_low` | 12.48 | 3.97 | 0.0 |
| `asthma_crude_prevalence_confidence_interval_high` | 12.48 | 3.97 | 0.0 |
| `coronary_heart_disease_crude_prevalence` | 12.48 | 3.97 | 0.0 |
| `coronary_heart_disease_crude_prevalence_95_percent_confidence_interval_low` | 12.48 | 3.97 | 0.0 |
| `coronary_heart_disease_crude_prevalence_95_percent_confidence_interval_high` | 12.48 | 3.97 | 0.0 |
| `checkup_crude_prevalence_percent` | 12.48 | 3.97 | 0.0 |
| `checkup_crude_prevalence_lower_95_percent_confidence_bound` | 12.48 | 3.97 | 0.0 |
| `checkup_crude_prevalence_upper_95_percent_confidence_bound` | 12.48 | 3.97 | 0.0 |
| `cholesterol_screening_crude_prevalence_percent` | 12.48 | 3.97 | 0.0 |
| `cholesterol_screening_crude_prevalence_lower_95_percent_confidence_bound` | 12.48 | 3.97 | 0.0 |
| `cholesterol_screening_crude_prevalence_upper_95_percent_confidence_bound` | 12.48 | 3.97 | 0.0 |
| `colorectal_screening_crude_prevalence_percent` | 12.48 | 3.97 | 0.0 |
| `colorectal_screening_crude_prevalence_95_percent_confidence_interval_low` | 12.48 | 3.97 | 0.0 |
| `colorectal_screening_crude_prevalence_95_percent_confidence_interval_high` | 12.48 | 3.97 | 0.0 |
| `chronic_obstructive_lung_disease_crude_prevalence_percent` | 12.48 | 3.97 | 0.0 |
| `chronic_obstructive_lung_disease_crude_95_percent_lower_bound` | 12.48 | 3.97 | 0.0 |
| `chronic_obstructive_lung_disease_crude_95_percent_upper_bound` | 12.48 | 3.97 | 0.0 |
| `current_smoking_crude_prevalence` | 12.48 | 3.97 | 0.0 |
| `current_smoking_prevalence_95_percent_confidence_interval_low` | 12.48 | 3.97 | 0.0 |
| `current_smoking_prevalence_95_percent_confidence_interval_high` | 12.48 | 3.97 | 0.0 |
| `dental_crude_prevalence` | 12.48 | 3.97 | 0.0 |
| `dental_visit_crude_95_percent_lower_bound` | 12.48 | 3.97 | 0.0 |
| `dental_visit_crude_95_percent_upper_bound` | 12.48 | 3.97 | 0.0 |
| `depression_crude_prevalence` | 12.48 | 3.97 | 0.0 |
| `depression_crude_prevalence_95_percent_confidence_interval_low` | 12.48 | 3.97 | 0.0 |
| `depression_crude_prevalence_95_percent_confidence_interval_high` | 12.48 | 3.97 | 0.0 |
| `diabetes_crude_prevalence` | 12.48 | 3.97 | 0.0 |
| `diabetes_crude_prevalence_95_percent_confidence_interval_low` | 12.48 | 3.97 | 0.0 |
| `diabetes_crude_prevalence_95_percent_confidence_interval_high` | 12.48 | 3.97 | 0.0 |
| `general_health_crude_prevalence_percent` | 12.48 | 3.97 | 0.0 |
| `general_health_crude_prevalence_95_percent_confidence_interval_low` | 12.48 | 3.97 | 0.0 |
| `general_health_crude_prevalence_95_percent_confidence_interval_high` | 12.48 | 3.97 | 0.0 |
| `high_cholesterol_crude_prevalence` | 12.48 | 3.97 | 0.0 |
| `high_cholesterol_crude_prevalence_95_percent_confidence_interval_low` | 12.48 | 3.97 | 0.0 |
| `high_cholesterol_crude_prevalence_95_percent_confidence_interval_high` | 12.48 | 3.97 | 0.0 |
| `leisure_time_physical_inactivity_crude_prevalence` | 12.48 | 3.97 | 0.0 |
| `leisure_time_physical_inactivity_prevalence_95_percent_confidence_interval_low` | 12.48 | 3.97 | 0.0 |
| `leisure_time_physical_inactivity_prevalence_95_percent_confidence_interval_high` | 12.48 | 3.97 | 0.0 |
| `mammography_use_crude_prevalence` | 12.48 | 3.97 | 0.0 |
| `mammography_use_prevalence_95_percent_confidence_interval_low` | 12.48 | 3.97 | 0.0 |
| `mammography_use_prevalence_95_percent_confidence_interval_high` | 12.48 | 3.97 | 0.0 |
| `frequent_mental_distress_crude_prevalence_percent` | 12.48 | 3.97 | 0.0 |
| `frequent_mental_distress_crude_95_percent_lower_bound` | 12.48 | 3.97 | 0.0 |
| `frequent_mental_distress_crude_95_percent_upper_bound` | 12.48 | 3.97 | 0.0 |
| `obesity_crude_prevalence` | 12.48 | 3.97 | 0.0 |
| `obesity_crude_prevalence_95_percent_confidence_interval_low` | 12.48 | 3.97 | 0.0 |
| `obesity_crude_prevalence_95_percent_confidence_interval_high` | 12.48 | 3.97 | 0.0 |
| `poor_physical_health_crude_prevalence` | 12.48 | 3.97 | 0.0 |
| `poor_physical_health_prevalence_95_percent_confidence_interval_low` | 12.48 | 3.97 | 0.0 |
| `poor_physical_health_prevalence_95_percent_confidence_interval_high` | 12.48 | 3.97 | 0.0 |
| `sleep_crude_prevalence_percent` | 12.48 | 3.97 | 0.0 |
| `sleep_crude_prevalence_95_percent_confidence_interval_low` | 12.48 | 3.97 | 0.0 |
| `sleep_crude_prevalence_95_percent_confidence_interval_high` | 12.48 | 3.97 | 0.0 |
| `stroke_crude_prevalence` | 12.48 | 3.97 | 0.0 |
| `stroke_crude_prevalence_95_percent_confidence_interval_low` | 12.48 | 3.97 | 0.0 |
| `stroke_crude_prevalence_95_percent_confidence_interval_high` | 12.48 | 3.97 | 0.0 |
| `teeth_lost_crude_prevalence` | 12.48 | 3.97 | 0.0 |
| `teeth_lost_crude_prevalence_95_percent_confidence_interval_low` | 12.48 | 3.97 | 0.0 |
| `teeth_lost_crude_prevalence_95_percent_confidence_interval_high` | 12.48 | 3.97 | 0.0 |
| `hearing_crude_prevalence` | 12.48 | 3.97 | 0.0 |
| `hearing_crude_prevalence_95_percent_confidence_interval_low` | 12.48 | 3.97 | 0.0 |
| `hearing_crude_prevalence_95_percent_confidence_interval_high` | 12.48 | 3.97 | 0.0 |
| `vision_crude_prevalence` | 12.48 | 3.97 | 0.0 |
| `vision_crude_prevalence_95_percent_confidence_interval_low` | 12.48 | 3.97 | 0.0 |
| `vision_crude_prevalence_95_percent_confidence_interval_high` | 12.48 | 3.97 | 0.0 |
| `cognitive_disability_crude_prevalence_percent` | 12.48 | 3.97 | 0.0 |
| `cognitive_disability_crude_prevalence_95_percent_confidence_interval_low` | 12.48 | 3.97 | 0.0 |
| `cognitive_disability_crude_prevalence_95_percent_confidence_interval_high` | 12.48 | 3.97 | 0.0 |
| `mobility_disability_prevalence` | 12.48 | 3.97 | 0.0 |
| `mobility_disability_crude_95_percent_lower_bound` | 12.48 | 3.97 | 0.0 |
| `mobility_disability_crude_95_percent_upper_bound` | 12.48 | 3.97 | 0.0 |
| `self_care_difficulty_prevalence` | 12.48 | 3.97 | 0.0 |
| `self_care_difficulty_prevalence_confidence_interval_low` | 12.48 | 3.97 | 0.0 |
| `self_care_difficulty_prevalence_confidence_interval_high` | 12.48 | 3.97 | 0.0 |
| `independent_living_difficulty_crude_prevalence` | 12.48 | 3.97 | 0.0 |
| `independent_living_difficulty_crude_prevalence_95_percent_low` | 12.48 | 3.97 | 0.0 |
| `independent_living_difficulty_crude_prevalence_95_percent_high` | 12.48 | 3.97 | 0.0 |
| `disability_crude_prevalence` | 12.48 | 3.97 | 0.0 |
| `disability_crude_prevalence_95_percent_confidence_interval_low` | 12.48 | 3.97 | 0.0 |
| `disability_crude_prevalence_95_percent_confidence_interval_high` | 12.48 | 3.97 | 0.0 |
| `loneliness_crude_prevalence` | 12.48 | 3.97 | 0.0 |
| `loneliness_prevalence_95_percent_confidence_interval_low` | 12.48 | 3.97 | 0.0 |
| `loneliness_prevalence_95_percent_confidence_interval_high` | 12.48 | 3.97 | 0.0 |
| `food_stamp_crude_prevalence` | 12.48 | 3.97 | 0.0 |
| `food_stamp_crude_prevalence_95_percent_confidence_interval_low` | 12.48 | 3.97 | 0.0 |
| `food_stamp_crude_prevalence_95_percent_confidence_interval_high` | 12.48 | 3.97 | 0.0 |
| `food_insecurity_crude_prevalence` | 12.48 | 3.97 | 0.0 |
| `food_insecurity_crude_prevalence_95_percent_confidence_interval_low` | 12.48 | 3.97 | 0.0 |
| `food_insecurity_crude_prevalence_95_percent_confidence_interval_high` | 12.48 | 3.97 | 0.0 |
| `housing_insecurity_crude_prevalence` | 12.48 | 3.97 | 0.0 |
| `housing_insecurity_crude_95_percent_confidence_interval_low` | 12.48 | 3.97 | 0.0 |
| `housing_insecurity_crude_prevalence_95_percent_confidence_interval_high` | 12.48 | 3.97 | 0.0 |
| `utility_shutoff_crude_prevalence_percent` | 12.48 | 3.97 | 0.0 |
| `utility_shutoff_crude_prevalence_95_percent_confidence_interval_low` | 12.48 | 3.97 | 0.0 |
| `utility_shutoff_crude_prevalence_95_percent_confidence_interval_high` | 12.48 | 3.97 | 0.0 |
| `lack_of_transportation_crude_prevalence` | 12.48 | 3.97 | 0.0 |
| `lack_of_transportation_crude_prevalence_confidence_interval_low` | 12.48 | 3.97 | 0.0 |
| `lack_of_transportation_crude_prevalence_confidence_interval_high` | 12.48 | 3.97 | 0.0 |
| `emotional_support_crude_prevalence` | 12.48 | 3.97 | 0.0 |
| `emotional_support_prevalence_95_percent_confidence_interval_low` | 12.48 | 3.97 | 0.0 |
| `emotional_support_prevalence_95_percent_confidence_interval_high` | 12.48 | 3.97 | 0.0 |
| `longitude` | 12.48 | 3.97 | 0.0 |
| `latitude` | 12.48 | 3.97 | 0.0 |
| `places_release` | syn_places_relea_1 | syn_places_relea_2 | syn_places_relea_3 |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
