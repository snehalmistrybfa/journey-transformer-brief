# wmt-rev-cdi-prod.campaign_features_level_2.customer_own_item_history_v1

- **Logical names:** `customer_own_item_history@1`, `features.level_2.customer_own_item_history@1`
- **Layer/status:** features.level_2 / migrated_copy_only; BigQuery: **Not listed in current metadata**.
- **What a row means:** For each customer in buckets 0-9 who bought in the 365 days before the cut: their own item history, such as overdue ratios, price index and trade-up, price tier and private label shares, deal share and category mix.
- **Declared grain:** customer_bucket, customer_id. This is not a uniqueness test.
- **Partition / cluster:** — / customer_bucket, customer_id (spec).
- **Coverage:** not built in BigQuery yet to not built in BigQuery yet, not built. Gaps: not applicable.
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** not in BigQuery yet (checked in `__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, 2026-12-16).
- **Spec:** `tables/features/level_2/customer_own_item_history/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | not built in BigQuery yet (column `none`) |
| Last date | not built in BigQuery yet |
| Cadence | not built |
| Gaps | not applicable |
| Size of the date range | none |
| Other date columns | none |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | not in BigQuery yet |
| Last changed in BigQuery | not in BigQuery yet |
| Evidence | `__TABLES__` and INFORMATION_SCHEMA.COLUMNS show no such table (2026-12-16) |

## Lineage


## Columns

Schema source: columns of the migrated copy `campaign_features_level_2.customer_own_item_history_v0` in BigQuery (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410); this version is not in BigQuery yet. Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `customer_bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable, cluster column 1 |
| `category_overdue_ratio_maximum` | FLOAT64 | The maximum overdue ratio among categories in the customer's purchase history. | not profiled | not profiled | — | nullable |
| `category_count_over_2_times_typical_purchase_gap` | INT64 | The number of categories bought in the prior 365 days where time since the customer’s last purchase exceeds twice the typical gap, using the profile median when there are fewer than three purchase days. | not profiled | not profiled | — | nullable |
| `category_overdue_ratio_spend_weighted_average` | FLOAT64 | The spend-weighted average overdue ratio across categories in the customer's purchase history. | not profiled | not profiled | — | nullable |
| `category_term_frequency_inverse_document_frequency` | ARRAY<STRUCT<k STRING, v FLOAT64>> | The customer's category purchase-history weights calculated using term frequency and inverse document frequency. | not profiled | not profiled | — | not null |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 2 |
| `deal_share_net` | FLOAT64 | Deal share net | not profiled | not profiled | — | nullable |
| `department_log_spend` | ARRAY<STRUCT<k STRING, v FLOAT64>> | Department log spend | not profiled | not profiled | — | not null |
| `department_overdue_max` | FLOAT64 | Department overdue max | not profiled | not profiled | — | nullable |
| `department_count_over_2_times_typical_purchase_gap` | INT64 | The number of departments bought in the prior 365 days where time since the customer’s last purchase exceeds twice the typical gap, using the profile median when there are fewer than three purchase days. | not profiled | not profiled | — | nullable |
| `department_overdue_spend_weighted_average` | FLOAT64 | The spend-weighted average overdue ratio across department-level purchase observations in the customer's history. | not profiled | not profiled | — | nullable |
| `has_lines_last_91d` | BOOL | Has lines over the last 91 days | not profiled | not profiled | — | nullable |
| `overall_purchase_line_count_last_365d` | INT64 | This is the number of health-free purchase lines made by the customer during the trailing 365 days. | not profiled | not profiled | — | nullable |
| `repeat_item_count` | INT64 | This is the count of distinct items the customer bought repeatedly in the item-profile history. | not profiled | not profiled | — | nullable |
| `price_index_last_365d` | FLOAT64 | Price index over the last 365 days | not profiled | not profiled | — | nullable |
| `price_index_last_91d` | FLOAT64 | Price index over the last 91 days | not profiled | not profiled | — | nullable |
| `previous_price_index` | FLOAT64 | This is the customer’s price index from a previous period, relative to a reference price level. | not profiled | not profiled | — | nullable |
| `private_share` | FLOAT64 | Private share | not profiled | not profiled | — | nullable |
| `repeat_spend_share` | FLOAT64 | Repeat spend share | not profiled | not profiled | — | nullable |
| `spend_last_365d` | FLOAT64 | Spend over the last 365 days | not profiled | not profiled | — | nullable |
| `store_lines_last_365d` | INT64 | Store lines over the last 365 days | not profiled | not profiled | — | nullable |
| `store_lines_last_91d` | INT64 | Store lines over the last 91 days | not profiled | not profiled | — | nullable |
| `super_department_log_spend` | ARRAY<STRUCT<k STRING, v FLOAT64>> | A list of super-departments paired with the natural log of one plus the customer’s spending in each over the 365 days before the cutoff. | not profiled | not profiled | — | not null |
| `tier_mid_share` | FLOAT64 | Tier mid share | not profiled | not profiled | — | nullable |
| `tier_premium_share` | FLOAT64 | Tier premium share | not profiled | not profiled | — | nullable |
| `tier_value_share` | FLOAT64 | Tier value share | not profiled | not profiled | — | nullable |
| `trade_up` | FLOAT64 | Trade up | not profiled | not profiled | — | nullable |
| `cut_date` | DATE | Cut date | not profiled | not profiled | — | nullable, partition column |

## Quirks and traps

- Switched off (enabled: false): a copy-only table; the runner never writes it and the migrated table is not replaced.
- The two cuts (2026-05-31 and 2026-08-31) were merged into one migrated table and the old tables had no column that tells the cuts apart, so the key alone is not unique in it. Not checked in the migrated table. Until a cut column is confirmed, a reader cannot pick the right cut: a send before 2026-08-31 must not use rows learned from facts up to 2026-08-30.
- The old builders learn from the item profile pool (buckets 120-159) and write the cut and the dates into each generated SQL file, so a new cut needs a new file. The pipeline slice reads buckets 0-9 only and cannot rebuild a pool.
- The old tables carried a table expiry of 2027-05-31. The migrated table keeps whatever expiry it has; this folder does not change it.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `customer_bucket` | 3 | 7 | 0 |
| `category_overdue_ratio_maximum` | 12.48 | 3.97 | 0.0 |
| `category_count_over_2_times_typical_purchase_gap` | 1 | 3 | 0 |
| `category_overdue_ratio_spend_weighted_average` | 12.48 | 3.97 | 0.0 |
| `category_term_frequency_inverse_document_frequency` | [] | [] | [] |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `deal_share_net` | 12.48 | 3.97 | 0.0 |
| `department_log_spend` | [] | [] | [] |
| `department_overdue_max` | 12.48 | 3.97 | 0.0 |
| `department_count_over_2_times_typical_purchase_gap` | 1 | 3 | 0 |
| `department_overdue_spend_weighted_average` | 12.48 | 3.97 | 0.0 |
| `has_lines_last_91d` | true | false | false |
| `overall_purchase_line_count_last_365d` | 1 | 3 | 0 |
| `repeat_item_count` | 1 | 3 | 0 |
| `price_index_last_365d` | 12.48 | 3.97 | 0.0 |
| `price_index_last_91d` | 12.48 | 3.97 | 0.0 |
| `previous_price_index` | 12.48 | 3.97 | 0.0 |
| `private_share` | 12.48 | 3.97 | 0.0 |
| `repeat_spend_share` | 12.48 | 3.97 | 0.0 |
| `spend_last_365d` | 12.48 | 3.97 | 0.0 |
| `store_lines_last_365d` | 1 | 3 | 0 |
| `store_lines_last_91d` | 1 | 3 | 0 |
| `super_department_log_spend` | [] | [] | [] |
| `tier_mid_share` | 12.48 | 3.97 | 0.0 |
| `tier_premium_share` | 12.48 | 3.97 | 0.0 |
| `tier_value_share` | 12.48 | 3.97 | 0.0 |
| `trade_up` | 12.48 | 3.97 | 0.0 |
| `cut_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |

## Evidence

- TABLES: `f25fdd9c-3b3e-4055-b627-64772fd82835` (dataset metadata query).
- COLUMNS: `b8ce7dd1-4de6-418b-ba8f-eaafc96ba518` (dataset metadata query).
- COLUMN_FIELD_PATHS: `282a95a4-7d4f-4a9c-bbc8-2c763a21b491` (dataset metadata query).
- TABLE_OPTIONS: `851501d4-2bb7-4a37-9b83-bfa45ce54045` (dataset metadata query).
- PARTITIONS: `cf7ff785-fdee-4fba-b2f2-4a8003399f3c` (dataset metadata query).
- VIEWS: `50bc1010-bb2f-4cb5-b58f-12dace6e5651` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
