# wmt-rev-cdi-prod.campaign_training.campaign_response_training_v2

- **Logical names:** `campaign_response_training@2`
- **Layer/status:** training / slice_versioned; BigQuery: **Not listed in current metadata**.
- **What a row means:** Make one training row per version 6 campaign send, with features known before the send day and 14- and 30-day outcome labels.
- **Declared grain:** cut_id, customer_send_id. This is not a uniqueness test.
- **Partition / cluster:** send_date (spec) / customer_bucket, customer_id (spec).
- **Coverage:** not built in BigQuery yet to not built in BigQuery yet, not built. Gaps: not applicable.
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** not in BigQuery yet (checked in `__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, 2026-12-16).
- **Spec:** `tables/training/campaign_response_training_v2/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | not built in BigQuery yet (column `send_date`) |
| Last date | not built in BigQuery yet |
| Cadence | not built |
| Gaps | not applicable |
| Size of the date range | none |
| Other date columns | none |
| Known lag | 1 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | not in BigQuery yet |
| Last changed in BigQuery | not in BigQuery yet |
| Evidence | `__TABLES__` and INFORMATION_SCHEMA.COLUMNS show no such table (2026-12-16) |

## Lineage

- Spec input `features.level_1.campaign_sends@6`. Lookback 0 days; known_from not set.
- Spec input `features.level_2.customer_spend_history@1`. Lookback 0 days; known_from not set.
- Spec input `features.level_2.spend_same_period_last_year@2`. Lookback 0 days; known_from not set.
- Spec input `labels.campaign_outcomes@6`. Lookback 0 days; known_from not set.

## Columns

Schema source: final SELECT of `tables/training/campaign_response_training_v2/build.sql` (table not in BigQuery yet; types guessed from the same column name elsewhere, else from the name). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `cut_id` | STRING | From the name: cut id. | not profiled | not profiled | — | nullable |
| `customer_send_id` | STRING | From the name: customer send id. | not profiled | not profiled | — | nullable |
| `message_send_id` | STRING | From the name: message send id. | not profiled | not profiled | — | nullable |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable |
| `customer_bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable |
| `send_date` | DATE | From the name: send date. | not profiled | not profiled | — | nullable |
| `feature_as_of_date` | DATE | From the name: feature as of date. | not profiled | not profiled | — | nullable |
| `campaign_id` | INT64 | This identifies the campaign associated with the record. | not profiled | not profiled | — | nullable |
| `campaign_type` | STRING | Campaign type | not profiled | not profiled | — | nullable |
| `channel` | STRING | vehicle: eml or push | not profiled | not profiled | — | nullable |
| `split_role` | STRING | Split role | not profiled | not profiled | — | nullable |
| `cap_weight` | FLOAT64 | Cap weight | not profiled | not profiled | — | nullable |
| `label_needs_store_data_after_cutoff` | INT64 | This indicates whether the anchor's label requires in-store data from after the cutoff. | not profiled | not profiled | — | nullable |
| `overall_spend_last_30d` | FLOAT64 | From the name: overall spend last 30d. | not profiled | not profiled | — | nullable |
| `overall_spend_last_90d` | FLOAT64 | From the name: overall spend last 90d. | not profiled | not profiled | — | nullable |
| `overall_orders_last_90d` | INT64 | From the name: overall orders last 90d. | not profiled | not profiled | — | nullable |
| `overall_spend_total_year_ago_14d` | FLOAT64 | From the name: overall spend total year ago 14d. | not profiled | not profiled | — | nullable |
| `overall_spend_total_year_ago_30d` | FLOAT64 | From the name: overall spend total year ago 30d. | not profiled | not profiled | — | nullable |
| `overall_orders_count_year_ago_14d` | INT64 | From the name: overall orders count year ago 14d. | not profiled | not profiled | — | nullable |
| `overall_orders_count_year_ago_30d` | INT64 | From the name: overall orders count year ago 30d. | not profiled | not profiled | — | nullable |
| `label_any_order_within_14d` | INT64 | From the name: label any order within 14d. | not profiled | not profiled | — | nullable |
| `label_any_order_within_30d` | STRING | From the name: label any order within 30d. | not profiled | not profiled | — | nullable |
| `label_overall_spend_within_14d` | FLOAT64 | From the name: label overall spend within 14d. | not profiled | not profiled | — | nullable |
| `label_overall_spend_within_30d` | FLOAT64 | From the name: label overall spend within 30d. | not profiled | not profiled | — | nullable |
| `label_overall_net_spend_within_14d` | FLOAT64 | From the name: label overall net spend within 14d. | not profiled | not profiled | — | nullable |
| `label_overall_net_spend_within_30d` | FLOAT64 | From the name: label overall net spend within 30d. | not profiled | not profiled | — | nullable |
| `max_input_known_date` | DATE | From the name: max input known date. | not profiled | not profiled | — | nullable |
| `feature_input_present` | BOOL | From the name: feature input present. | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false): all four inputs are new builds that are switched off or not built (the version 6 send table, the year-ago spend features, the version 6 labels).
- NEW TABLE (ruling 43): no old table to compare with, so no parity record is possible.
- The send rows of the inputs differ. The send table and `customer_spend_history@1` read `raw.campaign_send_history@3`; `spend_same_period_last_year@2` reads `raw.campaign_send_history@5` (Segment R filtered). A send customer with no year-ago row gets `feature_input_present` FALSE, and the runner's every_send_has_features check stops the fill. Check the overlap before the first real run.
- `spend_same_period_last_year@2` refuses every as-of date before 2027-08-31 (one-year lookback from a 2026-08-31 `known_from`), so this table cannot be filled for the cut windows of 2026 until that is settled.
- Only the overall spend and order features. The old training tables (per cut, `cce_train_*`) joined many more feature groups; adding a group means a new version of this table.
- Labels are the overall scope only (see `labels.campaign_outcomes@6`).
- Rows keep `cap_weight`, `split_role` and `label_needs_store_data_after_cutoff` from the send table; filtering on them (for example dropping rows after the store cut, or the old `labels_fit` rule) is left to the model step.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `cut_id` | c0831 | c0831 | c0531 |
| `customer_send_id` | SYN-CUST-1 | SYN-CUST-2 | SYN-CUST-3 |
| `message_send_id` | SYN-MESS-1 | SYN-MESS-2 | SYN-MESS-3 |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `customer_bucket` | 3 | 7 | 0 |
| `send_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `feature_as_of_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `campaign_id` | SYN-CAMP-1 | SYN-CAMP-2 | SYN-CAMP-3 |
| `campaign_type` | department | deals_only | walmart_plus |
| `channel` | OG | DOTCOM | STORE |
| `split_role` | fit | tune | calibrate |
| `cap_weight` | 12.48 | 3.97 | 0.0 |
| `label_needs_store_data_after_cutoff` | 1 | 3 | 0 |
| `overall_spend_last_30d` | 12.48 | 3.97 | 0.0 |
| `overall_spend_last_90d` | 12.48 | 3.97 | 0.0 |
| `overall_orders_last_90d` | 1 | 3 | 0 |
| `overall_spend_total_year_ago_14d` | 12.48 | 3.97 | 0.0 |
| `overall_spend_total_year_ago_30d` | 12.48 | 3.97 | 0.0 |
| `overall_orders_count_year_ago_14d` | 1 | 3 | 0 |
| `overall_orders_count_year_ago_30d` | 1 | 3 | 0 |
| `label_any_order_within_14d` | 1 | 3 | 0 |
| `label_any_order_within_30d` | syn_label_any_or_1 | syn_label_any_or_2 | syn_label_any_or_3 |
| `label_overall_spend_within_14d` | 12.48 | 3.97 | 0.0 |
| `label_overall_spend_within_30d` | 12.48 | 3.97 | 0.0 |
| `label_overall_net_spend_within_14d` | 12.48 | 3.97 | 0.0 |
| `label_overall_net_spend_within_30d` | 12.48 | 3.97 | 0.0 |
| `max_input_known_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `feature_input_present` | true | false | false |

## Evidence

- TABLES: `c2882477-0d67-40d7-92d3-e7073c0bbcca` (dataset metadata query).
- COLUMNS: `fa37cb81-9e57-46fb-8fb1-53cc25fec4f5` (dataset metadata query).
- COLUMN_FIELD_PATHS: `15827572-762f-4775-b476-85881dc0e174` (dataset metadata query).
- TABLE_OPTIONS: `ef0edd29-1a7e-47a5-8ff7-80b9078c69f6` (dataset metadata query).
- PARTITIONS: `bd78d7a0-850c-4a71-97dc-9eeaffcf19f5` (dataset metadata query).
- VIEWS: `f59d28c5-f059-41da-a07d-127af360be4d` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
