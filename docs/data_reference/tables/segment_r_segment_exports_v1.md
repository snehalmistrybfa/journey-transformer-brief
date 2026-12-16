# wmt-rev-cdi-prod.campaign_raw.segment_r_segment_exports_v1

- **Logical names:** `segment_r_segment_exports@1`
- **Layer/status:** raw / migrated_copy_only; BigQuery: **CLONE**.
- **What a row means:** One row for each Braze export event of a Segment R segment: where it went (`destination`), its status, the number of members at the time and the start, end and change times.
- **Declared grain:** segment_id, event_index. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** no date column to no date column, static table, written once (see Created date). Gaps: not applicable.
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 7,259 rows, 964.7 KB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/segment_r_segment_exports/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | no date column (column `none`) |
| Last date | no date column |
| Cadence | static table, written once (see Created date) |
| Gaps | not applicable |
| Size of the date range | none |
| Other date columns | none |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | table metadata |

## Lineage

BigQuery description: "Segment R segment definitions copied from the source."

- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.segmentr_segment_exports_v1](segmentr_segment_exports_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `segment_id` | STRING | Segment id | not profiled | not profiled | — | nullable |
| `event_index` | INT64 | Event index | not profiled | not profiled | — | nullable |
| `destination` | STRING | Destination | not profiled | not profiled | — | nullable |
| `status` | STRING | Status | not profiled | not profiled | — | nullable |
| `member_count` | INT64 | Member count | not profiled | not profiled | — | nullable |
| `created_timestamp` | STRING | Created timestamp | not profiled | not profiled | — | nullable |
| `last_modified_timestamp` | STRING | Last modified timestamp | not profiled | not profiled | — | nullable |
| `start_timestamp` | STRING | Start timestamp | not profiled | not profiled | — | nullable |
| `end_timestamp` | STRING | End timestamp | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated v1 table is not replaced.
- A one-time download with no snapshot date column.
- The time columns are text (`created_timestamp`, `last_modified_timestamp`, `start_timestamp`, `end_timestamp`), as in the old table.
- Old columns `created_ts`, `last_modified_ts`, `start_ts`, `end_ts` are the `_timestamp` names here.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `segment_id` | syn_segment_id_1 | syn_segment_id_2 | syn_segment_id_3 |
| `event_index` | 1 | 3 | 0 |
| `destination` | syn_destination_1 | syn_destination_2 | syn_destination_3 |
| `status` | syn_status_1 | syn_status_2 | syn_status_3 |
| `member_count` | 1 | 3 | 0 |
| `created_timestamp` | syn_created_time_1 | syn_created_time_2 | syn_created_time_3 |
| `last_modified_timestamp` | syn_last_modifie_1 | syn_last_modifie_2 | syn_last_modifie_3 |
| `start_timestamp` | syn_start_timest_1 | syn_start_timest_2 | syn_start_timest_3 |
| `end_timestamp` | syn_end_timestam_1 | syn_end_timestam_2 | syn_end_timestam_3 |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
