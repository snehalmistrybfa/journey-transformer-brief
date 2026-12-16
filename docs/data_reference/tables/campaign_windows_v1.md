# wmt-rev-cdi-prod.persona_labeling_campaign.campaign_windows_v1

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2025-12-01 to 2025-12-01, one date only (distinct values of `send_start`). Gaps: not applicable (one date).
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 1 rows, 48.0 B logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2025-12-01 (column `send_start`) |
| Last date | 2025-12-01 |
| Cadence | one date only (distinct values of `send_start`) |
| Gaps | not applicable (one date) |
| Size of the date range | 1 distinct dates; 1 rows; NULL dates in 0 rows |
| Other date columns | `send_end` runs 2026-05-15 to 2026-05-15; `last_full_window_send` runs 2026-05-08 to 2026-05-08 |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-11-17 |
| Last changed in BigQuery | 2026-11-17 |
| Evidence | aggregate query job d6ed8de5-369a-44f9-807c-54c57599e6c1 |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_raw.crm_program_windows_v1](crm_program_windows_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `send_start` | DATE | Send start | not profiled | not profiled | — | nullable |
| `send_end` | DATE | Send end | not profiled | not profiled | — | nullable |
| `response_days` | INT64 | window used for the flags | not profiled | not profiled | — | nullable |
| `last_full_window_send` | DATE | Last full window send | not profiled | not profiled | — | nullable |
| `label_asof_date` | DATE | Label as of date | not profiled | not profiled | — | nullable |
| `dup_load_days` | ARRAY<DATE> | Lists the dates on which campaign data was loaded more than once. | not profiled | not profiled | — | not null |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `send_start` | 2025-12-01 | 2025-12-01 | 2025-12-01 |
| `send_end` | 2025-12-01 | 2025-12-01 | 2025-12-01 |
| `response_days` | 1 | 3 | 0 |
| `last_full_window_send` | 2025-12-01 | 2025-12-01 | 2025-12-01 |
| `label_asof_date` | 2025-12-01 | 2025-12-01 | 2025-12-01 |
| `dup_load_days` | [] | [] | [] |

## Evidence

- TABLES: `773b42e7-d16d-4516-8f60-ab1ab2ac089d` (dataset metadata query).
- COLUMNS: `6803b089-5f44-4930-9fc0-9d16f6553e18` (dataset metadata query).
- COLUMN_FIELD_PATHS: `5c8cb28c-f1fd-4a5f-a393-5cb5db1cf073` (dataset metadata query).
- TABLE_OPTIONS: `2ead557b-3918-4f32-8cf4-59276b76599e` (dataset metadata query).
- PARTITIONS: `1fbce3ed-5d49-49c9-be88-5331e9283eb5` (dataset metadata query).
- VIEWS: `73ef7705-e502-461b-858d-0e2dd8c2d81a` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
