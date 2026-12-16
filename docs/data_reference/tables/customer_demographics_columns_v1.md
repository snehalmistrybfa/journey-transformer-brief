# wmt-rev-cdi-prod.campaign_features_level_1.customer_demographics_columns_v1

- **Logical names:** `customer_demographics_columns@1`
- **Layer/status:** features.level_1 / slice_versioned; BigQuery: **CLONE**.
- **What a row means:** One row for each column of `customer_demographics`: where the column comes from (`source`), its kind (`class`: key, flag, level, continuous, qa or meta), whether it is sensitive, its as-of status and a note.
- **Declared grain:** column_name. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2026-12-07 to 2026-12-07, planned window in spec.yaml; not built in BigQuery. Gaps: unknown (not built).
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 26 rows, 2.5 KB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/features/level_1/customer_demographics_columns/spec.yaml` (see sibling README and SQL)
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
| known_from | input `legacy.cce_f37_demog_columns_v1` known from 2026-08-31 |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | spec.yaml window |

## Lineage

BigQuery description: "F37b column manifest for cce_f37_demog_v1; GP"

- Spec input `legacy.cce_f37_demog_columns_v1`. Lookback 0 days; known_from 2026-08-31.
- Upstream: [wmt-rev-cdi-prod.persona_labeling_scratch.cce_f37_demog_columns_v1](cce_f37_demog_columns_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `column_name` | STRING | Column name | not profiled | not profiled | — | nullable |
| `class` | STRING | Class | not profiled | not profiled | — | nullable |
| `source` | STRING | Source | not profiled | not profiled | — | nullable |
| `sensitive` | BOOL | Sensitive | not profiled | not profiled | — | nullable |
| `as_of_status` | STRING | As of status | not profiled | not profiled | — | nullable |
| `note` | STRING | Note | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false): the runner does not know the old input table name yet (tables/TODO.md); the migrated v1 table is not replaced.
- No customer rows: it is a record of the columns of `features.level_1.customer_demographics@1`.
- The `column_name` values are the OLD column names (cust_uniq_id, has_demog, age_asof, ...), copied as written. The renamed columns of the demographics table are listed in its README. A later version should carry the new names.
- The old scratch table was created with an explicit expiry of 2027-05-31 00:00 UTC. Whether the migrated copy kept it was not checked (no table metadata was read). Project rules say none of our tables expires.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `column_name` | syn_column_name_1 | syn_column_name_2 | syn_column_name_3 |
| `class` | syn_class_1 | syn_class_2 | syn_class_3 |
| `source` | syn_source_1 | syn_source_2 | syn_source_3 |
| `sensitive` | true | false | false |
| `as_of_status` | syn_as_of_status_1 | syn_as_of_status_2 | syn_as_of_status_3 |
| `note` | syn_note_1 | syn_note_2 | syn_note_3 |

## Evidence

- TABLES: `4c9d50ad-e164-4cfb-842f-e001439ffab7` (dataset metadata query).
- COLUMNS: `3b09b2ef-a05f-43d7-ab5d-121ad657bf6f` (dataset metadata query).
- COLUMN_FIELD_PATHS: `7f93efb6-97db-4c65-9cad-bdc3ed80ee36` (dataset metadata query).
- TABLE_OPTIONS: `776804fe-79ec-42c8-95a4-8ac5c3a0f002` (dataset metadata query).
- PARTITIONS: `d9656a29-137a-4f55-a6ee-d3a45d05e13c` (dataset metadata query).
- VIEWS: `cb209182-63b2-4c23-bae2-b76d783fca57` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
