# wmt-rev-cdi-prod.persona_labeling_scratch.cce_camp_resp_v2_crep03_d90

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2026-08-31 to 2026-08-31, one date only (distinct values of `as_of`). Gaps: not applicable (one date).
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 971,294 rows, 74.1 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2026-08-31 (column `as_of`) |
| Last date | 2026-08-31 |
| Cadence | one date only (distinct values of `as_of`) |
| Gaps | not applicable (one date) |
| Size of the date range | 1 distinct dates; about 647,600 rows in buckets 0-9; NULL dates in 0 rows |
| Other date columns | none |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-12-10 |
| Last changed in BigQuery | 2026-12-12 |
| Evidence | aggregate query job 0dd2e487-46a9-4e15-8bd4-990ed8f0806e, buckets 0-9 only |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_features_level_2.campaign_response_history_crep03_d90_v2](campaign_response_history_crep03_d90_v2.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `cust_uniq_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 2 |
| `bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable, cluster column 1 |
| `d90_email` | FLOAT64 | The customer’s smoothed email clicks per send, weighting older activity less on a 90-day exponential scale. | not profiled | not profiled | — | nullable |
| `dr_email` | FLOAT64 | The customer’s recency-weighted email click rate smoothed toward a baseline rate estimated from other customers. | not profiled | not profiled | — | nullable |
| `p_plain_email` | FLOAT64 | This is the control-group response rate for plain email in the campaign response analysis. | not profiled | not profiled | — | nullable |
| `as_of` | DATE | As of | not profiled | not profiled | — | nullable |
| `chk_mu` | FLOAT64 | The pooled rate of recency-weighted email clicks per send from November 1, 2025 through August 31, 2026, used as the smoothing baseline on every row. | not profiled | not profiled | — | nullable |
| `chk_rho` | FLOAT64 | The estimated within-customer correlation inferred from variation in email click rates across the fitting group, repeated on every row. | not profiled | not profiled | — | nullable |
| `chk_k_raw` | FLOAT64 | The estimated smoothing weight for the email click rate before clipping, with a fallback of 2,000 for nonpositive correlation. | not profiled | not profiled | — | nullable |
| `chk_n` | INT64 | The number of customers with positive recency-weighted email sends in the group used to estimate the smoothing baseline. | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `cust_uniq_id` | 1 | 3 | 0 |
| `bucket` | 3 | 7 | 0 |
| `d90_email` | 12.48 | 3.97 | 0.0 |
| `dr_email` | 12.48 | 3.97 | 0.0 |
| `p_plain_email` | 12.48 | 3.97 | 0.0 |
| `as_of` | 2026-08-31 | 2026-08-31 | 2026-08-31 |
| `chk_mu` | 12.48 | 3.97 | 0.0 |
| `chk_rho` | 12.48 | 3.97 | 0.0 |
| `chk_k_raw` | 12.48 | 3.97 | 0.0 |
| `chk_n` | 1 | 3 | 0 |

## Evidence

- TABLES: `53c20673-5f52-4102-be31-dfa9978fb3ab` (dataset metadata query).
- COLUMNS: `ab39b48f-ec9b-4ddc-934e-d32be7f163fc` (dataset metadata query).
- COLUMN_FIELD_PATHS: `b0f5b017-5b37-4dab-9cf8-35f60c13d479` (dataset metadata query).
- TABLE_OPTIONS: `ea3f37c6-3f9a-4ab3-92a5-3684662d06ce` (dataset metadata query).
- PARTITIONS: `2fcf07ef-538b-48b8-80e6-dd1c1485e50c` (dataset metadata query).
- VIEWS: `58bea679-7087-4bf1-97bb-b2b8f777ed73` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
