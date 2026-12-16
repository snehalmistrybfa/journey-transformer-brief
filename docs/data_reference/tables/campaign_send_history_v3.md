# wmt-rev-cdi-prod.campaign_raw.campaign_send_history_v3

- **Logical names:** `campaign_send_history@3`, `raw.campaign_send_history@3`
- **Layer/status:** raw / slice_versioned; BigQuery: **BASE TABLE**.
- **What a row means:** One row for each customer who was sent a Segment R campaign message.
- **Declared grain:** customer_send_id. This is not a uniqueness test.
- **Partition / cluster:** cut_date / customer_bucket, customer_id.
- **Coverage:** 2026-05-31 to 2026-08-31, irregular snapshots (2 dates, median 92 days apart) (partition IDs). Gaps: all dates: 2026-05-31, 2026-08-31.
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 9,228,562,610 rows, 1.4 TB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/campaign_send_history/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2026-05-31 (column `cut_date`) |
| Last date | 2026-08-31 |
| Cadence | irregular snapshots (2 dates, median 92 days apart) (partition IDs) |
| Gaps | all dates: 2026-05-31, 2026-08-31 |
| Size of the date range | 2 partitions |
| Other date columns | none |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | input `legacy.cce_camp_send_spine_c0831_v3` known from 2026-08-31 |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 1fe12f90-0dfb-4494-ab2a-0a59384357ab) |

## Lineage

BigQuery description: "1.4a r2 send spine, cut c0531: pre-cut map c0531, approved feb26 mapping only (online-orders fill excluded); buckets 0-9, 20-99; sends 2024-12-01..2026-10-18; 2026-02-01 double load halved; email 2024-12-21 is MISSING DATA (source pcid empty), not zero; sql harness/sql/send_spine_1_4a/r2/gen_r2.py"

- Spec input `legacy.cce_camp_send_spine_c0831_v3`. Lookback 0 days; known_from 2026-08-31.
- Spec input `legacy.segr_campaign_info_v1`. Lookback 0 days; known_from not set.
- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.cce_camp_send_spine_c0831_v3](cce_camp_send_spine_c0831_v3.md).
- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.segr_campaign_info_v1](segr_campaign_info_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_features_level_1.campaign_sends_v6](campaign_sends_v6.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `braze_campaign_id` | STRING | Braze campaign id | not profiled | not profiled | — | nullable |
| `customer_bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable, cluster column 1 |
| `canvas_id` | STRING | Canvas id | not profiled | not profiled | — | nullable |
| `channel` | STRING | vehicle: eml or push | not profiled | not profiled | — | nullable |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 2 |
| `message_id` | STRING | Braze message_id | not profiled | not profiled | — | nullable |
| `campaign_id_count` | INT64 | The value counts campaign identifiers associated with the send-spine record. | not profiled | not profiled | — | nullable |
| `canvas_id_count` | INT64 | The value counts canvas identifiers associated with the send-spine record. | not profiled | not profiled | — | nullable |
| `send_date` | DATE | From the name: send date. | not profiled | not profiled | — | nullable |
| `send_rows` | INT64 | Send rows | not profiled | not profiled | — | nullable |
| `source` | STRING | Source | not profiled | not profiled | — | nullable |
| `cut_date` | DATE | Cut date | not profiled | not profiled | — | nullable, partition column |

## Quirks and traps

- NOT a rebuild of the migrated table with this key. `campaign_raw.campaign_send_history_v3` holds a copy of two old tables joined into one (`cce_camp_send_spine_c0531_v3` and `cce_camp_send_spine_c0831_v3`, told apart by `cut_date`), with 12 columns and no Segment R filter. This build reads the 08-31 table only, keeps only Segment R sends and has other columns (`customer_send_id`, `message_send_id`, `campaign_id`, `cut_id`). The name is listed in `settings/migrated_copies.yaml`, so the runner writes it to a test table only.
- OWNER DECISION: the send source is frozen at the 2026-08-31 cut (`known_from: 2026-08-31` on the input) and the id map behind it is applied to every send day; not for historical features before 2026-08-31.
- The Segment R campaign list (`segr_campaign_info_v1`) has no `known_from`: the date it was made is not recorded in this repository.
- The old v3 halved the send rows of 2026-02-01 (a double load); this build copies `send_rows` as the old table holds them, so the rule is already applied.
- One check on 2026-08-17, buckets 0-9: 659,609 rows and 659,609 distinct (customer, channel, message) keys, so `customer_send_id` is unique for that day. Other days are not checked yet; the check `unique_grain` does it on the run.
- The old send source for the 05-31 cut holds the same rows (inventory), so only the 08-31 cut is read.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `braze_campaign_id` | SYN-BRAZ-1 | SYN-BRAZ-2 | SYN-BRAZ-3 |
| `customer_bucket` | 3 | 7 | 0 |
| `canvas_id` | syn_canvas_id_1 | syn_canvas_id_2 | syn_canvas_id_3 |
| `channel` | OG | DOTCOM | STORE |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `message_id` | SYN-MESS-1 | SYN-MESS-2 | SYN-MESS-3 |
| `campaign_id_count` | SYN-CAMP-1 | SYN-CAMP-2 | SYN-CAMP-3 |
| `canvas_id_count` | 1 | 3 | 0 |
| `send_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `send_rows` | 1 | 3 | 0 |
| `source` | syn_source_1 | syn_source_2 | syn_source_3 |
| `cut_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
