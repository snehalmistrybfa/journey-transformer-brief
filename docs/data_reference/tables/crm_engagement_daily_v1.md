# wmt-rev-cdi-prod.campaign_raw.crm_engagement_daily_v1

- **Logical names:** `crm_engagement_daily@1`, `raw.crm_engagement_daily@1`
- **Layer/status:** raw / slice_versioned; BigQuery: **CLONE**.
- **What a row means:** For each customer, day and channel (email or push): how many different messages were sent, opened and clicked, and how many open and click rows there were.
- **Declared grain:** customer_id, d, channel. This is not a uniqueness test.
- **Partition / cluster:** d / customer_id, channel.
- **Coverage:** 2025-08-03 to 2026-10-31, daily (partition IDs). Gaps: none (no missing day between first and last).
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** 20,621,923,115 rows, 1.4 TB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/crm_engagement_daily/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2025-08-03 (column `d`) |
| Last date | 2026-10-31 |
| Cadence | daily (partition IDs) |
| Gaps | none (no missing day between first and last) |
| Size of the date range | 455 partitions |
| Other date columns | none |
| Known lag | 1 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | input `legacy.cce_idmap_precut_c0831_v1` known from 2026-08-31 |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 1fe12f90-0dfb-4494-ab2a-0a59384357ab) |

## Lineage

BigQuery description: "campaign_crm_eng_day_v1: sends, opens and clicks per customer x day x channel (eml, push); keyed customers only. sql/90_campaign/19t"

- Spec input `legacy.cce_idmap_precut_c0831_v1`. Lookback 0 days; known_from 2026-08-31.
- Spec input `raw.crm_program_windows@1`. Lookback 0 days; known_from not set.
- Spec input `raw.crm_activity_daily@1`. Lookback 0 days; known_from not set.
- Spec input `raw.crm_activity_slim@1`. Lookback 0 days; known_from not set.
- Upstream: [wmt-rev-cdi-prod.campaign_raw.crm_activity_daily_v1](crm_activity_daily_v1.md).
- Upstream: [wmt-rev-cdi-prod.campaign_raw.crm_activity_slim_v1](crm_activity_slim_v1.md).
- Upstream: [wmt-rev-cdi-prod.campaign_raw.crm_program_windows_v1](crm_program_windows_v1.md).
- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.campaign_crm_eng_day_v1](campaign_crm_eng_day_v1.md).
- Upstream: [wmt-rev-cdi-prod.persona_labeling_scratch.cce_idmap_precut_c0831_v1](cce_idmap_precut_c0831_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_features_level_2.customer_journey_past_response_v1](customer_journey_past_response_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_features_level_2.customer_journey_send_fatigue_v1](customer_journey_send_fatigue_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 1 |
| `d` | DATE | This is the calendar date associated with the customer’s campaign activity, orders, or browsing activity. | not profiled | not profiled | — | nullable, partition column |
| `channel` | STRING | vehicle: eml or push (as campaign_activity_day_v1) | not profiled | not profiled | — | nullable, cluster column 2 |
| `send_messages` | INT64 | distinct message_id sent that day (past dose; batch and trigger together) | not profiled | not profiled | — | nullable |
| `opens` | INT64 | Braze open rows (machine opens excluded) | not profiled | not profiled | — | nullable |
| `clicks` | INT64 | Braze click rows | not profiled | not profiled | — | nullable |
| `open_messages` | INT64 | distinct message_id opened that day | not profiled | not profiled | — | nullable |
| `click_messages` | INT64 | distinct message_id clicked that day | not profiled | not profiled | — | nullable |
| `source` | STRING | activity_day (crm_activity via sql 16) or crm_slim (CRM copy) | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated v1 table is not replaced. Sample build only: see the known issues.
- NOT a v1 rebuild of the migrated table: only customers of buckets 0-9 whose id is in the frozen id map are read, while the old builder kept every id (and mapped them with the November 2026 id map, which the leak guard bans). The migrated v1 table stays the real one and this build must not fill it. A faithful full build needs a bucket-range placeholder and a safe way to keep unmapped ids (a later version).
- OWNER DECISION: the id map is frozen at the 2026-08-31 cut (cce_idmap_precut_c0831_v1; orders to 2026-08-31 fill gaps) and is applied to every date in the range. For an earlier date a customer can be matched, or given a different customer, from facts known later. Kept as is for v1; not for historical features before 2026-08-31.
- The slim copy has gaps (the old notes name about 2026-09-21 to 2026-10-08, until filled). A gap day has no row: it is absent, not zero. Count the covered days per window before using a total.
- The old table keyed the slim rows through the November 2026 id map (made 2026-11-17); the frozen id map keeps fewer ids, so values differ from the migrated table.
- Withheld
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `d` | 2026-10-31 | 2026-10-22 | 2026-09-21 |
| `channel` | OG | DOTCOM | STORE |
| `send_messages` | 1 | 3 | 0 |
| `opens` | 1 | 3 | 0 |
| `clicks` | 1 | 3 | 0 |
| `open_messages` | 1 | 3 | 0 |
| `click_messages` | 1 | 3 | 0 |
| `source` | syn_source_1 | syn_source_2 | syn_source_3 |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
