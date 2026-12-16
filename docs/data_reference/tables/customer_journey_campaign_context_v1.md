# wmt-rev-cdi-prod.campaign_features_level_2.customer_journey_campaign_context_v1

- **Logical names:** `customer_journey_campaign_context@1`, `features.level_2.customer_journey_campaign_context@1`
- **Layer/status:** features.level_2 / slice_versioned; BigQuery: **Not listed in current metadata**.
- **What a row means:** Journey family 6f. For each customer seen in a finished calendar month: how many different email and push messages the customer was sent in the month and the push share. The campaign kind and scope mix, the creative text summary and the audience descriptors are no_data with a dated reason: no label or text source carries a date, so none is read. A customer who was not sent a campaign has zero messages and no descriptor at all.
- **Declared grain:** customer_id, window_end, window_days, window_kind. This is not a uniqueness test.
- **Partition / cluster:** as_of_date (spec) / customer_bucket, customer_id (spec).
- **Coverage:** not built in BigQuery yet to not built in BigQuery yet, not built. Gaps: not applicable.
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** not in BigQuery yet (checked in `__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, 2026-12-16).
- **Spec:** `tables/features/level_2/customer_journey/campaign_context/spec.yaml` (see sibling README and SQL)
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
| known_from | input `raw.campaign_send_history@4` known from 2026-08-31 |
| Created in BigQuery | not in BigQuery yet |
| Last changed in BigQuery | not in BigQuery yet |
| Evidence | `__TABLES__` and INFORMATION_SCHEMA.COLUMNS show no such table (2026-12-16) |

## Lineage

- Spec input `raw.campaign_send_history@4`. Lookback 31 days; known_from 2026-08-31.
- Spec input `features.level_1.daily_customer_order_days@4`. Lookback 31 days; known_from not set.
- Upstream: [wmt-rev-cdi-prod.campaign_features_level_1.daily_customer_order_days_v4](daily_customer_order_days_v4.md).
- Upstream: [wmt-rev-cdi-prod.campaign_raw.campaign_send_history_v4](campaign_send_history_v4.md).
- Downstream: [wmt-rev-cdi-prod.campaign_features_level_2.customer_journey_monthly_matrix_v1](customer_journey_monthly_matrix_v1.md).

## Columns

Schema source: final SELECT of `tables/features/level_2/customer_journey/campaign_context/build.sql`, named columns only (table not in BigQuery yet). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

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
| `overall_distinct_messages_count` | INT64 | From the name: overall distinct messages count. | not profiled | not profiled | — | nullable |
| `email_distinct_messages_count` | INT64 | From the name: email distinct messages count. | not profiled | not profiled | — | nullable |
| `push_distinct_messages_count` | INT64 | From the name: push distinct messages count. | not profiled | not profiled | — | nullable |
| `push_message_share` | FLOAT64 | From the name: push message share. | not profiled | not profiled | — | nullable |
| `deals_messages_count` | INT64 | From the name: deals messages count. | not profiled | not profiled | — | nullable |
| `department_messages_count` | INT64 | From the name: department messages count. | not profiled | not profiled | — | nullable |
| `walmart_plus_messages_count` | INT64 | From the name: walmart plus messages count. | not profiled | not profiled | — | nullable |
| `delivery_messages_count` | INT64 | From the name: delivery messages count. | not profiled | not profiled | — | nullable |
| `other_messages_count` | INT64 | From the name: other messages count. | not profiled | not profiled | — | nullable |
| `max_input_known_date` | DATE | From the name: max input known date. | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off for normal builds. Test checks still need coverage for all inputs. The frozen id map exception changes only the start-date rule for the named inputs.
- The as-of date is the first day of the month after the window; `window_end` is the month's last day. The partition is `as_of_date` because the runner's `no_input_after_as_of` check compares the newest input known date with the partition day. A pilot month 2025-10 is the as-of date 2025-11-01.
- Only the calendar-month window kind. The exact send windows need the pinned send-day plan (job E1) and are not in this version. The campaign attached to a send (creative, audience, target) is a send sidecar for the send assembly, not part of this monthly table.
- BLOCKED for any month before 2026-09: the send history carries `known_from: 2026-08-31`, so `fill` refuses every as-of date before 2026-09-01 plus the 31-day lookback. `--reproduce-old` would skip that check; it is not allowed (coordinator decisions, point 4).
- Only the message count by channel is measured today. The campaign kind counts (`deals_`, `department_`, `walmart_plus_`, `delivery_`, `other_messages_count`) are always NULL: the message type labels (`message_types@3`, `campaign_text_labels@3`, `campaign_category_map@2`) have no label date, so a label made after the send could describe it. A late creative revision therefore cannot change this table. `campaign_labels@2` (the dated snapshot) is not live and a level 2 table of the same stage group cannot be read here without the stage runner change.
- The send history is not filtered to Segment R campaigns: every email and push message counts, trigger messages included.
- Rows exist only for customers seen in the month (a send or an order day, buckets 0-9). A customer who bought and was sent nothing has 0 messages; a customer with neither is absent.
- A message is one message id; the same message id sent on two days counts once.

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
| `overall_distinct_messages_count` | 1 | 3 | 0 |
| `email_distinct_messages_count` | 1 | 3 | 0 |
| `push_distinct_messages_count` | 1 | 3 | 0 |
| `push_message_share` | 12.48 | 3.97 | 0.0 |
| `deals_messages_count` | 1 | 3 | 0 |
| `department_messages_count` | 1 | 3 | 0 |
| `walmart_plus_messages_count` | 1 | 3 | 0 |
| `delivery_messages_count` | 1 | 3 | 0 |
| `other_messages_count` | 1 | 3 | 0 |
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
