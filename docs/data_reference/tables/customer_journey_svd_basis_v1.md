# wmt-rev-cdi-prod.campaign_features_level_2.customer_journey_svd_basis_v1

- **Logical names:** `customer_journey_svd_basis@1`, `features.level_2.customer_journey_svd_basis@1`
- **Layer/status:** features.level_2 / slice_versioned; BigQuery: **Not listed in current metadata**.
- **What a row means:** The 32 frozen purchase-fit Journey axes and the coefficients needed to project onto them.
- **Declared grain:** as_of_date, feature_index, component_index. This is not a uniqueness test.
- **Partition / cluster:** as_of_date (spec) / feature_index, component_index (spec).
- **Coverage:** 2025-11-01 to 2025-11-01, planned window in spec.yaml; not built in BigQuery. Gaps: unknown (not built).
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** not in BigQuery yet (checked in `__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, 2026-12-16).
- **Spec:** `tables/features/level_2/customer_journey/svd_basis/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2025-11-01 (column `as_of_date`) |
| Last date | 2025-11-01 |
| Cadence | planned window in spec.yaml; not built in BigQuery |
| Gaps | unknown (not built) |
| Size of the date range | none |
| Other date columns | none |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | not in BigQuery yet |
| Last changed in BigQuery | not in BigQuery yet |
| Evidence | spec.yaml window |

## Lineage

- Spec input `features.level_2.customer_journey_monthly_matrix@1`. Lookback 335 days; known_from not set.
- Upstream: [wmt-rev-cdi-prod.campaign_features_level_2.customer_journey_monthly_matrix_v1](customer_journey_monthly_matrix_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_features_level_2.customer_journey_monthly_v1](customer_journey_monthly_v1.md).

## Columns

No column list found: the table is not in BigQuery, its folder has no build.sql and no README column table, and no older copy exists. Source: none found.

## Quirks and traps

- Offline only. The monthly matrix, purchase fit manifest, aggregate backend and immutable cloud artifact sink are not approved.
- The code fits one synthetic aggregate offline. No production coefficients or cloud artifact have been published.
- The fit needs 12 finished months, buckets 120–159, and at least 32 independent axes for the 44-slot purchase fit manifest.

## Synthetic examples

Not given, because the columns are unknown.

## Evidence

- TABLES: `f25fdd9c-3b3e-4055-b627-64772fd82835` (dataset metadata query).
- COLUMNS: `b8ce7dd1-4de6-418b-ba8f-eaafc96ba518` (dataset metadata query).
- COLUMN_FIELD_PATHS: `282a95a4-7d4f-4a9c-bbc8-2c763a21b491` (dataset metadata query).
- TABLE_OPTIONS: `851501d4-2bb7-4a37-9b83-bfa45ce54045` (dataset metadata query).
- PARTITIONS: `cf7ff785-fdee-4fba-b2f2-4a8003399f3c` (dataset metadata query).
- VIEWS: `50bc1010-bb2f-4cb5-b58f-12dace6e5651` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
