# wmt-rev-cdi-prod.campaign_labels.campaign_outcomes_v3

- **Logical names:** `campaign_outcomes@3`
- **Layer/status:** labels / migrated_copy_only; BigQuery: **CLONE**.
- **What a row means:** Copy of the old send labels (version 3): for each sampled send and scope, order, gross spend and net spend labels, with the two cut flags and weights kept apart.
- **Declared grain:** customer_send_id, scope_type, scope_id. This is not a uniqueness test.
- **Partition / cluster:** — / customer_bucket, customer_id, scope_type.
- **Coverage:** 2024-12-01 to 2026-08-31, daily (distinct values of `send_date`). Gaps: none (no missing day between first and last).
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 1,061,704,661 rows, 455.1 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/labels/campaign_outcomes_v3/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2024-12-01 (column `send_date`) |
| Last date | 2026-08-31 |
| Cadence | daily (distinct values of `send_date`) |
| Gaps | none (no missing day between first and last) |
| Size of the date range | 639 distinct dates; about 193,273,600 rows in buckets 0-9; NULL dates in 0 rows |
| Other date columns | none |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | aggregate query job 2e55d101-269a-4895-aa5d-26e95cfd3aea, buckets 0-9 only |

## Lineage

BigQuery description: "Send outcomes. v3 has per-cut columns (rename rules 15.7). K5, K7. v1, v2 superseded: frozen versions."

- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.cce_labels_semilong_p1_v3](cce_labels_semilong_p1_v3.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 2 |
| `customer_bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable, cluster column 1 |
| `customer_send_id` | STRING | From the name: customer send id. | not profiled | not profiled | — | nullable |
| `message_send_id` | STRING | From the name: message send id. | not profiled | not profiled | — | nullable |
| `send_date` | DATE | From the name: send date. | not profiled | not profiled | — | nullable |
| `split_role` | STRING | Split role | not profiled | not profiled | — | nullable |
| `is_in_may_cutoff_group` | BOOL | Whether the send row belongs to the May cutoff group. | not profiled | not profiled | — | nullable |
| `is_in_august_cutoff_group` | BOOL | Whether the send row belongs to the August cutoff group. | not profiled | not profiled | — | nullable |
| `may_cutoff_send_sample_weight` | FLOAT64 | Sampling weight from the send cap for the May cutoff. | not profiled | not profiled | — | nullable |
| `august_cutoff_send_sample_weight` | FLOAT64 | Sampling weight from the send cap for the August cutoff. | not profiled | not profiled | — | nullable |
| `campaign_id` | INT64 | This identifies the campaign associated with the record. | not profiled | not profiled | — | nullable |
| `campaign_type` | STRING | This describes the type assigned to the campaign. | not profiled | not profiled | — | nullable |
| `scope_type` | STRING | From the name: scope type. | not profiled | not profiled | — | nullable, cluster column 3 |
| `scope_id` | STRING | From the name: scope id. | not profiled | not profiled | — | nullable |
| `is_eligible` | INT64 | Is eligible | not profiled | not profiled | — | nullable |
| `label_scope_enabled` | INT64 | Label scope enabled | not profiled | not profiled | — | nullable |
| `open_data_available` | INT64 | Open data available | not profiled | not profiled | — | nullable |
| `includes_health_lines` | INT64 | Includes health lines | not profiled | not profiled | — | nullable |
| `label_is_mature_within_1d` | INT64 | From the name: label is mature within 1d. | not profiled | not profiled | — | nullable |
| `label_window_past_store_cutoff_within_1d` | INT64 | From the name: label window past store cutoff within 1d. | not profiled | not profiled | — | nullable |
| `label_scoped_order_within_1d` | INT64 | From the name: label scoped order within 1d. | not profiled | not profiled | — | nullable |
| `label_scoped_spend_within_1d` | FLOAT64 | From the name: label scoped spend within 1d. | not profiled | not profiled | — | nullable |
| `label_scoped_net_spend_within_1d` | FLOAT64 | From the name: label scoped net spend within 1d. | not profiled | not profiled | — | nullable |
| `label_is_mature_within_3d` | INT64 | From the name: label is mature within 3d. | not profiled | not profiled | — | nullable |
| `label_window_past_store_cutoff_within_3d` | INT64 | From the name: label window past store cutoff within 3d. | not profiled | not profiled | — | nullable |
| `label_scoped_order_within_3d` | INT64 | From the name: label scoped order within 3d. | not profiled | not profiled | — | nullable |
| `label_scoped_spend_within_3d` | FLOAT64 | From the name: label scoped spend within 3d. | not profiled | not profiled | — | nullable |
| `label_scoped_net_spend_within_3d` | FLOAT64 | From the name: label scoped net spend within 3d. | not profiled | not profiled | — | nullable |
| `label_is_mature_within_7d` | INT64 | From the name: label is mature within 7d. | not profiled | not profiled | — | nullable |
| `label_window_past_store_cutoff_within_7d` | INT64 | From the name: label window past store cutoff within 7d. | not profiled | not profiled | — | nullable |
| `label_scoped_order_within_7d` | INT64 | From the name: label scoped order within 7d. | not profiled | not profiled | — | nullable |
| `label_scoped_spend_within_7d` | FLOAT64 | From the name: label scoped spend within 7d. | not profiled | not profiled | — | nullable |
| `label_scoped_net_spend_within_7d` | FLOAT64 | From the name: label scoped net spend within 7d. | not profiled | not profiled | — | nullable |
| `label_is_mature_within_14d` | INT64 | From the name: label is mature within 14d. | not profiled | not profiled | — | nullable |
| `label_window_past_store_cutoff_within_14d` | INT64 | From the name: label window past store cutoff within 14d. | not profiled | not profiled | — | nullable |
| `label_scoped_order_within_14d` | INT64 | From the name: label scoped order within 14d. | not profiled | not profiled | — | nullable |
| `label_scoped_spend_within_14d` | FLOAT64 | From the name: label scoped spend within 14d. | not profiled | not profiled | — | nullable |
| `label_scoped_net_spend_within_14d` | FLOAT64 | From the name: label scoped net spend within 14d. | not profiled | not profiled | — | nullable |
| `label_is_mature_within_30d` | INT64 | From the name: label is mature within 30d. | not profiled | not profiled | — | nullable |
| `label_window_past_store_cutoff_within_30d` | INT64 | From the name: label window past store cutoff within 30d. | not profiled | not profiled | — | nullable |
| `label_scoped_order_within_30d` | INT64 | From the name: label scoped order within 30d. | not profiled | not profiled | — | nullable |
| `label_scoped_spend_within_30d` | FLOAT64 | From the name: label scoped spend within 30d. | not profiled | not profiled | — | nullable |
| `label_scoped_net_spend_within_30d` | FLOAT64 | From the name: label scoped net spend within 30d. | not profiled | not profiled | — | nullable |
| `is_store_label_window_after_cutoff` | INT64 | Whether the store label's follow-up window ends after the August store data cutoff. | not profiled | not profiled | — | nullable |
| `label_scoped_open_within_1d` | INT64 | Label scoped open within 1 days | not profiled | not profiled | — | nullable |
| `label_scoped_click_within_1d` | INT64 | Label scoped click within 1 days | not profiled | not profiled | — | nullable |
| `label_scoped_open_within_3d` | INT64 | Label scoped open within 3 days | not profiled | not profiled | — | nullable |
| `label_scoped_click_within_3d` | INT64 | Label scoped click within 3 days | not profiled | not profiled | — | nullable |
| `label_scoped_open_within_7d` | INT64 | Label scoped open within 7 days | not profiled | not profiled | — | nullable |
| `label_scoped_click_within_7d` | INT64 | Label scoped click within 7 days | not profiled | not profiled | — | nullable |

## Quirks and traps

- The runner does not rebuild this migrated copy.
- The source uses the 2026-05-31 and 2026-08-31 cut samples, covers buckets 0–9 and 20–64, and uses the 1-, 3-, 7-, 14- and 30-day windows after the send through 2026-11-30. Store window flags mark ends after 2026-08-31.
- An open outcome window is not known yet, never no order.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `customer_bucket` | 3 | 7 | 0 |
| `customer_send_id` | SYN-CUST-1 | SYN-CUST-2 | SYN-CUST-3 |
| `message_send_id` | SYN-MESS-1 | SYN-MESS-2 | SYN-MESS-3 |
| `send_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `split_role` | fit | tune | calibrate |
| `is_in_may_cutoff_group` | true | false | false |
| `is_in_august_cutoff_group` | true | false | false |
| `may_cutoff_send_sample_weight` | 12.48 | 3.97 | 0.0 |
| `august_cutoff_send_sample_weight` | 12.48 | 3.97 | 0.0 |
| `campaign_id` | SYN-CAMP-1 | SYN-CAMP-2 | SYN-CAMP-3 |
| `campaign_type` | department | deals_only | walmart_plus |
| `scope_type` | syn_scope_type_1 | syn_scope_type_2 | syn_scope_type_3 |
| `scope_id` | syn_scope_id_1 | syn_scope_id_2 | syn_scope_id_3 |
| `is_eligible` | 1 | 3 | 0 |
| `label_scope_enabled` | 1 | 3 | 0 |
| `open_data_available` | 1 | 3 | 0 |
| `includes_health_lines` | 1 | 3 | 0 |
| `label_is_mature_within_1d` | 1 | 3 | 0 |
| `label_window_past_store_cutoff_within_1d` | 1 | 3 | 0 |
| `label_scoped_order_within_1d` | 1 | 3 | 0 |
| `label_scoped_spend_within_1d` | 12.48 | 3.97 | 0.0 |
| `label_scoped_net_spend_within_1d` | 12.48 | 3.97 | 0.0 |
| `label_is_mature_within_3d` | 1 | 3 | 0 |
| `label_window_past_store_cutoff_within_3d` | 1 | 3 | 0 |
| `label_scoped_order_within_3d` | 1 | 3 | 0 |
| `label_scoped_spend_within_3d` | 12.48 | 3.97 | 0.0 |
| `label_scoped_net_spend_within_3d` | 12.48 | 3.97 | 0.0 |
| `label_is_mature_within_7d` | 1 | 3 | 0 |
| `label_window_past_store_cutoff_within_7d` | 1 | 3 | 0 |
| `label_scoped_order_within_7d` | 1 | 3 | 0 |
| `label_scoped_spend_within_7d` | 12.48 | 3.97 | 0.0 |
| `label_scoped_net_spend_within_7d` | 12.48 | 3.97 | 0.0 |
| `label_is_mature_within_14d` | 1 | 3 | 0 |
| `label_window_past_store_cutoff_within_14d` | 1 | 3 | 0 |
| `label_scoped_order_within_14d` | 1 | 3 | 0 |
| `label_scoped_spend_within_14d` | 12.48 | 3.97 | 0.0 |
| `label_scoped_net_spend_within_14d` | 12.48 | 3.97 | 0.0 |
| `label_is_mature_within_30d` | 1 | 3 | 0 |
| `label_window_past_store_cutoff_within_30d` | 1 | 3 | 0 |
| `label_scoped_order_within_30d` | 1 | 3 | 0 |
| `label_scoped_spend_within_30d` | 12.48 | 3.97 | 0.0 |
| `label_scoped_net_spend_within_30d` | 12.48 | 3.97 | 0.0 |
| `is_store_label_window_after_cutoff` | 1 | 3 | 0 |
| `label_scoped_open_within_1d` | 1 | 3 | 0 |
| `label_scoped_click_within_1d` | 1 | 3 | 0 |
| `label_scoped_open_within_3d` | 1 | 3 | 0 |
| `label_scoped_click_within_3d` | 1 | 3 | 0 |
| `label_scoped_open_within_7d` | 1 | 3 | 0 |
| `label_scoped_click_within_7d` | 1 | 3 | 0 |

## Evidence

- TABLES: `5f917853-50ea-4981-a07a-d681441cabcb` (dataset metadata query).
- COLUMNS: `f9617b23-b6bb-466a-b584-b0b4a49e0beb` (dataset metadata query).
- COLUMN_FIELD_PATHS: `2a8607c4-504e-4d7f-a0eb-69fcccc64375` (dataset metadata query).
- TABLE_OPTIONS: `9e6f4d0e-49a0-4f57-9730-2e1c041bd682` (dataset metadata query).
- PARTITIONS: `69c39ba8-feb3-413b-b096-ec884b0698a0` (dataset metadata query).
- VIEWS: `805fcfc8-4995-4e28-9d6b-eccf8f7f855f` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
