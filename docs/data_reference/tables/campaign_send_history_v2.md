# wmt-rev-cdi-prod.campaign_raw.campaign_send_history_v2

- **Logical names:** `campaign_send_history@2`, `raw.campaign_send_history@2`
- **Layer/status:** raw / slice_versioned; BigQuery: **CLONE**.
- **What a row means:** The clean send history: one row for each customer who was sent an email or push message on a day.
- **Declared grain:** send_date, channel, customer_id, message_id. This is not a uniqueness test.
- **Partition / cluster:** send_date / customer_bucket, channel, customer_id.
- **Coverage:** 2024-12-01 to 2026-10-18, daily (partition IDs). Gaps: none (no missing day between first and last).
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** 4,658,168,416 rows, 634.4 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/campaign_send_history_v2/spec.yaml` (see sibling README and SQL)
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
| known_from | input `raw.campaign_send_history@1` known from 2026-08-31 |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 1fe12f90-0dfb-4494-ab2a-0a59384357ab) |

## Lineage

BigQuery description: "task 1.4a send spine (clean): one row per customer x channel x message x send day; pre-cut id map c0831; buckets 0-9, 20-99; sends 2024-12-01..2026-10-18 (maturity cut-off 2026-11-17 minus 30 days); built from cce_camp_send_spine_v1 keeping one row per key; sql harness/sql/send_spine_1_4a/spine_v2_dedup.sql"

- Spec input `raw.campaign_send_history@1`. Lookback 0 days; known_from 2026-08-31.
- Upstream: [wmt-rev-cdi-prod.campaign_raw.campaign_send_history_v1](campaign_send_history_v1.md).
- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.cce_camp_send_spine_v2](cce_camp_send_spine_v2.md).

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

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated v2 table is not replaced. Sample build only: see the known issues.
- NOT a v2 rebuild of the migrated table: only customers of buckets 0-9 are read, while the old table also holds buckets 20-99. The migrated v2 table stays the real one and this build must not fill it.
- Reads the migrated v1 table (raw.campaign_send_history@1), not the version 1 build in campaign_send_history_v1. Both are keyed by the same rule; the clean-up only matters for the migrated v1, which holds repeated sends. In a test run (`--test`) the key resolves to the test copy of the version 1 build, not the migrated v1, so there the clean-up changes little.
- The old query kept any one row among equal-ranked repeats. This build adds tie-breaks (more send rows, then map source, Braze campaign id, canvas id) so the same input always gives the same output. Where repeats differ, the migrated v2 may hold another row.
- Parity (D2 check, week 2026-03-02..08, buckets 0-9): every value difference sits on the 201 keys where the migrated v1 holds two rows that differ only in map_source (coim_precut and feb26) and sometimes send_rows; the other 4,353,463 keys match. The old query picked between the two at random (on 11 of the 18 customers with more than one such key it picked both ways), so no fixed rule rebuilds its choice: 109 map_source and 18 send_rows differences (+28 send rows) remain. DECISION 2026-12-14 (d2_decide_opus5): version 2 is kept (version 1 is not one row per key either, so the clean-up is still needed, and nothing is retired) and this difference is accepted as bounded: the grade KNOWN-TIE (never PASS) holds only for this folder, only for that week, only for this build_hash (5d8d566b...), and only when the record shows exactly 4,353,664 rows on each side, 0 keys missing, 0 duplicate keys, 109 rows with different values (map_source 109, send_rows 18, every other column 0), equal null counts and sums except send_rows +28. Any other number is a FAIL. The migrated v2 table stays the real one.
- OWNER DECISION: inherits the id map date issue of version 1 (the map is frozen at 2026-08-31 and applied to every send day); not for historical features before 2026-08-31. The input has `known_from: 2026-08-31`.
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
