# wmt-rev-cdi-prod.persona_labeling_scratch.cce_camp_resp_v2_p4_band

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2026-08-15 to 2026-08-15, one date only (distinct values of `load_dt`). Gaps: not applicable (one date).
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 2,473,452 rows, 186.2 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2026-08-15 (column `load_dt`) |
| Last date | 2026-08-15 |
| Cadence | one date only (distinct values of `load_dt`) |
| Gaps | not applicable (one date) |
| Size of the date range | 1 distinct dates; about 707,900 rows in buckets 0-9; NULL dates in 0 rows |
| Other date columns | `as_of` runs 2026-08-31 to 2026-08-31 |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-12-10 |
| Last changed in BigQuery | 2026-12-12 |
| Evidence | aggregate query job 0a3c9784-7466-489b-b7e7-719d7efe94ce, buckets 0-9 only |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_features_level_2.campaign_response_history_p4_band_v2](campaign_response_history_p4_band_v2.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `cust_uniq_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 2 |
| `bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable, cluster column 1 |
| `email_elig` | BOOL | Email eligible | not profiled | not profiled | — | nullable |
| `email_pref` | INT64 | This records the customer's email preference or opt-in status. | not profiled | not profiled | — | nullable |
| `hard_bounce` | INT64 | Hard bounce | not profiled | not profiled | — | nullable |
| `spam_mark` | INT64 | Spam mark | not profiled | not profiled | — | nullable |
| `soft_bounce` | INT64 | Soft bounce | not profiled | not profiled | — | nullable |
| `email_engagement_type` | STRING | Email engagement type | not profiled | not profiled | — | nullable |
| `min_email_count` | INT64 | Min email count | not profiled | not profiled | — | nullable |
| `max_email_count` | INT64 | Max email count | not profiled | not profiled | — | nullable |
| `last_open_or_click_days` | INT64 | Last open or click days | not profiled | not profiled | — | nullable |
| `batch_email` | BOOL | Batch email | not profiled | not profiled | — | nullable |
| `load_dt` | DATE | Load date | not profiled | not profiled | — | nullable |
| `as_of` | DATE | As of | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `cust_uniq_id` | 1 | 3 | 0 |
| `bucket` | 3 | 7 | 0 |
| `email_elig` | true | false | false |
| `email_pref` | 1 | 3 | 0 |
| `hard_bounce` | 1 | 3 | 0 |
| `spam_mark` | 1 | 3 | 0 |
| `soft_bounce` | 1 | 3 | 0 |
| `email_engagement_type` | syn_email_engage_1 | syn_email_engage_2 | syn_email_engage_3 |
| `min_email_count` | 1 | 3 | 0 |
| `max_email_count` | 1 | 3 | 0 |
| `last_open_or_click_days` | 1 | 3 | 0 |
| `batch_email` | true | false | false |
| `load_dt` | 2026-08-15 | 2026-08-15 | 2026-08-15 |
| `as_of` | 2026-08-15 | 2026-08-15 | 2026-08-15 |

## Evidence

- TABLES: `53c20673-5f52-4102-be31-dfa9978fb3ab` (dataset metadata query).
- COLUMNS: `ab39b48f-ec9b-4ddc-934e-d32be7f163fc` (dataset metadata query).
- COLUMN_FIELD_PATHS: `b0f5b017-5b37-4dab-9cf8-35f60c13d479` (dataset metadata query).
- TABLE_OPTIONS: `ea3f37c6-3f9a-4ab3-92a5-3684662d06ce` (dataset metadata query).
- PARTITIONS: `2fcf07ef-538b-48b8-80e6-dd1c1485e50c` (dataset metadata query).
- VIEWS: `58bea679-7087-4bf1-97bb-b2b8f777ed73` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
