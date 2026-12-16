# wmt-rev-cdi-prod.campaign_features_level_2.campaign_response_history_p2_credit_v2

- **Logical names:** `campaign_response_history_p2_credit@2`
- **Layer/status:** features.level_2 / migrated_copy_only; BigQuery: **CLONE**.
- **What a row means:** Piece 2 of the response history: for each customer, orders, sales and visits credited to campaigns over 30, 90 and 365 days, by channel and by campaign purpose.
- **Declared grain:** customer_id, scope, level. This is not a uniqueness test.
- **Partition / cluster:** — / customer_bucket, customer_id.
- **Coverage:** 2026-08-31 to 2026-08-31, one date only (distinct values of `as_of`). Gaps: not applicable (one date).
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 2,546,115 rows, 333.7 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/features/level_2/campaign_response_history_p2_credit_v2/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2026-08-31 (column `as_of`) |
| Last date | 2026-08-31 |
| Cadence | one date only (distinct values of `as_of`) |
| Gaps | not applicable (one date) |
| Size of the date range | 1 distinct dates; about 729,600 rows in buckets 0-9; NULL dates in 0 rows |
| Other date columns | none |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | aggregate query job 863c17fb-3640-4bd0-a739-1412e75cbfe1, buckets 0-9 only |

## Lineage

BigQuery description: "F.camp_resp.v2 piece 2: credited response by purpose and channel (resp_v0 + campaign_types_v1), health-held campaigns dropped, build_resp_v2_p2_credit.sql"

- Upstream: [wmt-rev-cdi-prod.persona_labeling_scratch.cce_camp_resp_v2_p2_credit](cce_camp_resp_v2_p2_credit.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 2 |
| `customer_bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable, cluster column 1 |
| `scope` | STRING | Scope | not profiled | not profiled | — | nullable |
| `level` | STRING | Level | not profiled | not profiled | — | nullable |
| `order_last_30d` | INT64 | Order over the last 30 days | not profiled | not profiled | — | nullable |
| `overall_sales_amount_last_30d` | FLOAT64 | The customer's overall sales amount during the last 30 days. | not profiled | not profiled | — | nullable |
| `visit_last_30d` | INT64 | Visit over the last 30 days | not profiled | not profiled | — | nullable |
| `order_last_90d` | INT64 | Order over the last 90 days | not profiled | not profiled | — | nullable |
| `overall_sales_amount_last_90d` | FLOAT64 | This is the sales amount credited to campaigns for the customer over the last 90 days. | not profiled | not profiled | — | nullable |
| `visit_last_90d` | INT64 | Visit over the last 90 days | not profiled | not profiled | — | nullable |
| `order_last_365d` | INT64 | Order over the last 365 days | not profiled | not profiled | — | nullable |
| `overall_sales_amount_last_365d` | FLOAT64 | This is the sales amount credited to campaigns for the customer over the last 365 days. | not profiled | not profiled | — | nullable |
| `visit_last_365d` | INT64 | Visit over the last 365 days | not profiled | not profiled | — | nullable |
| `credited_order_count_fading_14d` | FLOAT64 | The recency-weighted count of customer orders credited to campaigns, using a 14-day fade. | not profiled | not profiled | — | nullable |
| `credited_order_count_fading_60d` | FLOAT64 | The recency-weighted count of customer orders credited to campaigns, using a 60-day fade. | not profiled | not profiled | — | nullable |
| `days_since_order` | INT64 | Days since order | not profiled | not profiled | — | nullable |
| `as_of` | DATE | As of | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated table is not replaced.
- The old table holds customers of buckets 10-14. Buckets 10-19 are locked test samples that nobody may read. Read only buckets 0-9 or 20-39. Use `-- buckets: 0-9` with `customer_bucket BETWEEN 0 AND 9`, or `-- buckets: 20-99` with `customer_bucket BETWEEN 20 AND 39`. Leave locked buckets out of any new version.
- The old table sits in the scratch dataset and was made with a table expiry of 2027-05-31 (see the old builder). Check that the migrated copy has no expiry; project rules say none of our tables expires.
- The purpose is the purpose in the campaign types table today, applied to every date. A campaign retyped later is retyped for old responses too.
- Health campaigns are found with a scratch category table that has no new name and no folder; if that table changes, the removal changes.
- Credited response means what the old response table credits (7-day response window, rules of the old builder); it is not the new label rule.
- Only one cut exists (2026-08-31), so the table cannot serve a send before 2026-09-01 and cannot show how a customer changed over time.
- Its main source is a scratch table that has no new name and no folder in the pipeline.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `customer_bucket` | 3 | 7 | 0 |
| `scope` | syn_scope_1 | syn_scope_2 | syn_scope_3 |
| `level` | syn_level_1 | syn_level_2 | syn_level_3 |
| `order_last_30d` | 1 | 3 | 0 |
| `overall_sales_amount_last_30d` | 12.48 | 3.97 | 0.0 |
| `visit_last_30d` | 1 | 3 | 0 |
| `order_last_90d` | 1 | 3 | 0 |
| `overall_sales_amount_last_90d` | 12.48 | 3.97 | 0.0 |
| `visit_last_90d` | 1 | 3 | 0 |
| `order_last_365d` | 1 | 3 | 0 |
| `overall_sales_amount_last_365d` | 12.48 | 3.97 | 0.0 |
| `visit_last_365d` | 1 | 3 | 0 |
| `credited_order_count_fading_14d` | 12.48 | 3.97 | 0.0 |
| `credited_order_count_fading_60d` | 12.48 | 3.97 | 0.0 |
| `days_since_order` | 1 | 3 | 0 |
| `as_of` | 2026-08-31 | 2026-08-31 | 2026-08-31 |

## Evidence

- TABLES: `f25fdd9c-3b3e-4055-b627-64772fd82835` (dataset metadata query).
- COLUMNS: `b8ce7dd1-4de6-418b-ba8f-eaafc96ba518` (dataset metadata query).
- COLUMN_FIELD_PATHS: `282a95a4-7d4f-4a9c-bbc8-2c763a21b491` (dataset metadata query).
- TABLE_OPTIONS: `851501d4-2bb7-4a37-9b83-bfa45ce54045` (dataset metadata query).
- PARTITIONS: `cf7ff785-fdee-4fba-b2f2-4a8003399f3c` (dataset metadata query).
- VIEWS: `50bc1010-bb2f-4cb5-b58f-12dace6e5651` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
