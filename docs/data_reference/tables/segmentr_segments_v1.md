# wmt-rev-cdi-prod.persona_labeling_campaign.segmentr_segments_v1

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2025-11-19 to 2026-11-18, daily (distinct values of `created_date`). Gaps: days with no row: 54 gap(s): 2025-11-23 to 2025-11-23 missing; 2025-11-29 to 2025-11-30 missing; 2025-12-06 to 2025-12-07 missing; 2025-12-13 to 2025-12-14 missing; 2025-12-20 to 2025-12-21 missing; 2025-12-25 to 2026-01-04 missing; 2026-01-10 to 2026-01-11 missing; 2026-01-17 to 2026-01-18 missing; plus 46 more gaps (this is an event date in a small table, so a day with no row is normal, not missing data).
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 1,804 rows, 12.0 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2025-11-19 (column `created_date`) |
| Last date | 2026-11-18 |
| Cadence | daily (distinct values of `created_date`) |
| Gaps | days with no row: 54 gap(s): 2025-11-23 to 2025-11-23 missing; 2025-11-29 to 2025-11-30 missing; 2025-12-06 to 2025-12-07 missing; 2025-12-13 to 2025-12-14 missing; 2025-12-20 to 2025-12-21 missing; 2025-12-25 to 2026-01-04 missing; 2026-01-10 to 2026-01-11 missing; 2026-01-17 to 2026-01-18 missing; plus 46 more gaps (this is an event date in a small table, so a day with no row is normal, not missing data) |
| Size of the date range | 257 distinct dates; about 1,800 rows; NULL dates in 0 rows |
| Other date columns | `name_date` runs 2025-11-21 to 2026-11-24; `braze_export_first_date` runs 2025-11-20 to 2026-11-18 |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-11-19 |
| Last changed in BigQuery | 2026-11-19 |
| Evidence | aggregate query job 409a99e5-8ea3-40f4-b500-a8369db6f143 |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_raw.segment_r_segments_v1](segment_r_segments_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `segment_id` | STRING | Segment id | not profiled | not profiled | — | nullable |
| `segment_name` | STRING | Segment name | not profiled | not profiled | — | nullable |
| `status` | STRING | Status | not profiled | not profiled | — | nullable |
| `created_ts` | STRING | Created timestamp | not profiled | not profiled | — | nullable |
| `created_date` | DATE | Created date | not profiled | not profiled | — | nullable |
| `creator` | STRING | Creator | not profiled | not profiled | — | nullable |
| `updater` | STRING | Identifies the person or process that last updated the segment. | not profiled | not profiled | — | nullable |
| `tenant` | STRING | Tenant | not profiled | not profiled | — | nullable |
| `has_completed_export` | BOOL | Has completed export | not profiled | not profiled | — | nullable |
| `name_date` | DATE | Name date | not profiled | not profiled | — | nullable |
| `name_channel` | STRING | Name channel | not profiled | not profiled | — | nullable |
| `name_core` | STRING | Name core | not profiled | not profiled | — | nullable |
| `braze_export_max_count` | INT64 | Braze export max count | not profiled | not profiled | — | nullable |
| `braze_export_first_date` | DATE | Braze export first date | not profiled | not profiled | — | nullable |
| `n_exports_completed` | INT64 | The number of exports completed for the segment. | not profiled | not profiled | — | nullable |
| `definition_json` | STRING | Definition json | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `segment_id` | syn_segment_id_1 | syn_segment_id_2 | syn_segment_id_3 |
| `segment_name` | syn_segment_name_1 | syn_segment_name_2 | syn_segment_name_3 |
| `status` | syn_status_1 | syn_status_2 | syn_status_3 |
| `created_ts` | syn_created_ts_1 | syn_created_ts_2 | syn_created_ts_3 |
| `created_date` | 2026-11-18 | 2026-11-09 | 2026-10-09 |
| `creator` | syn_creator_1 | syn_creator_2 | syn_creator_3 |
| `updater` | syn_updater_1 | syn_updater_2 | syn_updater_3 |
| `tenant` | syn_tenant_1 | syn_tenant_2 | syn_tenant_3 |
| `has_completed_export` | true | false | false |
| `name_date` | 2026-11-18 | 2026-11-09 | 2026-10-09 |
| `name_channel` | syn_name_channel_1 | syn_name_channel_2 | syn_name_channel_3 |
| `name_core` | syn_name_core_1 | syn_name_core_2 | syn_name_core_3 |
| `braze_export_max_count` | 1 | 3 | 0 |
| `braze_export_first_date` | 2026-11-18 | 2026-11-09 | 2026-10-09 |
| `n_exports_completed` | 1 | 3 | 0 |
| `definition_json` | syn_definition_j_1 | syn_definition_j_2 | syn_definition_j_3 |

## Evidence

- TABLES: `773b42e7-d16d-4516-8f60-ab1ab2ac089d` (dataset metadata query).
- COLUMNS: `6803b089-5f44-4930-9fc0-9d16f6553e18` (dataset metadata query).
- COLUMN_FIELD_PATHS: `5c8cb28c-f1fd-4a5f-a393-5cb5db1cf073` (dataset metadata query).
- TABLE_OPTIONS: `2ead557b-3918-4f32-8cf4-59276b76599e` (dataset metadata query).
- PARTITIONS: `1fbce3ed-5d49-49c9-be88-5331e9283eb5` (dataset metadata query).
- VIEWS: `73ef7705-e502-461b-858d-0e2dd8c2d81a` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
