# wmt-rev-cdi-prod.campaign_features_level_1.campaign_send_match_status_v3

- **Logical names:** `campaign_send_match_status@3`
- **Layer/status:** features.level_1 / slice_versioned; BigQuery: **BASE TABLE**.
- **What a row means:** For each customer in the frozen id map of a cut: how the customer's send log ids were matched, and how many sends the customer has in the send history.
- **Declared grain:** cut_date, customer_id. This is not a uniqueness test.
- **Partition / cluster:** cut_date / customer_bucket, customer_id.
- **Coverage:** 2026-05-31 to 2026-08-31, irregular snapshots (2 dates, median 92 days apart) (partition IDs). Gaps: all dates: 2026-05-31, 2026-08-31.
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** 38,101,862 rows, 2.3 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/features/level_1/campaign_send_match_status_v3/spec.yaml` (see sibling README and SQL)
- **Profile:** 6d4e4717-757f-4936-a4b1-625f6f37c3ac.

## Dates

| Item | Value |
| --- | --- |
| First date | 2026-05-31 (column `cut_date`) |
| Last date | 2026-08-31 |
| Cadence | irregular snapshots (2 dates, median 92 days apart) (partition IDs) |
| Gaps | all dates: 2026-05-31, 2026-08-31 |
| Size of the date range | 2 partitions |
| Other date columns | none |
| Known lag | 1 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | input `legacy.cce_idmap_precut_c0831_v1` known from 2026-08-31; input `raw.campaign_send_history@4` known from 2026-08-31 |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 2fb1a33a-6e47-40b3-ba3a-f03fc42948e7) |

## Lineage

BigQuery description: "1.4a r2: per-customer pre-cut map status (c0531) and send counts with and without the online-orders fill; buckets 0-9, 20-99; sql harness/sql/send_spine_1_4a/r2/gen_r2.py"

- Spec input `legacy.cce_idmap_precut_c0831_v1`. Lookback 0 days; known_from 2026-08-31.
- Spec input `raw.campaign_send_history@4`. Lookback 0 days; known_from 2026-08-31.

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `customer_bucket` | INT64 | Customer bucket | 0.000 | 10 | — | nullable, cluster column 1 |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | 0.000 | 2140552 | — | nullable, cluster column 2 |
| `map_status` | STRING | Map status | 0.000 | 2 | — | nullable |
| `february_2026_customer_mapping_count` | INT64 | Number of customer ID mappings from the approved February 2026 source. | 0.000 | 70 | mean 1.115, p50 1, p95 2 | nullable |
| `fallback_customer_mapping_count` | INT64 | Number of customer ID mappings that came from sources other than the approved February mapping. | 0.000 | 51 | mean 0.088, p50 0, p95 1 | nullable |
| `sends_default` | INT64 | Sends default | 0.000 | 8331 | — | nullable |
| `sends_fill` | INT64 | Sends fill | 0.000 | 820 | — | nullable |
| `cut_date` | DATE | Cut date | 0.000 | 1 | — | nullable, partition column |

## Quirks and traps

- Switched off (enabled: false): test builds only, on `raw.campaign_send_history@4`, until the owner settles the known issues; the migrated v3 table is not replaced. Sample build only: see the known issues.
- NOT a v3 rebuild of the migrated table. The migrated v3 table (two slices, one for each cut date) stays the real one and this build must not fill it. This build covers the 2026-08-31 slice only, takes only customers of buckets 0-9 (the old slices also held buckets 20-99), and counts sends only inside the build range.
- Sends are counted from the build range, and the id map input has `known_from: 2026-08-31`, so the runner refuses a range that starts before that day. The old table counted every send of the send history up to 2026-10-18 (about 2024-12-01 on). The sends columns of this build are therefore not comparable with the migrated table; it is a changed rule.
- The 2026-05-31 slice is not built. In the old table it holds the status of the customers in the May id map with sends taken from the send history keyed by the August map (the old SQL header says `sends_fill` there is an August-keyed diagnostic, not a clean May remap). A build of it needs the May id map as its own input (known from 2026-05-31) and one build per cut; that is a later version. The slice stays in the migrated copy.
- Build once over one full window (`full_window_only`): the key (cut date, customer) has no day, so two date ranges would write two partial rows for one customer. A rebuild is a new version, never an append.
- A build over the spec window needs `raw.campaign_send_history@4` filled over the same window first (about 12 GB a day on the days of the slim copy). The test build of 2026-12-14 used a seven-day window (2026-01-29 to 2026-02-04) from a copy of the spec tree with only `window` changed; see `parity/comparisons/shr1/summary.txt` and, after the review fixes, `parity/comparisons/shr2/summary.txt` (equal on every customer).
- Full-range diagnostic only: `cut_date` is the date of the id map; the sends are counted over the build range, which lies after the cut. Never use the totals as historical as-of features. A customer missing from the table has no id in the map at all (no mapping); a customer with 0 sends was matched but not sent in the range.
- The old SQL halved `send_rows` on 2026-02-01 for rows copied from the day table (a doubled load), with the date written in it. This build reads `raw.campaign_send_history@4` (7c move list M3), which counts that day once because its spec lists it under `repeated_loads` (see its README); the date is not in either SQL file. The old builder also left out the source `cds_crm_activity` and deduplicated whole rows; version 4 has neither that source nor duplicate keys (its `unique_grain` check), so the build adds up `send_rows` as they are.
- `cut_date` is read from the id map (every row of the map holds it) instead of being written in the SQL. If the map table has rows with two cut dates, the value is one of them.
- OWNER DECISION: the id map is frozen at the 2026-08-31 cut and is applied to every send in the range; the send history is keyed with the same map. Both inputs have `known_from: 2026-08-31`.
- The inventory also listed `crm_activity_daily_v1` and the new id map `customer_id_map_v1` as inputs. The SQL reads neither: it reads the old id map tables (one for each cut) and the send history. The new build names the old id map table because a level 1 table reads only raw or old tables.
- This table has the old name `legacy.cce_camp_send_mapstatus_c0831_v3`, which is the bucket key table of many raw and level 1 specs (see the README). Those specs read its old columns (`cust_uniq_id`, `bucket`) and keep reading the old table until the owner moves them; this new table has `customer_id` and `customer_bucket`.
- Withheld

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `customer_bucket` | 3 | 7 | 0 |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `map_status` | syn_map_status_1 | syn_map_status_2 | syn_map_status_3 |
| `february_2026_customer_mapping_count` | 1 | 3 | 0 |
| `fallback_customer_mapping_count` | 1 | 3 | 0 |
| `sends_default` | 1 | 3 | 0 |
| `sends_fill` | 1 | 3 | 0 |
| `cut_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |

## Evidence

- TABLES: `4c9d50ad-e164-4cfb-842f-e001439ffab7` (dataset metadata query).
- COLUMNS: `3b09b2ef-a05f-43d7-ab5d-121ad657bf6f` (dataset metadata query).
- COLUMN_FIELD_PATHS: `7f93efb6-97db-4c65-9cad-bdc3ed80ee36` (dataset metadata query).
- TABLE_OPTIONS: `776804fe-79ec-42c8-95a4-8ac5c3a0f002` (dataset metadata query).
- PARTITIONS: `d9656a29-137a-4f55-a6ee-d3a45d05e13c` (dataset metadata query).
- VIEWS: `cb209182-63b2-4c23-bae2-b76d783fca57` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
