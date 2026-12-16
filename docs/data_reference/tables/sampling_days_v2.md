# wmt-rev-cdi-prod.campaign_features_level_1.sampling_days_v2

- **Logical names:** `sampling_days@2`
- **Layer/status:** features.level_1 / migrated_copy_only; BigQuery: **CLONE**.
- **What a row means:** The days on which customers are sampled for training rows: one row per sampling day with the kind of day (a weekly day or a seasonal day), calendar flags and the relative weight of the day.
- **Declared grain:** anchor_date. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2024-01-01 to 2026-12-26, irregular snapshots (225 dates, median 5 days apart) (distinct values of `anchor_date`). Gaps: all dates: 2024-01-01, 2024-01-02, 2024-01-09, 2024-01-17, 2024-01-25, 2024-02-02, 2024-02-10, 2024-02-14, 2024-02-18, 2024-02-19, 2024-02-27, 2024-03-06, 2024-03-14, 2024-03-15, 2024-03-21, 2024-03-22, 2024-03-28, 2024-03-30, 2024-04-07, 2024-04-08 ....
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 225 rows, 27.0 KB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/features/level_1/sampling_days_v2/spec.yaml` (see sibling README and SQL)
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
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | aggregate query job f1d4a241-5ff4-4d1e-9a9c-d307ba677739 (run on the twin copy `wmt-rev-cdi-prod.persona_labeling_campaign.cce_anchor_calendar_v1`, same rows and columns) |

## Lineage

BigQuery description: "plan v3 3.0b anchor calendar: 52 weekly + 24 seasonal anchors per year (72-75 unique dates after dedupe), sampling_prob = relative design weight (weekly 1.0, seasonal 1.5); code features/spines/anchor_calendar.py"

- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.cce_anchor_calendar_v2](cce_anchor_calendar_v2.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `anchor_date` | DATE | Anchor date | not profiled | not profiled | — | nullable |
| `anchor_year` | INT64 | Anchor year | not profiled | not profiled | — | nullable |
| `anchor_type` | STRING | Anchor type | not profiled | not profiled | — | nullable |
| `anchor_name` | STRING | Anchor name | not profiled | not profiled | — | nullable |
| `day_of_week` | INT64 | This is the day of the week associated with the calendar anchor date. | not profiled | not profiled | — | nullable |
| `is_weekly_too` | INT64 | Is weekly too | not profiled | not profiled | — | nullable |
| `is_weekend` | INT64 | Is weekend | not profiled | not profiled | — | nullable |
| `is_payday` | INT64 | Is payday | not profiled | not profiled | — | nullable |
| `is_snap_day` | INT64 | Is snap day | not profiled | not profiled | — | nullable |
| `is_holiday_window` | INT64 | Is holiday window | not profiled | not profiled | — | nullable |
| `is_easter_window` | INT64 | Is easter window | not profiled | not profiled | — | nullable |
| `is_back_to_school_window` | INT64 | Whether the calendar date falls within the back-to-school seasonal window. | not profiled | not profiled | — | nullable |
| `is_fourth_quarter_ramp` | INT64 | Whether the calendar date falls within the ramp-up period for the fourth quarter. | not profiled | not profiled | — | nullable |
| `is_december_rush` | INT64 | Whether the calendar date falls within the December shopping rush. | not profiled | not profiled | — | nullable |
| `sampling_probability` | FLOAT64 | This is the relative design weight assigned to the calendar anchor for sampling. | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false): a copy-only table; the runner never writes it and the migrated table is not replaced.
- The generator is not in this repository. It lives in the worktree `v3_labels_3_0c_anchor` (the inventory notes that such a worktree may not be on a merged branch).
- The inventory text of the old table says '23 seasonal anchors' but the generator and the build report say 24; the report's 75 rows per year agrees with 24.
- Each version is a separate frozen copy; versions 1 and 2 hold stand-in Deals dates for the years before they were confirmed.
- The row count and year range come from the build reports, not from a count on the migrated table.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `anchor_date` | 2026-12-26 | 2026-12-17 | 2026-11-16 |
| `anchor_year` | 1 | 3 | 0 |
| `anchor_type` | syn_anchor_type_1 | syn_anchor_type_2 | syn_anchor_type_3 |
| `anchor_name` | syn_anchor_name_1 | syn_anchor_name_2 | syn_anchor_name_3 |
| `day_of_week` | 1 | 3 | 0 |
| `is_weekly_too` | 1 | 3 | 0 |
| `is_weekend` | 1 | 3 | 0 |
| `is_payday` | 1 | 3 | 0 |
| `is_snap_day` | 1 | 3 | 0 |
| `is_holiday_window` | 1 | 3 | 0 |
| `is_easter_window` | 1 | 3 | 0 |
| `is_back_to_school_window` | 1 | 3 | 0 |
| `is_fourth_quarter_ramp` | 1 | 3 | 0 |
| `is_december_rush` | 1 | 3 | 0 |
| `sampling_probability` | 12.48 | 3.97 | 0.0 |

## Evidence

- TABLES: `4c9d50ad-e164-4cfb-842f-e001439ffab7` (dataset metadata query).
- COLUMNS: `3b09b2ef-a05f-43d7-ab5d-121ad657bf6f` (dataset metadata query).
- COLUMN_FIELD_PATHS: `7f93efb6-97db-4c65-9cad-bdc3ed80ee36` (dataset metadata query).
- TABLE_OPTIONS: `776804fe-79ec-42c8-95a4-8ac5c3a0f002` (dataset metadata query).
- PARTITIONS: `d9656a29-137a-4f55-a6ee-d3a45d05e13c` (dataset metadata query).
- VIEWS: `cb209182-63b2-4c23-bae2-b76d783fca57` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
