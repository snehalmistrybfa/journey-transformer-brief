# wmt-rev-cdi-prod.campaign_features_level_2.customer_journey_calendar_season_v1

- **Logical names:** `customer_journey_calendar_season@1`, `features.level_2.customer_journey_calendar_season@1`
- **Layer/status:** features.level_2 / slice_versioned; BigQuery: **Not listed in current metadata**.
- **What a row means:** For each customer and finished calendar month: calendar facts fixed by rule (days to and since each of 15 holidays counted from the cutoff day, month, quarter, weekend days, season position) and the customer's own time habits in the month (weekend and weekday shares of trips). Payday, SNAP, Deals events, Super Bowl, store hours and seasonal scope indices have no pinned source and are no_data. Journey family 6g.
- **Declared grain:** customer_id, as_of_date, window_end, window_days, window_kind. This is not a uniqueness test.
- **Partition / cluster:** as_of_date (spec) / customer_bucket, customer_id (spec).
- **Coverage:** not built in BigQuery yet to not built in BigQuery yet, not built. Gaps: not applicable.
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** not in BigQuery yet (checked in `__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, 2026-12-16).
- **Spec:** `tables/features/level_2/customer_journey/calendar_season/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | not built in BigQuery yet (column `as_of_date`) |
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

- Spec input `raw.purchase_lines_health_free@1`. Lookback 31 days; known_from not set.
- Upstream: [wmt-rev-cdi-prod.campaign_raw.purchase_lines_health_free_v1](purchase_lines_health_free_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_features_level_2.customer_journey_monthly_matrix_v1](customer_journey_monthly_matrix_v1.md).

## Columns

Schema source: final SELECT of `tables/features/level_2/customer_journey/calendar_season/build.sql` (table not in BigQuery yet; types guessed from the same column name elsewhere, else from the name). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable |
| `customer_bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable |
| `as_of_date` | DATE | From the name: as of date. | not profiled | not profiled | — | nullable |
| `window_end` | DATE | last day of the window read; the month end or the send-log end | not profiled | not profiled | — | nullable |
| `window_days` | INT64 | From the name: window days. | not profiled | not profiled | — | nullable |
| `window_kind` | STRING | From the name: window kind. | not profiled | not profiled | — | nullable |
| `coverage_status` | STRING | From the name: coverage status. | not profiled | not profiled | — | nullable |
| `coverage_reason` | STRING | From the name: coverage reason. | not profiled | not profiled | — | nullable |
| `covered_days` | INT64 | From the name: covered days. | not profiled | not profiled | — | nullable |
| `max_input_known_date` | DATE | From the name: max input known date. | not profiled | not profiled | — | nullable |
| `calendar_rules_version` | INT64 | From the name: calendar rules version. | not profiled | not profiled | — | nullable |
| `window_month` | DATE | first day of the calendar month | not profiled | not profiled | — | nullable |
| `window_quarter` | INT64 | From the name: window quarter. | not profiled | not profiled | — | nullable |
| `window_weekend_days` | INT64 | From the name: window weekend days. | not profiled | not profiled | — | nullable |
| `window_holiday_count` | INT64 | From the name: window holiday count. | not profiled | not profiled | — | nullable |
| `cutoff_weekday` | INT64 | From the name: cutoff weekday. | not profiled | not profiled | — | nullable |
| `cutoff_year_position_sin` | FLOAT64 | From the name: cutoff year position sin. | not profiled | not profiled | — | nullable |
| `cutoff_year_position_cos` | FLOAT64 | From the name: cutoff year position cos. | not profiled | not profiled | — | nullable |
| `cutoff_in_back_to_school_window` | BOOL | From the name: cutoff in back to school window. | not profiled | not profiled | — | nullable |
| `days_to_new_years_day` | INT64 | From the name: days to new years day. | not profiled | not profiled | — | nullable |
| `days_since_new_years_day` | INT64 | From the name: days since new years day. | not profiled | not profiled | — | nullable |
| `days_to_valentines_day` | INT64 | From the name: days to valentines day. | not profiled | not profiled | — | nullable |
| `days_since_valentines_day` | INT64 | From the name: days since valentines day. | not profiled | not profiled | — | nullable |
| `days_to_easter` | INT64 | From the name: days to easter. | not profiled | not profiled | — | nullable |
| `days_since_easter` | INT64 | From the name: days since easter. | not profiled | not profiled | — | nullable |
| `days_to_mothers_day` | INT64 | From the name: days to mothers day. | not profiled | not profiled | — | nullable |
| `days_since_mothers_day` | INT64 | From the name: days since mothers day. | not profiled | not profiled | — | nullable |
| `days_to_memorial_day` | INT64 | From the name: days to memorial day. | not profiled | not profiled | — | nullable |
| `days_since_memorial_day` | INT64 | From the name: days since memorial day. | not profiled | not profiled | — | nullable |
| `days_to_fathers_day` | INT64 | From the name: days to fathers day. | not profiled | not profiled | — | nullable |
| `days_since_fathers_day` | INT64 | From the name: days since fathers day. | not profiled | not profiled | — | nullable |
| `days_to_july_4` | INT64 | From the name: days to july 4. | not profiled | not profiled | — | nullable |
| `days_since_july_4` | INT64 | From the name: days since july 4. | not profiled | not profiled | — | nullable |
| `days_to_labor_day` | INT64 | From the name: days to labor day. | not profiled | not profiled | — | nullable |
| `days_since_labor_day` | INT64 | From the name: days since labor day. | not profiled | not profiled | — | nullable |
| `days_to_halloween` | INT64 | From the name: days to halloween. | not profiled | not profiled | — | nullable |
| `days_since_halloween` | INT64 | From the name: days since halloween. | not profiled | not profiled | — | nullable |
| `days_to_thanksgiving` | INT64 | From the name: days to thanksgiving. | not profiled | not profiled | — | nullable |
| `days_since_thanksgiving` | INT64 | From the name: days since thanksgiving. | not profiled | not profiled | — | nullable |
| `days_to_black_friday` | INT64 | From the name: days to black friday. | not profiled | not profiled | — | nullable |
| `days_since_black_friday` | INT64 | From the name: days since black friday. | not profiled | not profiled | — | nullable |
| `days_to_cyber_monday` | INT64 | From the name: days to cyber monday. | not profiled | not profiled | — | nullable |
| `days_since_cyber_monday` | INT64 | From the name: days since cyber monday. | not profiled | not profiled | — | nullable |
| `days_to_christmas_eve` | INT64 | From the name: days to christmas eve. | not profiled | not profiled | — | nullable |
| `days_since_christmas_eve` | INT64 | From the name: days since christmas eve. | not profiled | not profiled | — | nullable |
| `days_to_christmas_day` | INT64 | From the name: days to christmas day. | not profiled | not profiled | — | nullable |
| `days_since_christmas_day` | INT64 | From the name: days since christmas day. | not profiled | not profiled | — | nullable |
| `days_to_new_years_eve` | INT64 | From the name: days to new years eve. | not profiled | not profiled | — | nullable |
| `days_since_new_years_eve` | INT64 | From the name: days since new years eve. | not profiled | not profiled | — | nullable |
| `days_to_next_holiday` | INT64 | From the name: days to next holiday. | not profiled | not profiled | — | nullable |
| `next_holiday_id` | STRING | From the name: next holiday id. | not profiled | not profiled | — | nullable |
| `days_since_last_holiday` | INT64 | From the name: days since last holiday. | not profiled | not profiled | — | nullable |
| `last_holiday_id` | STRING | From the name: last holiday id. | not profiled | not profiled | — | nullable |
| `days_to_next_major_holiday` | INT64 | From the name: days to next major holiday. | not profiled | not profiled | — | nullable |
| `next_major_holiday_id` | STRING | From the name: next major holiday id. | not profiled | not profiled | — | nullable |
| `cutoff_in_holiday_window` | BOOL | From the name: cutoff in holiday window. | not profiled | not profiled | — | nullable |
| `habit_active_days` | INT64 | From the name: habit active days. | not profiled | not profiled | — | nullable |
| `habit_trips` | INT64 | From the name: habit trips. | not profiled | not profiled | — | nullable |
| `habit_weekend_trip_share` | FLOAT64 | From the name: habit weekend trip share. | not profiled | not profiled | — | nullable |
| `habit_weekend_spend_share` | FLOAT64 | From the name: habit weekend spend share. | not profiled | not profiled | — | nullable |
| `habit_trip_share_monday` | FLOAT64 | From the name: habit trip share monday. | not profiled | not profiled | — | nullable |
| `habit_trip_share_tuesday` | FLOAT64 | From the name: habit trip share tuesday. | not profiled | not profiled | — | nullable |
| `habit_trip_share_wednesday` | FLOAT64 | From the name: habit trip share wednesday. | not profiled | not profiled | — | nullable |
| `habit_trip_share_thursday` | FLOAT64 | From the name: habit trip share thursday. | not profiled | not profiled | — | nullable |
| `habit_trip_share_friday` | FLOAT64 | From the name: habit trip share friday. | not profiled | not profiled | — | nullable |
| `habit_trip_share_saturday` | FLOAT64 | From the name: habit trip share saturday. | not profiled | not profiled | — | nullable |
| `habit_trip_share_sunday` | FLOAT64 | From the name: habit trip share sunday. | not profiled | not profiled | — | nullable |
| `days_to_payday` | INT64 | From the name: days to payday. | not profiled | not profiled | — | nullable |
| `is_payday_week` | BOOL | From the name: is payday week. | not profiled | not profiled | — | nullable |
| `cutoff_in_snap_window` | BOOL | From the name: cutoff in snap window. | not profiled | not profiled | — | nullable |
| `habit_snap_window_trip_share` | FLOAT64 | From the name: habit snap window trip share. | not profiled | not profiled | — | nullable |
| `snap_window_x_ebt_share` | FLOAT64 | From the name: snap window x ebt share. | not profiled | not profiled | — | nullable |
| `days_to_next_deals_event` | INT64 | From the name: days to next deals event. | not profiled | not profiled | — | nullable |
| `cutoff_in_deals_event` | BOOL | From the name: cutoff in deals event. | not profiled | not profiled | — | nullable |
| `days_to_super_bowl` | INT64 | From the name: days to super bowl. | not profiled | not profiled | — | nullable |
| `habit_store_hours_trip_share` | FLOAT64 | From the name: habit store hours trip share. | not profiled | not profiled | — | nullable |
| `seasonal_scope_index` | FLOAT64 | From the name: seasonal scope index. | not profiled | not profiled | — | nullable |
| `unbound_calendar_status` | STRING | From the name: unbound calendar status. | not profiled | not profiled | — | nullable |
| `unbound_calendar_note` | STRING | From the name: unbound calendar note. | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false): test builds only (`--test`) until the coordinator approves the journey backfill (journey vectors wave 1, 2026-12-15).
- The calendar rule facts are the same for every customer of a month: they are repeated on each row so the monthly matrix needs no second source. They come from fixed rules known in advance (calendar_rules_version 1), not from a published calendar: 15 holidays (New Year's Day, Valentine's Day, Easter by the Gregorian computus, Mother's Day, Memorial Day, Father's Day, July 4, Labor Day, Halloween, Thanksgiving, Black Friday, Cyber Monday, Christmas Eve, Christmas Day, New Year's Eve) and a Back to School window from 20 July to 5 September.
- No_data (NULL, never 0) on 2026-12-15: days to payday and payday week, the SNAP window and its customer share and its EBT interaction (SNAP and payday calendars are unbound, the tender family is a peer stage), days to the next Walmart Deals event and the Deals event flag (the published Deals calendar is unbound), days to the Super Bowl (moves, no rule), store-hour shares (no documented store hours), and the seasonal scope index (no pinned pool baseline, and the advertised scope is known only at send time).
- One row per customer with at least one qualifying purchase in the month. A customer with none has no row here (the monthly matrix adds such customers from its own key list), and a month with no source rows (after 2026-08-31) has no row at all, so its calendar facts must come from the matrix.
- Habits count qualifying lines (not a return, amount above 0) of the health-free arm by the visit date of the purchase source. Weekday 0 is Monday. Trips count distinct trips within a day, so a trip that spans two days counts on both.
- Fill only the first day of a month (the cutoff `as_of_date`): any other day writes no rows. Days and counts are unscaled: the matrix applies its own transform. Capping (to 0-60 days, since 0-30) belongs there too.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `customer_bucket` | 3 | 7 | 0 |
| `as_of_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `window_end` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `window_days` | 1 | 3 | 0 |
| `window_kind` | syn_window_kind_1 | syn_window_kind_2 | syn_window_kind_3 |
| `coverage_status` | syn_coverage_sta_1 | syn_coverage_sta_2 | syn_coverage_sta_3 |
| `coverage_reason` | syn_coverage_rea_1 | syn_coverage_rea_2 | syn_coverage_rea_3 |
| `covered_days` | 1 | 3 | 0 |
| `max_input_known_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `calendar_rules_version` | 1 | 3 | 0 |
| `window_month` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `window_quarter` | 1 | 3 | 0 |
| `window_weekend_days` | 1 | 3 | 0 |
| `window_holiday_count` | 1 | 3 | 0 |
| `cutoff_weekday` | 1 | 3 | 0 |
| `cutoff_year_position_sin` | 12.48 | 3.97 | 0.0 |
| `cutoff_year_position_cos` | 12.48 | 3.97 | 0.0 |
| `cutoff_in_back_to_school_window` | true | false | false |
| `days_to_new_years_day` | 1 | 3 | 0 |
| `days_since_new_years_day` | 1 | 3 | 0 |
| `days_to_valentines_day` | 1 | 3 | 0 |
| `days_since_valentines_day` | 1 | 3 | 0 |
| `days_to_easter` | 1 | 3 | 0 |
| `days_since_easter` | 1 | 3 | 0 |
| `days_to_mothers_day` | 1 | 3 | 0 |
| `days_since_mothers_day` | 1 | 3 | 0 |
| `days_to_memorial_day` | 1 | 3 | 0 |
| `days_since_memorial_day` | 1 | 3 | 0 |
| `days_to_fathers_day` | 1 | 3 | 0 |
| `days_since_fathers_day` | 1 | 3 | 0 |
| `days_to_july_4` | 1 | 3 | 0 |
| `days_since_july_4` | 1 | 3 | 0 |
| `days_to_labor_day` | 1 | 3 | 0 |
| `days_since_labor_day` | 1 | 3 | 0 |
| `days_to_halloween` | 1 | 3 | 0 |
| `days_since_halloween` | 1 | 3 | 0 |
| `days_to_thanksgiving` | 1 | 3 | 0 |
| `days_since_thanksgiving` | 1 | 3 | 0 |
| `days_to_black_friday` | 1 | 3 | 0 |
| `days_since_black_friday` | 1 | 3 | 0 |
| `days_to_cyber_monday` | 1 | 3 | 0 |
| `days_since_cyber_monday` | 1 | 3 | 0 |
| `days_to_christmas_eve` | 1 | 3 | 0 |
| `days_since_christmas_eve` | 1 | 3 | 0 |
| `days_to_christmas_day` | 1 | 3 | 0 |
| `days_since_christmas_day` | 1 | 3 | 0 |
| `days_to_new_years_eve` | 1 | 3 | 0 |
| `days_since_new_years_eve` | 1 | 3 | 0 |
| `days_to_next_holiday` | 1 | 3 | 0 |
| `next_holiday_id` | syn_next_holiday_1 | syn_next_holiday_2 | syn_next_holiday_3 |
| `days_since_last_holiday` | 1 | 3 | 0 |
| `last_holiday_id` | syn_last_holiday_1 | syn_last_holiday_2 | syn_last_holiday_3 |
| `days_to_next_major_holiday` | 1 | 3 | 0 |
| `next_major_holiday_id` | syn_next_major_h_1 | syn_next_major_h_2 | syn_next_major_h_3 |
| `cutoff_in_holiday_window` | true | false | false |
| `habit_active_days` | 1 | 3 | 0 |
| `habit_trips` | 1 | 3 | 0 |
| `habit_weekend_trip_share` | 12.48 | 3.97 | 0.0 |
| `habit_weekend_spend_share` | 12.48 | 3.97 | 0.0 |
| `habit_trip_share_monday` | 12.48 | 3.97 | 0.0 |
| `habit_trip_share_tuesday` | 12.48 | 3.97 | 0.0 |
| `habit_trip_share_wednesday` | 12.48 | 3.97 | 0.0 |
| `habit_trip_share_thursday` | 12.48 | 3.97 | 0.0 |
| `habit_trip_share_friday` | 12.48 | 3.97 | 0.0 |
| `habit_trip_share_saturday` | 12.48 | 3.97 | 0.0 |
| `habit_trip_share_sunday` | 12.48 | 3.97 | 0.0 |
| `days_to_payday` | 1 | 3 | 0 |
| `is_payday_week` | true | false | false |
| `cutoff_in_snap_window` | true | false | false |
| `habit_snap_window_trip_share` | 12.48 | 3.97 | 0.0 |
| `snap_window_x_ebt_share` | 12.48 | 3.97 | 0.0 |
| `days_to_next_deals_event` | 1 | 3 | 0 |
| `cutoff_in_deals_event` | true | false | false |
| `days_to_super_bowl` | 1 | 3 | 0 |
| `habit_store_hours_trip_share` | 12.48 | 3.97 | 0.0 |
| `seasonal_scope_index` | 12.48 | 3.97 | 0.0 |
| `unbound_calendar_status` | syn_unbound_cale_1 | syn_unbound_cale_2 | syn_unbound_cale_3 |
| `unbound_calendar_note` | syn_unbound_cale_1 | syn_unbound_cale_2 | syn_unbound_cale_3 |

## Evidence

- TABLES: `f25fdd9c-3b3e-4055-b627-64772fd82835` (dataset metadata query).
- COLUMNS: `b8ce7dd1-4de6-418b-ba8f-eaafc96ba518` (dataset metadata query).
- COLUMN_FIELD_PATHS: `282a95a4-7d4f-4a9c-bbc8-2c763a21b491` (dataset metadata query).
- TABLE_OPTIONS: `851501d4-2bb7-4a37-9b83-bfa45ce54045` (dataset metadata query).
- PARTITIONS: `cf7ff785-fdee-4fba-b2f2-4a8003399f3c` (dataset metadata query).
- VIEWS: `50bc1010-bb2f-4cb5-b58f-12dace6e5651` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
