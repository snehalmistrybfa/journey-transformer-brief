# wmt-rev-cdi-prod.campaign_raw.geo_fema_declarations_v1

- **Logical names:** `geo_fema_declarations@1`
- **Layer/status:** raw / migrated_copy_only; BigQuery: **CLONE**.
- **What a row means:** Federal disaster declarations, one row for each declared area of each disaster, from FEMA OpenFEMA, for declarations from 2024-09 to 2026-08.
- **Declared grain:** disaster_number, fips_state_code, fips_county_code, designated_area. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2023-01-09 to 2026-12-02, irregular snapshots (332 dates, median 2 days apart) (distinct values of `declaration_date`). Gaps: all dates: 2023-01-09, 2023-01-12, 2023-01-14, 2023-01-15, 2023-01-16, 2023-01-27, 2023-02-05, 2023-02-20, 2023-02-27, 2023-03-03, 2023-03-08, 2023-03-10, 2023-03-15, 2023-03-20, 2023-03-22, 2023-03-26, 2023-03-31, 2023-04-02, 2023-04-03, 2023-04-04 ....
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 6,839 rows, 934.1 KB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/geo_fema_declarations/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2023-01-09 (column `declaration_date`) |
| Last date | 2026-12-02 |
| Cadence | irregular snapshots (332 dates, median 2 days apart) (distinct values of `declaration_date`) |
| Gaps | all dates: 2023-01-09, 2023-01-12, 2023-01-14, 2023-01-15, 2023-01-16, 2023-01-27, 2023-02-05, 2023-02-20, 2023-02-27, 2023-03-03, 2023-03-08, 2023-03-10, 2023-03-15, 2023-03-20, 2023-03-22, 2023-03-26, 2023-03-31, 2023-04-02, 2023-04-03, 2023-04-04 ... |
| Size of the date range | 332 distinct dates; about 6,800 rows; NULL dates in 0 rows |
| Other date columns | `incident_begin_date` runs 2022-09-09 to 2026-11-20; `incident_end_date` runs 2022-09-16 to 2026-10-30 |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | aggregate query job 41a4f5ee-22c5-4067-bb7a-774b90ca1e0f |

## Lineage

BigQuery description: "OpenFEMA DisasterDeclarationsSummaries v2, declarationDate >= 2023-01-01 (pulled 2026-12-06; lastRefresh 2026-12-05); G4 uses declarationDate <= as_of only; GP G02"

- Upstream: [wmt-rev-cdi-prod.persona_labeling_scratch.cce_geo_fema_declarations_v1](cce_geo_fema_declarations_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `disaster_declaration_id` | STRING | The public identifier assigned by the Federal Emergency Management Agency to the disaster declaration. | not profiled | not profiled | — | nullable |
| `disaster_number` | INT64 | Disaster number | not profiled | not profiled | — | nullable |
| `state` | STRING | State | not profiled | not profiled | — | nullable |
| `declaration_type` | STRING | Declaration type | not profiled | not profiled | — | nullable |
| `declaration_date` | TIMESTAMP | Declaration date | not profiled | not profiled | — | nullable |
| `incident_type` | STRING | Incident type | not profiled | not profiled | — | nullable |
| `declaration_title` | STRING | Declaration title | not profiled | not profiled | — | nullable |
| `incident_begin_date` | TIMESTAMP | Incident begin date | not profiled | not profiled | — | nullable |
| `incident_end_date` | TIMESTAMP | Incident end date | not profiled | not profiled | — | nullable |
| `fips_state_code` | STRING | Fips state code | not profiled | not profiled | — | nullable |
| `fips_county_code` | STRING | Fips county code | not profiled | not profiled | — | nullable |
| `designated_area` | STRING | Designated area | not profiled | not profiled | — | nullable |
| `is_individuals_and_households_program_declared` | BOOL | Whether the declaration authorizes the Individuals and Households Program for the designated area. | not profiled | not profiled | — | nullable |
| `is_individual_assistance_program_declared` | BOOL | This indicates whether Individual Assistance was declared for the disaster. | not profiled | not profiled | — | nullable |
| `public_assistance_program_declared` | BOOL | This indicates whether a FEMA disaster declaration included the Public Assistance program. | not profiled | not profiled | — | nullable |
| `is_hazard_mitigation_program_declared` | BOOL | Indicates whether the hazard mitigation program was declared for the disaster. | not profiled | not profiled | — | nullable |
| `last_refresh` | TIMESTAMP | Last refresh | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false): a copy-only table; the runner never writes it and the migrated v1 table is not replaced.
- No builder is known. Nobody can say which OpenFEMA fields were kept or how the file was cut to the date range.
- The grain is a guess from the column names. A state-wide declaration uses county code `000`; the monthly G4 table reads it that way.
- The data is a one-time pull on 2026-12-06, after the 2026-08-31 cut, and `last_refresh` shows when OpenFEMA last changed each row. A declaration can be revised later; this copy is not.
- The old scratch table was loaded with an explicit expiry of 2027-05-31 00:00 UTC. Whether the migrated copy in campaign_raw kept it was not checked here (no table metadata was read). Project rules say none of our tables expires; check the copy's expiry before relying on it.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `disaster_declaration_id` | syn_disaster_dec_1 | syn_disaster_dec_2 | syn_disaster_dec_3 |
| `disaster_number` | SYN-DISA-1 | SYN-DISA-2 | SYN-DISA-3 |
| `state` | syn_state_1 | syn_state_2 | syn_state_3 |
| `declaration_type` | syn_declaration__1 | syn_declaration__2 | syn_declaration__3 |
| `declaration_date` | 2026-12-02 10:10:00 | 2026-11-23 10:11:00 | 2026-10-23 10:12:00 |
| `incident_type` | syn_incident_typ_1 | syn_incident_typ_2 | syn_incident_typ_3 |
| `declaration_title` | syn_declaration__1 | syn_declaration__2 | syn_declaration__3 |
| `incident_begin_date` | 2026-12-02 10:10:00 | 2026-11-23 10:11:00 | 2026-10-23 10:12:00 |
| `incident_end_date` | 2026-12-02 10:10:00 | 2026-11-23 10:11:00 | 2026-10-23 10:12:00 |
| `fips_state_code` | syn_fips_state_c_1 | syn_fips_state_c_2 | syn_fips_state_c_3 |
| `fips_county_code` | syn_fips_county__1 | syn_fips_county__2 | syn_fips_county__3 |
| `designated_area` | syn_designated_a_1 | syn_designated_a_2 | syn_designated_a_3 |
| `is_individuals_and_households_program_declared` | true | false | false |
| `is_individual_assistance_program_declared` | true | false | false |
| `public_assistance_program_declared` | true | false | false |
| `is_hazard_mitigation_program_declared` | true | false | false |
| `last_refresh` | 2026-12-02 10:10:00 | 2026-11-23 10:11:00 | 2026-10-23 10:12:00 |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
