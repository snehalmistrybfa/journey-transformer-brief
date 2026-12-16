# wmt-rev-cdi-prod.campaign_features_level_1.sampling_days_v4

- **Logical names:** `features.level_1.sampling_days@4`, `sampling_days@4`
- **Layer/status:** features.level_1 / slice_versioned; BigQuery: **Not listed in current metadata**.
- **What a row means:** Planned, not built: list the days used to sample customer-day rows for each cut.
- **Declared grain:** cut_id, anchor_date. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** not built in BigQuery yet to not built in BigQuery yet, not built. Gaps: not applicable.
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** not in BigQuery yet (checked in `__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, 2026-12-16).
- **Spec:** `tables/features/level_1/sampling_days_v4/spec.yaml` (see sibling README and SQL)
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
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | not in BigQuery yet |
| Last changed in BigQuery | not in BigQuery yet |
| Evidence | `__TABLES__` and INFORMATION_SCHEMA.COLUMNS show no such table (2026-12-16) |

## Lineage


## Columns

Schema source: columns of the migrated copy `campaign_features_level_1.sampling_days_v3` in BigQuery (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410); this version is not in BigQuery yet. Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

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

- Blocked: version 4 has no rule. configs/cuts.yaml names it, but no code writes it and nothing says how it differs from version 3.
- Versions 1 to 3 are copy-only tables made by the Python generator; version 3 is the one the sampler reads.
- The Deals dates for 2027 are not in the generator (`DEALS_START` stops at 2026); a new year falls back to stand-in dates.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `anchor_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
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
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
