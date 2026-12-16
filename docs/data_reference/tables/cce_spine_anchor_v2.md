# wmt-rev-cdi-prod.persona_labeling_campaign.cce_spine_anchor_v2

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2024-06-04 to 2026-12-26, irregular snapshots (196 dates, median 5 days apart) (partition IDs). Gaps: all dates: 2024-06-04, 2024-06-12, 2024-06-16, 2024-06-20, 2024-06-28, 2024-07-04, 2024-07-06, 2024-07-08, 2024-07-14, 2024-07-15, 2024-07-20, 2024-07-23, 2024-07-31, 2024-08-01, 2024-08-08, 2024-08-15, 2024-08-16, 2024-08-24, 2024-09-01, 2024-09-02 ....
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 481,555,908 rows, 105.3 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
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
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-12-12 |
| Last changed in BigQuery | 2026-12-12 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 62a2e7e7-8ebc-4b5a-9733-70e69c6ef34d) |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_features_level_1.customer_day_rows_v2](customer_day_rows_v2.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `cust_uniq_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 2 |
| `anchor_date` | DATE | Anchor date | not profiled | not profiled | — | nullable, partition column |
| `bucket_id` | INT64 | From the name: bucket id. | not profiled | not profiled | — | nullable, cluster column 1 |
| `anchor_year` | INT64 | Anchor year | not profiled | not profiled | — | nullable |
| `anchor_type` | STRING | Anchor type | not profiled | not profiled | — | nullable |
| `anchor_name` | STRING | Anchor name | not profiled | not profiled | — | nullable |
| `k_target` | INT64 | Target number of anchor rows to sample for the customer, scaled to the dates available. | not profiled | not profiled | — | nullable |
| `anchor_id` | STRING | Anchor id | not profiled | not profiled | — | nullable |
| `row_id` | STRING | From the name: row id. | not profiled | not profiled | — | nullable |
| `row_date` | DATE | Send date used as the reference date for this sampling row. | not profiled | not profiled | — | nullable |
| `split_role` | STRING | Split role | not profiled | not profiled | — | nullable |
| `inv_prob_weight` | FLOAT64 | A weight used to adjust an observation according to the inverse of its probability of selection. | not profiled | not profiled | — | nullable |
| `wplus_is_eligible` | INT64 | Walmart plus is eligible | not profiled | not profiled | — | nullable |
| `map_source` | STRING | Map source | not profiled | not profiled | — | nullable |
| `has_precut_map` | INT64 | This indicates whether the customer has a mapping in the frozen identifier map created before the cut date. | not profiled | not profiled | — | nullable |
| `label_end_p2_d91` | DATE | This is the date marking the end of the phase 2 outcome-label period within 91 days of the anchor. | not profiled | not profiled | — | nullable |
| `label_end_p3_d90` | DATE | This is the date marking the end of the phase 3 outcome-label period within 90 days of the anchor. | not profiled | not profiled | — | nullable |
| `label_end_p4_d91` | DATE | This is the date marking the end of the phase 4 outcome-label period within 91 days of the anchor. | not profiled | not profiled | — | nullable |
| `purge_gap_p2_days` | INT64 | Number of days excluded around the split boundary for task 2 to avoid overlap with its outcome window. | not profiled | not profiled | — | nullable |
| `purge_gap_p3_days` | INT64 | Number of days excluded around the split boundary for task 3 to avoid overlap with its outcome window. | not profiled | not profiled | — | nullable |
| `purge_gap_p4_days` | INT64 | Number of days excluded around the split boundary for task 4 to avoid overlap with its outcome window. | not profiled | not profiled | — | nullable |
| `label_needs_post0831_store` | INT64 | This indicates whether the anchor's label requires in-store data from after the cutoff. | not profiled | not profiled | — | nullable |
| `label_mature_91d` | INT64 | Label mature within 91 days | not profiled | not profiled | — | nullable |
| `includes_health_lines` | INT64 | Includes health lines | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `cust_uniq_id` | 1 | 3 | 0 |
| `anchor_date` | 2026-12-26 | 2026-12-17 | 2026-11-16 |
| `bucket_id` | 3 | 7 | 0 |
| `anchor_year` | 1 | 3 | 0 |
| `anchor_type` | syn_anchor_type_1 | syn_anchor_type_2 | syn_anchor_type_3 |
| `anchor_name` | syn_anchor_name_1 | syn_anchor_name_2 | syn_anchor_name_3 |
| `k_target` | 1 | 3 | 0 |
| `anchor_id` | syn_anchor_id_1 | syn_anchor_id_2 | syn_anchor_id_3 |
| `row_id` | syn_row_id_1 | syn_row_id_2 | syn_row_id_3 |
| `row_date` | 2026-12-26 | 2026-12-17 | 2026-11-16 |
| `split_role` | fit | tune | calibrate |
| `inv_prob_weight` | 12.48 | 3.97 | 0.0 |
| `wplus_is_eligible` | 1 | 3 | 0 |
| `map_source` | syn_map_source_1 | syn_map_source_2 | syn_map_source_3 |
| `has_precut_map` | 1 | 3 | 0 |
| `label_end_p2_d91` | 2026-12-26 | 2026-12-17 | 2026-11-16 |
| `label_end_p3_d90` | 2026-12-26 | 2026-12-17 | 2026-11-16 |
| `label_end_p4_d91` | 2026-12-26 | 2026-12-17 | 2026-11-16 |
| `purge_gap_p2_days` | 1 | 3 | 0 |
| `purge_gap_p3_days` | 1 | 3 | 0 |
| `purge_gap_p4_days` | 1 | 3 | 0 |
| `label_needs_post0831_store` | 1 | 3 | 0 |
| `label_mature_91d` | 1 | 3 | 0 |
| `includes_health_lines` | 1 | 3 | 0 |

## Evidence

- TABLES: `773b42e7-d16d-4516-8f60-ab1ab2ac089d` (dataset metadata query).
- COLUMNS: `6803b089-5f44-4930-9fc0-9d16f6553e18` (dataset metadata query).
- COLUMN_FIELD_PATHS: `5c8cb28c-f1fd-4a5f-a393-5cb5db1cf073` (dataset metadata query).
- TABLE_OPTIONS: `2ead557b-3918-4f32-8cf4-59276b76599e` (dataset metadata query).
- PARTITIONS: `1fbce3ed-5d49-49c9-be88-5331e9283eb5` (dataset metadata query).
- VIEWS: `73ef7705-e502-461b-858d-0e2dd8c2d81a` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
