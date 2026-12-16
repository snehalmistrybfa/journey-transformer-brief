# wmt-rev-cdi-prod.campaign_raw.crm_message_campaign_names_window_b_v1

- **Logical names:** `crm_message_campaign_names_window_b@1`
- **Layer/status:** raw / slice_versioned; BigQuery: **CLONE**.
- **What a row means:** For window B: one row for each channel, send month and set of Braze ids sent, with the CRM campaign name and `match_level`, which says which rule found the name.
- **Declared grain:** channel, send_month, id_key. This is not a uniqueness test.
- **Partition / cluster:** — / channel, id_key.
- **Coverage:** 2026-06-01 to 2026-11-01, monthly (distinct values of `send_month`). Gaps: none (no missing month between first and last).
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** 7,623 rows, 2.3 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/crm_message_campaign_names_window_b/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2026-06-01 (column `send_month`) |
| Last date | 2026-11-01 |
| Cadence | monthly (distinct values of `send_month`) |
| Gaps | none (no missing month between first and last) |
| Size of the date range | 6 distinct dates; about 7,600 rows; NULL dates in 0 rows |
| Other date columns | `first_send` runs 2026-06-01 to 2026-11-16; `last_send` runs 2026-06-01 to 2026-11-16 |
| Known lag | 1 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | input `legacy.cce_idmap_precut_c0831_v1` known from 2026-08-31 |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | aggregate query job 2ed23feb-28f4-47f5-95b0-7de513656310 (run on the twin copy `wmt-rev-cdi-prod.persona_labeling_campaign.campaign_slim_message_name_v1`, same rows and columns) |

## Lineage

BigQuery description: "campaign_slim_message_name_v1: window B Braze ids sent -> CRM campaign name (round 6). sql/90_campaign/86_mech_slim_message_name.sql"

- Spec input `legacy.cce_idmap_precut_c0831_v1`. Lookback 0 days; known_from 2026-08-31.
- Spec input `raw.crm_activity_slim@1`. Lookback 0 days; known_from not set.
- Spec input `raw.crm_messages@1`. Lookback 0 days; known_from not set.
- Spec input `raw.crm_message_campaign_bridge_window_b@1`. Lookback 0 days; known_from not set.
- Spec input `raw.crm_message_campaign_names@1`. Lookback 0 days; known_from not set.
- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.campaign_slim_message_name_v1](campaign_slim_message_name_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `channel` | STRING | vehicle: eml or push | not profiled | not profiled | — | nullable, cluster column 1 |
| `send_month` | DATE | Send month | not profiled | not profiled | — | nullable |
| `message_id` | STRING | Braze message_id | not profiled | not profiled | — | nullable |
| `campaign_id` | STRING | This identifies the campaign associated with the record. | not profiled | not profiled | — | nullable |
| `canvas_id` | STRING | Canvas id | not profiled | not profiled | — | nullable |
| `step_id` | STRING | Step id | not profiled | not profiled | — | nullable |
| `id_key` | STRING | Id key | not profiled | not profiled | — | nullable, cluster column 2 |
| `send_rows` | INT64 | Send rows | not profiled | not profiled | — | nullable |
| `send_days` | INT64 | Send days | not profiled | not profiled | — | nullable |
| `first_send` | DATE | First send | not profiled | not profiled | — | nullable |
| `last_send` | DATE | Last send | not profiled | not profiled | — | nullable |
| `campaign_name` | STRING | Campaign name | not profiled | not profiled | — | nullable |
| `match_level` | STRING | Match level | not profiled | not profiled | — | nullable |
| `message_id_names` | INT64 | Message id names | not profiled | not profiled | — | nullable |
| `crm_campaign_type` | STRING | Crm campaign type | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated v1 table is not replaced. Sample build only: see the known issues.
- send_rows and send_days count only customers of buckets 0-9.
- The 0.5 clean share and 20 clean pairs thresholds are written in the SQL.
- NOT a v1 rebuild of the migrated table: only customers of buckets 0-9 whose id is in the frozen id map are read, while the old builder kept every id. The migrated v1 table stays the real one and this build must not fill it. A faithful full build needs a bucket-range placeholder and a safe way to keep unmapped ids (a later version).
- OWNER DECISION: the id map is frozen at the 2026-08-31 cut (cce_idmap_precut_c0831_v1; orders to 2026-08-31 fill gaps) and is applied to every date in the range. For an earlier date (March, 17 August) a customer can be matched, or given a different customer, from facts known later. Kept as is for v1; not for historical features before 2026-08-31.
- Retrospective lookup: names are ranked from visit or click evidence up to the end of the build range, so a send on 17 August can get its name from 23 August responses. Descriptive use only; not for features as of an earlier date.
- Build once over one full source window (full_window_only): the grain has no date, so two chunks would write two partial rows for one key. A rebuild is a new version, never an append.
- OWNER DECISION: the CRM setup copy (crm_messages, a one-time Hive export) is read as it is today, not as of a pinned snapshot, as the old builder did. A later snapshot_date can change old days, so a November snapshot must not be used for an August cutoff.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `channel` | OG | DOTCOM | STORE |
| `send_month` | 2026-11-01 | 2026-10-23 | 2026-09-22 |
| `message_id` | SYN-MESS-1 | SYN-MESS-2 | SYN-MESS-3 |
| `campaign_id` | SYN-CAMP-1 | SYN-CAMP-2 | SYN-CAMP-3 |
| `canvas_id` | syn_canvas_id_1 | syn_canvas_id_2 | syn_canvas_id_3 |
| `step_id` | syn_step_id_1 | syn_step_id_2 | syn_step_id_3 |
| `id_key` | syn_id_key_1 | syn_id_key_2 | syn_id_key_3 |
| `send_rows` | 1 | 3 | 0 |
| `send_days` | 1 | 3 | 0 |
| `first_send` | 2026-11-01 | 2026-10-23 | 2026-09-22 |
| `last_send` | 2026-11-01 | 2026-10-23 | 2026-09-22 |
| `campaign_name` | syn_campaign_nam_1 | syn_campaign_nam_2 | syn_campaign_nam_3 |
| `match_level` | syn_match_level_1 | syn_match_level_2 | syn_match_level_3 |
| `message_id_names` | SYN-MESS-1 | SYN-MESS-2 | SYN-MESS-3 |
| `crm_campaign_type` | syn_crm_campaign_1 | syn_crm_campaign_2 | syn_crm_campaign_3 |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
