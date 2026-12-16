# wmt-rev-cdi-prod.campaign_labels.outcomes_union_v2

- **Logical names:** `outcomes_union@2`
- **Layer/status:** labels / migrated_copy_only; BigQuery: **VIEW**.
- **What a row means:** One view of both label kinds: send rows and sampled customer-day rows, told apart by the row kind; send rows keep the two cut flags and weights apart.
- **Declared grain:** row_kind, customer_id, event_or_anchor_id, send_date, scope_type, scope_id. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2024-06-04 to 2026-12-26, daily (distinct values of `send_date`). Gaps: 52 gap(s): 2024-06-05 to 2024-06-11 missing; 2024-06-13 to 2024-06-15 missing; 2024-06-17 to 2024-06-19 missing; 2024-06-21 to 2024-06-27 missing; 2024-06-29 to 2024-07-03 missing; 2024-07-05 to 2024-07-05 missing; 2024-07-07 to 2024-07-07 missing; 2024-07-09 to 2024-07-13 missing; plus 44 more gaps.
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** view (no stored rows) rows, 0 logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/labels/outcomes_union_v2/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2024-06-04 (column `send_date`) |
| Last date | 2026-12-26 |
| Cadence | daily (distinct values of `send_date`) |
| Gaps | 52 gap(s): 2024-06-05 to 2024-06-11 missing; 2024-06-13 to 2024-06-15 missing; 2024-06-17 to 2024-06-19 missing; 2024-06-21 to 2024-06-27 missing; 2024-06-29 to 2024-07-03 missing; 2024-07-05 to 2024-07-05 missing; 2024-07-07 to 2024-07-07 missing; 2024-07-09 to 2024-07-13 missing; plus 44 more gaps |
| Size of the date range | 704 distinct dates; about 246,810,700 rows in buckets 0-9; NULL dates in 0 rows |
| Other date columns | none |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | aggregate query job 3212d0d2-03cd-4264-b815-4b2213459182, buckets 0-9 only |

## Lineage

BigQuery description: "View that unions send and anchor rows (mixed grain): recreated for compatibility, not carried forward. View inputs with customer buckets are restricted to buckets 0–9, 20–119, and 120–159; any narrower view filters still apply."


## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `anchor_id` | STRING | Anchor id | not profiled | not profiled | — | nullable |
| `customer_bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable |
| `campaign_id` | INT64 | This identifies the campaign associated with the record. | not profiled | not profiled | — | nullable |
| `campaign_type` | STRING | This describes the type assigned to the campaign. | not profiled | not profiled | — | nullable |
| `may_cutoff_send_sample_weight` | FLOAT64 | Sampling weight from the send cap for the May cutoff. | not profiled | not profiled | — | nullable |
| `august_cutoff_send_sample_weight` | FLOAT64 | Sampling weight from the send cap for the August cutoff. | not profiled | not profiled | — | nullable |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable |
| `event_or_anchor_id` | STRING | Event or anchor id | not profiled | not profiled | — | nullable |
| `is_in_may_cutoff_group` | BOOL | Whether the send row belongs to the May cutoff group. | not profiled | not profiled | — | nullable |
| `is_in_august_cutoff_group` | BOOL | Whether the send row belongs to the August cutoff group. | not profiled | not profiled | — | nullable |
| `includes_health_lines` | INT64 | Includes health lines | not profiled | not profiled | — | nullable |
| `is_eligible` | INT64 | Is eligible | not profiled | not profiled | — | nullable |
| `label_level_end_within_30d` | INT64 | Label level end within 30 days | not profiled | not profiled | — | nullable |
| `label_level_end_within_91d` | INT64 | Label level end within 91 days | not profiled | not profiled | — | nullable |
| `label_level_start_within_30d` | INT64 | Label level start within 30 days | not profiled | not profiled | — | nullable |
| `label_level_start_within_91d` | INT64 | Label level start within 91 days | not profiled | not profiled | — | nullable |
| `label_is_mature_within_14d` | INT64 | From the name: label is mature within 14d. | not profiled | not profiled | — | nullable |
| `label_is_mature_within_1d` | INT64 | From the name: label is mature within 1d. | not profiled | not profiled | — | nullable |
| `label_is_mature_within_30d` | INT64 | From the name: label is mature within 30d. | not profiled | not profiled | — | nullable |
| `label_is_mature_within_3d` | INT64 | From the name: label is mature within 3d. | not profiled | not profiled | — | nullable |
| `label_is_mature_within_7d` | INT64 | From the name: label is mature within 7d. | not profiled | not profiled | — | nullable |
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
| `label_window_past_store_cutoff_within_14d` | INT64 | From the name: label window past store cutoff within 14d. | not profiled | not profiled | — | nullable |
| `label_window_past_store_cutoff_within_1d` | INT64 | From the name: label window past store cutoff within 1d. | not profiled | not profiled | — | nullable |
| `label_window_past_store_cutoff_within_30d` | INT64 | From the name: label window past store cutoff within 30d. | not profiled | not profiled | — | nullable |
| `label_window_past_store_cutoff_within_3d` | INT64 | From the name: label window past store cutoff within 3d. | not profiled | not profiled | — | nullable |
| `label_window_past_store_cutoff_within_7d` | INT64 | From the name: label window past store cutoff within 7d. | not profiled | not profiled | — | nullable |
| `label_window_past_store_cutoff_within_90d` | INT64 | From the name: label window past store cutoff within 90d. | not profiled | not profiled | — | nullable |
| `label_window_past_store_cutoff_within_91d` | INT64 | From the name: label window past store cutoff within 91d. | not profiled | not profiled | — | nullable |
| `label_walmart_plus_paid_signup_within_30d` | INT64 | Label walmart plus paid signup within 30 days | not profiled | not profiled | — | nullable |
| `label_walmart_plus_paid_signup_within_90d` | INT64 | Label walmart plus paid signup within 90 days | not profiled | not profiled | — | nullable |
| `label_scoped_click_within_1d` | INT64 | Label scoped click within 1 days | not profiled | not profiled | — | nullable |
| `label_scoped_click_within_3d` | INT64 | Label scoped click within 3 days | not profiled | not profiled | — | nullable |
| `label_scoped_click_within_7d` | INT64 | Label scoped click within 7 days | not profiled | not profiled | — | nullable |
| `label_scoped_net_spend_within_14d` | FLOAT64 | From the name: label scoped net spend within 14d. | not profiled | not profiled | — | nullable |
| `label_scoped_net_spend_within_1d` | FLOAT64 | From the name: label scoped net spend within 1d. | not profiled | not profiled | — | nullable |
| `label_scoped_net_spend_within_30d` | FLOAT64 | From the name: label scoped net spend within 30d. | not profiled | not profiled | — | nullable |
| `label_scoped_net_spend_within_3d` | FLOAT64 | From the name: label scoped net spend within 3d. | not profiled | not profiled | — | nullable |
| `label_scoped_net_spend_within_7d` | FLOAT64 | From the name: label scoped net spend within 7d. | not profiled | not profiled | — | nullable |
| `label_scoped_open_within_1d` | INT64 | Label scoped open within 1 days | not profiled | not profiled | — | nullable |
| `label_scoped_open_within_3d` | INT64 | Label scoped open within 3 days | not profiled | not profiled | — | nullable |
| `label_scoped_open_within_7d` | INT64 | Label scoped open within 7 days | not profiled | not profiled | — | nullable |
| `label_scoped_order_within_14d` | INT64 | From the name: label scoped order within 14d. | not profiled | not profiled | — | nullable |
| `label_scoped_order_within_1d` | INT64 | From the name: label scoped order within 1d. | not profiled | not profiled | — | nullable |
| `label_scoped_order_within_30d` | INT64 | From the name: label scoped order within 30d. | not profiled | not profiled | — | nullable |
| `label_scoped_order_within_3d` | INT64 | From the name: label scoped order within 3d. | not profiled | not profiled | — | nullable |
| `label_scoped_order_within_7d` | INT64 | From the name: label scoped order within 7d. | not profiled | not profiled | — | nullable |
| `label_scoped_spend_within_14d` | FLOAT64 | From the name: label scoped spend within 14d. | not profiled | not profiled | — | nullable |
| `label_scoped_spend_within_1d` | FLOAT64 | From the name: label scoped spend within 1d. | not profiled | not profiled | — | nullable |
| `label_scoped_spend_within_30d` | FLOAT64 | From the name: label scoped spend within 30d. | not profiled | not profiled | — | nullable |
| `label_scoped_spend_within_3d` | FLOAT64 | From the name: label scoped spend within 3d. | not profiled | not profiled | — | nullable |
| `label_scoped_spend_within_7d` | FLOAT64 | From the name: label scoped spend within 7d. | not profiled | not profiled | — | nullable |
| `label_zero_purchase_within_30d` | INT64 | Label zero purchase within 30 days | not profiled | not profiled | — | nullable |
| `label_zero_purchase_within_91d` | INT64 | Label zero purchase within 91 days | not profiled | not profiled | — | nullable |
| `open_data_available` | INT64 | Open data available | not profiled | not profiled | — | nullable |
| `send_date` | DATE | From the name: send date. | not profiled | not profiled | — | nullable |
| `customer_send_id` | STRING | From the name: customer send id. | not profiled | not profiled | — | nullable |
| `row_kind` | STRING | Row kind | not profiled | not profiled | — | nullable |
| `row_weight` | FLOAT64 | Row weight | not profiled | not profiled | — | nullable |
| `scope_id` | STRING | From the name: scope id. | not profiled | not profiled | — | nullable |
| `scope_type` | STRING | From the name: scope type. | not profiled | not profiled | — | nullable |
| `split_role` | STRING | Split role | not profiled | not profiled | — | nullable |
| `is_store_label_window_after_cutoff` | INT64 | Whether the store label's follow-up window ends after the August store data cutoff. | not profiled | not profiled | — | nullable |
| `walmart_plus_is_eligible` | INT64 | Walmart plus is eligible | not profiled | not profiled | — | nullable |

## Quirks and traps

- The runner does not rebuild this migrated view.
- Send rows cover buckets 0–9 and 20–64; sampled customer days cover 0–9 and 20–99. The view inherits data coverage and the window rules from both branches.
- An open outcome window is not known yet, never no order.
- This is a view. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `anchor_id` | syn_anchor_id_1 | syn_anchor_id_2 | syn_anchor_id_3 |
| `customer_bucket` | 3 | 7 | 0 |
| `campaign_id` | SYN-CAMP-1 | SYN-CAMP-2 | SYN-CAMP-3 |
| `campaign_type` | department | deals_only | walmart_plus |
| `may_cutoff_send_sample_weight` | 12.48 | 3.97 | 0.0 |
| `august_cutoff_send_sample_weight` | 12.48 | 3.97 | 0.0 |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `event_or_anchor_id` | syn_event_or_anc_1 | syn_event_or_anc_2 | syn_event_or_anc_3 |
| `is_in_may_cutoff_group` | true | false | false |
| `is_in_august_cutoff_group` | true | false | false |
| `includes_health_lines` | 1 | 3 | 0 |
| `is_eligible` | 1 | 3 | 0 |
| `label_level_end_within_30d` | 1 | 3 | 0 |
| `label_level_end_within_91d` | 1 | 3 | 0 |
| `label_level_start_within_30d` | 1 | 3 | 0 |
| `label_level_start_within_91d` | 1 | 3 | 0 |
| `label_is_mature_within_14d` | 1 | 3 | 0 |
| `label_is_mature_within_1d` | 1 | 3 | 0 |
| `label_is_mature_within_30d` | 1 | 3 | 0 |
| `label_is_mature_within_3d` | 1 | 3 | 0 |
| `label_is_mature_within_7d` | 1 | 3 | 0 |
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
| `label_window_past_store_cutoff_within_14d` | 1 | 3 | 0 |
| `label_window_past_store_cutoff_within_1d` | 1 | 3 | 0 |
| `label_window_past_store_cutoff_within_30d` | 1 | 3 | 0 |
| `label_window_past_store_cutoff_within_3d` | 1 | 3 | 0 |
| `label_window_past_store_cutoff_within_7d` | 1 | 3 | 0 |
| `label_window_past_store_cutoff_within_90d` | 1 | 3 | 0 |
| `label_window_past_store_cutoff_within_91d` | 1 | 3 | 0 |
| `label_walmart_plus_paid_signup_within_30d` | 1 | 3 | 0 |
| `label_walmart_plus_paid_signup_within_90d` | 1 | 3 | 0 |
| `label_scoped_click_within_1d` | 1 | 3 | 0 |
| `label_scoped_click_within_3d` | 1 | 3 | 0 |
| `label_scoped_click_within_7d` | 1 | 3 | 0 |
| `label_scoped_net_spend_within_14d` | 12.48 | 3.97 | 0.0 |
| `label_scoped_net_spend_within_1d` | 12.48 | 3.97 | 0.0 |
| `label_scoped_net_spend_within_30d` | 12.48 | 3.97 | 0.0 |
| `label_scoped_net_spend_within_3d` | 12.48 | 3.97 | 0.0 |
| `label_scoped_net_spend_within_7d` | 12.48 | 3.97 | 0.0 |
| `label_scoped_open_within_1d` | 1 | 3 | 0 |
| `label_scoped_open_within_3d` | 1 | 3 | 0 |
| `label_scoped_open_within_7d` | 1 | 3 | 0 |
| `label_scoped_order_within_14d` | 1 | 3 | 0 |
| `label_scoped_order_within_1d` | 1 | 3 | 0 |
| `label_scoped_order_within_30d` | 1 | 3 | 0 |
| `label_scoped_order_within_3d` | 1 | 3 | 0 |
| `label_scoped_order_within_7d` | 1 | 3 | 0 |
| `label_scoped_spend_within_14d` | 12.48 | 3.97 | 0.0 |
| `label_scoped_spend_within_1d` | 12.48 | 3.97 | 0.0 |
| `label_scoped_spend_within_30d` | 12.48 | 3.97 | 0.0 |
| `label_scoped_spend_within_3d` | 12.48 | 3.97 | 0.0 |
| `label_scoped_spend_within_7d` | 12.48 | 3.97 | 0.0 |
| `label_zero_purchase_within_30d` | 1 | 3 | 0 |
| `label_zero_purchase_within_91d` | 1 | 3 | 0 |
| `open_data_available` | 1 | 3 | 0 |
| `send_date` | 2026-12-26 | 2026-12-17 | 2026-11-16 |
| `customer_send_id` | SYN-CUST-1 | SYN-CUST-2 | SYN-CUST-3 |
| `row_kind` | syn_row_kind_1 | syn_row_kind_2 | syn_row_kind_3 |
| `row_weight` | 12.48 | 3.97 | 0.0 |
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
