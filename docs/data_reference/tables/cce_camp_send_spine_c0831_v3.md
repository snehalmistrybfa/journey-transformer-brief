# wmt-rev-cdi-prod.persona_labeling_campaign.cce_camp_send_spine_c0831_v3

- **Logical names:** `legacy.cce_camp_send_spine_c0831_v3`
- **Layer/status:** — / —; BigQuery: **BASE TABLE**.
- **What a row means:** "1.4a r2 send spine, cut c0831: pre-cut map c0831, approved feb26 mapping only (online-orders fill excluded); buckets 0-9, 20-99; sends 2024-12-01..2026-10-18; 2026-02-01 double load halved; email 2024-12-21 is MISSING DATA (source pcid empty), not zero; sql harness/sql/send_spine_1_4a/r2/gen_r2.py"
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** send_date / bucket, channel, cust_uniq_id.
- **Coverage:** 2024-12-01 to 2026-10-18, daily (partition IDs). Gaps: none (no missing day between first and last).
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 4,614,281,305 rows, 701.2 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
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
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-12-12 |
| Last changed in BigQuery | 2026-12-12 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 62a2e7e7-8ebc-4b5a-9733-70e69c6ef34d) |

## Lineage

BigQuery description: "1.4a r2 send spine, cut c0831: pre-cut map c0831, approved feb26 mapping only (online-orders fill excluded); buckets 0-9, 20-99; sends 2024-12-01..2026-10-18; 2026-02-01 double load halved; email 2024-12-21 is MISSING DATA (source pcid empty), not zero; sql harness/sql/send_spine_1_4a/r2/gen_r2.py"

- Downstream: [wmt-rev-cdi-prod.campaign_raw.campaign_send_history_v3](campaign_send_history_v3.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `send_date` | DATE | From the name: send date. | not profiled | not profiled | — | nullable, partition column |
| `channel` | STRING | vehicle: eml or push | not profiled | not profiled | — | nullable, cluster column 2 |
| `cust_uniq_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 3 |
| `bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable, cluster column 1 |
| `message_id` | STRING | Braze message_id | not profiled | not profiled | — | nullable |
| `braze_campaign_id` | STRING | Braze campaign id | not profiled | not profiled | — | nullable |
| `canvas_id` | STRING | Canvas id | not profiled | not profiled | — | nullable |
| `n_campaign_ids` | INT64 | The value counts campaign identifiers associated with the send-spine record. | not profiled | not profiled | — | nullable |
| `n_canvas_ids` | INT64 | The value counts canvas identifiers associated with the send-spine record. | not profiled | not profiled | — | nullable |
| `send_rows` | INT64 | push: one per device; 2025-12-02 and 2026-02-01 are double loads | not profiled | not profiled | — | nullable |
| `src` | STRING | Source | not profiled | not profiled | — | nullable |
| `cut_date` | DATE | Cut date | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `send_date` | 2026-10-18 | 2026-10-09 | 2026-09-08 |
| `channel` | OG | DOTCOM | STORE |
| `cust_uniq_id` | 1 | 3 | 0 |
| `bucket` | 3 | 7 | 0 |
| `message_id` | SYN-MESS-1 | SYN-MESS-2 | SYN-MESS-3 |
| `braze_campaign_id` | SYN-BRAZ-1 | SYN-BRAZ-2 | SYN-BRAZ-3 |
| `canvas_id` | syn_canvas_id_1 | syn_canvas_id_2 | syn_canvas_id_3 |
| `n_campaign_ids` | SYN-N-1 | SYN-N-2 | SYN-N-3 |
| `n_canvas_ids` | 1 | 3 | 0 |
| `send_rows` | 1 | 3 | 0 |
| `src` | syn_src_1 | syn_src_2 | syn_src_3 |
| `cut_date` | 2026-10-18 | 2026-10-09 | 2026-09-08 |

## Evidence

- TABLES: `773b42e7-d16d-4516-8f60-ab1ab2ac089d` (dataset metadata query).
- COLUMNS: `6803b089-5f44-4930-9fc0-9d16f6553e18` (dataset metadata query).
- COLUMN_FIELD_PATHS: `5c8cb28c-f1fd-4a5f-a393-5cb5db1cf073` (dataset metadata query).
- TABLE_OPTIONS: `2ead557b-3918-4f32-8cf4-59276b76599e` (dataset metadata query).
- PARTITIONS: `1fbce3ed-5d49-49c9-be88-5331e9283eb5` (dataset metadata query).
- VIEWS: `73ef7705-e502-461b-858d-0e2dd8c2d81a` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
