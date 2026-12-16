# wmt-rev-cdi-prod.campaign_features_level_1.customer_day_rows_v2

- **Logical names:** `customer_day_rows@2`
- **Layer/status:** features.level_1 / slice_versioned; BigQuery: **CLONE**.
- **What a row means:** A sample of customer days: eight to twelve anchor days a year for each customer, picked by a fixed hash, for training rows.
- **Declared grain:** customer_id, anchor_date. This is not a uniqueness test.
- **Partition / cluster:** anchor_date / customer_bucket, customer_id.
- **Coverage:** 2024-06-04 to 2026-12-26, irregular snapshots (196 dates, median 5 days apart) (partition IDs). Gaps: all dates: 2024-06-04, 2024-06-12, 2024-06-16, 2024-06-20, 2024-06-28, 2024-07-04, 2024-07-06, 2024-07-08, 2024-07-14, 2024-07-15, 2024-07-20, 2024-07-23, 2024-07-31, 2024-08-01, 2024-08-08, 2024-08-15, 2024-08-16, 2024-08-24, 2024-09-01, 2024-09-02 ....
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 481,555,908 rows, 105.3 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/features/level_1/customer_day_rows_v2/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2024-06-04 (column `anchor_date`) |
| Last date | 2026-12-26 |
| Cadence | irregular snapshots (196 dates, median 5 days apart) (partition IDs) |
| Gaps | all dates: 2024-06-04, 2024-06-12, 2024-06-16, 2024-06-20, 2024-06-28, 2024-07-04, 2024-07-06, 2024-07-08, 2024-07-14, 2024-07-15, 2024-07-20, 2024-07-23, 2024-07-31, 2024-08-01, 2024-08-08, 2024-08-15, 2024-08-16, 2024-08-24, 2024-09-01, 2024-09-02 ... |
| Size of the date range | 196 partitions |
| Other date columns | none |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | input `legacy.cce_spine_anchor_v2` known from 2026-08-31 |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 2fb1a33a-6e47-40b3-ba3a-f03fc42948e7) |

## Lineage

BigQuery description: "plan v3 3.0b anchor spine 2024-06-01..2026-12-31: eight to twelve hash-sampled anchors per customer-year, universe = feb26 ID map customers in buckets 0-9 and 20-99 (pro rata in part years), inv_prob_weight = universe / sampled on day; wplus_is_eligible NULL (Gate G2); code features/spines/anchor_spine.py salt cce_anchor_v1"

- Spec input `legacy.cce_spine_anchor_v2`. Lookback 0 days; known_from 2026-08-31.
- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.cce_spine_anchor_v2](cce_spine_anchor_v2.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 2 |
| `anchor_date` | DATE | Anchor date | not profiled | not profiled | — | nullable, partition column |
| `customer_bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable, cluster column 1 |
| `anchor_year` | INT64 | Anchor year | not profiled | not profiled | — | nullable |
| `anchor_type` | STRING | Anchor type | not profiled | not profiled | — | nullable |
| `anchor_name` | STRING | Anchor name | not profiled | not profiled | — | nullable |
| `target_anchor_count` | INT64 | Target number of anchor rows to sample for the customer, scaled to the dates available. | not profiled | not profiled | — | nullable |
| `anchor_id` | STRING | Anchor id | not profiled | not profiled | — | nullable |
| `customer_send_id` | STRING | From the name: customer send id. | not profiled | not profiled | — | nullable |
| `send_date` | DATE | From the name: send date. | not profiled | not profiled | — | nullable |
| `split_role` | STRING | Split role | not profiled | not profiled | — | nullable |
| `inverse_probability_weight` | FLOAT64 | A weight used to adjust an observation according to the inverse of its probability of selection. | not profiled | not profiled | — | nullable |
| `walmart_plus_is_eligible` | INT64 | Walmart plus is eligible | not profiled | not profiled | — | nullable |
| `map_source` | STRING | Map source | not profiled | not profiled | — | nullable |
| `has_pre_cut_id_map` | INT64 | This indicates whether the customer has a mapping in the frozen identifier map created before the cut date. | not profiled | not profiled | — | nullable |
| `label_phase_2_end_date_within_91d` | DATE | This is the date marking the end of the phase 2 outcome-label period within 91 days of the anchor. | not profiled | not profiled | — | nullable |
| `label_phase_3_end_date_within_90d` | DATE | This is the date marking the end of the phase 3 outcome-label period within 90 days of the anchor. | not profiled | not profiled | — | nullable |
| `label_phase_4_end_date_within_91d` | DATE | This is the date marking the end of the phase 4 outcome-label period within 91 days of the anchor. | not profiled | not profiled | — | nullable |
| `task_2_purge_gap_days` | INT64 | Number of days excluded around the split boundary for task 2 to avoid overlap with its outcome window. | not profiled | not profiled | — | nullable |
| `task_3_purge_gap_days` | INT64 | Number of days excluded around the split boundary for task 3 to avoid overlap with its outcome window. | not profiled | not profiled | — | nullable |
| `task_4_purge_gap_days` | INT64 | Number of days excluded around the split boundary for task 4 to avoid overlap with its outcome window. | not profiled | not profiled | — | nullable |
| `label_needs_store_data_after_cutoff` | INT64 | This indicates whether the anchor's label requires in-store data from after the cutoff. | not profiled | not profiled | — | nullable |
| `label_mature_within_91d` | INT64 | Label mature within 91 days | not profiled | not profiled | — | nullable |
| `includes_health_lines` | INT64 | Includes health lines | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false): the runner does not know the old input table name yet (tables/TODO.md); the migrated table is not replaced.
- Same rows and values as the old table for buckets 0-9; NOT a rebuild from sources. The old table holds buckets 0-9 and 20-99; only 0-9 is read.
- The rows are a sample: each customer gets eight to twelve anchor days a year, picked by a hash of the customer and the day (no random numbers). The count for a part year depends on the date range the old build ran with, so a rebuild must run once over the whole window.
- Version 1 uses the first anchor calendar (July 8 and October 8 stand in for the Deals days). Version 2 uses the confirmed Deals days.
- Customers are the ones in the February 2026 rows of the frozen ID map (map_source feb26), so every anchor day uses a customer list known only from 2026-08-31.
- label_mature_within_91d and label_needs_store_data_after_cutoff were set against the end of the data on the day the old table was built (2026-11-30); they are label bookkeeping, not features.
- walmart_plus_is_eligible is always NULL: no Walmart+ status source as of the anchor day is confirmed.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `anchor_date` | 2026-12-26 | 2026-12-17 | 2026-11-16 |
| `customer_bucket` | 3 | 7 | 0 |
| `anchor_year` | 1 | 3 | 0 |
| `anchor_type` | syn_anchor_type_1 | syn_anchor_type_2 | syn_anchor_type_3 |
| `anchor_name` | syn_anchor_name_1 | syn_anchor_name_2 | syn_anchor_name_3 |
| `target_anchor_count` | 1 | 3 | 0 |
| `anchor_id` | syn_anchor_id_1 | syn_anchor_id_2 | syn_anchor_id_3 |
| `customer_send_id` | SYN-CUST-1 | SYN-CUST-2 | SYN-CUST-3 |
| `send_date` | 2026-12-26 | 2026-12-17 | 2026-11-16 |
| `split_role` | fit | tune | calibrate |
| `inverse_probability_weight` | 12.48 | 3.97 | 0.0 |
| `walmart_plus_is_eligible` | 1 | 3 | 0 |
| `map_source` | syn_map_source_1 | syn_map_source_2 | syn_map_source_3 |
| `has_pre_cut_id_map` | 1 | 3 | 0 |
| `label_phase_2_end_date_within_91d` | 2026-12-26 | 2026-12-17 | 2026-11-16 |
| `label_phase_3_end_date_within_90d` | 2026-12-26 | 2026-12-17 | 2026-11-16 |
| `label_phase_4_end_date_within_91d` | 2026-12-26 | 2026-12-17 | 2026-11-16 |
| `task_2_purge_gap_days` | 1 | 3 | 0 |
| `task_3_purge_gap_days` | 1 | 3 | 0 |
| `task_4_purge_gap_days` | 1 | 3 | 0 |
| `label_needs_store_data_after_cutoff` | 1 | 3 | 0 |
| `label_mature_within_91d` | 1 | 3 | 0 |
| `includes_health_lines` | 1 | 3 | 0 |

## Evidence

- TABLES: `4c9d50ad-e164-4cfb-842f-e001439ffab7` (dataset metadata query).
- COLUMNS: `3b09b2ef-a05f-43d7-ab5d-121ad657bf6f` (dataset metadata query).
- COLUMN_FIELD_PATHS: `7f93efb6-97db-4c65-9cad-bdc3ed80ee36` (dataset metadata query).
- TABLE_OPTIONS: `776804fe-79ec-42c8-95a4-8ac5c3a0f002` (dataset metadata query).
- PARTITIONS: `d9656a29-137a-4f55-a6ee-d3a45d05e13c` (dataset metadata query).
- VIEWS: `cb209182-63b2-4c23-bae2-b76d783fca57` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
