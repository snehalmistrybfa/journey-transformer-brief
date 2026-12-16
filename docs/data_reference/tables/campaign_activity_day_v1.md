# wmt-rev-cdi-prod.persona_labeling_campaign.campaign_activity_day_v1

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2025-12-01 to 2026-05-15, daily (partition IDs). Gaps: none (no missing day between first and last).
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 15,822,280,350 rows, 3.8 TB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2025-12-01 (column `activity_date`) |
| Last date | 2026-05-15 |
| Cadence | daily (partition IDs) |
| Gaps | none (no missing day between first and last) |
| Size of the date range | 166 partitions |
| Other date columns | none |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-11-17 |
| Last changed in BigQuery | 2026-11-17 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 62a2e7e7-8ebc-4b5a-9733-70e69c6ef34d) |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_raw.crm_activity_daily_v1](crm_activity_daily_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `activity_date` | DATE | From the name: activity date. | not profiled | not profiled | — | nullable, partition column |
| `channel` | STRING | vehicle: eml or push | not profiled | not profiled | — | nullable, cluster column 1 |
| `pcid` | STRING | normalised PCID LOWER(REPLACE(pcid, "-", "")) | not profiled | not profiled | — | nullable, cluster column 3 |
| `cust_uniq_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable |
| `message_id` | STRING | Braze message_id | not profiled | not profiled | — | nullable, cluster column 2 |
| `braze_campaign_id` | STRING | Braze campaign id | not profiled | not profiled | — | nullable |
| `variation_id` | STRING | Variation id | not profiled | not profiled | — | nullable |
| `canvas_id` | STRING | Canvas id | not profiled | not profiled | — | nullable |
| `canvas_variation_id` | STRING | Canvas variation id | not profiled | not profiled | — | nullable |
| `step_id` | STRING | Step id | not profiled | not profiled | — | nullable |
| `msg_type` | STRING | Message type | not profiled | not profiled | — | nullable |
| `send_rows` | INT64 | push: one per device; 2025-12-02 and 2026-02-01 are double loads | not profiled | not profiled | — | nullable |
| `delivery_rows` | INT64 | Delivery rows | not profiled | not profiled | — | nullable |
| `open_rows` | INT64 | Open rows | not profiled | not profiled | — | nullable |
| `machineopen_rows` | INT64 | This counts campaign activity rows classified as machine opens for the day. | not profiled | not profiled | — | nullable |
| `click_rows` | INT64 | Click rows | not profiled | not profiled | — | nullable |
| `unsubscribe_rows` | INT64 | Unsubscribe rows | not profiled | not profiled | — | nullable |
| `bounce_rows` | INT64 | bounce + softbounce | not profiled | not profiled | — | nullable |
| `visit_rows` | INT64 | omniture visit with this message_id | not profiled | not profiled | — | nullable |
| `conversion_rows` | INT64 | omniture conversion with this message_id | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `activity_date` | 2026-05-15 | 2026-05-06 | 2026-04-05 |
| `channel` | OG | DOTCOM | STORE |
| `pcid` | syn_pcid_1 | syn_pcid_2 | syn_pcid_3 |
| `cust_uniq_id` | 1 | 3 | 0 |
| `message_id` | SYN-MESS-1 | SYN-MESS-2 | SYN-MESS-3 |
| `braze_campaign_id` | SYN-BRAZ-1 | SYN-BRAZ-2 | SYN-BRAZ-3 |
| `variation_id` | syn_variation_id_1 | syn_variation_id_2 | syn_variation_id_3 |
| `canvas_id` | syn_canvas_id_1 | syn_canvas_id_2 | syn_canvas_id_3 |
| `canvas_variation_id` | syn_canvas_varia_1 | syn_canvas_varia_2 | syn_canvas_varia_3 |
| `step_id` | syn_step_id_1 | syn_step_id_2 | syn_step_id_3 |
| `msg_type` | syn_msg_type_1 | syn_msg_type_2 | syn_msg_type_3 |
| `send_rows` | 1 | 3 | 0 |
| `delivery_rows` | 1 | 3 | 0 |
| `open_rows` | 1 | 3 | 0 |
| `machineopen_rows` | 1 | 3 | 0 |
| `click_rows` | 1 | 3 | 0 |
| `unsubscribe_rows` | 1 | 3 | 0 |
| `bounce_rows` | 1 | 3 | 0 |
| `visit_rows` | 1 | 3 | 0 |
| `conversion_rows` | 1 | 3 | 0 |

## Evidence

- TABLES: `773b42e7-d16d-4516-8f60-ab1ab2ac089d` (dataset metadata query).
- COLUMNS: `6803b089-5f44-4930-9fc0-9d16f6553e18` (dataset metadata query).
- COLUMN_FIELD_PATHS: `5c8cb28c-f1fd-4a5f-a393-5cb5db1cf073` (dataset metadata query).
- TABLE_OPTIONS: `2ead557b-3918-4f32-8cf4-59276b76599e` (dataset metadata query).
- PARTITIONS: `1fbce3ed-5d49-49c9-be88-5331e9283eb5` (dataset metadata query).
- VIEWS: `73ef7705-e502-461b-858d-0e2dd8c2d81a` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
