# wmt-rev-cdi-prod.campaign_raw.crm_planning_events_daily_v1

- **Logical names:** `crm_planning_events_daily@1`
- **Layer/status:** raw / slice_versioned; BigQuery: **CLONE**.
- **What a row means:** For each day, channel, data source, event kind and send log id: how many planning events the CRM send log holds.
- **Declared grain:** activity_date, channel, data_source, activity_type, campaign_send_log_id. This is not a uniqueness test.
- **Partition / cluster:** activity_date / channel, data_source, activity_type, customer_id.
- **Coverage:** 2026-01-01 to 2026-04-30, daily (partition IDs). Gaps: none (no missing day between first and last).
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** 18,930,233,410 rows, 1.4 TB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/crm_planning_events_daily/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2026-01-01 (column `activity_date`) |
| Last date | 2026-04-30 |
| Cadence | daily (partition IDs) |
| Gaps | none (no missing day between first and last) |
| Size of the date range | 120 partitions |
| Other date columns | none |
| Known lag | 1 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | input `legacy.cce_idmap_precut_c0831_v1` known from 2026-08-31 |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 1fe12f90-0dfb-4494-ab2a-0a59384357ab) |

## Lineage

BigQuery description: "campaign_predicted_day_v1: planning events (predicted, ineligible, activated) per day x channel x source x PCID from crm_activity, eml and push, 2026-01-01..2026-04-30. PCID is a send-log id, not a person. NOTES: (1) 'ineligible' rows carry no PCID: counts only (pcid NULL, event_rows). (2) 2026-02-03 was loaded twice in the source; re-inserted 2026-11-17 with distinct events (16s), event_rows halved exactly. 2026-02-01 (doubled in send events) was not doubled here. (3) Coverage gaps (16r): eml braze activated 2026-01-03..01-07 under half the month median; eml crm_ai predicted missing 2026-02-09; push crm_ai ineligible missing 2026-02-04..06; eml braze activated about 2x events per PCID on 02-03, 03-14, 03-21, 04-25. List: runs/side_campaign/round_3/cmp-data/out/predicted_day_flagged_days.csv. sql/90_campaign/16p, 16s"

- Spec input `legacy.crm_activity`. Lookback 0 days; known_from not set.
- Spec input `legacy.cce_idmap_precut_c0831_v1`. Lookback 0 days; known_from 2026-08-31.
- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.campaign_predicted_day_v1](campaign_predicted_day_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `activity_date` | DATE | From the name: activity date. | not profiled | not profiled | — | nullable, partition column |
| `channel` | STRING | vehicle: eml or push | not profiled | not profiled | — | nullable, cluster column 1 |
| `data_source` | STRING | crm_ai, p13n_ae, braze, ... | not profiled | not profiled | — | nullable, cluster column 2 |
| `activity_type` | STRING | predicted, ineligible or activated | not profiled | not profiled | — | nullable, cluster column 3 |
| `campaign_send_log_id` | STRING | This is the normalized identifier for a campaign send-log record. | not profiled | not profiled | — | nullable |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 4 |
| `event_rows` | INT64 | event rows (e.g. one per predicted message) | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated v1 table is not replaced. Sample build only: see the known issues.
- NOT a v1 rebuild of the migrated table: only customers of buckets 0-9 whose id is in the frozen id map are read, while the old builder kept every id (and mapped them with the November 2026 id map, which the leak guard bans). The migrated v1 table stays the real one and this build must not fill it. A faithful full build needs a bucket-range placeholder and a safe way to keep unmapped ids (a later version).
- OWNER DECISION: the id map is frozen at the 2026-08-31 cut (cce_idmap_precut_c0831_v1; orders to 2026-08-31 fill gaps) and is applied to every date in the range. For an earlier date a customer can be matched, or given a different customer, from facts known later. Kept as is for v1; not for historical features before 2026-08-31.
- Rows without a send log id are not kept. In the old table the `ineligible` events carry no id and were kept as counts with a NULL id, so this build holds no `ineligible` counts at all, and the old rows of ids that map to no customer are missing too.
- Plain rows are counted, as in the old builder. The old table re-inserted 2026-02-03 (loaded twice in the source) with distinct events (`16s_predicted_dedup_insert.sql`); this build does not, so on that day every count is doubled. Fix when the list of such days is in settings.
- Coverage gaps of the old table (from its own notes): email Braze `activated` 2026-01-03 to 2026-01-07 under half the month's median; email `predicted` from the CRM AI missing on 2026-02-09; push `ineligible` missing on 2026-02-04 to 2026-02-06.
- The old table covers 2026-01-01 to 2026-04-30 only; the send log covers 2025-12-01 to 2026-05-15.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `activity_date` | 2026-04-30 | 2026-04-21 | 2026-03-21 |
| `channel` | OG | DOTCOM | STORE |
| `data_source` | syn_data_source_1 | syn_data_source_2 | syn_data_source_3 |
| `activity_type` | syn_activity_typ_1 | syn_activity_typ_2 | syn_activity_typ_3 |
| `campaign_send_log_id` | syn_campaign_sen_1 | syn_campaign_sen_2 | syn_campaign_sen_3 |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `event_rows` | 1 | 3 | 0 |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
