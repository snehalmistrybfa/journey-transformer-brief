# wmt-rev-cdi-prod.campaign_features_level_1.customer_day_rows_with_split_v2

- **Logical names:** see the label folder in `tables/labels` (not matched by name).
- **Layer/status:** campaign_features_level_1; BigQuery: **BASE TABLE or VIEW** (see Rows and size).
- **What a row means:** one customer-day anchor (or send) and the label values for it; columns named `label_*_within_<N>d`.
- **Declared grain:** customer_id, event_or_anchor_id, send_date, scope_type, scope_id (from the column list; not checked).
- **Partition / cluster:** see Notes in the column table.
- **Coverage:** 2024-06-04 to 2026-12-26, irregular snapshots (196 dates, median 5 days apart) (distinct values of `anchor_date`). Gaps: all dates: 2024-06-04, 2024-06-12, 2024-06-16, 2024-06-20, 2024-06-28, 2024-07-04, 2024-07-06, 2024-07-08, 2024-07-14, 2024-07-15, 2024-07-20, 2024-07-23, 2024-07-31, 2024-08-01, 2024-08-08, 2024-08-15, 2024-08-16, 2024-08-24, 2024-09-01, 2024-09-02 ....
- **Known lag:** not set in a spec.
- **Rows and size:** view (no stored rows) rows, 0 logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
- **Profile:** Not run.

## Dates

| Item | Value |
| --- | --- |
| First date | 2024-06-04 (column `anchor_date`) |
| Last date | 2026-12-26 |
| Cadence | irregular snapshots (196 dates, median 5 days apart) (distinct values of `anchor_date`) |
| Gaps | all dates: 2024-06-04, 2024-06-12, 2024-06-16, 2024-06-20, 2024-06-28, 2024-07-04, 2024-07-06, 2024-07-08, 2024-07-14, 2024-07-15, 2024-07-20, 2024-07-23, 2024-07-31, 2024-08-01, 2024-08-08, 2024-08-15, 2024-08-16, 2024-08-24, 2024-09-01, 2024-09-02 ... |
| Size of the date range | 196 distinct dates; about 53,537,200 rows in buckets 0-9; NULL dates in 0 rows |
| Other date columns | none |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | aggregate query job b204c99a-4d44-4f3f-8f33-fbf5d9e77af2, buckets 0-9 only |

## Lineage

- Part of the customer-day label family read by `campaign_labels.customer_day_outcomes_v3` and `campaign_labels.outcomes_union_v2`. Added 2026-12-16 because the label list needs it.

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `anchor_date` | DATE | Anchor date | not profiled | not profiled | — | nullable |
| `anchor_id` | STRING | Anchor id | not profiled | not profiled | — | nullable |
| `anchor_name` | STRING | Anchor name | not profiled | not profiled | — | nullable |
| `anchor_type` | STRING | Anchor type | not profiled | not profiled | — | nullable |
| `anchor_year` | INT64 | Anchor year | not profiled | not profiled | — | nullable |
| `customer_bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable |
| `has_pre_cut_id_map` | INT64 | This indicates whether the customer has a mapping in the frozen identifier map created before the cut date. | not profiled | not profiled | — | nullable |
| `includes_health_lines` | INT64 | Includes health lines | not profiled | not profiled | — | nullable |
| `inverse_probability_weight` | FLOAT64 | A weight used to adjust an observation according to the inverse of its probability of selection. | not profiled | not profiled | — | nullable |
| `target_anchor_count` | INT64 | Target number of anchor rows to sample for the customer, scaled to the dates available. | not profiled | not profiled | — | nullable |
| `label_phase_2_end_date_within_91d` | DATE | This is the date marking the end of the phase 2 outcome-label period within 91 days of the anchor. | not profiled | not profiled | — | nullable |
| `label_phase_3_end_date_within_90d` | DATE | This is the date marking the end of the phase 3 outcome-label period within 90 days of the anchor. | not profiled | not profiled | — | nullable |
| `label_phase_4_end_date_within_91d` | DATE | This is the date marking the end of the phase 4 outcome-label period within 91 days of the anchor. | not profiled | not profiled | — | nullable |
| `label_mature_within_91d` | INT64 | Label mature within 91 days | not profiled | not profiled | — | nullable |
| `label_needs_store_data_after_cutoff` | INT64 | This indicates whether the anchor's label requires in-store data from after the cutoff. | not profiled | not profiled | — | nullable |
| `map_source` | STRING | Map source | not profiled | not profiled | — | nullable |
| `task_2_purge_gap_days` | INT64 | Number of days excluded around the split boundary for task 2 to avoid overlap with its outcome window. | not profiled | not profiled | — | nullable |
| `task_3_purge_gap_days` | INT64 | Number of days excluded around the split boundary for task 3 to avoid overlap with its outcome window. | not profiled | not profiled | — | nullable |
| `task_4_purge_gap_days` | INT64 | Number of days excluded around the split boundary for task 4 to avoid overlap with its outcome window. | not profiled | not profiled | — | nullable |
| `send_date` | DATE | From the name: send date. | not profiled | not profiled | — | nullable |
| `customer_send_id` | STRING | From the name: customer send id. | not profiled | not profiled | — | nullable |
| `split_role` | STRING | Split role | not profiled | not profiled | — | nullable |
| `walmart_plus_is_eligible` | INT64 | Walmart plus is eligible | not profiled | not profiled | — | nullable |

## Quirks and traps

- Added by worker dataref02 on 2026-12-16 from BigQuery metadata only. No value profile.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `anchor_date` | 2026-12-26 | 2026-12-17 | 2026-11-16 |
| `anchor_id` | syn_anchor_id_1 | syn_anchor_id_2 | syn_anchor_id_3 |
| `anchor_name` | syn_anchor_name_1 | syn_anchor_name_2 | syn_anchor_name_3 |
| `anchor_type` | syn_anchor_type_1 | syn_anchor_type_2 | syn_anchor_type_3 |
| `anchor_year` | 1 | 3 | 0 |
| `customer_bucket` | 3 | 7 | 0 |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `has_pre_cut_id_map` | 1 | 3 | 0 |
| `includes_health_lines` | 1 | 3 | 0 |
| `inverse_probability_weight` | 12.48 | 3.97 | 0.0 |
| `target_anchor_count` | 1 | 3 | 0 |
| `label_phase_2_end_date_within_91d` | 2026-12-26 | 2026-12-17 | 2026-11-16 |
| `label_phase_3_end_date_within_90d` | 2026-12-26 | 2026-12-17 | 2026-11-16 |
| `label_phase_4_end_date_within_91d` | 2026-12-26 | 2026-12-17 | 2026-11-16 |
| `label_mature_within_91d` | 1 | 3 | 0 |
| `label_needs_store_data_after_cutoff` | 1 | 3 | 0 |
| `map_source` | syn_map_source_1 | syn_map_source_2 | syn_map_source_3 |
| `task_2_purge_gap_days` | 1 | 3 | 0 |
| `task_3_purge_gap_days` | 1 | 3 | 0 |
| `task_4_purge_gap_days` | 1 | 3 | 0 |
| `send_date` | 2026-12-26 | 2026-12-17 | 2026-11-16 |
| `customer_send_id` | SYN-CUST-1 | SYN-CUST-2 | SYN-CUST-3 |
| `split_role` | fit | tune | calibrate |
| `walmart_plus_is_eligible` | 1 | 3 | 0 |

## Evidence
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
