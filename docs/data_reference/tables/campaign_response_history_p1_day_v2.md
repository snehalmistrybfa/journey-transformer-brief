# wmt-rev-cdi-prod.campaign_features_level_2.campaign_response_history_p1_day_v2

- **Logical names:** `campaign_response_history_p1_day@2`
- **Layer/status:** features.level_2 / migrated_copy_only; BigQuery: **CLONE**.
- **What a row means:** Piece 1 of the response history: for each customer and channel, messages sent, opened and clicked over 7 to 365 days, the same counts with fading weights, and days since the last send, open and click.
- **Declared grain:** customer_id, channel. This is not a uniqueness test.
- **Partition / cluster:** — / customer_bucket, customer_id.
- **Coverage:** 2026-08-31 to 2026-08-31, one date only (distinct values of `as_of`). Gaps: not applicable (one date).
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 2,339,907 rows, 490.6 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/features/level_2/campaign_response_history_p1_day_v2/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2026-08-31 (column `as_of`) |
| Last date | 2026-08-31 |
| Cadence | one date only (distinct values of `as_of`) |
| Gaps | not applicable (one date) |
| Size of the date range | 1 distinct dates; about 669,800 rows in buckets 0-9; NULL dates in 0 rows |
| Other date columns | none |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | aggregate query job 7c6ed867-0938-4325-bb32-3296241108ee, buckets 0-9 only |

## Lineage

BigQuery description: "F.camp_resp.v2 piece 1: day-level sends/opens/clicks by channel (eng_v0), windows to 2026-08-31, build_resp_v2_p1_day.sql"

- Upstream: [wmt-rev-cdi-prod.persona_labeling_scratch.cce_camp_resp_v2_p1_day](cce_camp_resp_v2_p1_day.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 2 |
| `customer_bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable, cluster column 1 |
| `channel` | STRING | vehicle: eml or push | not profiled | not profiled | — | nullable |
| `overall_send_count_last_7d` | INT64 | This counts sends across channels during the past 7 days. | not profiled | not profiled | — | nullable |
| `overall_send_count_last_30d` | INT64 | This counts campaign sends across channels during the 30 days before the measurement date. | not profiled | not profiled | — | nullable |
| `overall_send_count_last_90d` | INT64 | This counts sends across channels during the past 90 days. | not profiled | not profiled | — | nullable |
| `overall_send_count_last_180d` | INT64 | This counts campaign sends across channels during the 180 days before the measurement date. | not profiled | not profiled | — | nullable |
| `overall_send_count_last_365d` | INT64 | This counts sends across channels during the past 365 days. | not profiled | not profiled | — | nullable |
| `overall_send_count_fading_14d` | FLOAT64 | This is an exponentially fading count of sends across channels with a 14-day fade. | not profiled | not profiled | — | nullable |
| `overall_send_count_fading_60d` | FLOAT64 | This is an exponentially fading count of sends across channels with a 60-day fade. | not profiled | not profiled | — | nullable |
| `open_last_7d` | INT64 | Open over the last 7 days | not profiled | not profiled | — | nullable |
| `open_last_30d` | INT64 | Open over the last 30 days | not profiled | not profiled | — | nullable |
| `open_last_90d` | INT64 | Open over the last 90 days | not profiled | not profiled | — | nullable |
| `open_last_180d` | INT64 | Open over the last 180 days | not profiled | not profiled | — | nullable |
| `open_last_365d` | INT64 | Open over the last 365 days | not profiled | not profiled | — | nullable |
| `open_count_fading_14d` | FLOAT64 | The recency-weighted count of customer campaign opens, using a 14-day fade. | not profiled | not profiled | — | nullable |
| `open_count_fading_60d` | FLOAT64 | The recency-weighted count of customer campaign opens, using a 60-day fade. | not profiled | not profiled | — | nullable |
| `click_last_7d` | INT64 | Click over the last 7 days | not profiled | not profiled | — | nullable |
| `click_last_30d` | INT64 | Click over the last 30 days | not profiled | not profiled | — | nullable |
| `click_last_90d` | INT64 | Click over the last 90 days | not profiled | not profiled | — | nullable |
| `click_last_180d` | INT64 | Click over the last 180 days | not profiled | not profiled | — | nullable |
| `click_last_365d` | INT64 | Click over the last 365 days | not profiled | not profiled | — | nullable |
| `overall_click_count_exponential_fade_14d` | FLOAT64 | This is the exponentially faded count of customer clicks, using a 14-day fade. | not profiled | not profiled | — | nullable |
| `overall_click_count_exponential_fade_60d` | FLOAT64 | This is the exponentially faded count of customer clicks, using a 60-day fade. | not profiled | not profiled | — | nullable |
| `days_since_send` | INT64 | Days since send | not profiled | not profiled | — | nullable |
| `days_since_click` | INT64 | Days since click | not profiled | not profiled | — | nullable |
| `days_since_open` | INT64 | Days since open | not profiled | not profiled | — | nullable |
| `send_days_last_90d` | INT64 | Send days over the last 90 days | not profiled | not profiled | — | nullable |
| `as_of` | DATE | As of | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated table is not replaced.
- The old table holds customers of buckets 10-14. Buckets 10-19 are locked test samples that nobody may read. Read only buckets 0-9 or 20-39. Use `-- buckets: 0-9` with `customer_bucket BETWEEN 0 AND 9`, or `-- buckets: 20-99` with `customer_bucket BETWEEN 20 AND 39`. Leave locked buckets out of any new version.
- The old table sits in the scratch dataset and was made with a table expiry of 2027-05-31 (see the old builder). Check that the migrated copy has no expiry; project rules say none of our tables expires.
- No health sends can be removed from these counts (no campaign key). The email share is 0.003% of sends, measured on March to May 2026.
- Push is not in the table (the old build plan first held push counts and the SQL was changed before running), so the `channel` column has only email.
- The source starts 2025-09-01, so the 365-day windows are exactly full only for the cut 2026-08-31.
- Only one cut exists (2026-08-31), so the table cannot serve a send before 2026-09-01 and cannot show how a customer changed over time.
- Its main source is a scratch table that has no new name and no folder in the pipeline.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `customer_bucket` | 3 | 7 | 0 |
| `channel` | OG | DOTCOM | STORE |
| `overall_send_count_last_7d` | 1 | 3 | 0 |
| `overall_send_count_last_30d` | 1 | 3 | 0 |
| `overall_send_count_last_90d` | 1 | 3 | 0 |
| `overall_send_count_last_180d` | 1 | 3 | 0 |
| `overall_send_count_last_365d` | 1 | 3 | 0 |
| `overall_send_count_fading_14d` | 12.48 | 3.97 | 0.0 |
| `overall_send_count_fading_60d` | 12.48 | 3.97 | 0.0 |
| `open_last_7d` | 1 | 3 | 0 |
| `open_last_30d` | 1 | 3 | 0 |
| `open_last_90d` | 1 | 3 | 0 |
| `open_last_180d` | 1 | 3 | 0 |
| `open_last_365d` | 1 | 3 | 0 |
| `open_count_fading_14d` | 12.48 | 3.97 | 0.0 |
| `open_count_fading_60d` | 12.48 | 3.97 | 0.0 |
| `click_last_7d` | 1 | 3 | 0 |
| `click_last_30d` | 1 | 3 | 0 |
| `click_last_90d` | 1 | 3 | 0 |
| `click_last_180d` | 1 | 3 | 0 |
| `click_last_365d` | 1 | 3 | 0 |
| `overall_click_count_exponential_fade_14d` | 12.48 | 3.97 | 0.0 |
| `overall_click_count_exponential_fade_60d` | 12.48 | 3.97 | 0.0 |
| `days_since_send` | 1 | 3 | 0 |
| `days_since_click` | 1 | 3 | 0 |
| `days_since_open` | 1 | 3 | 0 |
| `send_days_last_90d` | 1 | 3 | 0 |
| `as_of` | 2026-08-31 | 2026-08-31 | 2026-08-31 |

## Evidence

- TABLES: `f25fdd9c-3b3e-4055-b627-64772fd82835` (dataset metadata query).
- COLUMNS: `b8ce7dd1-4de6-418b-ba8f-eaafc96ba518` (dataset metadata query).
- COLUMN_FIELD_PATHS: `282a95a4-7d4f-4a9c-bbc8-2c763a21b491` (dataset metadata query).
- TABLE_OPTIONS: `851501d4-2bb7-4a37-9b83-bfa45ce54045` (dataset metadata query).
- PARTITIONS: `cf7ff785-fdee-4fba-b2f2-4a8003399f3c` (dataset metadata query).
- VIEWS: `50bc1010-bb2f-4cb5-b58f-12dace6e5651` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
