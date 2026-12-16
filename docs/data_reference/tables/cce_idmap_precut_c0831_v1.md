# wmt-rev-cdi-prod.persona_labeling_scratch.cce_idmap_precut_c0831_v1

- **Logical names:** `legacy.cce_idmap_precut_c0831_v1`
- **Layer/status:** — / —; BigQuery: **BASE TABLE**.
- **What a row means:** "1.2.A5 frozen pre-cut pcid -> cust_uniq_id map, cut 2026-08-31; feb26 snapshot wins, coim_precut fills gaps; strict 1-to-1 per source; buckets 0-9 and 20-159 only; sql harness/sql/a5_idmap/build_c0831.sql"
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / bucket, pcid.
- **Coverage:** 2026-08-31 to 2026-08-31, one date only (distinct values of `cut_date`). Gaps: not applicable (one date).
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 38,586,581 rows, 2.5 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2026-08-31 (column `cut_date`) |
| Last date | 2026-08-31 |
| Cadence | one date only (distinct values of `cut_date`) |
| Gaps | not applicable (one date) |
| Size of the date range | 1 distinct dates; about 2,572,500 rows in buckets 0-9; NULL dates in 0 rows |
| Other date columns | none |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-12-12 |
| Last changed in BigQuery | 2026-12-12 |
| Evidence | aggregate query job 4f451f4b-4c71-4a14-b424-013a19e99e2f, buckets 0-9 only |

## Lineage

BigQuery description: "1.2.A5 frozen pre-cut pcid -> cust_uniq_id map, cut 2026-08-31; feb26 snapshot wins, coim_precut fills gaps; strict 1-to-1 per source; buckets 0-9 and 20-159 only; sql harness/sql/a5_idmap/build_c0831.sql"

- Downstream: [wmt-rev-cdi-prod.campaign_raw.campaign_send_history_v1](campaign_send_history_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_raw.campaign_send_history_v4](campaign_send_history_v4.md).
- Downstream: [wmt-rev-cdi-prod.campaign_raw.crm_activity_daily_v1](crm_activity_daily_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_raw.crm_engagement_daily_v1](crm_engagement_daily_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_raw.site_sessions_signed_in_v1](site_sessions_signed_in_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `pcid` | STRING | This is the normalized identifier for a campaign send-log record. | not profiled | not profiled | — | nullable, cluster column 2 |
| `cust_uniq_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable |
| `bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable, cluster column 1 |
| `map_source` | STRING | Map source | not profiled | not profiled | — | nullable |
| `cut_date` | DATE | Cut date | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `pcid` | syn_pcid_1 | syn_pcid_2 | syn_pcid_3 |
| `cust_uniq_id` | 1 | 3 | 0 |
| `bucket` | 3 | 7 | 0 |
| `map_source` | syn_map_source_1 | syn_map_source_2 | syn_map_source_3 |
| `cut_date` | 2026-08-31 | 2026-08-31 | 2026-08-31 |

## Evidence

- TABLES: `53c20673-5f52-4102-be31-dfa9978fb3ab` (dataset metadata query).
- COLUMNS: `ab39b48f-ec9b-4ddc-934e-d32be7f163fc` (dataset metadata query).
- COLUMN_FIELD_PATHS: `b0f5b017-5b37-4dab-9cf8-35f60c13d479` (dataset metadata query).
- TABLE_OPTIONS: `ea3f37c6-3f9a-4ab3-92a5-3684662d06ce` (dataset metadata query).
- PARTITIONS: `2fcf07ef-538b-48b8-80e6-dd1c1485e50c` (dataset metadata query).
- VIEWS: `58bea679-7087-4bf1-97bb-b2b8f777ed73` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
