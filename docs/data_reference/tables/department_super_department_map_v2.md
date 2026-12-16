# wmt-rev-cdi-prod.campaign_features_level_1.department_super_department_map_v2

- **Logical names:** `department_super_department_map@2`, `features.level_1.department_super_department_map@2`
- **Layer/status:** features.level_1 / slice_versioned; BigQuery: **Not listed in current metadata**.
- **What a row means:** For each department, the super department it most often belongs to, counted in the item-profile pool rows before a cut.
- **Declared grain:** cut_id, merchandise_hierarchy_department_id. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2026-08-30 to 2026-08-30, planned window in spec.yaml; not built in BigQuery. Gaps: unknown (not built).
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** not in BigQuery yet (checked in `__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, 2026-12-16).
- **Spec:** `tables/features/level_1/department_super_department_map_v2/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2026-08-30 (column `none`) |
| Last date | 2026-08-30 |
| Cadence | planned window in spec.yaml; not built in BigQuery |
| Gaps | unknown (not built) |
| Size of the date range | none |
| Other date columns | none |
| Known lag | 1 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | not in BigQuery yet |
| Last changed in BigQuery | not in BigQuery yet |
| Evidence | spec.yaml window |

## Lineage

- Spec input `legacy.cce_h05_x13s_v1`. Lookback 0 days; known_from not set.
- Upstream: [wmt-rev-cdi-prod.persona_labeling_scratch.cce_h05_x13s_v1](cce_h05_x13s_v1.md).

## Columns

Schema source: final SELECT of `tables/features/level_1/department_super_department_map_v2/build.sql` (table not in BigQuery yet; types guessed from the same column name elsewhere, else from the name). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `cut_id` | STRING | From the name: cut id. | not profiled | not profiled | — | nullable |
| `merchandise_hierarchy_department_id` | INT64 | Department identifier assigned to the item in the source merchandise hierarchy. | not profiled | not profiled | — | nullable |
| `super_department` | STRING | Super department | not profiled | not profiled | — | nullable |
| `row_count` | INT64 | This is the number of rows in the relevant table or grouped result. | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated table is not replaced.
- A NEW table, not a rebuild of version 1: the old build read the pool rows of buckets 120-159, this slice reads buckets 0-9 only, adds the `cut_id` column and a new key. The most common super department of a department can differ between the two samples. Version 1 (the migrated table) is kept as a copy in `department_super_department_map_v1`. No copy and no old builder of this version exist; its first real run is the only copy.
- The end date is the day before the cut: the old query wrote `max_visit_date <= cut - 1 day` with the cut written in the file. Here the end date of the fill gives it, and `cut_id` is the end date plus one day (for example `cut_2026_08_31`). A fill with another end date makes another cut.
- The old tables had no column that tells the two cuts apart. `cut_id` is added here because the grain needs it (this is part of why this is version 2).
- The input has no new name: `cce_h05_x13s_v1` is a scratch table and is not in the names file, so the build reads it under its old name and column names (`ofh_dept_id`, `super_dept`, `bucket`, `max_visit_date`).
- The old tables carried a table expiry of 2027-05-31. It is left out here (project rule: our tables never expire).
- Build once per cut (full_window_only): the key has no date, so a date range fill is refused.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `cut_id` | c0831 | c0831 | c0531 |
| `merchandise_hierarchy_department_id` | 1 | 3 | 0 |
| `super_department` | syn_super_depart_1 | syn_super_depart_2 | syn_super_depart_3 |
| `row_count` | 1 | 3 | 0 |

## Evidence

- TABLES: `4c9d50ad-e164-4cfb-842f-e001439ffab7` (dataset metadata query).
- COLUMNS: `3b09b2ef-a05f-43d7-ab5d-121ad657bf6f` (dataset metadata query).
- COLUMN_FIELD_PATHS: `7f93efb6-97db-4c65-9cad-bdc3ed80ee36` (dataset metadata query).
- TABLE_OPTIONS: `776804fe-79ec-42c8-95a4-8ac5c3a0f002` (dataset metadata query).
- PARTITIONS: `d9656a29-137a-4f55-a6ee-d3a45d05e13c` (dataset metadata query).
- VIEWS: `cb209182-63b2-4c23-bae2-b76d783fca57` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
