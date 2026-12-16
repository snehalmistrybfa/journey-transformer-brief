# wmt-rev-cdi-prod.campaign_raw.crm_activity_daily_v1

- **Logical names:** `crm_activity_daily@1`, `raw.crm_activity_daily@1`
- **Layer/status:** raw / slice_versioned; BigQuery: **CLONE**.
- **What a row means:** For each day, channel, send log id and Braze message id: how many send, delivery, open, machine open, click, unsubscribe, bounce, visit and conversion rows the CRM send log holds, plus the message's Braze ids.
- **Declared grain:** activity_date, channel, campaign_send_log_id, message_id. This is not a uniqueness test.
- **Partition / cluster:** activity_date / channel, message_id, campaign_send_log_id.
- **Coverage:** 2025-12-01 to 2026-05-15, daily (partition IDs). Gaps: none (no missing day between first and last).
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** 15,822,280,350 rows, 3.8 TB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/crm_activity_daily/spec.yaml` (see sibling README and SQL)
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
| Known lag | 1 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | input `legacy.cce_idmap_precut_c0831_v1` known from 2026-08-31 |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 1fe12f90-0dfb-4494-ab2a-0a59384357ab) |

## Lineage

BigQuery description: "campaign_activity_day_v1: compact daily copy of crm_activity (eml, push). sql/90_campaign/15-16"

- Spec input `legacy.crm_activity`. Lookback 0 days; known_from not set.
- Spec input `legacy.cce_idmap_precut_c0831_v1`. Lookback 0 days; known_from 2026-08-31.
- Upstream: [wmt-mnm-core-intel.cds_core.crm_activity](crm_activity.md).
- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.campaign_activity_day_v1](campaign_activity_day_v1.md).
- Upstream: [wmt-rev-cdi-prod.persona_labeling_scratch.cce_idmap_precut_c0831_v1](cce_idmap_precut_c0831_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_raw.campaign_send_history_v1](campaign_send_history_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_raw.campaign_send_history_v4](campaign_send_history_v4.md).
- Downstream: [wmt-rev-cdi-prod.campaign_raw.crm_engagement_daily_v1](crm_engagement_daily_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_raw.crm_unsubscribes_daily_v1](crm_unsubscribes_daily_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `activity_date` | DATE | From the name: activity date. | not profiled | not profiled | — | nullable, partition column |
| `channel` | STRING | vehicle: eml or push | not profiled | not profiled | — | nullable, cluster column 1 |
| `campaign_send_log_id` | STRING | This is the normalized identifier for a campaign send-log record. | not profiled | not profiled | — | nullable, cluster column 3 |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable |
| `message_id` | STRING | Braze message_id | not profiled | not profiled | — | nullable, cluster column 2 |
| `braze_campaign_id` | STRING | Braze campaign id | not profiled | not profiled | — | nullable |
| `variation_id` | STRING | Variation id | not profiled | not profiled | — | nullable |
| `canvas_id` | STRING | Canvas id | not profiled | not profiled | — | nullable |
| `canvas_variation_id` | STRING | Canvas variation id | not profiled | not profiled | — | nullable |
| `step_id` | STRING | Step id | not profiled | not profiled | — | nullable |
| `message_type` | STRING | Message type | not profiled | not profiled | — | nullable |
| `send_rows` | INT64 | push: one per device; 2025-12-02 and 2026-02-01 are double loads | not profiled | not profiled | — | nullable |
| `delivery_rows` | INT64 | Delivery rows | not profiled | not profiled | — | nullable |
| `open_rows` | INT64 | Open rows | not profiled | not profiled | — | nullable |
| `machine_open_row_count` | INT64 | This counts campaign activity rows classified as machine opens for the day. | not profiled | not profiled | — | nullable |
| `click_rows` | INT64 | Click rows | not profiled | not profiled | — | nullable |
| `unsubscribe_rows` | INT64 | Unsubscribe rows | not profiled | not profiled | — | nullable |
| `bounce_rows` | INT64 | bounce + softbounce | not profiled | not profiled | — | nullable |
| `visit_rows` | INT64 | omniture visit with this message_id | not profiled | not profiled | — | nullable |
| `conversion_rows` | INT64 | omniture conversion with this message_id | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated v1 table is not replaced. Sample build only: see the known issues.
- The leak guard bans the November PCID-to-customer map, which was created after the cut. It is not a runner input; use only the declared frozen ID map.
- 2025-12-02 and 2026-02-01 were loaded twice in the send log: send_rows on those days are doubled (push and email).
- Only send log ids that map to a customer in buckets 0-9 are kept. Unmapped ids are left out, which the full table keeps (customer_id NULL).
- NOT a v1 rebuild of the migrated table: only customers of buckets 0-9 whose id is in the frozen id map are read, while the old builder kept every id. The migrated v1 table stays the real one and this build must not fill it. A faithful full build needs a bucket-range placeholder and a safe way to keep unmapped ids (a later version).
- OWNER DECISION: the id map is frozen at the 2026-08-31 cut (cce_idmap_precut_c0831_v1; orders to 2026-08-31 fill gaps) and is applied to every date in the range. For an earlier date (March, 17 August) a customer can be matched, or given a different customer, from facts known later. Kept as is for v1; not for historical features before 2026-08-31.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `activity_date` | 2026-05-15 | 2026-05-06 | 2026-04-05 |
| `channel` | OG | DOTCOM | STORE |
| `campaign_send_log_id` | syn_campaign_sen_1 | syn_campaign_sen_2 | syn_campaign_sen_3 |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `message_id` | SYN-MESS-1 | SYN-MESS-2 | SYN-MESS-3 |
| `braze_campaign_id` | SYN-BRAZ-1 | SYN-BRAZ-2 | SYN-BRAZ-3 |
| `variation_id` | syn_variation_id_1 | syn_variation_id_2 | syn_variation_id_3 |
| `canvas_id` | syn_canvas_id_1 | syn_canvas_id_2 | syn_canvas_id_3 |
| `canvas_variation_id` | syn_canvas_varia_1 | syn_canvas_varia_2 | syn_canvas_varia_3 |
| `step_id` | syn_step_id_1 | syn_step_id_2 | syn_step_id_3 |
| `message_type` | syn_message_type_1 | syn_message_type_2 | syn_message_type_3 |
| `send_rows` | 1 | 3 | 0 |
| `delivery_rows` | 1 | 3 | 0 |
| `open_rows` | 1 | 3 | 0 |
| `machine_open_row_count` | 1 | 3 | 0 |
| `click_rows` | 1 | 3 | 0 |
| `unsubscribe_rows` | 1 | 3 | 0 |
| `bounce_rows` | 1 | 3 | 0 |
| `visit_rows` | 1 | 3 | 0 |
| `conversion_rows` | 1 | 3 | 0 |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
