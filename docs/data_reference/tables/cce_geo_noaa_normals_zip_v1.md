# wmt-rev-cdi-prod.persona_labeling_scratch.cce_geo_noaa_normals_zip_v1

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** no date column to no date column, static table, written once (see Created date). Gaps: not applicable.
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 33,791 rows, 9.0 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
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
| Created in BigQuery | 2026-12-04 |
| Last changed in BigQuery | 2026-12-12 |
| Evidence | table metadata |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_raw.geo_noaa_normals_zip_v1](geo_noaa_normals_zip_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `zcta5` | STRING | The five-digit identifier for the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `state_fips` | STRING | State fips | not profiled | not profiled | — | nullable |
| `county_fips` | STRING | County fips | not profiled | not profiled | — | nullable |
| `lat` | FLOAT64 | This gives the north-south coordinate of the location in decimal degrees. | not profiled | not profiled | — | nullable |
| `lon` | FLOAT64 | This gives the east-west geographic coordinate of the location or ZCTA. | not profiled | not profiled | — | nullable |
| `population` | INT64 | Population | not profiled | not profiled | — | nullable |
| `htdd_ann_f` | FLOAT64 | This is the annual heating degree-day climate normal for the ZCTA, calculated using a 65°F base. | not profiled | not profiled | — | nullable |
| `src_htdd` | STRING | This identifies the source of the heating degree days climate value assigned to the ZCTA. | not profiled | not profiled | — | nullable |
| `n_stn_htdd` | INT64 | Counts the climate stations contributing heating degree day normals for the ZCTA. | not profiled | not profiled | — | nullable |
| `nearest_stn_km_htdd` | FLOAT64 | Measures the distance in kilometers to the nearest station associated with heating degree day climate normals. | not profiled | not profiled | — | nullable |
| `cldd_ann_f` | FLOAT64 | This is the annual cooling degree-day climate normal for the ZCTA, calculated using the NOAA base temperature. | not profiled | not profiled | — | nullable |
| `src_cldd` | STRING | This identifies the source of the cooling degree days climate value assigned to the ZCTA. | not profiled | not profiled | — | nullable |
| `n_stn_cldd` | INT64 | Counts the climate stations contributing cooling degree day normals for the ZCTA. | not profiled | not profiled | — | nullable |
| `nearest_stn_km_cldd` | FLOAT64 | Measures the distance in kilometers to the nearest station associated with cooling degree day climate normals. | not profiled | not profiled | — | nullable |
| `snow_ann_in` | FLOAT64 | This is the annual snowfall in inches for the ZCTA, based on 1991–2020 climate normals. | not profiled | not profiled | — | nullable |
| `src_snow` | STRING | This identifies the source used for the ZCTA's annual snowfall normal. | not profiled | not profiled | — | nullable |
| `n_stn_snow` | INT64 | Counts the climate stations contributing snowfall normals for the ZCTA. | not profiled | not profiled | — | nullable |
| `nearest_stn_km_snow` | FLOAT64 | Measures the distance in kilometers to the nearest station associated with snowfall climate normals. | not profiled | not profiled | — | nullable |
| `days_ge90f` | FLOAT64 | This is the annual-normal count of days when the maximum temperature reaches at least 90 degrees Fahrenheit. | not profiled | not profiled | — | nullable |
| `src_d90` | STRING | Whether the ZIP area’s estimate of annual days reaching at least 90 degrees Fahrenheit came from nearby stations, a county fallback, or neither. | not profiled | not profiled | — | nullable |
| `n_stn_d90` | INT64 | The number of nearby stations used directly in the ZIP area’s estimate of annual days reaching at least 90 degrees Fahrenheit. | not profiled | not profiled | — | nullable |
| `nearest_stn_km_d90` | FLOAT64 | The distance in kilometers from the ZIP Code area centroid to the nearest valid climate station used for days with temperatures at least 90 degrees Fahrenheit. | not profiled | not profiled | — | nullable |
| `hurr_ts_50mi_1990_2025` | INT64 | This counts tropical storms recorded within 50 miles of the ZCTA from 1990 through 2025. | not profiled | not profiled | — | nullable |
| `hurr_hu_50mi_1990_2025` | INT64 | This counts hurricanes recorded within 50 miles of the ZCTA from 1990 through 2025. | not profiled | not profiled | — | nullable |
| `q_htdd` | STRING | The population-weighted quintile group assigned to this ZIP area based on normal annual heating degree days. | not profiled | not profiled | — | nullable |
| `q_cldd` | STRING | The population-weighted quintile group assigned to this ZIP area based on normal annual cooling degree days. | not profiled | not profiled | — | nullable |
| `q_snow` | STRING | The population-weighted quintile group assigned to this ZIP area based on normal annual snowfall. | not profiled | not profiled | — | nullable |
| `q_d90` | STRING | The population-weighted quintile group assigned to this ZIP area based on normal annual days reaching 90 degrees Fahrenheit or more. | not profiled | not profiled | — | nullable |
| `q_hurr_ts` | STRING | The population-weighted quintile group assigned to this ZIP area based on the number of storms reaching at least tropical-storm strength within 50 miles from 1990 through 2025. | not profiled | not profiled | — | nullable |
| `q_hurr_hu` | STRING | The population-weighted quintile group assigned to this ZIP area based on the number of storms reaching hurricane strength within 50 miles from 1990 through 2025. | not profiled | not profiled | — | nullable |
| `normals_period` | STRING | Normals period | not profiled | not profiled | — | nullable |
| `hurdat_window` | STRING | The range of hurricane track observation years used to count storms near the ZIP-area center. | not profiled | not profiled | — | nullable |
| `version` | STRING | Version | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `zcta5` | syn_zcta5_1 | syn_zcta5_2 | syn_zcta5_3 |
| `state_fips` | syn_state_fips_1 | syn_state_fips_2 | syn_state_fips_3 |
| `county_fips` | syn_county_fips_1 | syn_county_fips_2 | syn_county_fips_3 |
| `lat` | 12.48 | 3.97 | 0.0 |
| `lon` | 12.48 | 3.97 | 0.0 |
| `population` | 1 | 3 | 0 |
| `htdd_ann_f` | 12.48 | 3.97 | 0.0 |
| `src_htdd` | syn_src_htdd_1 | syn_src_htdd_2 | syn_src_htdd_3 |
| `n_stn_htdd` | 1 | 3 | 0 |
| `nearest_stn_km_htdd` | 12.48 | 3.97 | 0.0 |
| `cldd_ann_f` | 12.48 | 3.97 | 0.0 |
| `src_cldd` | syn_src_cldd_1 | syn_src_cldd_2 | syn_src_cldd_3 |
| `n_stn_cldd` | 1 | 3 | 0 |
| `nearest_stn_km_cldd` | 12.48 | 3.97 | 0.0 |
| `snow_ann_in` | 12.48 | 3.97 | 0.0 |
| `src_snow` | syn_src_snow_1 | syn_src_snow_2 | syn_src_snow_3 |
| `n_stn_snow` | 1 | 3 | 0 |
| `nearest_stn_km_snow` | 12.48 | 3.97 | 0.0 |
| `days_ge90f` | 12.48 | 3.97 | 0.0 |
| `src_d90` | syn_src_d90_1 | syn_src_d90_2 | syn_src_d90_3 |
| `n_stn_d90` | 1 | 3 | 0 |
| `nearest_stn_km_d90` | 12.48 | 3.97 | 0.0 |
| `hurr_ts_50mi_1990_2025` | 1 | 3 | 0 |
| `hurr_hu_50mi_1990_2025` | 1 | 3 | 0 |
| `q_htdd` | syn_q_htdd_1 | syn_q_htdd_2 | syn_q_htdd_3 |
| `q_cldd` | syn_q_cldd_1 | syn_q_cldd_2 | syn_q_cldd_3 |
| `q_snow` | syn_q_snow_1 | syn_q_snow_2 | syn_q_snow_3 |
| `q_d90` | syn_q_d90_1 | syn_q_d90_2 | syn_q_d90_3 |
| `q_hurr_ts` | syn_q_hurr_ts_1 | syn_q_hurr_ts_2 | syn_q_hurr_ts_3 |
| `q_hurr_hu` | syn_q_hurr_hu_1 | syn_q_hurr_hu_2 | syn_q_hurr_hu_3 |
| `normals_period` | syn_normals_peri_1 | syn_normals_peri_2 | syn_normals_peri_3 |
| `hurdat_window` | syn_hurdat_windo_1 | syn_hurdat_windo_2 | syn_hurdat_windo_3 |
| `version` | syn_version_1 | syn_version_2 | syn_version_3 |

## Evidence

- TABLES: `53c20673-5f52-4102-be31-dfa9978fb3ab` (dataset metadata query).
- COLUMNS: `ab39b48f-ec9b-4ddc-934e-d32be7f163fc` (dataset metadata query).
- COLUMN_FIELD_PATHS: `b0f5b017-5b37-4dab-9cf8-35f60c13d479` (dataset metadata query).
- TABLE_OPTIONS: `ea3f37c6-3f9a-4ab3-92a5-3684662d06ce` (dataset metadata query).
- PARTITIONS: `2fcf07ef-538b-48b8-80e6-dd1c1485e50c` (dataset metadata query).
- VIEWS: `58bea679-7087-4bf1-97bb-b2b8f777ed73` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
