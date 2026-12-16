# wmt-rev-cdi-prod.persona_labeling_campaign.cce_anchor_calendar_v2

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2024-01-01 to 2026-12-26, irregular snapshots (225 dates, median 5 days apart) (distinct values of `anchor_date`). Gaps: all dates: 2024-01-01, 2024-01-02, 2024-01-09, 2024-01-17, 2024-01-25, 2024-02-02, 2024-02-10, 2024-02-14, 2024-02-18, 2024-02-19, 2024-02-27, 2024-03-06, 2024-03-14, 2024-03-15, 2024-03-21, 2024-03-22, 2024-03-28, 2024-03-30, 2024-04-07, 2024-04-08 ....
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 225 rows, 27.0 KB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2024-01-01 (column `anchor_date`) |
| Last date | 2026-12-26 |
| Cadence | irregular snapshots (225 dates, median 5 days apart) (distinct values of `anchor_date`) |
| Gaps | all dates: 2024-01-01, 2024-01-02, 2024-01-09, 2024-01-17, 2024-01-25, 2024-02-02, 2024-02-10, 2024-02-14, 2024-02-18, 2024-02-19, 2024-02-27, 2024-03-06, 2024-03-14, 2024-03-15, 2024-03-21, 2024-03-22, 2024-03-28, 2024-03-30, 2024-04-07, 2024-04-08 ... |
| Size of the date range | 225 distinct dates; about 200 rows; NULL dates in 0 rows |
| Other date columns | none |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-12-12 |
| Last changed in BigQuery | 2026-12-12 |
| Evidence | aggregate query job f1d4a241-5ff4-4d1e-9a9c-d307ba677739 (run on the twin copy `wmt-rev-cdi-prod.persona_labeling_campaign.cce_anchor_calendar_v1`, same rows and columns) |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_features_level_1.sampling_days_v2](sampling_days_v2.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `anchor_date` | DATE | Anchor date | not profiled | not profiled | — | nullable |
| `anchor_year` | INT64 | Anchor year | not profiled | not profiled | — | nullable |
| `anchor_type` | STRING | Anchor type | not profiled | not profiled | — | nullable |
| `anchor_name` | STRING | Anchor name | not profiled | not profiled | — | nullable |
| `dow` | INT64 | This is the day of the week associated with the calendar anchor date. | not profiled | not profiled | — | nullable |
| `is_weekly_too` | INT64 | Is weekly too | not profiled | not profiled | — | nullable |
| `is_weekend` | INT64 | Is weekend | not profiled | not profiled | — | nullable |
| `is_payday` | INT64 | Is payday | not profiled | not profiled | — | nullable |
| `is_snap_day` | INT64 | Is snap day | not profiled | not profiled | — | nullable |
| `is_holiday_window` | INT64 | Is holiday window | not profiled | not profiled | — | nullable |
| `is_easter_window` | INT64 | Is easter window | not profiled | not profiled | — | nullable |
| `is_bts_window` | INT64 | Whether the calendar date falls within the back-to-school seasonal window. | not profiled | not profiled | — | nullable |
| `is_q4_ramp` | INT64 | Whether the calendar date falls within the ramp-up period for the fourth quarter. | not profiled | not profiled | — | nullable |
| `is_dec_rush` | INT64 | Whether the calendar date falls within the December shopping rush. | not profiled | not profiled | — | nullable |
| `sampling_prob` | FLOAT64 | This is the relative design weight assigned to the calendar anchor for sampling. | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `anchor_date` | 2026-12-26 | 2026-12-17 | 2026-11-16 |
| `anchor_year` | 1 | 3 | 0 |
| `anchor_type` | syn_anchor_type_1 | syn_anchor_type_2 | syn_anchor_type_3 |
| `anchor_name` | syn_anchor_name_1 | syn_anchor_name_2 | syn_anchor_name_3 |
| `dow` | 1 | 3 | 0 |
| `is_weekly_too` | 1 | 3 | 0 |
| `is_weekend` | 1 | 3 | 0 |
| `is_payday` | 1 | 3 | 0 |
| `is_snap_day` | 1 | 3 | 0 |
| `is_holiday_window` | 1 | 3 | 0 |
| `is_easter_window` | 1 | 3 | 0 |
| `is_bts_window` | 1 | 3 | 0 |
| `is_q4_ramp` | 1 | 3 | 0 |
| `is_dec_rush` | 1 | 3 | 0 |
| `sampling_prob` | 12.48 | 3.97 | 0.0 |

## Evidence

- TABLES: `773b42e7-d16d-4516-8f60-ab1ab2ac089d` (dataset metadata query).
- COLUMNS: `6803b089-5f44-4930-9fc0-9d16f6553e18` (dataset metadata query).
- COLUMN_FIELD_PATHS: `5c8cb28c-f1fd-4a5f-a393-5cb5db1cf073` (dataset metadata query).
- TABLE_OPTIONS: `2ead557b-3918-4f32-8cf4-59276b76599e` (dataset metadata query).
- PARTITIONS: `1fbce3ed-5d49-49c9-be88-5331e9283eb5` (dataset metadata query).
- VIEWS: `73ef7705-e502-461b-858d-0e2dd8c2d81a` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
