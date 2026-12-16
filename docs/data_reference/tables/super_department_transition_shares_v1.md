# wmt-rev-cdi-prod.campaign_features_level_2.super_department_transition_shares_v1

- **Logical names:** `super_department_transition_shares@1`
- **Layer/status:** features.level_2 / migrated_copy_only; BigQuery: **Not listed in current metadata**.
- **What a row means:** Moves between super departments: of the buyers of super department X, the share who start buying super department Y in the outcome window, next to the same share over all active customers.
- **Declared grain:** channel, source_category, destination_category. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** not built in BigQuery yet to not built in BigQuery yet, not built. Gaps: not applicable.
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** not in BigQuery yet (checked in `__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, 2026-12-16).
- **Spec:** `tables/features/level_2/super_department_transition_shares/spec.yaml` (see sibling README and SQL)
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

Schema source: columns of the migrated copy `campaign_features_level_2.super_department_transition_shares_v0` in BigQuery (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410); this version is not in BigQuery yet. Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `baseline_new_entity_buyer_share` | FLOAT64 | The share of active pool customers who bought destination entity Y in the outcome window but not the buyer window. | not profiled | not profiled | — | nullable |
| `channel` | STRING | This identifies the shopping channel associated with the item transition, such as store, online, or all channels. | not profiled | not profiled | — | nullable |
| `new_category_purchase_share_difference_from_baseline` | FLOAT64 | The difference between the share of category X buyers who newly purchase category Y in the outcome window and that share among all active pool customers. | not profiled | not profiled | — | nullable |
| `level` | STRING | Level | not profiled | not profiled | — | nullable |
| `has_fewer_than_50_buyers` | BOOL | This indicates whether the buyer count behind the item profile result is below 50. | not profiled | not profiled | — | nullable |
| `origin_group_buyer_count` | INT64 | Counts pool customers who bought the starting category or department. | not profiled | not profiled | — | nullable |
| `origin_to_destination_buyer_count` | INT64 | Counts pool customers who bought the starting group and then bought a new destination group in the outcome window. | not profiled | not profiled | — | nullable |
| `new_category_purchase_share` | FLOAT64 | This is the share of buyers of category X who bought category Y in the outcome period but not in the buyer period. | not profiled | not profiled | — | nullable |
| `has_fewer_than_10_buyers` | BOOL | Indicates whether the estimate is based on fewer than 10 buyers. | not profiled | not profiled | — | nullable |
| `source_category` | STRING | This identifies the category bought in the buyer window that defines the customer pool for the transition measure. | not profiled | not profiled | — | nullable |
| `destination_category` | STRING | This identifies the category bought in the outcome window for the category transition measure. | not profiled | not profiled | — | nullable |
| `cut_date` | DATE | Cut date | not profiled | not profiled | — | nullable, partition column |

## Quirks and traps

- Switched off (enabled: false): a copy-only table; the runner never writes it and the migrated table is not replaced.
- The migrated columns are called `source_category` and `destination_category` (the names step wrote them for the category table), but in this table they hold super departments. Fix the names in a later version.
- The two cuts (2026-05-31 and 2026-08-31) were merged into one migrated table and the old tables had no column that tells the cuts apart, so the key alone is not unique in it. Not checked in the migrated table. Until a cut column is confirmed, a reader cannot pick the right cut: a send before 2026-08-31 must not use rows learned from facts up to 2026-08-30.
- The old builders learn from the item profile pool (buckets 120-159) and write the cut and the dates into each generated SQL file, so a new cut needs a new file. The pipeline slice reads buckets 0-9 only and cannot rebuild a pool.
- The old tables carried a table expiry of 2027-05-31. The migrated table keeps whatever expiry it has; this folder does not change it.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `baseline_new_entity_buyer_share` | 12.48 | 3.97 | 0.0 |
| `channel` | OG | DOTCOM | STORE |
| `new_category_purchase_share_difference_from_baseline` | 12.48 | 3.97 | 0.0 |
| `level` | syn_level_1 | syn_level_2 | syn_level_3 |
| `has_fewer_than_50_buyers` | true | false | false |
| `origin_group_buyer_count` | 1 | 3 | 0 |
| `origin_to_destination_buyer_count` | 1 | 3 | 0 |
| `new_category_purchase_share` | 12.48 | 3.97 | 0.0 |
| `has_fewer_than_10_buyers` | true | false | false |
| `source_category` | syn_source_categ_1 | syn_source_categ_2 | syn_source_categ_3 |
| `destination_category` | syn_destination__1 | syn_destination__2 | syn_destination__3 |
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
