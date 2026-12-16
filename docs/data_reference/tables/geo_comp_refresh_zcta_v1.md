# wmt-rev-cdi-prod.campaign_raw.geo_comp_refresh_zcta_v1

- **Logical names:** `geo_comp_refresh_zcta@1`
- **Layer/status:** raw / slice_versioned; BigQuery: **CLONE**.
- **What a row means:** Competitor openings near each ZIP area (ZCTA), by competitor category: how many distinct competitor sites opened within 5 miles and within 10 miles of the ZCTA centre between the window start and the as-of date, and the date of the latest one.
- **Declared grain:** zip_code_tabulation_area_5_id, competitor_category. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2022-01-14 to 2026-08-14, irregular snapshots (86 dates, median 24 days apart) (distinct values of `last_opening_date`). Gaps: all dates: 2022-01-14, 2022-02-11, 2022-03-11, 2022-04-15, 2022-05-13, 2022-06-10, 2022-07-15, 2022-08-12, 2022-09-13, 2022-09-16, 2022-10-14, 2022-11-14, 2022-12-16, 2023-01-13, 2023-02-10, 2023-03-07, 2023-03-10, 2023-04-13, 2023-05-05, 2023-05-12 ....
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 47,518 rows, 4.8 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/geo_comp_refresh_zcta/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2022-01-14 (column `last_opening_date`) |
| Last date | 2026-08-14 |
| Cadence | irregular snapshots (86 dates, median 24 days apart) (distinct values of `last_opening_date`) |
| Gaps | all dates: 2022-01-14, 2022-02-11, 2022-03-11, 2022-04-15, 2022-05-13, 2022-06-10, 2022-07-15, 2022-08-12, 2022-09-13, 2022-09-16, 2022-10-14, 2022-11-14, 2022-12-16, 2023-01-13, 2023-02-10, 2023-03-07, 2023-03-10, 2023-04-13, 2023-05-05, 2023-05-12 ... |
| Size of the date range | 86 distinct dates; about 47,500 rows; NULL dates in 0 rows |
| Other date columns | `as_of` runs 2026-08-31 to 2026-08-31 |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | aggregate query job 86be904e-3202-4283-a917-9f515f31d197 |

## Lineage

BigQuery description: "G02 competitor refresh: openings 2022-01..2026-08 (CDS log, distinct sites) within 5 / 10 mi of each ZCTA centroid, by category; adds to the 2021 OSM counts; GP P1"

- Spec input `legacy.competitor_opening_activation_log`. Lookback 0 days; known_from not set.
- Spec input `raw.geo_store_comp_zcta@1`. Lookback 0 days; known_from not set.
- Upstream: [wmt-rev-cdi-prod.persona_labeling_scratch.cce_geo_comp_refresh_zcta_v1](cce_geo_comp_refresh_zcta_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `zip_code_tabulation_area_5_id` | STRING | The five-digit identifier for the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `competitor_category` | STRING | Competitor category | not profiled | not profiled | — | nullable |
| `competitor_openings_within_5_miles` | INT64 | Counts distinct competitor locations opened within 5 miles of the zip-area centroid during the recorded refresh period. | not profiled | not profiled | — | nullable |
| `competitor_openings_within_10_miles` | INT64 | Counts distinct competitor locations opened within 10 miles of the zip-area centroid during the recorded refresh period. | not profiled | not profiled | — | nullable |
| `last_opening_date` | DATE | Last opening date | not profiled | not profiled | — | nullable |
| `as_of` | DATE | As of | not profiled | not profiled | — | nullable |
| `source` | STRING | Source | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated v1 table is not replaced.
- NOT a v1 rebuild: no comparison with the migrated table has been run (that needs a snapshot of every input and real writes, which this step does not do). It must not fill the migrated v1 table; a status of verified_rebuild needs a parity record.
- Window and as-of date are the old literals (2022-01-01 to 2026-08-31) turned into `start_date` and `end_date`; they must be passed as exactly these for the same rows.
- A site is the lower-cased name plus latitude and longitude rounded to 4 places (about 11 m). The old build took `ANY_VALUE` of the category, which is arbitrary when one site has two categories; this build takes the smallest category (`MIN`) so a rerun gives the same answer.
- UNRESOLVED, decides whether this is version 1: `MIN` and the old `ANY_VALUE` give the same rows only if no site is listed under two categories. The count was NOT run (this round allowed dry runs only). Run once, a number only: sites with more than one `competitor_category` between 2022-01-01 and 2026-08-31 (`COUNT(*)` over `GROUP BY name, rounded latitude, rounded longitude HAVING COUNT(DISTINCT competitor_category) > 1`). If it is 0: keep `MIN`, write the 0 here, and parity holds on this point. If it is more than 0: this build is version 2 and version 1 stays a copy-only table (`copy_only`), because no deterministic rule can rebuild an arbitrary pick.
- Distances are straight lines from the ZCTA population centre (`centroid`) to the site, in metres: 5 miles = 8046.72 and 10 miles = 16093.44, written in the SQL.
- Reads the 2021 OpenStreetMap-based `geo_store_comp_zcta` for the ZCTA centres only; its stale store counts are not used here.
- Build once over one full window (full_window_only): the key has no date, so two chunks would give two partial rows for one key.
- The opening log is an internal CDS table. How late a new opening shows up in it is not known, so `known_lag_days` is 0 as a guess.
- The old SQL set `expiration_timestamp = 2027-05-31` on the table. That option is left out here (project rule: our tables never expire), so a rebuild is a table without expiry.
- The runner's old-table list needs full names for the outside inputs (see `tables/TODO.md`, raw-5).
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `zip_code_tabulation_area_5_id` | syn_zip_code_tab_1 | syn_zip_code_tab_2 | syn_zip_code_tab_3 |
| `competitor_category` | syn_competitor_c_1 | syn_competitor_c_2 | syn_competitor_c_3 |
| `competitor_openings_within_5_miles` | 1 | 3 | 0 |
| `competitor_openings_within_10_miles` | 1 | 3 | 0 |
| `last_opening_date` | 2026-08-14 | 2026-08-05 | 2026-07-05 |
| `as_of` | 2026-08-14 | 2026-08-05 | 2026-07-05 |
| `source` | syn_source_1 | syn_source_2 | syn_source_3 |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
