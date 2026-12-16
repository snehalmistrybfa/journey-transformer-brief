# wmt-rev-cdi-prod.campaign_features_level_2.campaign_response_history_crep03_d90_v2

- **Logical names:** `campaign_response_history_crep03_d90@2`
- **Layer/status:** features.level_2 / migrated_copy_only; BigQuery: **CLONE**.
- **What a row means:** For each customer, email click rates that count recent sends more than old ones (90-day decay, with a small fixed prior or a fitted prior), plus a plain rate with no decay.
- **Declared grain:** customer_id. This is not a uniqueness test.
- **Partition / cluster:** — / customer_bucket, customer_id.
- **Coverage:** 2026-08-31 to 2026-08-31, one date only (distinct values of `as_of`). Gaps: not applicable (one date).
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 971,294 rows, 74.1 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/features/level_2/campaign_response_history_crep03_d90_v2/spec.yaml` (see sibling README and SQL)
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
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | aggregate query job 5aa73881-3a04-436b-a8db-bc204aa3f505, buckets 0-9 only |

## Lineage

BigQuery description: "crep-03 add-on: d90_email, dr_email, p_plain_email (control), email only, buckets 0-14, as_of 2026-08-31, build_resp_v2_crep03_d90.sql"

- Upstream: [wmt-rev-cdi-prod.persona_labeling_scratch.cce_camp_resp_v2_crep03_d90](cce_camp_resp_v2_crep03_d90.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 2 |
| `customer_bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable, cluster column 1 |
| `email_click_rate_with_90_day_decay` | FLOAT64 | The customer’s smoothed email clicks per send, weighting older activity less on a 90-day exponential scale. | not profiled | not profiled | — | nullable |
| `email_click_rate_with_decay_and_fitted_prior` | FLOAT64 | The customer’s recency-weighted email click rate smoothed toward a baseline rate estimated from other customers. | not profiled | not profiled | — | nullable |
| `plain_email_control_rate` | FLOAT64 | This is the control-group response rate for plain email in the campaign response analysis. | not profiled | not profiled | — | nullable |
| `as_of` | DATE | As of | not profiled | not profiled | — | nullable |
| `email_click_rate_prior_mean` | FLOAT64 | The pooled rate of recency-weighted email clicks per send from November 1, 2025 through August 31, 2026, used as the smoothing baseline on every row. | not profiled | not profiled | — | nullable |
| `email_click_rate_prior_correlation_estimate` | FLOAT64 | The estimated within-customer correlation inferred from variation in email click rates across the fitting group, repeated on every row. | not profiled | not profiled | — | nullable |
| `email_click_rate_prior_strength_before_clipping` | FLOAT64 | The estimated smoothing weight for the email click rate before clipping, with a fallback of 2,000 for nonpositive correlation. | not profiled | not profiled | — | nullable |
| `email_click_rate_prior_customer_count` | INT64 | The number of customers with positive recency-weighted email sends in the group used to estimate the smoothing baseline. | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated table is not replaced.
- This copy holds only buckets 0-14. It includes buckets 10-14, which are locked and must not be read. The only legal read uses `-- buckets: 0-9` with `customer_bucket BETWEEN 0 AND 9`. Leave locked buckets out of any new version. The old builder says the 10-14 rows are carried only to keep the column block's shape and are never read.
- The old table sits in the scratch dataset and was made with a table expiry of 2027-05-31 (see the old builder). Check that the migrated copy has no expiry; project rules say none of our tables expires.
- The prior is a rough method-of-moments guess on buckets 20-39, not a true beta-binomial fit (the old header says so). It is fitted with facts to 2026-08-31 only, which is fine for the cut and not for an earlier send.
- The email health share is 0.003% of sends, measured on March to May 2026, not on the whole window.
- The window includes the cut day itself (age 0 has weight 1). Join it to a send only from the day after `as_of`.
- Only one cut exists (2026-08-31), so the table cannot serve a send before 2026-09-01 and cannot show how a customer changed over time.
- Its main source is a scratch table that has no new name and no folder in the pipeline.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `customer_bucket` | 3 | 7 | 0 |
| `email_click_rate_with_90_day_decay` | 12.48 | 3.97 | 0.0 |
| `email_click_rate_with_decay_and_fitted_prior` | 12.48 | 3.97 | 0.0 |
| `plain_email_control_rate` | 12.48 | 3.97 | 0.0 |
| `as_of` | 2026-08-31 | 2026-08-31 | 2026-08-31 |
| `email_click_rate_prior_mean` | 12.48 | 3.97 | 0.0 |
| `email_click_rate_prior_correlation_estimate` | 12.48 | 3.97 | 0.0 |
| `email_click_rate_prior_strength_before_clipping` | 12.48 | 3.97 | 0.0 |
| `email_click_rate_prior_customer_count` | 1 | 3 | 0 |

## Evidence

- TABLES: `f25fdd9c-3b3e-4055-b627-64772fd82835` (dataset metadata query).
- COLUMNS: `b8ce7dd1-4de6-418b-ba8f-eaafc96ba518` (dataset metadata query).
- COLUMN_FIELD_PATHS: `282a95a4-7d4f-4a9c-bbc8-2c763a21b491` (dataset metadata query).
- TABLE_OPTIONS: `851501d4-2bb7-4a37-9b83-bfa45ce54045` (dataset metadata query).
- PARTITIONS: `cf7ff785-fdee-4fba-b2f2-4a8003399f3c` (dataset metadata query).
- VIEWS: `50bc1010-bb2f-4cb5-b58f-12dace6e5651` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
