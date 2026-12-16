# wmt-rev-cdi-prod.persona_labeling_campaign.cce_labels_semilong_anchor_v2

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2024-06-04 to 2026-12-26, irregular snapshots (196 dates, median 5 days apart) (distinct values of `row_date`). Gaps: all dates: 2024-06-04, 2024-06-12, 2024-06-16, 2024-06-20, 2024-06-28, 2024-07-04, 2024-07-06, 2024-07-08, 2024-07-14, 2024-07-15, 2024-07-20, 2024-07-23, 2024-07-31, 2024-08-01, 2024-08-08, 2024-08-15, 2024-08-16, 2024-08-24, 2024-09-01, 2024-09-02 ....
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 481,555,908 rows, 133.1 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2024-06-04 (column `row_date`) |
| Last date | 2026-12-26 |
| Cadence | irregular snapshots (196 dates, median 5 days apart) (distinct values of `row_date`) |
| Gaps | all dates: 2024-06-04, 2024-06-12, 2024-06-16, 2024-06-20, 2024-06-28, 2024-07-04, 2024-07-06, 2024-07-08, 2024-07-14, 2024-07-15, 2024-07-20, 2024-07-23, 2024-07-31, 2024-08-01, 2024-08-08, 2024-08-15, 2024-08-16, 2024-08-24, 2024-09-01, 2024-09-02 ... |
| Size of the date range | 196 distinct dates; about 53,537,200 rows in buckets 0-9; NULL dates in 0 rows |
| Other date columns | none |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-12-12 |
| Last changed in BigQuery | 2026-12-12 |
| Evidence | aggregate query job 982e154b-e954-4951-a4f6-3449b43de21b, buckets 0-9 only |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_labels.customer_day_outcomes_v2](customer_day_outcomes_v2.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `cust_uniq_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 2 |
| `event_or_anchor_id` | STRING | Event or anchor id | not profiled | not profiled | — | nullable |
| `row_id` | STRING | From the name: row id. | not profiled | not profiled | — | nullable |
| `row_date` | DATE | Send date used as the reference date for this sampling row. | not profiled | not profiled | — | nullable |
| `scope_type` | STRING | From the name: scope type. | not profiled | not profiled | — | nullable |
| `scope_id` | STRING | From the name: scope id. | not profiled | not profiled | — | nullable |
| `anchor_id` | STRING | Anchor id | not profiled | not profiled | — | nullable |
| `split_role` | STRING | Split role | not profiled | not profiled | — | nullable |
| `inv_prob_weight` | FLOAT64 | A weight used to adjust an observation according to the inverse of its probability of selection. | not profiled | not profiled | — | nullable |
| `wplus_is_eligible` | INT64 | Walmart plus is eligible | not profiled | not profiled | — | nullable |
| `bucket_id` | INT64 | From the name: bucket id. | not profiled | not profiled | — | nullable, cluster column 1 |
| `lbl_scope_enabled` | INT64 | Label scope enabled | not profiled | not profiled | — | nullable |
| `includes_health_lines` | INT64 | Includes health lines | not profiled | not profiled | — | nullable |
| `lbl_src_covered` | INT64 | Label source covered | not profiled | not profiled | — | nullable |
| `lbl_spend_net_30d` | FLOAT64 | Label spend net within 30 days | not profiled | not profiled | — | nullable |
| `lbl_spend_gross_30d` | FLOAT64 | Label spend gross within 30 days | not profiled | not profiled | — | nullable |
| `lbl_spend_gross_health_30d` | FLOAT64 | Label spend gross health within 30 days | not profiled | not profiled | — | nullable |
| `lbl_mature_30d` | INT64 | From the name: lbl mature 30d. | not profiled | not profiled | — | nullable |
| `lbl_store_after_0831_30d` | INT64 | From the name: lbl store after 0831 30d. | not profiled | not profiled | — | nullable |
| `lbl_spend_net_91d` | FLOAT64 | Label spend net within 91 days | not profiled | not profiled | — | nullable |
| `lbl_spend_gross_91d` | FLOAT64 | Label spend gross within 91 days | not profiled | not profiled | — | nullable |
| `lbl_spend_gross_health_91d` | FLOAT64 | Label spend gross health within 91 days | not profiled | not profiled | — | nullable |
| `lbl_mature_91d` | INT64 | From the name: lbl mature 91d. | not profiled | not profiled | — | nullable |
| `lbl_store_after_0831_91d` | INT64 | From the name: lbl store after 0831 91d. | not profiled | not profiled | — | nullable |
| `store_after_0831` | INT64 | Whether the store label's follow-up window ends after the August store data cutoff. | not profiled | not profiled | — | nullable |
| `lbl_level_start_91d` | INT64 | Label level start within 91 days | not profiled | not profiled | — | nullable |
| `lbl_level_end_91d` | INT64 | Label level end within 91 days | not profiled | not profiled | — | nullable |
| `lbl_zero_purchase_91d` | INT64 | Label zero purchase within 91 days | not profiled | not profiled | — | nullable |
| `lbl_stage_move_91d` | STRING | Label stage move within 91 days | not profiled | not profiled | — | nullable |
| `lbl_level_start_30d` | INT64 | Label level start within 30 days | not profiled | not profiled | — | nullable |
| `lbl_level_end_30d` | INT64 | Label level end within 30 days | not profiled | not profiled | — | nullable |
| `lbl_zero_purchase_30d` | INT64 | Label zero purchase within 30 days | not profiled | not profiled | — | nullable |
| `lbl_stage_move_30d` | STRING | Label stage move within 30 days | not profiled | not profiled | — | nullable |
| `lbl_p2_active_365d` | INT64 | This indicates whether the customer is active in the P2 population over the 365-day period. | not profiled | not profiled | — | nullable |
| `lbl_p2_hist_full_365d` | INT64 | This indicates whether the customer's history is complete for the 365-day P2 period. | not profiled | not profiled | — | nullable |
| `lbl_wplus_paid_signup_30d` | INT64 | Label walmart plus paid signup within 30 days | not profiled | not profiled | — | nullable |
| `lbl_wplus_paid_signup_90d` | INT64 | Label walmart plus paid signup within 90 days | not profiled | not profiled | — | nullable |
| `lbl_mature_90d` | INT64 | From the name: lbl mature 90d. | not profiled | not profiled | — | nullable |
| `lbl_store_after_0831_90d` | INT64 | From the name: lbl store after 0831 90d. | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `cust_uniq_id` | 1 | 3 | 0 |
| `event_or_anchor_id` | syn_event_or_anc_1 | syn_event_or_anc_2 | syn_event_or_anc_3 |
| `row_id` | syn_row_id_1 | syn_row_id_2 | syn_row_id_3 |
| `row_date` | 2026-12-26 | 2026-12-17 | 2026-11-16 |
| `scope_type` | syn_scope_type_1 | syn_scope_type_2 | syn_scope_type_3 |
| `scope_id` | syn_scope_id_1 | syn_scope_id_2 | syn_scope_id_3 |
| `anchor_id` | syn_anchor_id_1 | syn_anchor_id_2 | syn_anchor_id_3 |
| `split_role` | fit | tune | calibrate |
| `inv_prob_weight` | 12.48 | 3.97 | 0.0 |
| `wplus_is_eligible` | 1 | 3 | 0 |
| `bucket_id` | 3 | 7 | 0 |
| `lbl_scope_enabled` | 1 | 3 | 0 |
| `includes_health_lines` | 1 | 3 | 0 |
| `lbl_src_covered` | 1 | 3 | 0 |
| `lbl_spend_net_30d` | 12.48 | 3.97 | 0.0 |
| `lbl_spend_gross_30d` | 12.48 | 3.97 | 0.0 |
| `lbl_spend_gross_health_30d` | 12.48 | 3.97 | 0.0 |
| `lbl_mature_30d` | 1 | 3 | 0 |
| `lbl_store_after_0831_30d` | 1 | 3 | 0 |
| `lbl_spend_net_91d` | 12.48 | 3.97 | 0.0 |
| `lbl_spend_gross_91d` | 12.48 | 3.97 | 0.0 |
| `lbl_spend_gross_health_91d` | 12.48 | 3.97 | 0.0 |
| `lbl_mature_91d` | 1 | 3 | 0 |
| `lbl_store_after_0831_91d` | 1 | 3 | 0 |
| `store_after_0831` | 1 | 3 | 0 |
| `lbl_level_start_91d` | 1 | 3 | 0 |
| `lbl_level_end_91d` | 1 | 3 | 0 |
| `lbl_zero_purchase_91d` | 1 | 3 | 0 |
| `lbl_stage_move_91d` | syn_lbl_stage_mo_1 | syn_lbl_stage_mo_2 | syn_lbl_stage_mo_3 |
| `lbl_level_start_30d` | 1 | 3 | 0 |
| `lbl_level_end_30d` | 1 | 3 | 0 |
| `lbl_zero_purchase_30d` | 1 | 3 | 0 |
| `lbl_stage_move_30d` | syn_lbl_stage_mo_1 | syn_lbl_stage_mo_2 | syn_lbl_stage_mo_3 |
| `lbl_p2_active_365d` | 1 | 3 | 0 |
| `lbl_p2_hist_full_365d` | 1 | 3 | 0 |
| `lbl_wplus_paid_signup_30d` | 1 | 3 | 0 |
| `lbl_wplus_paid_signup_90d` | 1 | 3 | 0 |
| `lbl_mature_90d` | 1 | 3 | 0 |
| `lbl_store_after_0831_90d` | 1 | 3 | 0 |

## Evidence

- TABLES: `773b42e7-d16d-4516-8f60-ab1ab2ac089d` (dataset metadata query).
- COLUMNS: `6803b089-5f44-4930-9fc0-9d16f6553e18` (dataset metadata query).
- COLUMN_FIELD_PATHS: `5c8cb28c-f1fd-4a5f-a393-5cb5db1cf073` (dataset metadata query).
- TABLE_OPTIONS: `2ead557b-3918-4f32-8cf4-59276b76599e` (dataset metadata query).
- PARTITIONS: `1fbce3ed-5d49-49c9-be88-5331e9283eb5` (dataset metadata query).
- VIEWS: `73ef7705-e502-461b-858d-0e2dd8c2d81a` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
