# wmt-rev-cdi-prod.campaign_raw.segment_r_segments_v1

- **Logical names:** `raw.segment_r_segments@1`, `segment_r_segments@1`
- **Layer/status:** raw / migrated_copy_only; BigQuery: **CLONE**.
- **What a row means:** One row for each Segment R segment (an audience rule): name, status, who made it and when, whether a Braze export of it completed, the date and channel read from its name, and the rule itself as JSON in `definition_json`.
- **Declared grain:** segment_id. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2025-11-19 to 2026-11-18, daily (distinct values of `created_date`). Gaps: days with no row: 54 gap(s): 2025-11-23 to 2025-11-23 missing; 2025-11-29 to 2025-11-30 missing; 2025-12-06 to 2025-12-07 missing; 2025-12-13 to 2025-12-14 missing; 2025-12-20 to 2025-12-21 missing; 2025-12-25 to 2026-01-04 missing; 2026-01-10 to 2026-01-11 missing; 2026-01-17 to 2026-01-18 missing; plus 46 more gaps (this is an event date in a small table, so a day with no row is normal, not missing data).
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 1,804 rows, 12.0 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/segment_r_segments/spec.yaml` (see sibling README and SQL)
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
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | aggregate query job 5b0f0c2b-cb73-4166-aed9-74eb754948d9 |

## Lineage

BigQuery description: "Segment R segment definitions copied from the source."

- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.segmentr_segments_v1](segmentr_segments_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_raw.segment_r_campaigns_v2](segment_r_campaigns_v2.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `segment_id` | STRING | Segment id | not profiled | not profiled | — | nullable |
| `segment_name` | STRING | Segment name | not profiled | not profiled | — | nullable |
| `status` | STRING | Status | not profiled | not profiled | — | nullable |
| `created_timestamp` | STRING | Created timestamp | not profiled | not profiled | — | nullable |
| `created_date` | DATE | Created date | not profiled | not profiled | — | nullable |
| `creator` | STRING | Creator | not profiled | not profiled | — | nullable |
| `updated_by` | STRING | Identifies the person or process that last updated the segment. | not profiled | not profiled | — | nullable |
| `tenant` | STRING | Tenant | not profiled | not profiled | — | nullable |
| `has_completed_export` | BOOL | Has completed export | not profiled | not profiled | — | nullable |
| `name_date` | DATE | Name date | not profiled | not profiled | — | nullable |
| `name_channel` | STRING | Name channel | not profiled | not profiled | — | nullable |
| `name_core` | STRING | Name core | not profiled | not profiled | — | nullable |
| `braze_export_max_count` | INT64 | Braze export max count | not profiled | not profiled | — | nullable |
| `braze_export_first_date` | DATE | Braze export first date | not profiled | not profiled | — | nullable |
| `completed_export_count` | INT64 | The number of exports completed for the segment. | not profiled | not profiled | — | nullable |
| `definition_json` | STRING | Definition json | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated v1 table is not replaced.
- The table is a one-time download and has no snapshot date column, so its facts are as of the download day, not as of each cut.
- Old columns `created_ts`, `updater`, `n_exports_completed` are `created_timestamp`, `updated_by`, `completed_export_count` here.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `segment_id` | syn_segment_id_1 | syn_segment_id_2 | syn_segment_id_3 |
| `segment_name` | syn_segment_name_1 | syn_segment_name_2 | syn_segment_name_3 |
| `status` | syn_status_1 | syn_status_2 | syn_status_3 |
| `created_timestamp` | syn_created_time_1 | syn_created_time_2 | syn_created_time_3 |
| `created_date` | 2026-11-18 | 2026-11-09 | 2026-10-09 |
| `creator` | syn_creator_1 | syn_creator_2 | syn_creator_3 |
| `updated_by` | syn_updated_by_1 | syn_updated_by_2 | syn_updated_by_3 |
| `tenant` | syn_tenant_1 | syn_tenant_2 | syn_tenant_3 |
| `has_completed_export` | true | false | false |
| `name_date` | 2026-11-18 | 2026-11-09 | 2026-10-09 |
| `name_channel` | syn_name_channel_1 | syn_name_channel_2 | syn_name_channel_3 |
| `name_core` | syn_name_core_1 | syn_name_core_2 | syn_name_core_3 |
| `braze_export_max_count` | 1 | 3 | 0 |
| `braze_export_first_date` | 2026-11-18 | 2026-11-09 | 2026-10-09 |
| `completed_export_count` | 1 | 3 | 0 |
| `definition_json` | syn_definition_j_1 | syn_definition_j_2 | syn_definition_j_3 |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
