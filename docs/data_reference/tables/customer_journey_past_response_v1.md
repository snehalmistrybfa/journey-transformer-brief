# wmt-rev-cdi-prod.campaign_features_level_2.customer_journey_past_response_v1

- **Logical names:** `customer_journey_past_response@1`, `features.level_2.customer_journey_past_response@1`
- **Layer/status:** features.level_2 / slice_versioned; BigQuery: **Not listed in current metadata**.
- **What a row means:** Journey family 6d. For each customer seen in a finished calendar month: of the email and push messages sent in the month whose response window has closed, how many were followed by an order within 14 days (and the spend), by an open within 2 days, or (email) by a click within 2 days; the rates, the days since the last answered send and an email scanner flag. A send whose window is still open is in neither the numerator nor the denominator. A month the send history does not cover is `short_history` or `no_data` with a dated reason, never zero.
- **Declared grain:** customer_id, window_end, window_days, window_kind. This is not a uniqueness test.
- **Partition / cluster:** as_of_date (spec) / customer_bucket, customer_id (spec).
- **Coverage:** not built in BigQuery yet to not built in BigQuery yet, not built. Gaps: not applicable.
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** not in BigQuery yet (checked in `__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, 2026-12-16).
- **Spec:** `tables/features/level_2/customer_journey/past_response/spec.yaml` (see sibling README and SQL)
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
| known_from | input `raw.campaign_send_history@4` known from 2026-08-31; input `raw.crm_engagement_daily@1` known from 2026-08-31 |
| Created in BigQuery | not in BigQuery yet |
| Last changed in BigQuery | not in BigQuery yet |
| Evidence | `__TABLES__` and INFORMATION_SCHEMA.COLUMNS show no such table (2026-12-16) |

## Lineage

- Spec input `raw.campaign_send_history@4`. Lookback 31 days; known_from 2026-08-31.
- Spec input `features.level_1.daily_customer_order_days@4`. Lookback 31 days; known_from not set.
- Spec input `raw.crm_engagement_daily@1`. Lookback 31 days; known_from 2026-08-31.
- Upstream: [wmt-rev-cdi-prod.campaign_features_level_1.daily_customer_order_days_v4](daily_customer_order_days_v4.md).
- Upstream: [wmt-rev-cdi-prod.campaign_raw.campaign_send_history_v4](campaign_send_history_v4.md).
- Upstream: [wmt-rev-cdi-prod.campaign_raw.crm_engagement_daily_v1](crm_engagement_daily_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_features_level_2.customer_journey_monthly_matrix_v1](customer_journey_monthly_matrix_v1.md).

## Columns

Schema source: final SELECT of `tables/features/level_2/customer_journey/past_response/build.sql`, named columns only (table not in BigQuery yet). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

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
| `overall_order_closed_sends_count` | INT64 | From the name: overall order closed sends count. | not profiled | not profiled | — | nullable |
| `overall_order_responded_sends_count` | INT64 | From the name: overall order responded sends count. | not profiled | not profiled | — | nullable |
| `overall_order_response_rate_14d` | FLOAT64 | From the name: overall order response rate 14d. | not profiled | not profiled | — | nullable |
| `overall_order_spend_14d_total` | FLOAT64 | From the name: overall order spend 14d total. | not profiled | not profiled | — | nullable |
| `overall_order_spend_14d_per_closed_send` | FLOAT64 | From the name: overall order spend 14d per closed send. | not profiled | not profiled | — | nullable |
| `overall_days_since_last_order_response` | FLOAT64 | From the name: overall days since last order response. | not profiled | not profiled | — | nullable |
| `overall_engagement_closed_sends_count` | INT64 | From the name: overall engagement closed sends count. | not profiled | not profiled | — | nullable |
| `overall_opened_sends_count` | INT64 | From the name: overall opened sends count. | not profiled | not profiled | — | nullable |
| `overall_open_rate_2d` | FLOAT64 | From the name: overall open rate 2d. | not profiled | not profiled | — | nullable |
| `overall_days_since_last_open` | FLOAT64 | From the name: overall days since last open. | not profiled | not profiled | — | nullable |
| `email_order_closed_sends_count` | INT64 | From the name: email order closed sends count. | not profiled | not profiled | — | nullable |
| `email_order_responded_sends_count` | INT64 | From the name: email order responded sends count. | not profiled | not profiled | — | nullable |
| `email_order_response_rate_14d` | FLOAT64 | From the name: email order response rate 14d. | not profiled | not profiled | — | nullable |
| `email_order_spend_14d_total` | FLOAT64 | From the name: email order spend 14d total. | not profiled | not profiled | — | nullable |
| `email_order_spend_14d_per_closed_send` | FLOAT64 | From the name: email order spend 14d per closed send. | not profiled | not profiled | — | nullable |
| `email_days_since_last_order_response` | FLOAT64 | From the name: email days since last order response. | not profiled | not profiled | — | nullable |
| `email_engagement_closed_sends_count` | INT64 | From the name: email engagement closed sends count. | not profiled | not profiled | — | nullable |
| `email_opened_sends_count` | INT64 | From the name: email opened sends count. | not profiled | not profiled | — | nullable |
| `email_open_rate_2d` | FLOAT64 | From the name: email open rate 2d. | not profiled | not profiled | — | nullable |
| `email_days_since_last_open` | FLOAT64 | From the name: email days since last open. | not profiled | not profiled | — | nullable |
| `push_order_closed_sends_count` | INT64 | From the name: push order closed sends count. | not profiled | not profiled | — | nullable |
| `push_order_responded_sends_count` | INT64 | From the name: push order responded sends count. | not profiled | not profiled | — | nullable |
| `push_order_response_rate_14d` | FLOAT64 | From the name: push order response rate 14d. | not profiled | not profiled | — | nullable |
| `push_order_spend_14d_total` | FLOAT64 | From the name: push order spend 14d total. | not profiled | not profiled | — | nullable |
| `push_order_spend_14d_per_closed_send` | FLOAT64 | From the name: push order spend 14d per closed send. | not profiled | not profiled | — | nullable |
| `push_days_since_last_order_response` | FLOAT64 | From the name: push days since last order response. | not profiled | not profiled | — | nullable |
| `push_engagement_closed_sends_count` | INT64 | From the name: push engagement closed sends count. | not profiled | not profiled | — | nullable |
| `push_opened_sends_count` | INT64 | From the name: push opened sends count. | not profiled | not profiled | — | nullable |
| `push_open_rate_2d` | FLOAT64 | From the name: push open rate 2d. | not profiled | not profiled | — | nullable |
| `push_days_since_last_open` | FLOAT64 | From the name: push days since last open. | not profiled | not profiled | — | nullable |
| `email_clicked_sends_count` | INT64 | From the name: email clicked sends count. | not profiled | not profiled | — | nullable |
| `email_click_rate_2d` | FLOAT64 | From the name: email click rate 2d. | not profiled | not profiled | — | nullable |
| `email_days_since_last_click` | FLOAT64 | From the name: email days since last click. | not profiled | not profiled | — | nullable |
| `email_clicks_total` | STRING | From the name: email clicks total. | not profiled | not profiled | — | nullable |
| `email_scanner_proxy` | STRING | From the name: email scanner proxy. | not profiled | not profiled | — | nullable |
| `push_clicked_any` | STRING | From the name: push clicked any. | not profiled | not profiled | — | nullable |
| `max_input_known_date` | DATE | From the name: max input known date. | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off for normal builds. Test checks still need coverage for all inputs. The frozen id map exception changes only the start-date rule for the named inputs.
- The as-of date is the first day of the month after the window; `window_end` is the month's last day. The partition is `as_of_date` because the runner's `no_input_after_as_of` check compares the newest input known date with the partition day: a month row built from the days up to `window_end` is known only on `window_end` + 1. A pilot month 2025-10 is the as-of date 2025-11-01.
- Only the calendar-month window kind (`window_kind = calendar_month`, `window_days` = days in the month). The exact send windows of 15 to 365 days need the pinned send-day plan (job E1) and are not in this version. Trailing 30/90/180/365-day measures and trends are for the matrix to build from the monthly counts.
- BLOCKED for any month before 2026-09: the send history and the engagement table carry `known_from: 2026-08-31`, so `fill` refuses every as-of date before 2026-09-01 plus the 31-day lookback. `--reproduce-old` would skip that check; it is not allowed (coordinator decisions, point 4). The leak-guard-blocked `campaign_response_history@2` and its pieces are never read.
- Closed windows (AGENTS.md, closed windows): an order response needs the send day + 14 to be before the as-of date, an open or click response the send day + 2. Only sends of the month are read, so a send of the previous month whose window ends inside this month is counted in the previous month's row, not here, and only if it was closed then.
- Response is matched by customer and day, not by message: the engagement table has no message id, so two sends of one channel within 2 days share one open or click, and one order answers every send of the 14 days before it. The order spend of a send is the spend of the order days in its 14 days, so overlapping sends count the same dollars once each (use the rate, not a sum over sends).
- Rows exist only for customers seen in the month (a send or an order day, buckets 0-9). A customer with neither is absent: the matrix has to read an absent customer in a month of status `ok` as a true zero.
- The send history is not filtered to Segment R campaigns: every email and push send counts, trigger sends included. A Segment R filter needs `raw.segment_r_campaigns@2`, whose Braze inputs were loaded after 2026-05.
- no_data measures (NULL, listed with the check date in `no_data_measures`): human-filtered opens (no machine-open flag in the engagement source), push clicks (not recorded; `push_clicked_any` is always NULL), response by campaign kind and scope (no dated labels for past sends), orders by marketing vehicle (no admissible source bound) and the smoothed rates. The smoothing prior must be fitted on the fit months only, so the matrix applies it to the counts and closed-send counts published here.
- Derived by the matrix from these monthly columns, not stored here: the windows of 7 to 365 days and cumulative counts, the 30-versus-180-day trend, the email-versus-push difference and the smoothed rates.
- The opens and clicks of the engagement table are the raw counts of Braze open and click rows as the table keeps them; the old report's bot filter ran to 2026-05-15 only.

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
| `overall_order_closed_sends_count` | 1 | 3 | 0 |
| `overall_order_responded_sends_count` | 1 | 3 | 0 |
| `overall_order_response_rate_14d` | 12.48 | 3.97 | 0.0 |
| `overall_order_spend_14d_total` | 12.48 | 3.97 | 0.0 |
| `overall_order_spend_14d_per_closed_send` | 12.48 | 3.97 | 0.0 |
| `overall_days_since_last_order_response` | 12.48 | 3.97 | 0.0 |
| `overall_engagement_closed_sends_count` | 1 | 3 | 0 |
| `overall_opened_sends_count` | 1 | 3 | 0 |
| `overall_open_rate_2d` | 12.48 | 3.97 | 0.0 |
| `overall_days_since_last_open` | 12.48 | 3.97 | 0.0 |
| `email_order_closed_sends_count` | 1 | 3 | 0 |
| `email_order_responded_sends_count` | 1 | 3 | 0 |
| `email_order_response_rate_14d` | 12.48 | 3.97 | 0.0 |
| `email_order_spend_14d_total` | 12.48 | 3.97 | 0.0 |
| `email_order_spend_14d_per_closed_send` | 12.48 | 3.97 | 0.0 |
| `email_days_since_last_order_response` | 12.48 | 3.97 | 0.0 |
| `email_engagement_closed_sends_count` | 1 | 3 | 0 |
| `email_opened_sends_count` | 1 | 3 | 0 |
| `email_open_rate_2d` | 12.48 | 3.97 | 0.0 |
| `email_days_since_last_open` | 12.48 | 3.97 | 0.0 |
| `push_order_closed_sends_count` | 1 | 3 | 0 |
| `push_order_responded_sends_count` | 1 | 3 | 0 |
| `push_order_response_rate_14d` | 12.48 | 3.97 | 0.0 |
| `push_order_spend_14d_total` | 12.48 | 3.97 | 0.0 |
| `push_order_spend_14d_per_closed_send` | 12.48 | 3.97 | 0.0 |
| `push_days_since_last_order_response` | 12.48 | 3.97 | 0.0 |
| `push_engagement_closed_sends_count` | 1 | 3 | 0 |
| `push_opened_sends_count` | 1 | 3 | 0 |
| `push_open_rate_2d` | 12.48 | 3.97 | 0.0 |
| `push_days_since_last_open` | 12.48 | 3.97 | 0.0 |
| `email_clicked_sends_count` | 1 | 3 | 0 |
| `email_click_rate_2d` | 12.48 | 3.97 | 0.0 |
| `email_days_since_last_click` | 12.48 | 3.97 | 0.0 |
| `email_clicks_total` | syn_email_clicks_1 | syn_email_clicks_2 | syn_email_clicks_3 |
| `email_scanner_proxy` | syn_email_scanne_1 | syn_email_scanne_2 | syn_email_scanne_3 |
| `push_clicked_any` | syn_push_clicked_1 | syn_push_clicked_2 | syn_push_clicked_3 |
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
