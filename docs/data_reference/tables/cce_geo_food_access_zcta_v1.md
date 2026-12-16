# wmt-rev-cdi-prod.persona_labeling_scratch.cce_geo_food_access_zcta_v1

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** no date column to no date column, static table, written once (see Created date). Gaps: not applicable.
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 33,642 rows, 78.1 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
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

- Downstream: [wmt-rev-cdi-prod.campaign_raw.geo_food_access_zcta_v1](geo_food_access_zcta_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `zcta5` | STRING | The five-digit identifier for the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `n_tracts` | INT64 | Counts the census tracts represented in the ZCTA-level data. | not profiled | not profiled | — | nullable |
| `pop2020` | FLOAT64 | This is the population count for the area in 2020. | not profiled | not profiled | — | nullable |
| `ohu2020` | FLOAT64 | Counts occupied housing units in the geographic area in 2020. | not profiled | not profiled | — | nullable |
| `numgqtrs` | FLOAT64 | Counts group-quarters housing units in the geographic area. | not profiled | not profiled | — | nullable |
| `tractlowi` | FLOAT64 | This is the low-income population represented by the census tracts in the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `tractkids` | FLOAT64 | This is the child population represented by the census tracts in the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `tractseniors` | FLOAT64 | This is the senior population represented by the census tracts in the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `tractwhite` | FLOAT64 | This is the White population represented by the census tracts in the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `tractblack` | FLOAT64 | This is the Black population represented by the census tracts in the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `tractasian` | FLOAT64 | This is the Asian population represented by the census tracts in the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `tractnhopi` | FLOAT64 | This is the Native Hawaiian and Pacific Islander population represented by the census tracts in the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `tractaian` | FLOAT64 | This is the American Indian and Alaska Native population represented by the census tracts in the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `tractomultir` | FLOAT64 | This is the population identifying as another race or multiple races represented by the census tracts in the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `tracthispanic` | FLOAT64 | This is the Hispanic population represented by the census tracts in the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `tracthunv` | FLOAT64 | This is the number of households without a vehicle represented by the census tracts in the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `tractsnap` | FLOAT64 | This is the number of households receiving SNAP benefits represented by the census tracts in the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `tractveteran` | FLOAT64 | This is the veteran population represented by the census tracts in the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `dd_sram_lapop1_10` | FLOAT64 | The number of people living beyond the 1-mile or 10-mile driving-distance threshold from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `dd_sram_lapop05_10` | FLOAT64 | The number of people living beyond the half-mile or 10-mile driving-distance threshold from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `dd_sram_lapop1_20` | FLOAT64 | The number of people living beyond the 1-mile or 20-mile driving-distance threshold from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `dd_sram_lalowi1_10` | FLOAT64 | This is the number of low-income people living beyond the low-access distance, likely 1 mile in urban areas or 10 miles in rural areas, by driving distance from a SNAP retailer. | not profiled | not profiled | — | nullable |
| `dd_sram_lalowi05_10` | FLOAT64 | This is the number of low-income people living beyond the low-access distance, likely half a mile in urban areas or 10 miles in rural areas, by driving distance from a SNAP retailer. | not profiled | not profiled | — | nullable |
| `dd_sram_lalowi1_20` | FLOAT64 | This is the number of low-income people living beyond the low-access distance, likely 1 mile in urban areas or 20 miles in rural areas, by driving distance from a SNAP retailer. | not profiled | not profiled | — | nullable |
| `dd_sram_lapophalf` | FLOAT64 | This is the number of ZIP Code Tabulation Area residents living beyond a half-mile driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `dd_sram_lalowihalf` | FLOAT64 | The estimated number of low-income residents in the ZIP area more than half a mile from a retailer that accepts SNAP benefits by driving distance. | not profiled | not profiled | — | nullable |
| `dd_sram_lakidshalf` | FLOAT64 | The estimated number of children in the ZIP area more than half a mile from a retailer that accepts SNAP benefits by driving distance. | not profiled | not profiled | — | nullable |
| `dd_sram_laseniorshalf` | FLOAT64 | This is the number of older residents in the ZIP Code Tabulation Area living beyond a half-mile driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `dd_sram_lawhitehalf` | FLOAT64 | This measures the number of white residents in low-access areas within a half-mile driving-distance threshold for each ZIP Code Tabulation Area, using 2020 tract data. | not profiled | not profiled | — | nullable |
| `dd_sram_lablackhalf` | FLOAT64 | The estimated number of Black residents in the ZIP area more than half a mile from a retailer that accepts SNAP benefits by driving distance. | not profiled | not profiled | — | nullable |
| `dd_sram_laasianhalf` | FLOAT64 | The number of Asian residents in the ZCTA classified as having low access to SNAP-authorized retailers using a half-mile driving-distance threshold. | not profiled | not profiled | — | nullable |
| `dd_sram_lanhopihalf` | FLOAT64 | The estimated number of Native Hawaiian or Pacific Islander residents in the ZIP area more than half a mile from a retailer that accepts SNAP benefits by driving distance. | not profiled | not profiled | — | nullable |
| `dd_sram_laaianhalf` | FLOAT64 | The number of American Indian and Alaska Native residents in the ZCTA classified as having low access to SNAP-authorized retailers using a half-mile driving-distance threshold. | not profiled | not profiled | — | nullable |
| `dd_sram_laomultirhalf` | FLOAT64 | The estimated number of residents of other or multiple races in the ZIP area more than half a mile from a retailer that accepts SNAP benefits by driving distance. | not profiled | not profiled | — | nullable |
| `dd_sram_lahisphalf` | FLOAT64 | The estimated number of Hispanic residents in the ZIP area more than half a mile from a retailer that accepts SNAP benefits by driving distance. | not profiled | not profiled | — | nullable |
| `dd_sram_lahunvhalf` | FLOAT64 | The estimated number of households without a vehicle in the ZIP area more than half a mile from a retailer that accepts SNAP benefits by driving distance. | not profiled | not profiled | — | nullable |
| `dd_sram_lasnaphalf` | FLOAT64 | The estimated number of households receiving SNAP benefits in the ZIP area more than half a mile from a retailer that accepts SNAP benefits by driving distance. | not profiled | not profiled | — | nullable |
| `dd_sram_laveteranhalf` | FLOAT64 | The estimated number of veterans in the ZIP area more than half a mile from a retailer that accepts SNAP benefits by driving distance. | not profiled | not profiled | — | nullable |
| `dd_sram_lapop1` | FLOAT64 | The number of people living more than 1 mile by driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `dd_sram_lalowi1` | FLOAT64 | This is the number of low-income people in the zip area living more than 1 mile away by driving distance from a SNAP retailer. | not profiled | not profiled | — | nullable |
| `dd_sram_lakids1` | FLOAT64 | The estimated number of children in the ZCTA living more than 1 mile from a SNAP-authorized retailer, based on 2020 Census and 2020–24 ACS data. | not profiled | not profiled | — | nullable |
| `dd_sram_laseniors1` | FLOAT64 | This is the senior population in the zip area living more than 1 mile by driving distance from a SNAP retailer in the 2025 map. | not profiled | not profiled | — | nullable |
| `dd_sram_lawhite1` | FLOAT64 | The number of white residents living in low-access areas beyond 1 mile from a SNAP-authorized retailer, measured using driving distance. | not profiled | not profiled | — | nullable |
| `dd_sram_lablack1` | FLOAT64 | This is the number of Black people living more than 1 mile away by driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `dd_sram_laasian1` | FLOAT64 | This is the number of Asian people living more than 1 mile away by driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `dd_sram_lanhopi1` | FLOAT64 | This is the number of Native Hawaiian and Pacific Islander people in the zip area living more than 1 mile away by driving distance from a SNAP retailer. | not profiled | not profiled | — | nullable |
| `dd_sram_laaian1` | FLOAT64 | This is the American Indian and Alaska Native population living more than 1 mile from a SNAP retailer by driving distance. | not profiled | not profiled | — | nullable |
| `dd_sram_laomultir1` | FLOAT64 | The number of people of other or multiple races living more than 1 mile by driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `dd_sram_lahisp1` | FLOAT64 | The estimated number of Hispanic people in the ZCTA living more than 1 mile from a SNAP-authorized retailer, based on 2020 Census and 2020–24 ACS data. | not profiled | not profiled | — | nullable |
| `dd_sram_lahunv1` | FLOAT64 | The estimated number of households without a vehicle in the ZCTA living more than 1 mile from a SNAP-authorized retailer, based on 2020 Census and 2020–24 ACS data. | not profiled | not profiled | — | nullable |
| `dd_sram_lasnap1` | FLOAT64 | This is the population in the zip area living more than 1 mile by driving distance from a SNAP retailer and associated with SNAP benefits in the 2025 map. | not profiled | not profiled | — | nullable |
| `dd_sram_laveteran1` | FLOAT64 | The number of veterans living in low-access areas beyond 1 mile from a SNAP-authorized retailer, measured using driving distance. | not profiled | not profiled | — | nullable |
| `dd_sram_lapop10` | FLOAT64 | The number of people living more than 10 miles by driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `dd_sram_lalowi10` | FLOAT64 | This is the number of low-income people in the zip area living more than 10 miles away by driving distance from a SNAP retailer. | not profiled | not profiled | — | nullable |
| `dd_sram_lakids10` | FLOAT64 | The estimated number of children in the ZCTA living more than 10 miles from a SNAP-authorized retailer, based on 2020 Census and 2020–24 ACS data. | not profiled | not profiled | — | nullable |
| `dd_sram_laseniors10` | FLOAT64 | This is the senior population in the zip area living more than 10 miles by driving distance from a SNAP retailer in the 2025 map. | not profiled | not profiled | — | nullable |
| `dd_sram_lawhite10` | FLOAT64 | The number of white residents living in low-access areas beyond 10 miles from a SNAP-authorized retailer, measured using driving distance. | not profiled | not profiled | — | nullable |
| `dd_sram_lablack10` | FLOAT64 | This is the number of Black people living more than 10 miles away by driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `dd_sram_laasian10` | FLOAT64 | This is the number of Asian people living more than 10 miles away by driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `dd_sram_lanhopi10` | FLOAT64 | This is the number of Native Hawaiian and Pacific Islander people in the zip area living more than 10 miles away by driving distance from a SNAP retailer. | not profiled | not profiled | — | nullable |
| `dd_sram_laaian10` | FLOAT64 | This is the American Indian and Alaska Native population living more than 10 miles from a SNAP retailer by driving distance. | not profiled | not profiled | — | nullable |
| `dd_sram_laomultir10` | FLOAT64 | The number of people of other or multiple races living more than 10 miles by driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `dd_sram_lahisp10` | FLOAT64 | The estimated number of Hispanic people in the ZCTA living more than 10 miles from a SNAP-authorized retailer, based on 2020 Census and 2020–24 ACS data. | not profiled | not profiled | — | nullable |
| `dd_sram_lahunv10` | FLOAT64 | The estimated number of households without a vehicle in the ZCTA living more than 10 miles from a SNAP-authorized retailer, based on 2020 Census and 2020–24 ACS data. | not profiled | not profiled | — | nullable |
| `dd_sram_lasnap10` | FLOAT64 | This is the population in the zip area living more than 10 miles by driving distance from a SNAP retailer and associated with SNAP benefits in the 2025 map. | not profiled | not profiled | — | nullable |
| `dd_sram_laveteran10` | FLOAT64 | The number of veterans living in low-access areas beyond 10 miles from a SNAP-authorized retailer, measured using driving distance. | not profiled | not profiled | — | nullable |
| `dd_sram_lapop20` | FLOAT64 | The number of people living more than 20 miles by driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `dd_sram_lalowi20` | FLOAT64 | This is the number of low-income people in the zip area living more than 20 miles away by driving distance from a SNAP retailer. | not profiled | not profiled | — | nullable |
| `dd_sram_lakids20` | FLOAT64 | This is the number of children in the zip area living more than 20 miles away by driving distance from a SNAP retailer. | not profiled | not profiled | — | nullable |
| `dd_sram_laseniors20` | FLOAT64 | This is the senior population in the zip area living more than 20 miles by driving distance from a SNAP retailer in the 2025 map. | not profiled | not profiled | — | nullable |
| `dd_sram_lawhite20` | FLOAT64 | The number of white residents living in low-access areas beyond 20 miles from a SNAP-authorized retailer, measured using driving distance. | not profiled | not profiled | — | nullable |
| `dd_sram_lablack20` | FLOAT64 | This is the number of Black people living more than 20 miles away by driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `dd_sram_laasian20` | FLOAT64 | This is the number of Asian people living more than 20 miles away by driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `dd_sram_lanhopi20` | FLOAT64 | This is the number of Native Hawaiian and Pacific Islander people in the zip area living more than 20 miles away by driving distance from a SNAP retailer. | not profiled | not profiled | — | nullable |
| `dd_sram_laaian20` | FLOAT64 | This is the American Indian and Alaska Native population living more than 20 miles from a SNAP retailer by driving distance. | not profiled | not profiled | — | nullable |
| `dd_sram_laomultir20` | FLOAT64 | The number of people of other or multiple races living more than 20 miles by driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `dd_sram_lahisp20` | FLOAT64 | The estimated number of Hispanic people in the ZCTA living more than 20 miles from a SNAP-authorized retailer, based on 2020 Census and 2020–24 ACS data. | not profiled | not profiled | — | nullable |
| `dd_sram_lahunv20` | FLOAT64 | The estimated number of households without a vehicle in the ZCTA living more than 20 miles from a SNAP-authorized retailer, based on 2020 Census and 2020–24 ACS data. | not profiled | not profiled | — | nullable |
| `dd_sram_lasnap20` | FLOAT64 | This is the population in the zip area living more than 20 miles by driving distance from a SNAP retailer and associated with SNAP benefits in the 2025 map. | not profiled | not profiled | — | nullable |
| `dd_sram_laveteran20` | FLOAT64 | The number of veterans living in low-access areas beyond 20 miles from a SNAP-authorized retailer, measured using driving distance. | not profiled | not profiled | — | nullable |
| `sd_sram_lapop1_10` | FLOAT64 | This estimates the number of ZCTA residents living more than 1 mile from a SNAP-authorized retailer in urban areas or more than 10 miles away in rural areas, using straight-line distance and 2020 Census and 2020–2024 ACS data. | not profiled | not profiled | — | nullable |
| `sd_sram_lapop05_10` | FLOAT64 | This estimates the number of ZCTA residents living more than half a mile from a SNAP-authorized retailer in urban areas or more than 10 miles away in rural areas, using straight-line distance and 2020 Census and 2020–2024 ACS data. | not profiled | not profiled | — | nullable |
| `sd_sram_lapop1_20` | FLOAT64 | This estimates the number of ZCTA residents living more than 1 mile from a SNAP-authorized retailer in urban areas or more than 20 miles away in rural areas, using straight-line distance and 2020 Census and 2020–2024 ACS data. | not profiled | not profiled | — | nullable |
| `sd_sram_lalowi1_10` | FLOAT64 | The estimated number of low-income ZIP-area residents more than 1 mile in urban areas or 10 miles in rural areas from a retailer that accepts SNAP benefits by straight-line distance. | not profiled | not profiled | — | nullable |
| `sd_sram_lalowi05_10` | FLOAT64 | The estimated number of low-income ZIP-area residents more than half a mile in urban areas or 10 miles in rural areas from a retailer that accepts SNAP benefits by straight-line distance. | not profiled | not profiled | — | nullable |
| `sd_sram_lalowi1_20` | FLOAT64 | The estimated number of low-income ZIP-area residents more than 1 mile in urban areas or 20 miles in rural areas from a retailer that accepts SNAP benefits by straight-line distance. | not profiled | not profiled | — | nullable |
| `sd_sram_lapophalf` | FLOAT64 | The number of people classified as having low access to SNAP-authorized retailers using the half-mile straight-line distance threshold. | not profiled | not profiled | — | nullable |
| `sd_sram_lalowihalf` | FLOAT64 | The number of low-income residents in the ZCTA who live more than half a mile from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `sd_sram_lakidshalf` | FLOAT64 | For the ZCTA, this counts children classified as having low access to SNAP-authorized retailers using a half-mile straight-line distance criterion. | not profiled | not profiled | — | nullable |
| `sd_sram_laseniorshalf` | FLOAT64 | For each ZCTA, this is the estimated number of seniors classified as having low access to a SNAP-authorized retailer under the half-mile straight-line distance threshold. | not profiled | not profiled | — | nullable |
| `sd_sram_lawhitehalf` | FLOAT64 | The estimated number of White residents in the ZIP area more than half a mile from a retailer that accepts SNAP benefits by straight-line distance. | not profiled | not profiled | — | nullable |
| `sd_sram_lablackhalf` | FLOAT64 | The estimated number of Black residents in the ZIP area more than half a mile from a retailer that accepts SNAP benefits by straight-line distance. | not profiled | not profiled | — | nullable |
| `sd_sram_laasianhalf` | FLOAT64 | The estimated number of Asian residents in the ZIP area more than half a mile from a retailer that accepts SNAP benefits by straight-line distance. | not profiled | not profiled | — | nullable |
| `sd_sram_lanhopihalf` | FLOAT64 | The number of Native Hawaiian and Pacific Islander residents in the ZCTA who live more than half a mile from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `sd_sram_laaianhalf` | FLOAT64 | This is the estimated American Indian and Alaska Native population classified as low access to SNAP-authorized retailers under the half-mile straight-line criterion. | not profiled | not profiled | — | nullable |
| `sd_sram_laomultirhalf` | FLOAT64 | The number of people of other or multiple races classified as having low access to SNAP-authorized retailers using straight-line distance within the half-mile threshold. | not profiled | not profiled | — | nullable |
| `sd_sram_lahisphalf` | FLOAT64 | For the ZCTA, this counts Hispanic residents classified as having low access to SNAP-authorized retailers using a half-mile straight-line distance criterion. | not profiled | not profiled | — | nullable |
| `sd_sram_lahunvhalf` | FLOAT64 | For the ZCTA, this counts households without a vehicle classified as having low access to SNAP-authorized retailers using a half-mile straight-line distance criterion. | not profiled | not profiled | — | nullable |
| `sd_sram_lasnaphalf` | FLOAT64 | For each ZCTA, this is the estimated number of people receiving SNAP benefits who are classified as having low access to a SNAP-authorized retailer under the half-mile straight-line distance threshold. | not profiled | not profiled | — | nullable |
| `sd_sram_laveteranhalf` | FLOAT64 | The estimated number of veterans in the ZIP area more than half a mile from a retailer that accepts SNAP benefits by straight-line distance. | not profiled | not profiled | — | nullable |
| `sd_sram_lapop1` | FLOAT64 | This estimates the number of ZCTA residents living more than 1 mile from a SNAP-authorized retailer, measured using straight-line distance and 2020 Census and 2020–2024 ACS data. | not profiled | not profiled | — | nullable |
| `sd_sram_lalowi1` | FLOAT64 | The number of low-income people living more than 1 mile from a SNAP retailer by straight-line distance. | not profiled | not profiled | — | nullable |
| `sd_sram_lakids1` | FLOAT64 | This is the number of children living more than 1 mile in straight-line distance from a SNAP retailer. | not profiled | not profiled | — | nullable |
| `sd_sram_laseniors1` | FLOAT64 | It counts zip-area seniors living more than 1 mile from a SNAP-authorized retailer in the 2025 access map. | not profiled | not profiled | — | nullable |
| `sd_sram_lawhite1` | FLOAT64 | This is the number of white residents living more than 1 mile from a SNAP-authorized retailer by straight-line distance, based on the 2020 tract data. | not profiled | not profiled | — | nullable |
| `sd_sram_lablack1` | FLOAT64 | The estimated number of Black residents in the ZCTA living more than 1 mile from a SNAP-authorized retailer by straight-line distance, based on the 2020 Census and 2020–2024 ACS. | not profiled | not profiled | — | nullable |
| `sd_sram_laasian1` | FLOAT64 | The estimated number of Asian residents in the ZCTA living more than 1 mile from a SNAP-authorized retailer by straight-line distance, based on the 2020 Census and 2020–2024 ACS. | not profiled | not profiled | — | nullable |
| `sd_sram_lanhopi1` | FLOAT64 | The number of Native Hawaiian and Pacific Islander people living more than 1 mile from a SNAP retailer by straight-line distance. | not profiled | not profiled | — | nullable |
| `sd_sram_laaian1` | FLOAT64 | This is the American Indian and Alaska Native population living more than 1 mile from a SNAP retailer, measured using straight-line distance. | not profiled | not profiled | — | nullable |
| `sd_sram_laomultir1` | FLOAT64 | This is the number of residents of other or multiple races in the ZCTA living more than 1 mile from a SNAP-authorized retailer, measured using straight-line distance and 2020 Census and 2020–2024 ACS data. | not profiled | not profiled | — | nullable |
| `sd_sram_lahisp1` | FLOAT64 | This is the number of Hispanic people living more than 1 mile in straight-line distance from a SNAP retailer. | not profiled | not profiled | — | nullable |
| `sd_sram_lahunv1` | FLOAT64 | This is the number of households without a vehicle living more than 1 mile in straight-line distance from a SNAP retailer. | not profiled | not profiled | — | nullable |
| `sd_sram_lasnap1` | FLOAT64 | It counts zip-area residents receiving SNAP benefits who live more than 1 mile from a SNAP-authorized retailer in the 2025 access map. | not profiled | not profiled | — | nullable |
| `sd_sram_laveteran1` | FLOAT64 | This is the number of veterans living more than 1 mile from a SNAP-authorized retailer by straight-line distance, based on the 2020 tract data. | not profiled | not profiled | — | nullable |
| `sd_sram_lapop10` | FLOAT64 | This estimates the number of ZCTA residents living more than 10 miles from a SNAP-authorized retailer, measured using straight-line distance and 2020 Census and 2020–2024 ACS data. | not profiled | not profiled | — | nullable |
| `sd_sram_lalowi10` | FLOAT64 | The number of low-income people living more than 10 miles from a SNAP retailer by straight-line distance. | not profiled | not profiled | — | nullable |
| `sd_sram_lakids10` | FLOAT64 | The number of children living more than 10 miles from a SNAP retailer by straight-line distance. | not profiled | not profiled | — | nullable |
| `sd_sram_laseniors10` | FLOAT64 | It counts zip-area seniors living more than 10 miles from a SNAP-authorized retailer in the 2025 access map. | not profiled | not profiled | — | nullable |
| `sd_sram_lawhite10` | FLOAT64 | This is the number of white residents living more than 10 miles from a SNAP-authorized retailer by straight-line distance, based on the 2020 tract data. | not profiled | not profiled | — | nullable |
| `sd_sram_lablack10` | FLOAT64 | The estimated number of Black residents in the ZCTA living more than 10 miles from a SNAP-authorized retailer by straight-line distance, based on the 2020 Census and 2020–2024 ACS. | not profiled | not profiled | — | nullable |
| `sd_sram_laasian10` | FLOAT64 | The estimated number of Asian residents in the ZCTA living more than 10 miles from a SNAP-authorized retailer by straight-line distance, based on the 2020 Census and 2020–2024 ACS. | not profiled | not profiled | — | nullable |
| `sd_sram_lanhopi10` | FLOAT64 | The number of Native Hawaiian and Pacific Islander people living more than 10 miles from a SNAP retailer by straight-line distance. | not profiled | not profiled | — | nullable |
| `sd_sram_laaian10` | FLOAT64 | This is the American Indian and Alaska Native population living more than 10 miles from a SNAP retailer, measured using straight-line distance. | not profiled | not profiled | — | nullable |
| `sd_sram_laomultir10` | FLOAT64 | This is the number of residents of other or multiple races in the ZCTA living more than 10 miles from a SNAP-authorized retailer, measured using straight-line distance and 2020 Census and 2020–2024 ACS data. | not profiled | not profiled | — | nullable |
| `sd_sram_lahisp10` | FLOAT64 | This is the number of Hispanic people living more than 10 miles in straight-line distance from a SNAP retailer. | not profiled | not profiled | — | nullable |
| `sd_sram_lahunv10` | FLOAT64 | This is the number of households without a vehicle living more than 10 miles in straight-line distance from a SNAP retailer. | not profiled | not profiled | — | nullable |
| `sd_sram_lasnap10` | FLOAT64 | It counts zip-area residents receiving SNAP benefits who live more than 10 miles from a SNAP-authorized retailer in the 2025 access map. | not profiled | not profiled | — | nullable |
| `sd_sram_laveteran10` | FLOAT64 | This is the number of veterans living more than 10 miles from a SNAP-authorized retailer by straight-line distance, based on the 2020 tract data. | not profiled | not profiled | — | nullable |
| `sd_sram_lapop20` | FLOAT64 | It counts zip-area residents living more than 20 miles from a SNAP-authorized retailer in the 2025 access map. | not profiled | not profiled | — | nullable |
| `sd_sram_lalowi20` | FLOAT64 | The number of low-income people living more than 20 miles from a SNAP retailer by straight-line distance. | not profiled | not profiled | — | nullable |
| `sd_sram_lakids20` | FLOAT64 | The number of children living more than 20 miles from a SNAP retailer by straight-line distance. | not profiled | not profiled | — | nullable |
| `sd_sram_laseniors20` | FLOAT64 | It counts zip-area seniors living more than 20 miles from a SNAP-authorized retailer in the 2025 access map. | not profiled | not profiled | — | nullable |
| `sd_sram_lawhite20` | FLOAT64 | This is the number of white residents living more than 20 miles from a SNAP-authorized retailer by straight-line distance, based on the 2020 tract data. | not profiled | not profiled | — | nullable |
| `sd_sram_lablack20` | FLOAT64 | The estimated number of Black residents in the ZCTA living more than 20 miles from a SNAP-authorized retailer by straight-line distance, based on the 2020 Census and 2020–2024 ACS. | not profiled | not profiled | — | nullable |
| `sd_sram_laasian20` | FLOAT64 | The estimated number of Asian residents in the ZCTA living more than 20 miles from a SNAP-authorized retailer by straight-line distance, based on the 2020 Census and 2020–2024 ACS. | not profiled | not profiled | — | nullable |
| `sd_sram_lanhopi20` | FLOAT64 | This is the number of Native Hawaiian and Pacific Islander residents in the ZCTA living more than 20 miles from a SNAP-authorized retailer, measured using straight-line distance and 2020 Census and 2020–2024 ACS data. | not profiled | not profiled | — | nullable |
| `sd_sram_laaian20` | FLOAT64 | The estimated number of American Indian and Alaska Native residents in the ZCTA living more than 20 miles from a SNAP-authorized retailer by straight-line distance, based on the 2020 Census and 2020–2024 ACS. | not profiled | not profiled | — | nullable |
| `sd_sram_laomultir20` | FLOAT64 | This is the number of residents of other or multiple races in the ZCTA living more than 20 miles from a SNAP-authorized retailer, measured using straight-line distance and 2020 Census and 2020–2024 ACS data. | not profiled | not profiled | — | nullable |
| `sd_sram_lahisp20` | FLOAT64 | This is the number of Hispanic people living more than 20 miles in straight-line distance from a SNAP retailer. | not profiled | not profiled | — | nullable |
| `sd_sram_lahunv20` | FLOAT64 | This is the number of households without a vehicle living more than 20 miles in straight-line distance from a SNAP retailer. | not profiled | not profiled | — | nullable |
| `sd_sram_lasnap20` | FLOAT64 | It counts zip-area residents receiving SNAP benefits who live more than 20 miles from a SNAP-authorized retailer in the 2025 access map. | not profiled | not profiled | — | nullable |
| `sd_sram_laveteran20` | FLOAT64 | This is the number of veterans living more than 20 miles from a SNAP-authorized retailer by straight-line distance, based on the 2020 tract data. | not profiled | not profiled | — | nullable |
| `dd_sram_lapophalfshare` | FLOAT64 | This is the share of ZIP Code Tabulation Area residents living beyond a half-mile driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `dd_sram_lalowihalfshare` | FLOAT64 | The estimated share of ZIP-area residents represented by low-income residents more than half a mile from a retailer that accepts SNAP benefits by driving distance. | not profiled | not profiled | — | nullable |
| `dd_sram_lakidshalfshare` | FLOAT64 | The estimated share of ZIP-area residents represented by children more than half a mile from a retailer that accepts SNAP benefits by driving distance. | not profiled | not profiled | — | nullable |
| `dd_sram_laseniorshalfshare` | FLOAT64 | This is the share of older ZIP Code Tabulation Area residents living beyond a half-mile driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `dd_sram_lawhitehalfshare` | FLOAT64 | This measures the share of the population represented by white residents in low-access areas within a half-mile driving-distance threshold for each ZIP Code Tabulation Area, using 2020 tract data. | not profiled | not profiled | — | nullable |
| `dd_sram_lablackhalfshare` | FLOAT64 | The estimated share of ZIP-area residents represented by Black residents more than half a mile from a retailer that accepts SNAP benefits by driving distance. | not profiled | not profiled | — | nullable |
| `dd_sram_laasianhalfshare` | FLOAT64 | The share of Asian residents in the ZCTA classified as having low access to SNAP-authorized retailers using a half-mile driving-distance threshold. | not profiled | not profiled | — | nullable |
| `dd_sram_lanhopihalfshare` | FLOAT64 | The estimated share of ZIP-area residents represented by Native Hawaiian or Pacific Islander residents more than half a mile from a retailer that accepts SNAP benefits by driving distance. | not profiled | not profiled | — | nullable |
| `dd_sram_laaianhalfshare` | FLOAT64 | The share of American Indian and Alaska Native residents in the ZCTA classified as having low access to SNAP-authorized retailers using a half-mile driving-distance threshold. | not profiled | not profiled | — | nullable |
| `dd_sram_laomultirhalfshare` | FLOAT64 | The estimated share of ZIP-area residents represented by residents of other or multiple races more than half a mile from a retailer that accepts SNAP benefits by driving distance. | not profiled | not profiled | — | nullable |
| `dd_sram_lahisphalfshare` | FLOAT64 | The estimated share of ZIP-area residents represented by Hispanic residents more than half a mile from a retailer that accepts SNAP benefits by driving distance. | not profiled | not profiled | — | nullable |
| `dd_sram_lahunvhalfshare` | FLOAT64 | The estimated share of ZIP-area households represented by households without a vehicle more than half a mile from a retailer that accepts SNAP benefits by driving distance. | not profiled | not profiled | — | nullable |
| `dd_sram_lasnaphalfshare` | FLOAT64 | The estimated share of ZIP-area households represented by households receiving SNAP benefits more than half a mile from a retailer that accepts SNAP benefits by driving distance. | not profiled | not profiled | — | nullable |
| `dd_sram_laveteranhalfshare` | FLOAT64 | The estimated share of ZIP-area residents represented by veterans more than half a mile from a retailer that accepts SNAP benefits by driving distance. | not profiled | not profiled | — | nullable |
| `dd_sram_lapop1share` | FLOAT64 | The share of the population living more than 1 mile by driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `dd_sram_lalowi1share` | FLOAT64 | This is the share of low-income people in the zip area living more than 1 mile away by driving distance from a SNAP retailer. | not profiled | not profiled | — | nullable |
| `dd_sram_lakids1share` | FLOAT64 | The estimated share of the population represented by children living more than 1 mile from a SNAP-authorized retailer, based on 2020 Census and 2020–24 ACS data. | not profiled | not profiled | — | nullable |
| `dd_sram_laseniors1share` | FLOAT64 | This is the share of the senior population in the zip area living more than 1 mile by driving distance from a SNAP retailer in the 2025 map. | not profiled | not profiled | — | nullable |
| `dd_sram_lawhite1share` | FLOAT64 | The share of white residents living in low-access areas beyond 1 mile from a SNAP-authorized retailer, measured using driving distance. | not profiled | not profiled | — | nullable |
| `dd_sram_lablack1share` | FLOAT64 | This is the share of the population that is Black and lives more than 1 mile away by driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `dd_sram_laasian1share` | FLOAT64 | This is the share of the population that is Asian and lives more than 1 mile away by driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `dd_sram_lanhopi1share` | FLOAT64 | This is the share of Native Hawaiian and Pacific Islander people in the zip area living more than 1 mile away by driving distance from a SNAP retailer. | not profiled | not profiled | — | nullable |
| `dd_sram_laaian1share` | FLOAT64 | This is the share of the zip-area population that is American Indian and Alaska Native and lives more than 1 mile from a SNAP retailer by driving distance. | not profiled | not profiled | — | nullable |
| `dd_sram_laomultir1share` | FLOAT64 | The share of people of other or multiple races living more than 1 mile by driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `dd_sram_lahisp1share` | FLOAT64 | The estimated share of the population represented by Hispanic people living more than 1 mile from a SNAP-authorized retailer, based on 2020 Census and 2020–24 ACS data. | not profiled | not profiled | — | nullable |
| `dd_sram_lahunv1share` | FLOAT64 | The estimated share of the population represented by households without a vehicle living more than 1 mile from a SNAP-authorized retailer, based on 2020 Census and 2020–24 ACS data. | not profiled | not profiled | — | nullable |
| `dd_sram_lasnap1share` | FLOAT64 | This is the share of the SNAP benefit recipient population in the zip area living more than 1 mile by driving distance from a SNAP retailer in the 2025 map. | not profiled | not profiled | — | nullable |
| `dd_sram_laveteran1share` | FLOAT64 | The share of veterans living in low-access areas beyond 1 mile from a SNAP-authorized retailer, measured using driving distance. | not profiled | not profiled | — | nullable |
| `dd_sram_lapop10share` | FLOAT64 | The share of the population living more than 10 miles by driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `dd_sram_lalowi10share` | FLOAT64 | This is the share of low-income people in the zip area living more than 10 miles away by driving distance from a SNAP retailer. | not profiled | not profiled | — | nullable |
| `dd_sram_lakids10share` | FLOAT64 | The estimated share of the population represented by children living more than 10 miles from a SNAP-authorized retailer, based on 2020 Census and 2020–24 ACS data. | not profiled | not profiled | — | nullable |
| `dd_sram_laseniors10share` | FLOAT64 | This is the share of the senior population in the zip area living more than 10 miles by driving distance from a SNAP retailer in the 2025 map. | not profiled | not profiled | — | nullable |
| `dd_sram_lawhite10share` | FLOAT64 | The share of white residents living in low-access areas beyond 10 miles from a SNAP-authorized retailer, measured using driving distance. | not profiled | not profiled | — | nullable |
| `dd_sram_lablack10share` | FLOAT64 | This is the share of the population that is Black and lives more than 10 miles away by driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `dd_sram_laasian10share` | FLOAT64 | This is the share of the population that is Asian and lives more than 10 miles away by driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `dd_sram_lanhopi10share` | FLOAT64 | This is the share of Native Hawaiian and Pacific Islander people in the zip area living more than 10 miles away by driving distance from a SNAP retailer. | not profiled | not profiled | — | nullable |
| `dd_sram_laaian10share` | FLOAT64 | This is the share of the zip-area population that is American Indian and Alaska Native and lives more than 10 miles from a SNAP retailer by driving distance. | not profiled | not profiled | — | nullable |
| `dd_sram_laomultir10share` | FLOAT64 | The share of people of other or multiple races living more than 10 miles by driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `dd_sram_lahisp10share` | FLOAT64 | The estimated share of the population represented by Hispanic people living more than 10 miles from a SNAP-authorized retailer, based on 2020 Census and 2020–24 ACS data. | not profiled | not profiled | — | nullable |
| `dd_sram_lahunv10share` | FLOAT64 | The estimated share of the population represented by households without a vehicle living more than 10 miles from a SNAP-authorized retailer, based on 2020 Census and 2020–24 ACS data. | not profiled | not profiled | — | nullable |
| `dd_sram_lasnap10share` | FLOAT64 | This is the share of the SNAP benefit recipient population in the zip area living more than 10 miles by driving distance from a SNAP retailer in the 2025 map. | not profiled | not profiled | — | nullable |
| `dd_sram_laveteran10share` | FLOAT64 | The share of veterans living in low-access areas beyond 10 miles from a SNAP-authorized retailer, measured using driving distance. | not profiled | not profiled | — | nullable |
| `dd_sram_lapop20share` | FLOAT64 | The share of the population living more than 20 miles by driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `dd_sram_lalowi20share` | FLOAT64 | This is the share of low-income people in the zip area living more than 20 miles away by driving distance from a SNAP retailer. | not profiled | not profiled | — | nullable |
| `dd_sram_lakids20share` | FLOAT64 | This is the share of children in the zip area living more than 20 miles away by driving distance from a SNAP retailer. | not profiled | not profiled | — | nullable |
| `dd_sram_laseniors20share` | FLOAT64 | This is the share of the senior population in the zip area living more than 20 miles by driving distance from a SNAP retailer in the 2025 map. | not profiled | not profiled | — | nullable |
| `dd_sram_lawhite20share` | FLOAT64 | The share of white residents living in low-access areas beyond 20 miles from a SNAP-authorized retailer, measured using driving distance. | not profiled | not profiled | — | nullable |
| `dd_sram_lablack20share` | FLOAT64 | This is the share of the population that is Black and lives more than 20 miles away by driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `dd_sram_laasian20share` | FLOAT64 | This is the share of the population that is Asian and lives more than 20 miles away by driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `dd_sram_lanhopi20share` | FLOAT64 | The share of the Native Hawaiian and Pacific Islander population living more than 20 miles by driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `dd_sram_laaian20share` | FLOAT64 | This is the share of the population identified as American Indian and Alaska Native living more than 20 miles away by driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `dd_sram_laomultir20share` | FLOAT64 | The share of people of other or multiple races living more than 20 miles by driving distance from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `dd_sram_lahisp20share` | FLOAT64 | The estimated share of the population represented by Hispanic people living more than 20 miles from a SNAP-authorized retailer, based on 2020 Census and 2020–24 ACS data. | not profiled | not profiled | — | nullable |
| `dd_sram_lahunv20share` | FLOAT64 | The estimated share of the population represented by households without a vehicle living more than 20 miles from a SNAP-authorized retailer, based on 2020 Census and 2020–24 ACS data. | not profiled | not profiled | — | nullable |
| `dd_sram_lasnap20share` | FLOAT64 | This is the share of the SNAP benefit recipient population in the zip area living more than 20 miles by driving distance from a SNAP retailer in the 2025 map. | not profiled | not profiled | — | nullable |
| `dd_sram_laveteran20share` | FLOAT64 | The share of veterans living in low-access areas beyond 20 miles from a SNAP-authorized retailer, measured using driving distance. | not profiled | not profiled | — | nullable |
| `sd_sram_lapophalfshare` | FLOAT64 | The share of people classified as having low access to SNAP-authorized retailers using the half-mile straight-line distance threshold. | not profiled | not profiled | — | nullable |
| `sd_sram_lalowihalfshare` | FLOAT64 | The share of ZCTA residents who are low-income and live more than half a mile from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `sd_sram_lakidshalfshare` | FLOAT64 | For the ZCTA, this is the share of children classified as having low access to SNAP-authorized retailers using a half-mile straight-line distance criterion. | not profiled | not profiled | — | nullable |
| `sd_sram_laseniorshalfshare` | FLOAT64 | For each ZCTA, this is the share of seniors classified as having low access to a SNAP-authorized retailer under the half-mile straight-line distance threshold, based on Census and ACS estimates. | not profiled | not profiled | — | nullable |
| `sd_sram_lawhitehalfshare` | FLOAT64 | The estimated share of ZIP-area residents represented by White residents more than half a mile from a retailer that accepts SNAP benefits by straight-line distance. | not profiled | not profiled | — | nullable |
| `sd_sram_lablackhalfshare` | FLOAT64 | The estimated share of ZIP-area residents represented by Black residents more than half a mile from a retailer that accepts SNAP benefits by straight-line distance. | not profiled | not profiled | — | nullable |
| `sd_sram_laasianhalfshare` | FLOAT64 | The estimated share of ZIP-area residents represented by Asian residents more than half a mile from a retailer that accepts SNAP benefits by straight-line distance. | not profiled | not profiled | — | nullable |
| `sd_sram_lanhopihalfshare` | FLOAT64 | The share of ZCTA residents who are Native Hawaiian or Pacific Islander and live more than half a mile from a SNAP-authorized retailer. | not profiled | not profiled | — | nullable |
| `sd_sram_laaianhalfshare` | FLOAT64 | This is the share of the American Indian and Alaska Native population classified as low access to SNAP-authorized retailers under the half-mile straight-line criterion. | not profiled | not profiled | — | nullable |
| `sd_sram_laomultirhalfshare` | FLOAT64 | The share of people of other or multiple races classified as having low access to SNAP-authorized retailers using straight-line distance within the half-mile threshold. | not profiled | not profiled | — | nullable |
| `sd_sram_lahisphalfshare` | FLOAT64 | For the ZCTA, this is the share of Hispanic residents classified as having low access to SNAP-authorized retailers using a half-mile straight-line distance criterion. | not profiled | not profiled | — | nullable |
| `sd_sram_lahunvhalfshare` | FLOAT64 | For the ZCTA, this is the share of households without a vehicle classified as having low access to SNAP-authorized retailers using a half-mile straight-line distance criterion. | not profiled | not profiled | — | nullable |
| `sd_sram_lasnaphalfshare` | FLOAT64 | For each ZCTA, this is the share of the SNAP population classified as having low access to a SNAP-authorized retailer under the half-mile straight-line distance threshold. | not profiled | not profiled | — | nullable |
| `sd_sram_laveteranhalfshare` | FLOAT64 | The estimated share of ZIP-area residents represented by veterans more than half a mile from a retailer that accepts SNAP benefits by straight-line distance. | not profiled | not profiled | — | nullable |
| `sd_sram_lapop1share` | FLOAT64 | It is the share of the zip-area population living more than 1 mile from a SNAP-authorized retailer in the 2025 access map. | not profiled | not profiled | — | nullable |
| `sd_sram_lalowi1share` | FLOAT64 | The share of the population represented by low-income people living more than 1 mile from a SNAP retailer by straight-line distance. | not profiled | not profiled | — | nullable |
| `sd_sram_lakids1share` | FLOAT64 | The share of the population represented by children living more than 1 mile from a SNAP retailer by straight-line distance. | not profiled | not profiled | — | nullable |
| `sd_sram_laseniors1share` | FLOAT64 | It is the share of the zip-area population who are seniors living more than 1 mile from a SNAP-authorized retailer in the 2025 access map. | not profiled | not profiled | — | nullable |
| `sd_sram_lawhite1share` | FLOAT64 | This is the share of the white population living more than 1 mile from a SNAP-authorized retailer by straight-line distance, based on the 2020 tract data. | not profiled | not profiled | — | nullable |
| `sd_sram_lablack1share` | FLOAT64 | The share of the Black population in the ZCTA living more than 1 mile from a SNAP-authorized retailer by straight-line distance, based on the 2020 Census and 2020–2024 ACS. | not profiled | not profiled | — | nullable |
| `sd_sram_laasian1share` | FLOAT64 | The share of the Asian population in the ZCTA living more than 1 mile from a SNAP-authorized retailer by straight-line distance, based on the 2020 Census and 2020–2024 ACS. | not profiled | not profiled | — | nullable |
| `sd_sram_lanhopi1share` | FLOAT64 | This is the share of Native Hawaiian and Pacific Islander residents in the ZCTA living more than 1 mile from a SNAP-authorized retailer, measured using straight-line distance and 2020 Census and 2020–2024 ACS data. | not profiled | not profiled | — | nullable |
| `sd_sram_laaian1share` | FLOAT64 | The share of the American Indian and Alaska Native population in the ZCTA living more than 1 mile from a SNAP-authorized retailer by straight-line distance, based on the 2020 Census and 2020–2024 ACS. | not profiled | not profiled | — | nullable |
| `sd_sram_laomultir1share` | FLOAT64 | This is the share of residents of other or multiple races in the ZCTA living more than 1 mile from a SNAP-authorized retailer, measured using straight-line distance and 2020 Census and 2020–2024 ACS data. | not profiled | not profiled | — | nullable |
| `sd_sram_lahisp1share` | FLOAT64 | This is the share of the Hispanic population living more than 1 mile in straight-line distance from a SNAP retailer. | not profiled | not profiled | — | nullable |
| `sd_sram_lahunv1share` | FLOAT64 | This is the share of households without a vehicle living more than 1 mile in straight-line distance from a SNAP retailer. | not profiled | not profiled | — | nullable |
| `sd_sram_lasnap1share` | FLOAT64 | It is the share of the zip-area population receiving SNAP benefits who live more than 1 mile from a SNAP-authorized retailer in the 2025 access map. | not profiled | not profiled | — | nullable |
| `sd_sram_laveteran1share` | FLOAT64 | This is the share of the veteran population living more than 1 mile from a SNAP-authorized retailer by straight-line distance, based on the 2020 tract data. | not profiled | not profiled | — | nullable |
| `sd_sram_lapop10share` | FLOAT64 | This is the share of ZCTA residents living more than 10 miles from a SNAP-authorized retailer, measured using straight-line distance and 2020 Census and 2020–2024 ACS data. | not profiled | not profiled | — | nullable |
| `sd_sram_lalowi10share` | FLOAT64 | The share of the population represented by low-income people living more than 10 miles from a SNAP retailer by straight-line distance. | not profiled | not profiled | — | nullable |
| `sd_sram_lakids10share` | FLOAT64 | The share of the population represented by children living more than 10 miles from a SNAP retailer by straight-line distance. | not profiled | not profiled | — | nullable |
| `sd_sram_laseniors10share` | FLOAT64 | It is the share of the zip-area population who are seniors living more than 10 miles from a SNAP-authorized retailer in the 2025 access map. | not profiled | not profiled | — | nullable |
| `sd_sram_lawhite10share` | FLOAT64 | This is the share of the white population living more than 10 miles from a SNAP-authorized retailer by straight-line distance, based on the 2020 tract data. | not profiled | not profiled | — | nullable |
| `sd_sram_lablack10share` | FLOAT64 | The share of the Black population in the ZCTA living more than 10 miles from a SNAP-authorized retailer by straight-line distance, based on the 2020 Census and 2020–2024 ACS. | not profiled | not profiled | — | nullable |
| `sd_sram_laasian10share` | FLOAT64 | The share of the Asian population in the ZCTA living more than 10 miles from a SNAP-authorized retailer by straight-line distance, based on the 2020 Census and 2020–2024 ACS. | not profiled | not profiled | — | nullable |
| `sd_sram_lanhopi10share` | FLOAT64 | This is the share of Native Hawaiian and Pacific Islander residents in the ZCTA living more than 10 miles from a SNAP-authorized retailer, measured using straight-line distance and 2020 Census and 2020–2024 ACS data. | not profiled | not profiled | — | nullable |
| `sd_sram_laaian10share` | FLOAT64 | The share of the American Indian and Alaska Native population in the ZCTA living more than 10 miles from a SNAP-authorized retailer by straight-line distance, based on the 2020 Census and 2020–2024 ACS. | not profiled | not profiled | — | nullable |
| `sd_sram_laomultir10share` | FLOAT64 | This is the share of residents of other or multiple races in the ZCTA living more than 10 miles from a SNAP-authorized retailer, measured using straight-line distance and 2020 Census and 2020–2024 ACS data. | not profiled | not profiled | — | nullable |
| `sd_sram_lahisp10share` | FLOAT64 | This is the share of the Hispanic population living more than 10 miles in straight-line distance from a SNAP retailer. | not profiled | not profiled | — | nullable |
| `sd_sram_lahunv10share` | FLOAT64 | This is the share of households without a vehicle living more than 10 miles in straight-line distance from a SNAP retailer. | not profiled | not profiled | — | nullable |
| `sd_sram_lasnap10share` | FLOAT64 | It is the share of the zip-area population receiving SNAP benefits who live more than 10 miles from a SNAP-authorized retailer in the 2025 access map. | not profiled | not profiled | — | nullable |
| `sd_sram_laveteran10share` | FLOAT64 | This is the share of the veteran population living more than 10 miles from a SNAP-authorized retailer by straight-line distance, based on the 2020 tract data. | not profiled | not profiled | — | nullable |
| `sd_sram_lapop20share` | FLOAT64 | It is the share of the zip-area population living more than 20 miles from a SNAP-authorized retailer in the 2025 access map. | not profiled | not profiled | — | nullable |
| `sd_sram_lalowi20share` | FLOAT64 | The share of the population represented by low-income people living more than 20 miles from a SNAP retailer by straight-line distance. | not profiled | not profiled | — | nullable |
| `sd_sram_lakids20share` | FLOAT64 | The share of the population represented by children living more than 20 miles from a SNAP retailer by straight-line distance. | not profiled | not profiled | — | nullable |
| `sd_sram_laseniors20share` | FLOAT64 | It is the share of the zip-area population who are seniors living more than 20 miles from a SNAP-authorized retailer in the 2025 access map. | not profiled | not profiled | — | nullable |
| `sd_sram_lawhite20share` | FLOAT64 | This is the share of the white population living more than 20 miles from a SNAP-authorized retailer by straight-line distance, based on the 2020 tract data. | not profiled | not profiled | — | nullable |
| `sd_sram_lablack20share` | FLOAT64 | The share of the Black population in the ZCTA living more than 20 miles from a SNAP-authorized retailer by straight-line distance, based on the 2020 Census and 2020–2024 ACS. | not profiled | not profiled | — | nullable |
| `sd_sram_laasian20share` | FLOAT64 | The share of the Asian population in the ZCTA living more than 20 miles from a SNAP-authorized retailer by straight-line distance, based on the 2020 Census and 2020–2024 ACS. | not profiled | not profiled | — | nullable |
| `sd_sram_lanhopi20share` | FLOAT64 | This is the share of Native Hawaiian and Pacific Islander residents in the ZCTA living more than 20 miles from a SNAP-authorized retailer, measured using straight-line distance and 2020 Census and 2020–2024 ACS data. | not profiled | not profiled | — | nullable |
| `sd_sram_laaian20share` | FLOAT64 | The share of the American Indian and Alaska Native population in the ZCTA living more than 20 miles from a SNAP-authorized retailer by straight-line distance, based on the 2020 Census and 2020–2024 ACS. | not profiled | not profiled | — | nullable |
| `sd_sram_laomultir20share` | FLOAT64 | This is the share of residents of other or multiple races in the ZCTA living more than 20 miles from a SNAP-authorized retailer, measured using straight-line distance and 2020 Census and 2020–2024 ACS data. | not profiled | not profiled | — | nullable |
| `sd_sram_lahisp20share` | FLOAT64 | This is the share of the Hispanic population living more than 20 miles in straight-line distance from a SNAP retailer. | not profiled | not profiled | — | nullable |
| `sd_sram_lahunv20share` | FLOAT64 | This is the share of households without a vehicle living more than 20 miles in straight-line distance from a SNAP retailer. | not profiled | not profiled | — | nullable |
| `sd_sram_lasnap20share` | FLOAT64 | It is the share of the zip-area population receiving SNAP benefits who live more than 20 miles from a SNAP-authorized retailer in the 2025 access map. | not profiled | not profiled | — | nullable |
| `sd_sram_laveteran20share` | FLOAT64 | This is the share of the veteran population living more than 20 miles from a SNAP-authorized retailer by straight-line distance, based on the 2020 tract data. | not profiled | not profiled | — | nullable |
| `pctgqtrs` | FLOAT64 | This is the percentage of the area's population living in group quarters in the source census data. | not profiled | not profiled | — | nullable |
| `povertyrate` | FLOAT64 | This is the share of the area’s population living below the poverty threshold. | not profiled | not profiled | — | nullable |
| `medianfamilyincome` | FLOAT64 | This gives the median income of families in the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `tracttribalarea` | FLOAT64 | Population-weighted average, over the census tracts in this ZIP area, of the Food Access Research Atlas tribal-area tract flag (the share of people living in tribal-area tracts). | not profiled | not profiled | — | nullable |
| `urban_popshare` | FLOAT64 | Measures the share of the population classified as urban. | not profiled | not profiled | — | nullable |
| `groupquartersflag_popshare` | FLOAT64 | This is the share of the population living in group quarters. | not profiled | not profiled | — | nullable |
| `lowincometracts_popshare` | FLOAT64 | This is the share of the ZCTA population living in low-income census tracts. | not profiled | not profiled | — | nullable |
| `dd_sram_lilatracts_1and10_popshare` | FLOAT64 | The share of the population in low-income, low-access tracts beyond the 1-mile and 10-mile distance thresholds, measured using driving distance. | not profiled | not profiled | — | nullable |
| `dd_sram_lilatracts_halfand10_popshare` | FLOAT64 | The share of the ZCTA population in low-income, low-access tracts living beyond half a mile in urban areas or 10 miles in rural areas from a SNAP retailer, measured by driving distance. | not profiled | not profiled | — | nullable |
| `dd_sram_lilatracts_1and20_popshare` | FLOAT64 | The share of the ZCTA population in low-income, low-access tracts living beyond 1 mile in urban areas or 20 miles in rural areas from a SNAP retailer, measured by driving distance. | not profiled | not profiled | — | nullable |
| `dd_sram_lilatracts_vehicle_popshare` | FLOAT64 | The share of ZIP-area residents in low-income census tracts flagged for low access under the vehicle-access rule by driving distance. | not profiled | not profiled | — | nullable |
| `dd_sram_hunvflag_popshare` | FLOAT64 | This is the share of the zip-area population associated with households without a vehicle in the driving-distance food-access data. | not profiled | not profiled | — | nullable |
| `dd_sram_la1and10_popshare` | FLOAT64 | This is the share of the zip-area population living beyond the combined 1-mile and 10-mile low-access thresholds for SNAP retailers, measured by driving distance. | not profiled | not profiled | — | nullable |
| `dd_sram_lahalfand10_popshare` | FLOAT64 | The share of ZIP-area residents in census tracts flagged for low access using half a mile in urban areas or 10 miles in rural areas by driving distance. | not profiled | not profiled | — | nullable |
| `dd_sram_la1and20_popshare` | FLOAT64 | This is the share of the zip-area population living beyond the combined 1-mile and 20-mile low-access thresholds for SNAP retailers, measured by driving distance. | not profiled | not profiled | — | nullable |
| `dd_sram_latracts_half_popshare` | FLOAT64 | The share of ZIP-area residents in census tracts flagged for low access using a half-mile threshold to a retailer that accepts SNAP benefits by driving distance. | not profiled | not profiled | — | nullable |
| `dd_sram_latracts1_popshare` | FLOAT64 | This is the share of the zip-area population in tracts classified as low access because they are more than 1 mile by driving distance from a SNAP retailer in the 2025 map. | not profiled | not profiled | — | nullable |
| `dd_sram_latracts10_popshare` | FLOAT64 | This is the share of the zip-area population in tracts classified as low access because they are more than 10 miles by driving distance from a SNAP retailer in the 2025 map. | not profiled | not profiled | — | nullable |
| `dd_sram_latracts20_popshare` | FLOAT64 | The share of the population in low-access tracts located beyond 20 miles from a SNAP-authorized retailer, measured using driving distance. | not profiled | not profiled | — | nullable |
| `dd_sram_latractsvehicle_20_popshare` | FLOAT64 | The share of ZIP-area residents in census tracts flagged under the vehicle-access rule that includes a 20-mile threshold by driving distance. | not profiled | not profiled | — | nullable |
| `sd_sram_lilatracts_1and10_popshare` | FLOAT64 | The share of the zip-area population living in low-income, low-access tracts using the 1-mile and 10-mile thresholds for straight-line distance. | not profiled | not profiled | — | nullable |
| `sd_sram_lilatracts_halfand10_popshare` | FLOAT64 | The share of the zip-area population living in low-income, low-access tracts using the half-mile and 10-mile thresholds for straight-line distance. | not profiled | not profiled | — | nullable |
| `sd_sram_lilatracts_1and20_popshare` | FLOAT64 | The share of the zip-area population living in low-income, low-access tracts using the 1-mile and 20-mile thresholds for straight-line distance. | not profiled | not profiled | — | nullable |
| `sd_sram_lilatracts_vehicle_popshare` | FLOAT64 | The share of ZIP-area residents in low-income census tracts flagged for low access under the vehicle-access rule by straight-line distance. | not profiled | not profiled | — | nullable |
| `sd_sram_hunvflag_popshare` | FLOAT64 | This is the share of the population associated with households without a vehicle, using straight-line distance data. | not profiled | not profiled | — | nullable |
| `sd_sram_la1and10_popshare` | FLOAT64 | This is the population share classified as having low access to a SNAP retailer under the 1-mile and 10-mile distance criteria, using straight-line distance. | not profiled | not profiled | — | nullable |
| `sd_sram_lahalfand10_popshare` | FLOAT64 | The share of ZIP-area residents in census tracts flagged for low access using half a mile in urban areas or 10 miles in rural areas by straight-line distance. | not profiled | not profiled | — | nullable |
| `sd_sram_la1and20_popshare` | FLOAT64 | This is the population share classified as having low access to a SNAP retailer under the 1-mile and 20-mile distance criteria, using straight-line distance. | not profiled | not profiled | — | nullable |
| `sd_sram_latracts_half_popshare` | FLOAT64 | For each ZCTA, this is the share of residents living in tracts classified as low access under the half-mile straight-line distance threshold. | not profiled | not profiled | — | nullable |
| `sd_sram_latracts1_popshare` | FLOAT64 | This is the share of the mapped population in low-access tracts more than 1 mile from a SNAP-authorized retailer by straight-line distance, based on the 2020 tract data. | not profiled | not profiled | — | nullable |
| `sd_sram_latracts10_popshare` | FLOAT64 | This is the share of the mapped population in low-access tracts more than 10 miles from a SNAP-authorized retailer by straight-line distance, based on the 2020 tract data. | not profiled | not profiled | — | nullable |
| `sd_sram_latracts20_popshare` | FLOAT64 | This is the share of the mapped population in low-access tracts more than 20 miles from a SNAP-authorized retailer by straight-line distance, based on the 2020 tract data. | not profiled | not profiled | — | nullable |
| `sd_sram_latractsvehicle_20_popshare` | FLOAT64 | The share of ZIP-area residents in census tracts flagged under the vehicle-access rule that includes a 20-mile threshold by straight-line distance. | not profiled | not profiled | — | nullable |
| `fara_release` | STRING | This identifies the release of the Food Access Research Atlas data used for the record. | not profiled | not profiled | — | nullable |
| `weighting` | STRING | Weighting | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `zcta5` | syn_zcta5_1 | syn_zcta5_2 | syn_zcta5_3 |
| `n_tracts` | 1 | 3 | 0 |
| `pop2020` | 12.48 | 3.97 | 0.0 |
| `ohu2020` | 12.48 | 3.97 | 0.0 |
| `numgqtrs` | 12.48 | 3.97 | 0.0 |
| `tractlowi` | 12.48 | 3.97 | 0.0 |
| `tractkids` | 12.48 | 3.97 | 0.0 |
| `tractseniors` | 12.48 | 3.97 | 0.0 |
| `tractwhite` | 12.48 | 3.97 | 0.0 |
| `tractblack` | 12.48 | 3.97 | 0.0 |
| `tractasian` | 12.48 | 3.97 | 0.0 |
| `tractnhopi` | 12.48 | 3.97 | 0.0 |
| `tractaian` | 12.48 | 3.97 | 0.0 |
| `tractomultir` | 12.48 | 3.97 | 0.0 |
| `tracthispanic` | 12.48 | 3.97 | 0.0 |
| `tracthunv` | 12.48 | 3.97 | 0.0 |
| `tractsnap` | 12.48 | 3.97 | 0.0 |
| `tractveteran` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lapop1_10` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lapop05_10` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lapop1_20` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lalowi1_10` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lalowi05_10` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lalowi1_20` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lapophalf` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lalowihalf` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lakidshalf` | 12.48 | 3.97 | 0.0 |
| `dd_sram_laseniorshalf` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lawhitehalf` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lablackhalf` | 12.48 | 3.97 | 0.0 |
| `dd_sram_laasianhalf` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lanhopihalf` | 12.48 | 3.97 | 0.0 |
| `dd_sram_laaianhalf` | 12.48 | 3.97 | 0.0 |
| `dd_sram_laomultirhalf` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lahisphalf` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lahunvhalf` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lasnaphalf` | 12.48 | 3.97 | 0.0 |
| `dd_sram_laveteranhalf` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lapop1` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lalowi1` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lakids1` | 12.48 | 3.97 | 0.0 |
| `dd_sram_laseniors1` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lawhite1` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lablack1` | 12.48 | 3.97 | 0.0 |
| `dd_sram_laasian1` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lanhopi1` | 12.48 | 3.97 | 0.0 |
| `dd_sram_laaian1` | 12.48 | 3.97 | 0.0 |
| `dd_sram_laomultir1` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lahisp1` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lahunv1` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lasnap1` | 12.48 | 3.97 | 0.0 |
| `dd_sram_laveteran1` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lapop10` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lalowi10` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lakids10` | 12.48 | 3.97 | 0.0 |
| `dd_sram_laseniors10` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lawhite10` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lablack10` | 12.48 | 3.97 | 0.0 |
| `dd_sram_laasian10` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lanhopi10` | 12.48 | 3.97 | 0.0 |
| `dd_sram_laaian10` | 12.48 | 3.97 | 0.0 |
| `dd_sram_laomultir10` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lahisp10` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lahunv10` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lasnap10` | 12.48 | 3.97 | 0.0 |
| `dd_sram_laveteran10` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lapop20` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lalowi20` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lakids20` | 12.48 | 3.97 | 0.0 |
| `dd_sram_laseniors20` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lawhite20` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lablack20` | 12.48 | 3.97 | 0.0 |
| `dd_sram_laasian20` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lanhopi20` | 12.48 | 3.97 | 0.0 |
| `dd_sram_laaian20` | 12.48 | 3.97 | 0.0 |
| `dd_sram_laomultir20` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lahisp20` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lahunv20` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lasnap20` | 12.48 | 3.97 | 0.0 |
| `dd_sram_laveteran20` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lapop1_10` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lapop05_10` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lapop1_20` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lalowi1_10` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lalowi05_10` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lalowi1_20` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lapophalf` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lalowihalf` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lakidshalf` | 12.48 | 3.97 | 0.0 |
| `sd_sram_laseniorshalf` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lawhitehalf` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lablackhalf` | 12.48 | 3.97 | 0.0 |
| `sd_sram_laasianhalf` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lanhopihalf` | 12.48 | 3.97 | 0.0 |
| `sd_sram_laaianhalf` | 12.48 | 3.97 | 0.0 |
| `sd_sram_laomultirhalf` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lahisphalf` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lahunvhalf` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lasnaphalf` | 12.48 | 3.97 | 0.0 |
| `sd_sram_laveteranhalf` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lapop1` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lalowi1` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lakids1` | 12.48 | 3.97 | 0.0 |
| `sd_sram_laseniors1` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lawhite1` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lablack1` | 12.48 | 3.97 | 0.0 |
| `sd_sram_laasian1` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lanhopi1` | 12.48 | 3.97 | 0.0 |
| `sd_sram_laaian1` | 12.48 | 3.97 | 0.0 |
| `sd_sram_laomultir1` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lahisp1` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lahunv1` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lasnap1` | 12.48 | 3.97 | 0.0 |
| `sd_sram_laveteran1` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lapop10` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lalowi10` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lakids10` | 12.48 | 3.97 | 0.0 |
| `sd_sram_laseniors10` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lawhite10` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lablack10` | 12.48 | 3.97 | 0.0 |
| `sd_sram_laasian10` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lanhopi10` | 12.48 | 3.97 | 0.0 |
| `sd_sram_laaian10` | 12.48 | 3.97 | 0.0 |
| `sd_sram_laomultir10` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lahisp10` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lahunv10` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lasnap10` | 12.48 | 3.97 | 0.0 |
| `sd_sram_laveteran10` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lapop20` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lalowi20` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lakids20` | 12.48 | 3.97 | 0.0 |
| `sd_sram_laseniors20` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lawhite20` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lablack20` | 12.48 | 3.97 | 0.0 |
| `sd_sram_laasian20` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lanhopi20` | 12.48 | 3.97 | 0.0 |
| `sd_sram_laaian20` | 12.48 | 3.97 | 0.0 |
| `sd_sram_laomultir20` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lahisp20` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lahunv20` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lasnap20` | 12.48 | 3.97 | 0.0 |
| `sd_sram_laveteran20` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lapophalfshare` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lalowihalfshare` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lakidshalfshare` | 12.48 | 3.97 | 0.0 |
| `dd_sram_laseniorshalfshare` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lawhitehalfshare` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lablackhalfshare` | 12.48 | 3.97 | 0.0 |
| `dd_sram_laasianhalfshare` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lanhopihalfshare` | 12.48 | 3.97 | 0.0 |
| `dd_sram_laaianhalfshare` | 12.48 | 3.97 | 0.0 |
| `dd_sram_laomultirhalfshare` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lahisphalfshare` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lahunvhalfshare` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lasnaphalfshare` | 12.48 | 3.97 | 0.0 |
| `dd_sram_laveteranhalfshare` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lapop1share` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lalowi1share` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lakids1share` | 12.48 | 3.97 | 0.0 |
| `dd_sram_laseniors1share` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lawhite1share` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lablack1share` | 12.48 | 3.97 | 0.0 |
| `dd_sram_laasian1share` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lanhopi1share` | 12.48 | 3.97 | 0.0 |
| `dd_sram_laaian1share` | 12.48 | 3.97 | 0.0 |
| `dd_sram_laomultir1share` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lahisp1share` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lahunv1share` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lasnap1share` | 12.48 | 3.97 | 0.0 |
| `dd_sram_laveteran1share` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lapop10share` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lalowi10share` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lakids10share` | 12.48 | 3.97 | 0.0 |
| `dd_sram_laseniors10share` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lawhite10share` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lablack10share` | 12.48 | 3.97 | 0.0 |
| `dd_sram_laasian10share` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lanhopi10share` | 12.48 | 3.97 | 0.0 |
| `dd_sram_laaian10share` | 12.48 | 3.97 | 0.0 |
| `dd_sram_laomultir10share` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lahisp10share` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lahunv10share` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lasnap10share` | 12.48 | 3.97 | 0.0 |
| `dd_sram_laveteran10share` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lapop20share` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lalowi20share` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lakids20share` | 12.48 | 3.97 | 0.0 |
| `dd_sram_laseniors20share` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lawhite20share` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lablack20share` | 12.48 | 3.97 | 0.0 |
| `dd_sram_laasian20share` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lanhopi20share` | 12.48 | 3.97 | 0.0 |
| `dd_sram_laaian20share` | 12.48 | 3.97 | 0.0 |
| `dd_sram_laomultir20share` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lahisp20share` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lahunv20share` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lasnap20share` | 12.48 | 3.97 | 0.0 |
| `dd_sram_laveteran20share` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lapophalfshare` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lalowihalfshare` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lakidshalfshare` | 12.48 | 3.97 | 0.0 |
| `sd_sram_laseniorshalfshare` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lawhitehalfshare` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lablackhalfshare` | 12.48 | 3.97 | 0.0 |
| `sd_sram_laasianhalfshare` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lanhopihalfshare` | 12.48 | 3.97 | 0.0 |
| `sd_sram_laaianhalfshare` | 12.48 | 3.97 | 0.0 |
| `sd_sram_laomultirhalfshare` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lahisphalfshare` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lahunvhalfshare` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lasnaphalfshare` | 12.48 | 3.97 | 0.0 |
| `sd_sram_laveteranhalfshare` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lapop1share` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lalowi1share` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lakids1share` | 12.48 | 3.97 | 0.0 |
| `sd_sram_laseniors1share` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lawhite1share` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lablack1share` | 12.48 | 3.97 | 0.0 |
| `sd_sram_laasian1share` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lanhopi1share` | 12.48 | 3.97 | 0.0 |
| `sd_sram_laaian1share` | 12.48 | 3.97 | 0.0 |
| `sd_sram_laomultir1share` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lahisp1share` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lahunv1share` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lasnap1share` | 12.48 | 3.97 | 0.0 |
| `sd_sram_laveteran1share` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lapop10share` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lalowi10share` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lakids10share` | 12.48 | 3.97 | 0.0 |
| `sd_sram_laseniors10share` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lawhite10share` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lablack10share` | 12.48 | 3.97 | 0.0 |
| `sd_sram_laasian10share` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lanhopi10share` | 12.48 | 3.97 | 0.0 |
| `sd_sram_laaian10share` | 12.48 | 3.97 | 0.0 |
| `sd_sram_laomultir10share` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lahisp10share` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lahunv10share` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lasnap10share` | 12.48 | 3.97 | 0.0 |
| `sd_sram_laveteran10share` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lapop20share` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lalowi20share` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lakids20share` | 12.48 | 3.97 | 0.0 |
| `sd_sram_laseniors20share` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lawhite20share` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lablack20share` | 12.48 | 3.97 | 0.0 |
| `sd_sram_laasian20share` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lanhopi20share` | 12.48 | 3.97 | 0.0 |
| `sd_sram_laaian20share` | 12.48 | 3.97 | 0.0 |
| `sd_sram_laomultir20share` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lahisp20share` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lahunv20share` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lasnap20share` | 12.48 | 3.97 | 0.0 |
| `sd_sram_laveteran20share` | 12.48 | 3.97 | 0.0 |
| `pctgqtrs` | 12.48 | 3.97 | 0.0 |
| `povertyrate` | 12.48 | 3.97 | 0.0 |
| `medianfamilyincome` | 12.48 | 3.97 | 0.0 |
| `tracttribalarea` | 12.48 | 3.97 | 0.0 |
| `urban_popshare` | 12.48 | 3.97 | 0.0 |
| `groupquartersflag_popshare` | 12.48 | 3.97 | 0.0 |
| `lowincometracts_popshare` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lilatracts_1and10_popshare` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lilatracts_halfand10_popshare` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lilatracts_1and20_popshare` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lilatracts_vehicle_popshare` | 12.48 | 3.97 | 0.0 |
| `dd_sram_hunvflag_popshare` | 12.48 | 3.97 | 0.0 |
| `dd_sram_la1and10_popshare` | 12.48 | 3.97 | 0.0 |
| `dd_sram_lahalfand10_popshare` | 12.48 | 3.97 | 0.0 |
| `dd_sram_la1and20_popshare` | 12.48 | 3.97 | 0.0 |
| `dd_sram_latracts_half_popshare` | 12.48 | 3.97 | 0.0 |
| `dd_sram_latracts1_popshare` | 12.48 | 3.97 | 0.0 |
| `dd_sram_latracts10_popshare` | 12.48 | 3.97 | 0.0 |
| `dd_sram_latracts20_popshare` | 12.48 | 3.97 | 0.0 |
| `dd_sram_latractsvehicle_20_popshare` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lilatracts_1and10_popshare` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lilatracts_halfand10_popshare` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lilatracts_1and20_popshare` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lilatracts_vehicle_popshare` | 12.48 | 3.97 | 0.0 |
| `sd_sram_hunvflag_popshare` | 12.48 | 3.97 | 0.0 |
| `sd_sram_la1and10_popshare` | 12.48 | 3.97 | 0.0 |
| `sd_sram_lahalfand10_popshare` | 12.48 | 3.97 | 0.0 |
| `sd_sram_la1and20_popshare` | 12.48 | 3.97 | 0.0 |
| `sd_sram_latracts_half_popshare` | 12.48 | 3.97 | 0.0 |
| `sd_sram_latracts1_popshare` | 12.48 | 3.97 | 0.0 |
| `sd_sram_latracts10_popshare` | 12.48 | 3.97 | 0.0 |
| `sd_sram_latracts20_popshare` | 12.48 | 3.97 | 0.0 |
| `sd_sram_latractsvehicle_20_popshare` | 12.48 | 3.97 | 0.0 |
| `fara_release` | syn_fara_release_1 | syn_fara_release_2 | syn_fara_release_3 |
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
