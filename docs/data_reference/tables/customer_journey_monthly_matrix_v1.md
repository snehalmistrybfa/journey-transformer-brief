# wmt-rev-cdi-prod.campaign_features_level_2.customer_journey_monthly_matrix_v1

- **Logical names:** `customer_journey_monthly_matrix@1`, `features.level_2.customer_journey_monthly_matrix@1`
- **Layer/status:** features.level_2 / slice_versioned; BigQuery: **Not listed in current metadata**.
- **What a row means:** One row for every approved pool member and finished month, with named feature values and masks.
- **Declared grain:** customer_id, as_of_date. This is not a uniqueness test.
- **Partition / cluster:** as_of_date (spec) / customer_bucket, customer_id (spec).
- **Coverage:** not built in BigQuery yet to not built in BigQuery yet, not built. Gaps: not applicable.
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** not in BigQuery yet (checked in `__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, 2026-12-16).
- **Spec:** `tables/features/level_2/customer_journey/monthly_matrix/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | not built in BigQuery yet (column `as_of_date`) |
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

- Spec input `features.level_1.customer_journey_all_customer_pool_membership@1`. Lookback 0 days; known_from not set.
- Spec input `features.level_2.customer_journey_calendar_season@1`. Lookback 0 days; known_from not set.
- Spec input `features.level_2.customer_journey_campaign_context@1`. Lookback 0 days; known_from not set.
- Spec input `features.level_2.customer_journey_category_affinity@1`. Lookback 0 days; known_from not set.
- Spec input `features.level_2.customer_journey_deals@1`. Lookback 0 days; known_from not set.
- Spec input `features.level_2.customer_journey_journey_behavior@1`. Lookback 0 days; known_from not set.
- Spec input `features.level_2.customer_journey_last_year@1`. Lookback 0 days; known_from not set.
- Spec input `features.level_2.customer_journey_membership@1`. Lookback 0 days; known_from not set.
- Spec input `features.level_2.customer_journey_past_response@1`. Lookback 0 days; known_from not set.
- Spec input `features.level_2.customer_journey_payment_household@1`. Lookback 0 days; known_from not set.
- Spec input `features.level_2.customer_journey_purchase_history@1`. Lookback 0 days; known_from not set.
- Spec input `features.level_2.customer_journey_send_fatigue@1`. Lookback 0 days; known_from not set.
- Upstream: [wmt-rev-cdi-prod.campaign_features_level_1.customer_journey_pool_membership_v1](customer_journey_pool_membership_v1.md).
- Upstream: [wmt-rev-cdi-prod.campaign_features_level_2.customer_journey_calendar_season_v1](customer_journey_calendar_season_v1.md).
- Upstream: [wmt-rev-cdi-prod.campaign_features_level_2.customer_journey_campaign_context_v1](customer_journey_campaign_context_v1.md).
- Upstream: [wmt-rev-cdi-prod.campaign_features_level_2.customer_journey_category_affinity_v1](customer_journey_category_affinity_v1.md).
- Upstream: [wmt-rev-cdi-prod.campaign_features_level_2.customer_journey_deals_v1](customer_journey_deals_v1.md).
- Upstream: [wmt-rev-cdi-prod.campaign_features_level_2.customer_journey_journey_behavior_v1](customer_journey_journey_behavior_v1.md).
- Upstream: [wmt-rev-cdi-prod.campaign_features_level_2.customer_journey_last_year_v1](customer_journey_last_year_v1.md).
- Upstream: [wmt-rev-cdi-prod.campaign_features_level_2.customer_journey_membership_v1](customer_journey_membership_v1.md).
- Upstream: [wmt-rev-cdi-prod.campaign_features_level_2.customer_journey_past_response_v1](customer_journey_past_response_v1.md).
- Upstream: [wmt-rev-cdi-prod.campaign_features_level_2.customer_journey_payment_household_v1](customer_journey_payment_household_v1.md).
- Upstream: [wmt-rev-cdi-prod.campaign_features_level_2.customer_journey_purchase_history_v1](customer_journey_purchase_history_v1.md).
- Upstream: [wmt-rev-cdi-prod.campaign_features_level_2.customer_journey_send_fatigue_v1](customer_journey_send_fatigue_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_features_level_2.customer_journey_monthly_v1](customer_journey_monthly_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_features_level_2.customer_journey_svd_basis_v1](customer_journey_svd_basis_v1.md).

## Columns

Schema source: final SELECT of `tables/features/level_2/customer_journey/monthly_matrix/build.sql` (table not in BigQuery yet; types guessed from the same column name elsewhere, else from the name). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable |
| `customer_bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable |
| `as_of_date` | DATE | From the name: as of date. | not profiled | not profiled | — | nullable |
| `window_end` | DATE | last day of the window read; the month end or the send-log end | not profiled | not profiled | — | nullable |
| `window_days` | INT64 | From the name: window days. | not profiled | not profiled | — | nullable |
| `window_kind` | STRING | From the name: window kind. | not profiled | not profiled | — | nullable |
| `max_input_known_date` | DATE | From the name: max input known date. | not profiled | not profiled | — | nullable |
| `svd_input_known_date` | DATE | From the name: svd input known date. | not profiled | not profiled | — | nullable |
| `family_coverage` | STRING | From the name: family coverage. | not profiled | not profiled | — | nullable |
| `dense_values` | STRING | From the name: dense values. | not profiled | not profiled | — | nullable |
| `svd_input_values` | STRING | From the name: svd input values. | not profiled | not profiled | — | nullable |
| `plain_values` | STRING | From the name: plain values. | not profiled | not profiled | — | nullable |

## Quirks and traps

- The separate all-customer spine is not bound, and the family tables need approved pool coverage and earlier stages.
- The separate all-customer spine is not bound, and the family tables need approved pool coverage and earlier stages.
- The tagged purchase fit uses the narrower 44-slot v2 manifest, not the general matrix contract.
- Read size has not been measured. The offline tests use made-up keys and values only.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `customer_bucket` | 3 | 7 | 0 |
| `as_of_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `window_end` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `window_days` | 1 | 3 | 0 |
| `window_kind` | syn_window_kind_1 | syn_window_kind_2 | syn_window_kind_3 |
| `max_input_known_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `svd_input_known_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `family_coverage` | syn_family_cover_1 | syn_family_cover_2 | syn_family_cover_3 |
| `dense_values` | syn_dense_values_1 | syn_dense_values_2 | syn_dense_values_3 |
| `svd_input_values` | syn_svd_input_va_1 | syn_svd_input_va_2 | syn_svd_input_va_3 |
| `plain_values` | syn_plain_values_1 | syn_plain_values_2 | syn_plain_values_3 |

## Evidence

- TABLES: `f25fdd9c-3b3e-4055-b627-64772fd82835` (dataset metadata query).
- COLUMNS: `b8ce7dd1-4de6-418b-ba8f-eaafc96ba518` (dataset metadata query).
- COLUMN_FIELD_PATHS: `282a95a4-7d4f-4a9c-bbc8-2c763a21b491` (dataset metadata query).
- TABLE_OPTIONS: `851501d4-2bb7-4a37-9b83-bfa45ce54045` (dataset metadata query).
- PARTITIONS: `cf7ff785-fdee-4fba-b2f2-4a8003399f3c` (dataset metadata query).
- VIEWS: `50bc1010-bb2f-4cb5-b58f-12dace6e5651` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
