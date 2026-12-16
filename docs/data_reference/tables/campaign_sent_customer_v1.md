# wmt-rev-cdi-prod.persona_labeling_campaign.campaign_sent_customer_v1

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2025-12-01 to 2026-05-15, daily (distinct values of `first_send`). Gaps: none (no missing day between first and last).
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 141,382,954 rows, 18.6 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2025-12-01 (column `first_send`) |
| Last date | 2026-05-15 |
| Cadence | daily (distinct values of `first_send`) |
| Gaps | none (no missing day between first and last) |
| Size of the date range | 166 distinct dates; about 141,383,000 rows; NULL dates in 0 rows |
| Other date columns | `last_send` runs 2025-12-01 to 2026-05-15 |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-11-17 |
| Last changed in BigQuery | 2026-11-17 |
| Evidence | aggregate query job dd0aabd4-ad04-410d-a953-c2958f92c0c3 |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_raw.crm_sent_customer_totals_v1](crm_sent_customer_totals_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `channel` | STRING | vehicle: eml or push | not profiled | not profiled | — | nullable, cluster column 1 |
| `pcid` | STRING | This is the normalized identifier for a campaign send-log record. | not profiled | not profiled | — | nullable |
| `cust_uniq_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 2 |
| `customer_message_days` | INT64 | Customer message days | not profiled | not profiled | — | nullable |
| `send_days` | INT64 | Send days | not profiled | not profiled | — | nullable |
| `messages` | INT64 | Messages | not profiled | not profiled | — | nullable |
| `send_rows` | INT64 | push: one per device; 2025-12-02 and 2026-02-01 are double loads | not profiled | not profiled | — | nullable |
| `delivered` | INT64 | Delivered | not profiled | not profiled | — | nullable |
| `opened` | INT64 | human open; machine opens excluded | not profiled | not profiled | — | nullable |
| `clicked` | INT64 | Clicked | not profiled | not profiled | — | nullable |
| `unsubscribed` | INT64 | Unsubscribed | not profiled | not profiled | — | nullable |
| `visited` | INT64 | Visited | not profiled | not profiled | — | nullable |
| `converted` | INT64 | Converted | not profiled | not profiled | — | nullable |
| `first_send` | DATE | First send | not profiled | not profiled | — | nullable |
| `last_send` | DATE | Last send | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `channel` | OG | DOTCOM | STORE |
| `pcid` | syn_pcid_1 | syn_pcid_2 | syn_pcid_3 |
| `cust_uniq_id` | 1 | 3 | 0 |
| `customer_message_days` | 1 | 3 | 0 |
| `send_days` | 1 | 3 | 0 |
| `messages` | 1 | 3 | 0 |
| `send_rows` | 1 | 3 | 0 |
| `delivered` | 1 | 3 | 0 |
| `opened` | 1 | 3 | 0 |
| `clicked` | 1 | 3 | 0 |
| `unsubscribed` | 1 | 3 | 0 |
| `visited` | 1 | 3 | 0 |
| `converted` | 1 | 3 | 0 |
| `first_send` | 2026-05-15 | 2026-05-06 | 2026-04-05 |
| `last_send` | 2026-05-15 | 2026-05-06 | 2026-04-05 |

## Evidence

- TABLES: `773b42e7-d16d-4516-8f60-ab1ab2ac089d` (dataset metadata query).
- COLUMNS: `6803b089-5f44-4930-9fc0-9d16f6553e18` (dataset metadata query).
- COLUMN_FIELD_PATHS: `5c8cb28c-f1fd-4a5f-a393-5cb5db1cf073` (dataset metadata query).
- TABLE_OPTIONS: `2ead557b-3918-4f32-8cf4-59276b76599e` (dataset metadata query).
- PARTITIONS: `1fbce3ed-5d49-49c9-be88-5331e9283eb5` (dataset metadata query).
- VIEWS: `73ef7705-e502-461b-858d-0e2dd8c2d81a` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
