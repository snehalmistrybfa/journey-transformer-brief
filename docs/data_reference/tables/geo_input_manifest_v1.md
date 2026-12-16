# wmt-rev-cdi-prod.campaign_raw.geo_input_manifest_v1

- **Logical names:** `geo_input_manifest@1`
- **Layer/status:** raw / slice_versioned; BigQuery: **CLONE**.
- **What a row means:** One row for each geo source used by the area vector and the monthly market table: its reference period, when it was published and loaded, row count, latest date used, whether that date is on or before the as-of date, whether it is sensitive, and where it is used.
- **Declared grain:** source. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2026-12-07 to 2026-12-07, planned window in spec.yaml; not built in BigQuery. Gaps: unknown (not built).
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 17 rows, 3.0 KB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/geo_input_manifest/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2026-12-07 (column `none`) |
| Last date | 2026-12-07 |
| Cadence | planned window in spec.yaml; not built in BigQuery |
| Gaps | unknown (not built) |
| Size of the date range | none |
| Other date columns | none |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | spec.yaml window |

## Lineage

BigQuery description: "G02 input manifest: one row per geo source with reference period, publication / load dates, rows, max date used, as_of_ok (as_of 2026-08-31), sensitive flag. Built 2026-12-06."

- Upstream: [wmt-rev-cdi-prod.persona_labeling_scratch.cce_geo_input_manifest_v1](cce_geo_input_manifest_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `source` | STRING | Source | not profiled | not profiled | — | nullable |
| `reference_period` | STRING | Reference period | not profiled | not profiled | — | nullable |
| `publication_date` | STRING | Publication date | not profiled | not profiled | — | nullable |
| `load_date` | STRING | Load date | not profiled | not profiled | — | nullable |
| `rows` | INT64 | Rows | not profiled | not profiled | — | nullable |
| `max_date_used` | STRING | Max date used | not profiled | not profiled | — | nullable |
| `is_valid_as_of_date` | BOOL | This indicates whether the source or record is suitable under the applicable as-of-date check. | not profiled | not profiled | — | nullable |
| `sensitive` | BOOL | Sensitive | not profiled | not profiled | — | nullable |
| `used_in` | STRING | Used in | not profiled | not profiled | — | nullable |
| `note` | STRING | Note | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated v1 table is not replaced.
- NOT a v1 rebuild: no comparison with the migrated table has been run (that needs a snapshot of every input and real writes, which this step does not do). It must not fill the migrated v1 table; a status of verified_rebuild needs a parity record.
- The 17 rows are typed into the SQL, as in the old build: the source names, the reference periods, the row counts, the load dates and the latest dates were copied by hand on 2026-12-06 and 2026-12-07. They are not read from the tables, so they do not follow later changes. A rebuild gives back the same text.
- Only `is_valid_as_of_date` is computed: the latest date on or before the as-of date (`end_date`). It is empty for the 3 sources that are switched off.
- Build once (full_window_only): the key has no date.
- The old SQL set `expiration_timestamp = 2027-05-31` on the table. That option is left out here (project rule: our tables never expire), so a rebuild is a table without expiry.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `source` | syn_source_1 | syn_source_2 | syn_source_3 |
| `reference_period` | syn_reference_pe_1 | syn_reference_pe_2 | syn_reference_pe_3 |
| `publication_date` | syn_publication__1 | syn_publication__2 | syn_publication__3 |
| `load_date` | syn_load_date_1 | syn_load_date_2 | syn_load_date_3 |
| `rows` | 1 | 3 | 0 |
| `max_date_used` | syn_max_date_use_1 | syn_max_date_use_2 | syn_max_date_use_3 |
| `is_valid_as_of_date` | true | false | false |
| `sensitive` | true | false | false |
| `used_in` | syn_used_in_1 | syn_used_in_2 | syn_used_in_3 |
| `note` | syn_note_1 | syn_note_2 | syn_note_3 |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
