# wmt-rev-cdi-prod.persona_labeling_scratch.cce_geo_fema_declarations_v1

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2023-01-09 to 2026-12-02, irregular snapshots (332 dates, median 2 days apart) (distinct values of `declarationDate`). Gaps: all dates: 2023-01-09, 2023-01-12, 2023-01-14, 2023-01-15, 2023-01-16, 2023-01-27, 2023-02-05, 2023-02-20, 2023-02-27, 2023-03-03, 2023-03-08, 2023-03-10, 2023-03-15, 2023-03-20, 2023-03-22, 2023-03-26, 2023-03-31, 2023-04-02, 2023-04-03, 2023-04-04 ....
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 6,839 rows, 934.1 KB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2023-01-09 (column `declarationDate`) |
| Last date | 2026-12-02 |
| Cadence | irregular snapshots (332 dates, median 2 days apart) (distinct values of `declarationDate`) |
| Gaps | all dates: 2023-01-09, 2023-01-12, 2023-01-14, 2023-01-15, 2023-01-16, 2023-01-27, 2023-02-05, 2023-02-20, 2023-02-27, 2023-03-03, 2023-03-08, 2023-03-10, 2023-03-15, 2023-03-20, 2023-03-22, 2023-03-26, 2023-03-31, 2023-04-02, 2023-04-03, 2023-04-04 ... |
| Size of the date range | 332 distinct dates; about 6,800 rows; NULL dates in 0 rows |
| Other date columns | `incidentBeginDate` runs 2022-09-09 to 2026-11-20; `incidentEndDate` runs 2022-09-16 to 2026-10-30 |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-12-07 |
| Last changed in BigQuery | 2026-12-12 |
| Evidence | aggregate query job 558fa992-e2f0-421f-949b-741916eeebf7 |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_raw.geo_fema_declarations_v1](geo_fema_declarations_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `femaDeclarationString` | STRING | The public identifier assigned by the Federal Emergency Management Agency to the disaster declaration. | not profiled | not profiled | — | nullable |
| `disasterNumber` | INT64 | Disaster number | not profiled | not profiled | — | nullable |
| `state` | STRING | State | not profiled | not profiled | — | nullable |
| `declarationType` | STRING | Declaration type | not profiled | not profiled | — | nullable |
| `declarationDate` | TIMESTAMP | Declaration date | not profiled | not profiled | — | nullable |
| `incidentType` | STRING | Incident type | not profiled | not profiled | — | nullable |
| `declarationTitle` | STRING | Declaration title | not profiled | not profiled | — | nullable |
| `incidentBeginDate` | TIMESTAMP | Incident begin date | not profiled | not profiled | — | nullable |
| `incidentEndDate` | TIMESTAMP | Incident end date | not profiled | not profiled | — | nullable |
| `fipsStateCode` | STRING | Fips state code | not profiled | not profiled | — | nullable |
| `fipsCountyCode` | STRING | Fips county code | not profiled | not profiled | — | nullable |
| `designatedArea` | STRING | Designated area | not profiled | not profiled | — | nullable |
| `ihProgramDeclared` | BOOL | Whether the declaration authorizes the Individuals and Households Program for the designated area. | not profiled | not profiled | — | nullable |
| `iaProgramDeclared` | BOOL | This indicates whether Individual Assistance was declared for the disaster. | not profiled | not profiled | — | nullable |
| `paProgramDeclared` | BOOL | This indicates whether a FEMA disaster declaration included the Public Assistance program. | not profiled | not profiled | — | nullable |
| `hmProgramDeclared` | BOOL | Indicates whether the hazard mitigation program was declared for the disaster. | not profiled | not profiled | — | nullable |
| `lastRefresh` | TIMESTAMP | Last refresh | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `femaDeclarationString` | syn_femadeclarat_1 | syn_femadeclarat_2 | syn_femadeclarat_3 |
| `disasterNumber` | 1 | 3 | 0 |
| `state` | syn_state_1 | syn_state_2 | syn_state_3 |
| `declarationType` | syn_declarationt_1 | syn_declarationt_2 | syn_declarationt_3 |
| `declarationDate` | 2026-12-02 10:10:00 | 2026-11-23 10:11:00 | 2026-10-23 10:12:00 |
| `incidentType` | syn_incidenttype_1 | syn_incidenttype_2 | syn_incidenttype_3 |
| `declarationTitle` | syn_declarationt_1 | syn_declarationt_2 | syn_declarationt_3 |
| `incidentBeginDate` | 2026-12-02 10:10:00 | 2026-11-23 10:11:00 | 2026-10-23 10:12:00 |
| `incidentEndDate` | 2026-12-02 10:10:00 | 2026-11-23 10:11:00 | 2026-10-23 10:12:00 |
| `fipsStateCode` | syn_fipsstatecod_1 | syn_fipsstatecod_2 | syn_fipsstatecod_3 |
| `fipsCountyCode` | syn_fipscountyco_1 | syn_fipscountyco_2 | syn_fipscountyco_3 |
| `designatedArea` | syn_designatedar_1 | syn_designatedar_2 | syn_designatedar_3 |
| `ihProgramDeclared` | true | false | false |
| `iaProgramDeclared` | true | false | false |
| `paProgramDeclared` | true | false | false |
| `hmProgramDeclared` | true | false | false |
| `lastRefresh` | 2026-12-02 10:10:00 | 2026-11-23 10:11:00 | 2026-10-23 10:12:00 |

## Evidence

- TABLES: `53c20673-5f52-4102-be31-dfa9978fb3ab` (dataset metadata query).
- COLUMNS: `ab39b48f-ec9b-4ddc-934e-d32be7f163fc` (dataset metadata query).
- COLUMN_FIELD_PATHS: `b0f5b017-5b37-4dab-9cf8-35f60c13d479` (dataset metadata query).
- TABLE_OPTIONS: `ea3f37c6-3f9a-4ab3-92a5-3684662d06ce` (dataset metadata query).
- PARTITIONS: `2fcf07ef-538b-48b8-80e6-dd1c1485e50c` (dataset metadata query).
- VIEWS: `58bea679-7087-4bf1-97bb-b2b8f777ed73` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
