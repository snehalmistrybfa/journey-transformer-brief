# wmt-rev-cdi-prod.campaign_features_level_1.department_super_department_map_v1

- **Logical names:** `department_super_department_map@1`
- **Layer/status:** features.level_1 / migrated_copy_only; BigQuery: **Not listed in current metadata**.
- **What a row means:** For each department, the super department it most often belongs to, counted in the item-profile pool rows before a cut.
- **Declared grain:** merchandise_hierarchy_department_id. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** not built in BigQuery yet to not built in BigQuery yet, not built. Gaps: not applicable.
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** not in BigQuery yet (checked in `__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, 2026-12-16).
- **Spec:** `tables/features/level_1/department_super_department_map_v1/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | not built in BigQuery yet (column `none`) |
| Last date | not built in BigQuery yet |
| Cadence | not built |
| Gaps | not applicable |
| Size of the date range | none |
| Other date columns | none |
| Known lag | 1 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | not in BigQuery yet |
| Last changed in BigQuery | not in BigQuery yet |
| Evidence | `__TABLES__` and INFORMATION_SCHEMA.COLUMNS show no such table (2026-12-16) |

## Lineage


## Columns

Schema source: columns of the migrated copy `campaign_features_level_1.department_super_department_map_v0` in BigQuery (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410); this version is not in BigQuery yet. Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `row_count` | INT64 | This is the number of rows in the relevant table or grouped result. | not profiled | not profiled | — | nullable |
| `merchandise_hierarchy_department_id` | INT64 | The source product hierarchy department identifier used to look up its most common super-department in the pool. | not profiled | not profiled | — | nullable |
| `super_department` | STRING | Super department | not profiled | not profiled | — | nullable |
| `cut_date` | DATE | Cut date | not profiled | not profiled | — | nullable, partition column |

## Quirks and traps

- Switched off (enabled: false): a copy-only table; the runner never writes it and the migrated table is not replaced.
- Two cut slices (2026-05-31 and 2026-08-31) were merged into one migrated table and the old tables had no column that tells the cuts apart, so the department id alone is not a unique key in it. Not checked in the migrated table.
- The old query wrote `max_visit_date <= cut - 1 day` with the cut written in the file, so a new cut needs a new generated file.
- The input is the scratch pool table `cce_h05_x13s_v1` (not in the names file); no known date, so a change in it changes the map for an old cut.
- The old tables carried a table expiry of 2027-05-31. The migrated table keeps whatever expiry it has; this folder does not change it.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `row_count` | 1 | 3 | 0 |
| `merchandise_hierarchy_department_id` | 1 | 3 | 0 |
| `super_department` | syn_super_depart_1 | syn_super_depart_2 | syn_super_depart_3 |
| `cut_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |

## Evidence

- TABLES: `4c9d50ad-e164-4cfb-842f-e001439ffab7` (dataset metadata query).
- COLUMNS: `3b09b2ef-a05f-43d7-ab5d-121ad657bf6f` (dataset metadata query).
- COLUMN_FIELD_PATHS: `7f93efb6-97db-4c65-9cad-bdc3ed80ee36` (dataset metadata query).
- TABLE_OPTIONS: `776804fe-79ec-42c8-95a4-8ac5c3a0f002` (dataset metadata query).
- PARTITIONS: `d9656a29-137a-4f55-a6ee-d3a45d05e13c` (dataset metadata query).
- VIEWS: `cb209182-63b2-4c23-bae2-b76d783fca57` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
