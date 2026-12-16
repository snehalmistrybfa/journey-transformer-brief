# wmt-rev-cdi-prod.campaign_labels.customer_day_outcomes_v3

- **Logical names:** `customer_day_outcomes@3`
- **Layer/status:** labels / migrated_copy_only; BigQuery: **VIEW**.
- **What a row means:** A view of version 2 of the customer-day labels, with a 365-day activity flag that is unknown when the history is not covered.
- **Declared grain:** customer_id, event_or_anchor_id, send_date, scope_type, scope_id. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2024-06-04 to 2026-12-26, irregular snapshots (196 dates, median 5 days apart) (distinct values of `send_date`). Gaps: all dates: 2024-06-04, 2024-06-12, 2024-06-16, 2024-06-20, 2024-06-28, 2024-07-04, 2024-07-06, 2024-07-08, 2024-07-14, 2024-07-15, 2024-07-20, 2024-07-23, 2024-07-31, 2024-08-01, 2024-08-08, 2024-08-15, 2024-08-16, 2024-08-24, 2024-09-01, 2024-09-02 ....
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** view (no stored rows) rows, 0 logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/labels/customer_day_outcomes_v3/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2024-06-04 (column `send_date`) |
| Last date | 2026-12-26 |
| Cadence | irregular snapshots (196 dates, median 5 days apart) (distinct values of `send_date`) |
| Gaps | all dates: 2024-06-04, 2024-06-12, 2024-06-16, 2024-06-20, 2024-06-28, 2024-07-04, 2024-07-06, 2024-07-08, 2024-07-14, 2024-07-15, 2024-07-20, 2024-07-23, 2024-07-31, 2024-08-01, 2024-08-08, 2024-08-15, 2024-08-16, 2024-08-24, 2024-09-01, 2024-09-02 ... |
| Size of the date range | 196 distinct dates; about 53,537,200 rows in buckets 0-9; NULL dates in 0 rows |
| Other date columns | none |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | aggregate query job a7be0972-09b0-42a2-97c4-f20643c9f99f, buckets 0-9 only |

## Lineage

BigQuery description: "View: recreated over the new names (a view cannot be cloned); old view stays. Outcomes for customer-day rows (deferred scope, ruling 2). v3 is a view: recreated. v1, v2 superseded: frozen versions. View inputs with customer buckets are restricted to buckets 0–9, 20–119, and 120–159; any narrower view filters still apply."


## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `anchor_id` | STRING | Anchor id | not profiled | not profiled | — | nullable |
| `customer_bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable |
| `event_or_anchor_id` | STRING | Event or anchor id | not profiled | not profiled | — | nullable |
| `includes_health_lines` | INT64 | Includes health lines | not profiled | not profiled | — | nullable |
| `inverse_probability_weight` | FLOAT64 | A weight used to adjust an observation according to the inverse of its probability of selection. | not profiled | not profiled | — | nullable |
| `label_level_end_within_30d` | INT64 | Label level end within 30 days | not profiled | not profiled | — | nullable |
| `label_level_end_within_91d` | INT64 | Label level end within 91 days | not profiled | not profiled | — | nullable |
| `label_level_start_within_30d` | INT64 | Label level start within 30 days | not profiled | not profiled | — | nullable |
| `label_level_start_within_91d` | INT64 | Label level start within 91 days | not profiled | not profiled | — | nullable |
| `label_is_mature_within_30d` | INT64 | From the name: label is mature within 30d. | not profiled | not profiled | — | nullable |
| `label_is_mature_within_90d` | INT64 | From the name: label is mature within 90d. | not profiled | not profiled | — | nullable |
| `label_is_mature_within_91d` | INT64 | From the name: label is mature within 91d. | not profiled | not profiled | — | nullable |
| `label_customer_active_within_365d` | INT64 | This indicates whether the customer is active in the P2 population over the 365-day period. | not profiled | not profiled | — | nullable |
| `label_customer_history_complete_within_365d` | INT64 | This indicates whether the customer's history is complete for the 365-day P2 period. | not profiled | not profiled | — | nullable |
| `label_scope_enabled` | INT64 | Label scope enabled | not profiled | not profiled | — | nullable |
| `label_spend_gross_within_30d` | FLOAT64 | Label spend gross within 30 days | not profiled | not profiled | — | nullable |
| `label_spend_gross_within_91d` | FLOAT64 | Label spend gross within 91 days | not profiled | not profiled | — | nullable |
| `label_spend_gross_health_within_30d` | FLOAT64 | Label spend gross health within 30 days | not profiled | not profiled | — | nullable |
| `label_spend_gross_health_within_91d` | FLOAT64 | Label spend gross health within 91 days | not profiled | not profiled | — | nullable |
| `label_spend_net_within_30d` | FLOAT64 | Label spend net within 30 days | not profiled | not profiled | — | nullable |
| `label_spend_net_within_91d` | FLOAT64 | Label spend net within 91 days | not profiled | not profiled | — | nullable |
| `label_source_covered` | INT64 | Label source covered | not profiled | not profiled | — | nullable |
| `label_stage_move_within_30d` | STRING | Label stage move within 30 days | not profiled | not profiled | — | nullable |
| `label_stage_move_within_91d` | STRING | Label stage move within 91 days | not profiled | not profiled | — | nullable |
| `label_window_past_store_cutoff_within_30d` | INT64 | From the name: label window past store cutoff within 30d. | not profiled | not profiled | — | nullable |
| `label_window_past_store_cutoff_within_90d` | INT64 | From the name: label window past store cutoff within 90d. | not profiled | not profiled | — | nullable |
| `label_window_past_store_cutoff_within_91d` | INT64 | From the name: label window past store cutoff within 91d. | not profiled | not profiled | — | nullable |
| `label_walmart_plus_paid_signup_within_30d` | INT64 | Label walmart plus paid signup within 30 days | not profiled | not profiled | — | nullable |
| `label_walmart_plus_paid_signup_within_90d` | INT64 | Label walmart plus paid signup within 90 days | not profiled | not profiled | — | nullable |
| `label_zero_purchase_within_30d` | INT64 | Label zero purchase within 30 days | not profiled | not profiled | — | nullable |
| `label_zero_purchase_within_91d` | INT64 | Label zero purchase within 91 days | not profiled | not profiled | — | nullable |
| `send_date` | DATE | From the name: send date. | not profiled | not profiled | — | nullable |
| `customer_send_id` | STRING | From the name: customer send id. | not profiled | not profiled | — | nullable |
| `scope_id` | STRING | From the name: scope id. | not profiled | not profiled | — | nullable |
| `scope_type` | STRING | From the name: scope type. | not profiled | not profiled | — | nullable |
| `split_role` | STRING | Split role | not profiled | not profiled | — | nullable |
| `is_store_label_window_after_cutoff` | INT64 | Whether the store label's follow-up window ends after the August store data cutoff. | not profiled | not profiled | — | nullable |
| `walmart_plus_is_eligible` | INT64 | Walmart plus is eligible | not profiled | not profiled | — | nullable |

## Quirks and traps

- The runner does not rebuild this migrated view.
- The view keeps buckets 0–9 and 20–99 and inherits the 2026-11-30 data end and 30- and 91-day windows from v2.
- An open outcome window is not known yet, never no order.
- This is a view. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `anchor_id` | syn_anchor_id_1 | syn_anchor_id_2 | syn_anchor_id_3 |
| `customer_bucket` | 3 | 7 | 0 |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `event_or_anchor_id` | syn_event_or_anc_1 | syn_event_or_anc_2 | syn_event_or_anc_3 |
| `includes_health_lines` | 1 | 3 | 0 |
| `inverse_probability_weight` | 12.48 | 3.97 | 0.0 |
| `label_level_end_within_30d` | 1 | 3 | 0 |
| `label_level_end_within_91d` | 1 | 3 | 0 |
| `label_level_start_within_30d` | 1 | 3 | 0 |
| `label_level_start_within_91d` | 1 | 3 | 0 |
| `label_is_mature_within_30d` | 1 | 3 | 0 |
| `label_is_mature_within_90d` | 1 | 3 | 0 |
| `label_is_mature_within_91d` | 1 | 3 | 0 |
| `label_customer_active_within_365d` | 1 | 3 | 0 |
| `label_customer_history_complete_within_365d` | 1 | 3 | 0 |
| `label_scope_enabled` | 1 | 3 | 0 |
| `label_spend_gross_within_30d` | 12.48 | 3.97 | 0.0 |
| `label_spend_gross_within_91d` | 12.48 | 3.97 | 0.0 |
| `label_spend_gross_health_within_30d` | 12.48 | 3.97 | 0.0 |
| `label_spend_gross_health_within_91d` | 12.48 | 3.97 | 0.0 |
| `label_spend_net_within_30d` | 12.48 | 3.97 | 0.0 |
| `label_spend_net_within_91d` | 12.48 | 3.97 | 0.0 |
| `label_source_covered` | 1 | 3 | 0 |
| `label_stage_move_within_30d` | syn_label_stage__1 | syn_label_stage__2 | syn_label_stage__3 |
| `label_stage_move_within_91d` | syn_label_stage__1 | syn_label_stage__2 | syn_label_stage__3 |
| `label_window_past_store_cutoff_within_30d` | 1 | 3 | 0 |
| `label_window_past_store_cutoff_within_90d` | 1 | 3 | 0 |
| `label_window_past_store_cutoff_within_91d` | 1 | 3 | 0 |
| `label_walmart_plus_paid_signup_within_30d` | 1 | 3 | 0 |
| `label_walmart_plus_paid_signup_within_90d` | 1 | 3 | 0 |
| `label_zero_purchase_within_30d` | 1 | 3 | 0 |
| `label_zero_purchase_within_91d` | 1 | 3 | 0 |
| `send_date` | 2026-12-26 | 2026-12-17 | 2026-11-16 |
| `customer_send_id` | SYN-CUST-1 | SYN-CUST-2 | SYN-CUST-3 |
| `scope_id` | syn_scope_id_1 | syn_scope_id_2 | syn_scope_id_3 |
| `scope_type` | syn_scope_type_1 | syn_scope_type_2 | syn_scope_type_3 |
| `split_role` | fit | tune | calibrate |
| `is_store_label_window_after_cutoff` | 1 | 3 | 0 |
| `walmart_plus_is_eligible` | 1 | 3 | 0 |

## Evidence

- TABLES: `5f917853-50ea-4981-a07a-d681441cabcb` (dataset metadata query).
- COLUMNS: `f9617b23-b6bb-466a-b584-b0b4a49e0beb` (dataset metadata query).
- COLUMN_FIELD_PATHS: `2a8607c4-504e-4d7f-a0eb-69fcccc64375` (dataset metadata query).
- TABLE_OPTIONS: `9e6f4d0e-49a0-4f57-9730-2e1c041bd682` (dataset metadata query).
- PARTITIONS: `69c39ba8-feb3-413b-b096-ec884b0698a0` (dataset metadata query).
- VIEWS: `805fcfc8-4995-4e28-9d6b-eccf8f7f855f` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
