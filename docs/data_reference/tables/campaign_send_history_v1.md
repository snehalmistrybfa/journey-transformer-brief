# wmt-rev-cdi-prod.campaign_raw.campaign_send_history_v1

- **Logical names:** `campaign_send_history@1`, `raw.campaign_send_history@1`
- **Layer/status:** raw / slice_versioned; BigQuery: **CLONE**.
- **What a row means:** One row for each customer who was sent an email or push message on a day: send day, channel, customer, message, the Braze campaign and canvas ids, and how many send events are behind the row.
- **Declared grain:** send_date, channel, customer_id, message_id. This is not a uniqueness test.
- **Partition / cluster:** send_date / customer_bucket, channel, customer_id.
- **Coverage:** 2024-12-01 to 2026-10-18, daily (partition IDs). Gaps: none (no missing day between first and last).
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** 5,802,762,017 rows, 788.6 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/campaign_send_history_v1/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2024-12-01 (column `send_date`) |
| Last date | 2026-10-18 |
| Cadence | daily (partition IDs) |
| Gaps | none (no missing day between first and last) |
| Size of the date range | 687 partitions |
| Other date columns | none |
| Known lag | 1 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | input `legacy.cce_idmap_precut_c0831_v1` known from 2026-08-31 |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 1fe12f90-0dfb-4494-ab2a-0a59384357ab) |

## Lineage

BigQuery description: "task 1.4a send spine: one row per customer x channel x message x send day; pre-cut id map c0831; buckets 0-9, 20-99; sends 2024-12-01..2026-10-18 (maturity cut-off = 2026-11-17 minus 30 days); sql harness/sql/send_spine_1_4a/gen_spine.py"

- Spec input `legacy.cce_idmap_precut_c0831_v1`. Lookback 0 days; known_from 2026-08-31.
- Spec input `raw.crm_program_windows@1`. Lookback 0 days; known_from not set.
- Spec input `raw.crm_activity_daily@1`. Lookback 0 days; known_from not set.
- Spec input `raw.crm_activity_slim@1`. Lookback 0 days; known_from not set.
- Upstream: [wmt-rev-cdi-prod.campaign_raw.crm_activity_daily_v1](crm_activity_daily_v1.md).
- Upstream: [wmt-rev-cdi-prod.campaign_raw.crm_activity_slim_v1](crm_activity_slim_v1.md).
- Upstream: [wmt-rev-cdi-prod.campaign_raw.crm_program_windows_v1](crm_program_windows_v1.md).
- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.cce_camp_send_spine_v1](cce_camp_send_spine_v1.md).
- Upstream: [wmt-rev-cdi-prod.persona_labeling_scratch.cce_idmap_precut_c0831_v1](cce_idmap_precut_c0831_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_raw.campaign_send_history_v2](campaign_send_history_v2.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `send_date` | DATE | From the name: send date. | not profiled | not profiled | — | nullable, partition column |
| `channel` | STRING | vehicle: eml or push | not profiled | not profiled | — | nullable, cluster column 2 |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 3 |
| `customer_bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable, cluster column 1 |
| `map_source` | STRING | Map source | not profiled | not profiled | — | nullable |
| `message_id` | STRING | Braze message_id | not profiled | not profiled | — | nullable |
| `braze_campaign_id` | STRING | Braze campaign id | not profiled | not profiled | — | nullable |
| `canvas_id` | STRING | Canvas id | not profiled | not profiled | — | nullable |
| `send_rows` | INT64 | Send rows | not profiled | not profiled | — | nullable |
| `source` | STRING | Source | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated v1 table is not replaced. Sample build only: see the known issues.
- NOT a v1 rebuild of the migrated table: only customers of buckets 0-9 are read, while the old table also holds buckets 20-99. The migrated v1 table stays the real one and this build must not fill it.
- The migrated v1 table holds some sends twice (the old build inserted the chunks 2026-05-01 to 2026-10-18 two times, a runner bug). This build gives each key once, so it matches the cleaned table (version 2), not the migrated v1. See campaign_send_history_v2.
- OWNER DECISION: the id map is frozen at the 2026-08-31 cut (cce_idmap_precut_c0831_v1; orders to 2026-08-31 fill gaps) and is applied to every send day. For an earlier day a customer can be matched from facts known later. Kept as is for v1; not for historical features before 2026-08-31. The input has `known_from: 2026-08-31`, so the runner refuses earlier send days.
- The old build switched source on fixed dates: the day copy of the send log for 2025-12-01 to 2026-05-02, the slim copy for every other day. This build uses the slim copy for every day it holds an email or push send row, and the day copy only for a day the slim copy lacks that is inside the send log window in the program windows table (2025-12-01 to 2026-05-15). Same rows as the old build as long as the slim copy lacks exactly 2025-12-01 to 2026-05-02 (the old notes call it the slim hole). Not checked on real data here: the rule needs a rebuild test against the old chunks before any status change. A day in the window with slim rows for only one of two channels is read from slim alone, as in the old build.
- 2025-12-02 and 2026-02-01 were loaded twice in the send log, so send_rows on those two days are doubled (email and push). The old v3 halved 2026-02-01 only; v1 keeps both as loaded.
- Two send log ids of one customer that the id map gives different `map_source` values make two rows for the same key (the grain check shows it; version 2 keeps one).
- A send log id that the id map gives to two customers is counted for both, as the old build did. The old notes do not say whether the map holds any.
- The slim copy has gaps (the old notes name about 2026-09-21 to 2026-10-08). A gap day has no row: it is absent, not zero. Email on 2024-12-21 is missing in the source (empty send log id), not zero.
- Input dates: only the id map has a freeze date. The program windows are settings (no date), and the copy day of each slim partition is not recorded, so neither can carry `known_from`.
- The old build switched source on fixed days: the day copy of the send log for 2025-12-01 to 2026-05-02, the slim copy for every other day. This build switches at the first and last day of the send log in the program windows table (2025-12-01 to 2026-05-15). The 13 days 2026-05-03 to 2026-05-15 now come from the daily table, not the slim copy. The old notes measured the same send counts for both on 26 overlap day and channel pairs; the rows were not compared.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `send_date` | 2026-10-18 | 2026-10-09 | 2026-09-08 |
| `channel` | OG | DOTCOM | STORE |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `customer_bucket` | 3 | 7 | 0 |
| `map_source` | syn_map_source_1 | syn_map_source_2 | syn_map_source_3 |
| `message_id` | SYN-MESS-1 | SYN-MESS-2 | SYN-MESS-3 |
| `braze_campaign_id` | SYN-BRAZ-1 | SYN-BRAZ-2 | SYN-BRAZ-3 |
| `canvas_id` | syn_canvas_id_1 | syn_canvas_id_2 | syn_canvas_id_3 |
| `send_rows` | 1 | 3 | 0 |
| `source` | syn_source_1 | syn_source_2 | syn_source_3 |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
