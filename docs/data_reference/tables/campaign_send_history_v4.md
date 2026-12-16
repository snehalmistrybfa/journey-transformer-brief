# wmt-rev-cdi-prod.campaign_raw.campaign_send_history_v4

- **Logical names:** `campaign_send_history@4`, `raw.campaign_send_history@4`
- **Layer/status:** raw / slice_versioned; BigQuery: **Not listed in current metadata**.
- **What a row means:** The send history rebuilt from the CRM activity tables: one row for each customer who was sent an email or push message on a day, with a day the send log loaded twice counted once.
- **Declared grain:** send_date, channel, customer_id, map_source, message_id. This is not a uniqueness test.
- **Partition / cluster:** send_date (spec) / customer_bucket, channel, customer_id (spec).
- **Coverage:** not built in BigQuery yet to not built in BigQuery yet, not built. Gaps: not applicable.
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** not in BigQuery yet (checked in `__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, 2026-12-16).
- **Spec:** `tables/raw/campaign_send_history_v4/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | not built in BigQuery yet (column `send_date`) |
| Last date | not built in BigQuery yet |
| Cadence | not built |
| Gaps | not applicable |
| Size of the date range | none |
| Other date columns | none |
| Known lag | 1 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | input `legacy.cce_idmap_precut_c0831_v1` known from 2026-08-31 |
| Created in BigQuery | not in BigQuery yet |
| Last changed in BigQuery | not in BigQuery yet |
| Evidence | `__TABLES__` and INFORMATION_SCHEMA.COLUMNS show no such table (2026-12-16) |

## Lineage

- Spec input `legacy.cce_idmap_precut_c0831_v1`. Lookback 0 days; known_from 2026-08-31.
- Spec input `raw.crm_program_windows@1`. Lookback 0 days; known_from not set.
- Spec input `raw.crm_activity_daily@1`. Lookback 0 days; known_from not set.
- Spec input `raw.crm_activity_slim@1`. Lookback 0 days; known_from not set.
- Upstream: [wmt-rev-cdi-prod.campaign_raw.crm_activity_daily_v1](crm_activity_daily_v1.md).
- Upstream: [wmt-rev-cdi-prod.campaign_raw.crm_activity_slim_v1](crm_activity_slim_v1.md).
- Upstream: [wmt-rev-cdi-prod.campaign_raw.crm_program_windows_v1](crm_program_windows_v1.md).
- Upstream: [wmt-rev-cdi-prod.persona_labeling_scratch.cce_idmap_precut_c0831_v1](cce_idmap_precut_c0831_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_features_level_2.customer_journey_campaign_context_v1](customer_journey_campaign_context_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_features_level_2.customer_journey_past_response_v1](customer_journey_past_response_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_features_level_2.customer_journey_send_fatigue_v1](customer_journey_send_fatigue_v1.md).

## Columns

Schema source: final SELECT of `tables/raw/campaign_send_history_v4/build.sql` (table not in BigQuery yet; types guessed from the same column name elsewhere, else from the name). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `send_date` | DATE | From the name: send date. | not profiled | not profiled | — | nullable |
| `channel` | STRING | vehicle: eml or push | not profiled | not profiled | — | nullable |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable |
| `customer_bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable |
| `map_source` | STRING | Map source | not profiled | not profiled | — | nullable |
| `message_id` | STRING | Braze message_id | not profiled | not profiled | — | nullable |
| `braze_campaign_id` | STRING | Braze campaign id | not profiled | not profiled | — | nullable |
| `canvas_id` | STRING | Canvas id | not profiled | not profiled | — | nullable |
| `send_rows` | INT64 | push: one per device; 2025-12-02 and 2026-02-01 are double loads | not profiled | not profiled | — | nullable |
| `source` | STRING | activity_day (crm_activity via sql 16) or crm_slim (CRM copy) | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false): test builds only (`--test --inputs migrated`) until a review and the owner settle the known issues. It replaces the old send spine `cce_camp_send_spine_c0831_v3` and is the input of `features.level_1.campaign_send_match_status@3`.
- A source day loaded more than once is counted once only when the spec lists it under `repeated_loads` (source, day, channels, times loaded); the build divides the send counts of exactly that source, day and channel. Today the list holds one day: 2026-02-01 of `raw.crm_activity_daily@1`, email and push, loaded twice. Evidence: a scan of every day of the daily table inside the send log window (2025-12-01 to 2026-05-15, buckets 0-9) found that only on that day every send count is even: email 399,398 keys and push 266,126 keys, smallest count 2, 0 odd counts. Every other day and channel has single sends and at least 1,000 keys. It is the one day listed as loaded twice in `raw.crm_program_windows@1` (`duplicate_load_dates`) and the day the old spine halved.
- Counts on every other source and day are kept as loaded, so a customer really sent a message twice keeps both sends. A day not in the list is never divided, even when its counts look doubled. A new doubled day needs a scan and a new list entry; the list is part of the build hash, so that needs a new parity approval. A listed day with a count that does not divide by its times loaded stops the build. The slim days were not scanned for repeated loads.
- Earlier notes (`raw.crm_activity_daily@1`, version 1) say 2025-12-02 was loaded twice as well. The counts say otherwise: in buckets 0-9 that day has 1,011,276 single email sends and 593,067 single push sends, so it was loaded once and is not listed in `repeated_loads` (the old spine did not halve it either).
- Not filtered to Segment R campaigns: the table keeps every email and push send, as the old spine did, because the match status counts all sends. Readers that need Segment R sends join `raw.segment_r_campaigns@2` themselves (as version 3 does on top of the old spine).
- The grain includes `map_source`: a customer whose send log ids come from both parts of the id map gets one row for each part (version 1 had the same rows but left `map_source` out of its grain). The old spine `cce_camp_send_spine_c0831_v3` is the `feb26` rows of this table.
- Only customers of buckets 0-9 are read. The old spine also held buckets 20-99.
- Version 4 was first kept for the sends after 2026-11-17 (ruling 5). The 7c move list (2026-12-14) gave the number to this rebuild. The sends after 2026-11-17 still have no source; they go into a later version once the CRM send history is refreshed.
- OWNER DECISION: the id map is frozen at the 2026-08-31 cut (cce_idmap_precut_c0831_v1) and is applied to every send day. For an earlier day a customer can be matched from facts known later. Not for historical features before 2026-08-31. The input has `known_from: 2026-08-31`, so the runner refuses earlier send days unless a test run says `--reproduce-old`.
- A send log id that the id map gives to two customers is counted for both, as the old build did.
- A day the slim copy lacks outside the send log window has no source: the build reads the daily table only inside the window (`send_start` to `send_end` of `raw.crm_program_windows@1`), so coverage asks the daily table about the missing slim days inside that window only (spec `fills_gaps_within`, the same table and columns as the SQL) and notes the others as absent, not zero. A missing slim day inside the window that the daily table lacks too is refused.
- A slim day is a day the slim copy has any row (a partition with rows), the same test the runner's coverage check uses, so the check and the build agree on which input a day is read from. A slim partition with rows but no email or push send gives that day no rows, and the daily table is not read for it. Checked 2026-12-14: inside the send log window the slim copy holds 2026-05-03 to 2026-05-15, and each of those days has email and push sends (at least 191,395 send rows per day and channel in buckets 0-9), so this gives the same rows as the version 1 rule (slim only on days with an email or push send).
- The slim copy has gaps (the old notes name about 2026-09-21 to 2026-10-08). A gap day has no row: it is absent, not zero. Email on 2024-12-21 is missing in the source (empty send log id), not zero.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `send_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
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
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
