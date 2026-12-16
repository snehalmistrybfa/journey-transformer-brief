# wmt-rev-cdi-prod.campaign_raw.crm_push_attempts_daily_v1

- **Logical names:** `crm_push_attempts_daily@1`
- **Layer/status:** raw / slice_versioned; BigQuery: **CLONE**.
- **What a row means:** For each customer and day with a push hand-off to Braze by the decision engine, or a Braze campaign push send that the engine did not hand off: how many send attempts, how many hand-offs were refused or had no Braze send, how many other batch sends, and how many trigger hand-offs (with post-purchase and unnamed canvases counted apart).
- **Declared grain:** day, customer_id. This is not a uniqueness test.
- **Partition / cluster:** day / customer_id.
- **Coverage:** 2026-06-01 to 2026-11-16, daily (partition IDs). Gaps: none (no missing day between first and last).
- **Known lag:** 2 days per spec; not a measured freshness guarantee.
- **Rows and size:** 6,657,348,061 rows, 554.1 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/crm_push_attempts_daily/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2026-06-01 (column `day`) |
| Last date | 2026-11-16 |
| Cadence | daily (partition IDs) |
| Gaps | none (no missing day between first and last) |
| Size of the date range | 169 partitions |
| Other date columns | none |
| Known lag | 2 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | input `legacy.cce_idmap_precut_c0831_v1` known from 2026-08-31 |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 1fe12f90-0dfb-4494-ab2a-0a59384357ab) |

## Lineage

BigQuery description: "campaign_push_attempt_day_v1: customer x day push send attempts and failed deliveries (round 6 Plan B, cmp-mechanics). sql/90_campaign/108-110. No outcomes."

- Spec input `legacy.cce_idmap_precut_c0831_v1`. Lookback 0 days; known_from 2026-08-31.
- Spec input `raw.crm_activity_slim@1`. Lookback 1 days; known_from not set.
- Spec input `raw.crm_message_campaign_names_window_b@1`. Lookback 0 days; known_from not set.
- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.campaign_push_attempt_day_v1](campaign_push_attempt_day_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `day` | DATE | UTC date of the AE hand-off (activated row); for other_batch_sends, UTC date of the Braze send | not profiled | not profiled | — | nullable, partition column |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 1 |
| `key_source` | STRING | pcid (unique PCID map), hem_cas (email hash -> CAS 2026-04-20, unique owner) or both | not profiled | not profiled | — | nullable |
| `plan_local_date` | DATE | date part of the AE batch plan schedule_date: the planned send day in the customer own time zone (day 0 for B2) | not profiled | not profiled | — | nullable |
| `push_batch_send_attempt_count` | INT64 | The count of distinct push messages handed off in batch send attempts. | not profiled | not profiled | — | nullable |
| `push_batch_handoff_non_2xx_count` | INT64 | Number of batch push handoffs with a response status outside the successful 2xx range. | not profiled | not profiled | — | nullable |
| `push_batch_handoff_without_send_count` | INT64 | This counts push batch hand-offs for the customer and day that had no matching send event that day or the next day. | not profiled | not profiled | — | nullable |
| `other_batch_sends` | INT64 | Braze campaign push sends on the day with no AE batch hand-off of the same pcid and message_id that day or the day before (a late send of a plan of the previous day is not a new attempt) | not profiled | not profiled | — | nullable |
| `push_trigger_handoff_count` | INT64 | This counts push trigger canvas entries handed off for the customer and day, excluding post-purchase canvases. | not profiled | not profiled | — | nullable |
| `push_unnamed_trigger_handoff_count` | INT64 | This counts trigger hand-offs for the customer and day where the canvas has no name. | not profiled | not profiled | — | nullable |
| `push_post_purchase_handoff_count` | INT64 | This counts post-purchase canvas hand-offs for the customer and day. | not profiled | not profiled | — | nullable |
| `first_batch_attempt_timestamp` | TIMESTAMP | First batch attempt timestamp | not profiled | not profiled | — | nullable |
| `planned_local_time` | STRING | time part of the AE batch plan schedule_date (14:00, customer local time; SQL 112) | not profiled | not profiled | — | nullable |
| `copy_gap_day` | BOOL | Copy gap day | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated v1 table is not replaced. Sample build only: see the known issues.
- Strict parity stays FAIL (2026-09-07 to 2026-09-13); keep the migrated copy. (1) C1, id map: 80,628 old-only, 372,639 new-only, and 66,916 changed rows (consistent with C1). (2) C2, old email-hash fallback (`key_source` `hem_cas`/`both`): 578 old-only and 36,221 changed rows.
- NOT a v1 rebuild of the migrated table: only customers of buckets 0-9 whose id is in the frozen id map are read, while the old builder kept every id (and mapped them with the November 2026 id map, which the leak guard bans). The migrated v1 table stays the real one and this build must not fill it. A faithful full build needs a bucket-range placeholder and a safe way to keep unmapped ids (a later version).
- OWNER DECISION: the id map is frozen at the 2026-08-31 cut (cce_idmap_precut_c0831_v1; orders to 2026-08-31 fill gaps) and is applied to every date in the range. For an earlier date a customer can be matched, or given a different customer, from facts known later. Kept as is for v1; not for historical features before 2026-08-31.
- The old build also gave a customer to ids that had none in the id map by following the email hash through a 2026-04-20 snapshot of the customer account system (key_source `hem_cas` or `both`). That route is not read here, so `key_source` is always `pcid` and the customers it added are missing.
- The old table marked `copy_gap_day` from a fixed list of days written in Python (2026-09-21 for 19 days, 2026-11-03 and 2026-11-04). Here a day is a copy gap when the slim copy holds no push send row at all that day; the two rules can differ.
- A hand-off with no Braze send the same or the next day counts as a failed delivery. A gap in the slim copy can make this look like a failure; check `copy_gap_day`.
- The canvas names come from window B only (`raw.crm_message_campaign_names_window_b`), as in the old script.
- Parity grade KNOWN-DIFF by owner decision (DECISIONS.md 2026-12-15; d1all record, 2026-09-07..13, buckets 0-9). Cause: the frozen id map (the owner's choice; the old rows were keyed through the November map, which the leak guard bans) plus the old email-hash fallback (C2: the new build has no such fallback). Measured C2 counts: missing_in_new 81,206 = 80,628 old key_source pcid + 576 hem_cas + 2 both; missing_in_old 372,639; 103,137 changed rows, of which 36,221 have old key_source hem_cas or both (35,708 differ only in key_source). The id-map share of the difference is NOT measured: the table keeps no send log id and the slim activity copy it reads has no old customer id, so no key can be traced to send rows (jobs/d3_fails2). The grader pins the exact counts, window and build (tools/parity_grader.py `DECISIONS`); any other number is a FAIL. The compare itself stays strict. Push parity is not loosened: the comparison still counts every difference; only this build's grade is an owner decision.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `day` | 2026-11-16 | 2026-11-07 | 2026-10-07 |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `key_source` | syn_key_source_1 | syn_key_source_2 | syn_key_source_3 |
| `plan_local_date` | 2026-11-16 | 2026-11-07 | 2026-10-07 |
| `push_batch_send_attempt_count` | 1 | 3 | 0 |
| `push_batch_handoff_non_2xx_count` | 1 | 3 | 0 |
| `push_batch_handoff_without_send_count` | 1 | 3 | 0 |
| `other_batch_sends` | 1 | 3 | 0 |
| `push_trigger_handoff_count` | 1 | 3 | 0 |
| `push_unnamed_trigger_handoff_count` | 1 | 3 | 0 |
| `push_post_purchase_handoff_count` | 1 | 3 | 0 |
| `first_batch_attempt_timestamp` | 2026-11-16 10:10:00 | 2026-11-07 10:11:00 | 2026-10-07 10:12:00 |
| `planned_local_time` | syn_planned_loca_1 | syn_planned_loca_2 | syn_planned_loca_3 |
| `copy_gap_day` | true | false | false |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
