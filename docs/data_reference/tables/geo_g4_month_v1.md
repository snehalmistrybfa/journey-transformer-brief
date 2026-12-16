# wmt-rev-cdi-prod.campaign_raw.geo_g4_month_v1

- **Logical names:** `geo_g4_month@1`
- **Layer/status:** raw / slice_versioned; BigQuery: **CLONE**.
- **What a row means:** Monthly market facts for counties, states and stores: unemployment rate and labor force, FEMA disaster declarations (total and by incident type), storm events, damage and deaths, store customer survey scores (NPS, satisfaction, answer counts), remodel days, and competitor openings.
- **Declared grain:** unit_type, unit_id, month, measure. This is not a uniqueness test.
- **Partition / cluster:** — / unit_type, measure, unit_id.
- **Coverage:** 2024-09-01 to 2026-08-01, monthly (distinct values of `month`). Gaps: none (no missing month between first and last).
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 644,923 rows, 73.7 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/geo_g4_month/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2024-09-01 (column `month`) |
| Last date | 2026-08-01 |
| Cadence | monthly (distinct values of `month`) |
| Gaps | none (no missing month between first and last) |
| Size of the date range | 24 distinct dates; about 644,900 rows; NULL dates in 0 rows |
| Other date columns | `event_date_max` runs 2023-01-08 to 2026-08-27; `usable_from` runs 2024-09-01 to 2026-08-01 |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | aggregate query job 99ea38b2-7b6c-40fb-8032-0e78a2478a88 |

## Lineage

BigQuery description: "G02 G4 monthly market (county / state / store x month x measure), months 2024-09..2026-08, every row dated (event_date_max, usable_from <= as_of); LAUS, FEMA declarations, NOAA storms, store CX (NPS + 3-month change), remodels, competitor openings; GP P1"

- Spec input `raw.geo_bls_laus_county@1`. Lookback 0 days; known_from not set.
- Spec input `raw.geo_fema_declarations@1`. Lookback 0 days; known_from not set.
- Spec input `legacy.noaa_storm_events`. Lookback 0 days; known_from not set.
- Spec input `legacy.store_weekly_customer_experience`. Lookback 123 days; known_from not set.
- Spec input `legacy.store_remodels_event_log`. Lookback 609 days; known_from not set.
- Spec input `legacy.competitor_opening_activation_log`. Lookback 0 days; known_from not set.
- Upstream: [wmt-rev-cdi-prod.persona_labeling_scratch.cce_geo_g4_month_v1](cce_geo_g4_month_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `unit_type` | STRING | Unit type | not profiled | not profiled | — | nullable, cluster column 1 |
| `unit_id` | STRING | Unit id | not profiled | not profiled | — | nullable, cluster column 3 |
| `month` | DATE | Month | not profiled | not profiled | — | nullable |
| `measure` | STRING | Measure | not profiled | not profiled | — | nullable, cluster column 2 |
| `value` | FLOAT64 | Value | not profiled | not profiled | — | nullable |
| `contributing_record_count` | INT64 | The number of source records or responses behind the measure for the county, state, or store and month. | not profiled | not profiled | — | nullable |
| `event_date_max` | DATE | Event date max | not profiled | not profiled | — | nullable |
| `usable_from` | DATE | Usable from | not profiled | not profiled | — | nullable |
| `source` | STRING | Source | not profiled | not profiled | — | nullable |
| `is_valid_as_of_date` | BOOL | This indicates whether the source or record is suitable under the applicable as-of-date check. | not profiled | not profiled | — | nullable |
| `as_of` | DATE | As of | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated v1 table is not replaced.
- NOT a v1 rebuild: no comparison with the migrated table has been run (that needs a snapshot of every input and real writes, which this step does not do). It must not fill the migrated v1 table; a status of verified_rebuild needs a parity record.
- Window and as-of date are the old literals (2024-09-01 to 2026-08-31) turned into `start_date` and `end_date`; pass exactly these for the same rows.
- Unemployment is usable two months after its month (the old rule, written as `INTERVAL 2 MONTH`). Other sources are marked usable in their own month, which is too early (see the `usable_from` issue).
- `event_date_max` of the competitor opening measures is the first day of the month, not the day of the latest opening (the old build cut the date to the month before taking the maximum). That makes the row look OLDER than it is, which is the direction that leaks: see the next issue.
- `usable_from` is NOT a safe known date. For FEMA declarations, storms, the store survey, remodels and competitor openings it is the first day of the month, but those facts arrive during the month (a declaration on the 25th shows as usable on the 1st). Kept as is so the rows match the old table. Level 1 must not trust `usable_from` for these sources: use `LAST_DAY(month) + 1` plus a lag. Only the LAUS rows (month + 2 months) are conservative.
- The store survey needs the 3 months before the window start for its 3-month change, so that read starts 4 months before the window (`lookback_days` 123 is those 4 months in days).
- The remodel read keeps remodels that began up to 20 months before the window start (the old literal 2023-01-01; `lookback_days` 609 is those 20 months in days); a remodel that began earlier is missed, as before.
- The storm table is read through a year-suffix filter built from the window years; `legacy.noaa_storm_events` stands for `bigquery-public-data.noaa_historic_severe_storms.storms_*`.
- Rows come from six sources with different lags and revisions. The FEMA declarations and the LAUS months are one-time pulls (see their folders).
- Build once over one full window (full_window_only): the 3-month change and the monthly rows depend on earlier months, so a chunked fill would be wrong.
- The column `contributing_record_count` is the old `n`. The migrated copy has this name (checked with a dry run of a column list).
- The old SQL set `expiration_timestamp = 2027-05-31` on the table. That option is left out here (project rule: our tables never expire), so a rebuild is a table without expiry.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `unit_type` | syn_unit_type_1 | syn_unit_type_2 | syn_unit_type_3 |
| `unit_id` | syn_unit_id_1 | syn_unit_id_2 | syn_unit_id_3 |
| `month` | 2026-08-01 | 2026-07-23 | 2026-06-22 |
| `measure` | syn_measure_1 | syn_measure_2 | syn_measure_3 |
| `value` | 12.48 | 3.97 | 0.0 |
| `contributing_record_count` | 1 | 3 | 0 |
| `event_date_max` | 2026-08-01 | 2026-07-23 | 2026-06-22 |
| `usable_from` | 2026-08-01 | 2026-07-23 | 2026-06-22 |
| `source` | syn_source_1 | syn_source_2 | syn_source_3 |
| `is_valid_as_of_date` | true | false | false |
| `as_of` | 2026-08-01 | 2026-07-23 | 2026-06-22 |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
