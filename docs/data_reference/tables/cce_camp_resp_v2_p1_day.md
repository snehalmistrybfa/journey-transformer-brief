# wmt-rev-cdi-prod.persona_labeling_scratch.cce_camp_resp_v2_p1_day

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2026-08-31 to 2026-08-31, one date only (distinct values of `as_of`). Gaps: not applicable (one date).
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 2,339,907 rows, 490.6 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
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
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-12-10 |
| Last changed in BigQuery | 2026-12-12 |
| Evidence | aggregate query job d862d134-33e2-4433-b80d-5e04de321a35, buckets 0-9 only |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_features_level_2.campaign_response_history_p1_day_v2](campaign_response_history_p1_day_v2.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `cust_uniq_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 2 |
| `bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable, cluster column 1 |
| `channel` | STRING | vehicle: eml or push | not profiled | not profiled | — | nullable |
| `snd_7d` | INT64 | This counts sends across channels during the past 7 days. | not profiled | not profiled | — | nullable |
| `snd_30d` | INT64 | This counts campaign sends across channels during the 30 days before the measurement date. | not profiled | not profiled | — | nullable |
| `snd_90d` | INT64 | This counts sends across channels during the past 90 days. | not profiled | not profiled | — | nullable |
| `snd_180d` | INT64 | This counts campaign sends across channels during the 180 days before the measurement date. | not profiled | not profiled | — | nullable |
| `snd_365d` | INT64 | This counts sends across channels during the past 365 days. | not profiled | not profiled | — | nullable |
| `snd_fade14` | FLOAT64 | This is an exponentially fading count of sends across channels with a 14-day fade. | not profiled | not profiled | — | nullable |
| `snd_fade60` | FLOAT64 | This is an exponentially fading count of sends across channels with a 60-day fade. | not profiled | not profiled | — | nullable |
| `opn_7d` | INT64 | Open over the last 7 days | not profiled | not profiled | — | nullable |
| `opn_30d` | INT64 | Open over the last 30 days | not profiled | not profiled | — | nullable |
| `opn_90d` | INT64 | Open over the last 90 days | not profiled | not profiled | — | nullable |
| `opn_180d` | INT64 | Open over the last 180 days | not profiled | not profiled | — | nullable |
| `opn_365d` | INT64 | Open over the last 365 days | not profiled | not profiled | — | nullable |
| `opn_fade14` | FLOAT64 | The recency-weighted count of customer campaign opens, using a 14-day fade. | not profiled | not profiled | — | nullable |
| `opn_fade60` | FLOAT64 | The recency-weighted count of customer campaign opens, using a 60-day fade. | not profiled | not profiled | — | nullable |
| `clk_7d` | INT64 | Click over the last 7 days | not profiled | not profiled | — | nullable |
| `clk_30d` | INT64 | Click over the last 30 days | not profiled | not profiled | — | nullable |
| `clk_90d` | INT64 | Click over the last 90 days | not profiled | not profiled | — | nullable |
| `clk_180d` | INT64 | Click over the last 180 days | not profiled | not profiled | — | nullable |
| `clk_365d` | INT64 | Click over the last 365 days | not profiled | not profiled | — | nullable |
| `clk_fade14` | FLOAT64 | This is the exponentially faded count of customer clicks, using a 14-day fade. | not profiled | not profiled | — | nullable |
| `clk_fade60` | FLOAT64 | This is the exponentially faded count of customer clicks, using a 60-day fade. | not profiled | not profiled | — | nullable |
| `days_since_send` | INT64 | Days since send | not profiled | not profiled | — | nullable |
| `days_since_click` | INT64 | Days since click | not profiled | not profiled | — | nullable |
| `days_since_open` | INT64 | Days since open | not profiled | not profiled | — | nullable |
| `send_days_90d` | INT64 | Send days over the last 90 days | not profiled | not profiled | — | nullable |
| `as_of` | DATE | As of | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `cust_uniq_id` | 1 | 3 | 0 |
| `bucket` | 3 | 7 | 0 |
| `channel` | OG | DOTCOM | STORE |
| `snd_7d` | 1 | 3 | 0 |
| `snd_30d` | 1 | 3 | 0 |
| `snd_90d` | 1 | 3 | 0 |
| `snd_180d` | 1 | 3 | 0 |
| `snd_365d` | 1 | 3 | 0 |
| `snd_fade14` | 12.48 | 3.97 | 0.0 |
| `snd_fade60` | 12.48 | 3.97 | 0.0 |
| `opn_7d` | 1 | 3 | 0 |
| `opn_30d` | 1 | 3 | 0 |
| `opn_90d` | 1 | 3 | 0 |
| `opn_180d` | 1 | 3 | 0 |
| `opn_365d` | 1 | 3 | 0 |
| `opn_fade14` | 12.48 | 3.97 | 0.0 |
| `opn_fade60` | 12.48 | 3.97 | 0.0 |
| `clk_7d` | 1 | 3 | 0 |
| `clk_30d` | 1 | 3 | 0 |
| `clk_90d` | 1 | 3 | 0 |
| `clk_180d` | 1 | 3 | 0 |
| `clk_365d` | 1 | 3 | 0 |
| `clk_fade14` | 12.48 | 3.97 | 0.0 |
| `clk_fade60` | 12.48 | 3.97 | 0.0 |
| `days_since_send` | 1 | 3 | 0 |
| `days_since_click` | 1 | 3 | 0 |
| `days_since_open` | 1 | 3 | 0 |
| `send_days_90d` | 1 | 3 | 0 |
| `as_of` | 2026-08-31 | 2026-08-31 | 2026-08-31 |

## Evidence

- TABLES: `53c20673-5f52-4102-be31-dfa9978fb3ab` (dataset metadata query).
- COLUMNS: `ab39b48f-ec9b-4ddc-934e-d32be7f163fc` (dataset metadata query).
- COLUMN_FIELD_PATHS: `b0f5b017-5b37-4dab-9cf8-35f60c13d479` (dataset metadata query).
- TABLE_OPTIONS: `ea3f37c6-3f9a-4ab3-92a5-3684662d06ce` (dataset metadata query).
- PARTITIONS: `2fcf07ef-538b-48b8-80e6-dd1c1485e50c` (dataset metadata query).
- VIEWS: `58bea679-7087-4bf1-97bb-b2b8f777ed73` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
