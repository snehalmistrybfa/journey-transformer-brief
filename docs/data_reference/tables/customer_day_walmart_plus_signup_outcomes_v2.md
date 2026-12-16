# wmt-rev-cdi-prod.campaign_labels.customer_day_walmart_plus_signup_outcomes_v2

- **Logical names:** see the label folder in `tables/labels` (not matched by name).
- **Layer/status:** campaign_labels; BigQuery: **BASE TABLE or VIEW** (see Rows and size).
- **What a row means:** one customer-day anchor (or send) and the label values for it; columns named `label_*_within_<N>d`.
- **Declared grain:** customer_id, event_or_anchor_id, send_date, scope_type, scope_id (from the column list; not checked).
- **Partition / cluster:** see Notes in the column table.
- **Coverage:** no rows in buckets 0-9 to no rows in buckets 0-9, empty for buckets 0-9. Gaps: not applicable.
- **Known lag:** not set in a spec.
- **Rows and size:** view (no stored rows) rows, 0 logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
- **Profile:** Not run.

## Dates

| Item | Value |
| --- | --- |
| First date | no rows in buckets 0-9 (column `send_date`) |
| Last date | no rows in buckets 0-9 |
| Cadence | empty for buckets 0-9 |
| Gaps | not applicable |
| Size of the date range | 0 rows |
| Other date columns | none |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | aggregate query job ed933e88-e3cf-4cc9-b1bf-9e17dfdc3641, buckets 0-9 only (the table or view returns 0 rows there) |

## Lineage

- Part of the customer-day label family read by `campaign_labels.customer_day_outcomes_v3` and `campaign_labels.outcomes_union_v2`. Added 2026-12-16 because the label list needs it.

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `customer_bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable |
| `event_or_anchor_id` | STRING | Event or anchor id | not profiled | not profiled | — | nullable |
| `includes_health_lines` | INT64 | Includes health lines | not profiled | not profiled | — | nullable |
| `inverse_probability_weight` | FLOAT64 | A weight used to adjust an observation according to the inverse of its probability of selection. | not profiled | not profiled | — | nullable |
| `label_is_mature_within_30d` | INT64 | From the name: label is mature within 30d. | not profiled | not profiled | — | nullable |
| `label_is_mature_within_90d` | INT64 | From the name: label is mature within 90d. | not profiled | not profiled | — | nullable |
| `label_scope_enabled` | INT64 | Label scope enabled | not profiled | not profiled | — | nullable |
| `label_source_covered` | INT64 | Label source covered | not profiled | not profiled | — | nullable |
| `label_window_past_store_cutoff_within_30d` | INT64 | From the name: label window past store cutoff within 30d. | not profiled | not profiled | — | nullable |
| `label_window_past_store_cutoff_within_90d` | INT64 | From the name: label window past store cutoff within 90d. | not profiled | not profiled | — | nullable |
| `label_walmart_plus_paid_signup_within_30d` | INT64 | Label walmart plus paid signup within 30 days | not profiled | not profiled | — | nullable |
| `label_walmart_plus_paid_signup_within_90d` | INT64 | Label walmart plus paid signup within 90 days | not profiled | not profiled | — | nullable |
| `send_date` | DATE | From the name: send date. | not profiled | not profiled | — | nullable |
| `customer_send_id` | STRING | From the name: customer send id. | not profiled | not profiled | — | nullable |
| `scope_id` | STRING | From the name: scope id. | not profiled | not profiled | — | nullable |
| `scope_type` | STRING | From the name: scope type. | not profiled | not profiled | — | nullable |
| `split_role` | STRING | Split role | not profiled | not profiled | — | nullable |
| `is_store_label_window_after_cutoff` | INT64 | Whether the store label's follow-up window ends after the August store data cutoff. | not profiled | not profiled | — | nullable |
| `walmart_plus_is_eligible` | INT64 | Walmart plus is eligible | not profiled | not profiled | — | nullable |

## Quirks and traps

- Added by worker dataref02 on 2026-12-16 from BigQuery metadata only. No value profile.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `customer_bucket` | 3 | 7 | 0 |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `event_or_anchor_id` | syn_event_or_anc_1 | syn_event_or_anc_2 | syn_event_or_anc_3 |
| `includes_health_lines` | 1 | 3 | 0 |
| `inverse_probability_weight` | 12.48 | 3.97 | 0.0 |
| `label_is_mature_within_30d` | 1 | 3 | 0 |
| `label_is_mature_within_90d` | 1 | 3 | 0 |
| `label_scope_enabled` | 1 | 3 | 0 |
| `label_source_covered` | 1 | 3 | 0 |
| `label_window_past_store_cutoff_within_30d` | 1 | 3 | 0 |
| `label_window_past_store_cutoff_within_90d` | 1 | 3 | 0 |
| `label_walmart_plus_paid_signup_within_30d` | 1 | 3 | 0 |
| `label_walmart_plus_paid_signup_within_90d` | 1 | 3 | 0 |
| `send_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `customer_send_id` | SYN-CUST-1 | SYN-CUST-2 | SYN-CUST-3 |
| `scope_id` | syn_scope_id_1 | syn_scope_id_2 | syn_scope_id_3 |
| `scope_type` | syn_scope_type_1 | syn_scope_type_2 | syn_scope_type_3 |
| `split_role` | fit | tune | calibrate |
| `is_store_label_window_after_cutoff` | 1 | 3 | 0 |
| `walmart_plus_is_eligible` | 1 | 3 | 0 |

## Evidence
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
