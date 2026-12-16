# wmt-rev-cdi-prod.campaign_features_level_2.customer_journey_send_fatigue_v1

- **Logical names:** `customer_journey_send_fatigue@1`, `features.level_2.customer_journey_send_fatigue@1`
- **Layer/status:** features.level_2 / slice_versioned; BigQuery: **Not listed in current metadata**.
- **What a row means:** Journey family 6e. For each customer seen in a finished calendar month: how many email and push messages the customer was sent in the month (all sends, before any training cap), on how many days, the busiest day, the last 3 and 7 days, a burst ratio, days since the last send, the run of closed sends with no click and no order, and the push opt-in state on the last day. A month the send history does not cover is `short_history` or `no_data` with a dated reason, never zero.
- **Declared grain:** customer_id, window_end, window_days, window_kind. This is not a uniqueness test.
- **Partition / cluster:** as_of_date (spec) / customer_bucket, customer_id (spec).
- **Coverage:** not built in BigQuery yet to not built in BigQuery yet, not built. Gaps: not applicable.
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** not in BigQuery yet (checked in `__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, 2026-12-16).
- **Spec:** `tables/features/level_2/customer_journey/send_fatigue/spec.yaml` (see sibling README and SQL)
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
| known_from | input `raw.campaign_send_history@4` known from 2026-08-31; input `raw.crm_engagement_daily@1` known from 2026-08-31; input `features.level_1.daily_customer_push_optin@1` known from 2026-08-31 |
| Created in BigQuery | not in BigQuery yet |
| Last changed in BigQuery | not in BigQuery yet |
| Evidence | `__TABLES__` and INFORMATION_SCHEMA.COLUMNS show no such table (2026-12-16) |

## Lineage

- Spec input `raw.campaign_send_history@4`. Lookback 31 days; known_from 2026-08-31.
- Spec input `features.level_1.daily_customer_order_days@4`. Lookback 31 days; known_from not set.
- Spec input `raw.crm_engagement_daily@1`. Lookback 31 days; known_from 2026-08-31.
- Spec input `features.level_1.daily_customer_push_optin@1`. Lookback 1 days; known_from 2026-08-31.
- Upstream: [wmt-rev-cdi-prod.campaign_features_level_1.daily_customer_order_days_v4](daily_customer_order_days_v4.md).
- Upstream: [wmt-rev-cdi-prod.campaign_features_level_1.daily_customer_push_optin_v1](daily_customer_push_optin_v1.md).
- Upstream: [wmt-rev-cdi-prod.campaign_raw.campaign_send_history_v4](campaign_send_history_v4.md).
- Upstream: [wmt-rev-cdi-prod.campaign_raw.crm_engagement_daily_v1](crm_engagement_daily_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_features_level_2.customer_journey_monthly_matrix_v1](customer_journey_monthly_matrix_v1.md).

## Columns

Schema source: final SELECT of `tables/features/level_2/customer_journey/send_fatigue/build.sql`, named columns only (table not in BigQuery yet). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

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
| `no_data_measures` | STRING | From the name: no data measures. | not profiled | not profiled | — | nullable |
| `overall_sends_count` | INT64 | From the name: overall sends count. | not profiled | not profiled | — | nullable |
| `email_sends_count` | INT64 | From the name: email sends count. | not profiled | not profiled | — | nullable |
| `push_sends_count` | INT64 | From the name: push sends count. | not profiled | not profiled | — | nullable |
| `overall_send_days_count` | INT64 | From the name: overall send days count. | not profiled | not profiled | — | nullable |
| `email_send_days_count` | INT64 | From the name: email send days count. | not profiled | not profiled | — | nullable |
| `push_send_days_count` | INT64 | From the name: push send days count. | not profiled | not profiled | — | nullable |
| `overall_max_sends_in_one_day` | STRING | From the name: overall max sends in one day. | not profiled | not profiled | — | nullable |
| `overall_sends_count_last_3d` | INT64 | From the name: overall sends count last 3d. | not profiled | not profiled | — | nullable |
| `overall_sends_count_last_7d` | INT64 | From the name: overall sends count last 7d. | not profiled | not profiled | — | nullable |
| `email_sends_count_last_7d` | INT64 | From the name: email sends count last 7d. | not profiled | not profiled | — | nullable |
| `push_sends_count_last_7d` | INT64 | From the name: push sends count last 7d. | not profiled | not profiled | — | nullable |
| `email_burst_ratio` | FLOAT64 | From the name: email burst ratio. | not profiled | not profiled | — | nullable |
| `push_burst_ratio` | FLOAT64 | From the name: push burst ratio. | not profiled | not profiled | — | nullable |
| `overall_days_since_last_send` | FLOAT64 | From the name: overall days since last send. | not profiled | not profiled | — | nullable |
| `email_days_since_last_send` | FLOAT64 | From the name: email days since last send. | not profiled | not profiled | — | nullable |
| `push_days_since_last_send` | FLOAT64 | From the name: push days since last send. | not profiled | not profiled | — | nullable |
| `email_closed_sends_count` | INT64 | From the name: email closed sends count. | not profiled | not profiled | — | nullable |
| `push_closed_sends_count` | INT64 | From the name: push closed sends count. | not profiled | not profiled | — | nullable |
| `email_silent_streak_count` | INT64 | From the name: email silent streak count. | not profiled | not profiled | — | nullable |
| `push_silent_streak_count` | INT64 | From the name: push silent streak count. | not profiled | not profiled | — | nullable |
| `email_silent_streak_spans_window` | STRING | From the name: email silent streak spans window. | not profiled | not profiled | — | nullable |
| `push_silent_streak_spans_window` | STRING | From the name: push silent streak spans window. | not profiled | not profiled | — | nullable |
| `push_opted_in_at_window_end` | STRING | From the name: push opted in at window end. | not profiled | not profiled | — | nullable |
| `prior_unsubscribed` | STRING | From the name: prior unsubscribed. | not profiled | not profiled | — | nullable |
| `max_input_known_date` | DATE | From the name: max input known date. | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off for normal builds. Test checks still need coverage for all inputs. The frozen id map exception changes only the start-date rule for the named inputs.
- The as-of date is the first day of the month after the window; `window_end` is the month's last day. The partition is `as_of_date` because the runner's `no_input_after_as_of` check compares the newest input known date with the partition day: a month row built from the days up to `window_end` is known only on `window_end` + 1. A pilot month 2025-10 is the as-of date 2025-11-01.
- Only the calendar-month window kind (`window_kind = calendar_month`, `window_days` = days in the month). The exact send windows of 15 to 365 days need the pinned send-day plan (job E1) and are not in this version.
- BLOCKED for any month before 2026-09: the send history, the engagement table and the push opt-in table carry `known_from: 2026-08-31`, so `fill` refuses every as-of date before 2026-09-01 plus the 31-day lookback. `--reproduce-old` would skip that check; it is not allowed (coordinator decisions, point 4).
- Rows exist only for customers seen in the month (a send or an order day, buckets 0-9). A customer with neither is absent: the matrix has to read an absent customer in a month of status `ok` as a true zero, and needs the monthly coverage of this table for the other months.
- The send history is not filtered to Segment R campaigns: it keeps every email and push send, trigger sends included (ruling 28 keeps only Segment R sends in training rows, not in the load a customer carries). A Segment R filter needs `raw.segment_r_campaigns@2`, whose Braze inputs were loaded after 2026-05.
- A send counts once for each send day, channel and message id (the map-source rows of the send history are merged).
- A response to a send is an order day in the 14 days from the send day, or (email only) a click day in the 2 days from the send day. The engagement table has no message id, so two sends in the same two days share one click. Push clicks are not recorded, so a push send answers only through an order.
- no_data measures (the column is NULL and `no_data_measures` says why, with the check date): `prior_unsubscribed` (the unsubscribe source has message counts, no customer ids), `sends_by_campaign_kind` (no dated campaign kind labels) and push clicks. `push_opted_in_at_window_end` is NULL for a customer with no snapshot row on the last day; the snapshots start on 2026-07-30.
- Silent streak = closed sends after the last answered closed send of the month. `*_silent_streak_spans_window` is TRUE when no closed send of the month was answered: the run goes on into earlier months and the matrix adds them up.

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
| `no_data_measures` | syn_no_data_meas_1 | syn_no_data_meas_2 | syn_no_data_meas_3 |
| `overall_sends_count` | 1 | 3 | 0 |
| `email_sends_count` | 1 | 3 | 0 |
| `push_sends_count` | 1 | 3 | 0 |
| `overall_send_days_count` | 1 | 3 | 0 |
| `email_send_days_count` | 1 | 3 | 0 |
| `push_send_days_count` | 1 | 3 | 0 |
| `overall_max_sends_in_one_day` | syn_overall_max__1 | syn_overall_max__2 | syn_overall_max__3 |
| `overall_sends_count_last_3d` | 1 | 3 | 0 |
| `overall_sends_count_last_7d` | 1 | 3 | 0 |
| `email_sends_count_last_7d` | 1 | 3 | 0 |
| `push_sends_count_last_7d` | 1 | 3 | 0 |
| `email_burst_ratio` | 12.48 | 3.97 | 0.0 |
| `push_burst_ratio` | 12.48 | 3.97 | 0.0 |
| `overall_days_since_last_send` | 12.48 | 3.97 | 0.0 |
| `email_days_since_last_send` | 12.48 | 3.97 | 0.0 |
| `push_days_since_last_send` | 12.48 | 3.97 | 0.0 |
| `email_closed_sends_count` | 1 | 3 | 0 |
| `push_closed_sends_count` | 1 | 3 | 0 |
| `email_silent_streak_count` | 1 | 3 | 0 |
| `push_silent_streak_count` | 1 | 3 | 0 |
| `email_silent_streak_spans_window` | syn_email_silent_1 | syn_email_silent_2 | syn_email_silent_3 |
| `push_silent_streak_spans_window` | syn_push_silent__1 | syn_push_silent__2 | syn_push_silent__3 |
| `push_opted_in_at_window_end` | syn_push_opted_i_1 | syn_push_opted_i_2 | syn_push_opted_i_3 |
| `prior_unsubscribed` | syn_prior_unsubs_1 | syn_prior_unsubs_2 | syn_prior_unsubs_3 |
| `max_input_known_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |

## Evidence

- TABLES: `f25fdd9c-3b3e-4055-b627-64772fd82835` (dataset metadata query).
- COLUMNS: `b8ce7dd1-4de6-418b-ba8f-eaafc96ba518` (dataset metadata query).
- COLUMN_FIELD_PATHS: `282a95a4-7d4f-4a9c-bbc8-2c763a21b491` (dataset metadata query).
- TABLE_OPTIONS: `851501d4-2bb7-4a37-9b83-bfa45ce54045` (dataset metadata query).
- PARTITIONS: `cf7ff785-fdee-4fba-b2f2-4a8003399f3c` (dataset metadata query).
- VIEWS: `50bc1010-bb2f-4cb5-b58f-12dace6e5651` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
