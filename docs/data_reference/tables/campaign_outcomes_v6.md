# wmt-rev-cdi-prod.campaign_labels.campaign_outcomes_v6

- **Logical names:** `campaign_outcomes@6`
- **Layer/status:** labels / slice_versioned; BigQuery: **Not listed in current metadata**.
- **What a row means:** For each version 6 campaign send, report whether the customer ordered and their gross and net spend in the 14 and 30 days after the send day.
- **Declared grain:** cut_id, customer_send_id. This is not a uniqueness test.
- **Partition / cluster:** send_date (spec) / customer_bucket, customer_id (spec).
- **Coverage:** not built in BigQuery yet to not built in BigQuery yet, not built. Gaps: not applicable.
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** not in BigQuery yet (checked in `__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, 2026-12-16).
- **Spec:** `tables/labels/campaign_outcomes_v6/spec.yaml` (see sibling README and SQL)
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
- Spec input `features.level_1.daily_customer_category_activity@1`. Lookback 0 days; known_from not set.

## Columns

Schema source: final SELECT of `tables/labels/campaign_outcomes_v6/build.sql` (table not in BigQuery yet; types guessed from the same column name elsewhere, else from the name). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `cut_id` | STRING | From the name: cut id. | not profiled | not profiled | — | nullable |
| `customer_send_id` | STRING | From the name: customer send id. | not profiled | not profiled | — | nullable |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable |
| `customer_bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable |
| `send_date` | DATE | From the name: send date. | not profiled | not profiled | — | nullable |
| `campaign_id` | INT64 | This identifies the campaign associated with the record. | not profiled | not profiled | — | nullable |
| `campaign_type` | STRING | Campaign type | not profiled | not profiled | — | nullable |
| `label_any_order_within_14d` | INT64 | From the name: label any order within 14d. | not profiled | not profiled | — | nullable |
| `label_any_order_within_30d` | STRING | From the name: label any order within 30d. | not profiled | not profiled | — | nullable |
| `label_overall_spend_within_14d` | FLOAT64 | From the name: label overall spend within 14d. | not profiled | not profiled | — | nullable |
| `label_overall_spend_within_30d` | FLOAT64 | From the name: label overall spend within 30d. | not profiled | not profiled | — | nullable |
| `label_overall_net_spend_within_14d` | FLOAT64 | From the name: label overall net spend within 14d. | not profiled | not profiled | — | nullable |
| `label_overall_net_spend_within_30d` | FLOAT64 | From the name: label overall net spend within 30d. | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false): its send input `features.level_1.campaign_sends@6` is switched off (whole window only, inputs not built), so there is nothing to label yet.
- NEW TABLE (ruling 43): no old table holds these rows (the send table version 6 is new), so no parity record is possible. The order rule is the version 2 rule, which matched the old labels with 0 differences on the test week.
- Overall scope only. The old semilong labels (`features/labels/semilong_send_labels.py`) also had department and category scopes for typed sends (from `cce_camp_hier_map_v2`) and a services_health program scope. Spend in the advertised department or category (an AGENTS.md target) needs a campaign-to-department map input (`features.level_1.campaign_department_category@3`, switched off) and is not built here.
- The 30-day window needs level 1 up to end_date + 30. With the category data ending on 2026-11-30, sends after 2026-10-31 have a NULL 30-day label.
- Store data after the 2026-08-31 store cut waits on the open fall-2026 store id check; a window that ends after that day can miss store orders. The send table flags these rows (`label_needs_store_data_after_cutoff`, 30-day rule); this table does not repeat the flag.
- `return_amount` is the return amount booked on a day of the window, also for items bought before the send; net spend can be below 0. Same as the old net spend.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `cut_id` | c0831 | c0831 | c0531 |
| `customer_send_id` | SYN-CUST-1 | SYN-CUST-2 | SYN-CUST-3 |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `customer_bucket` | 3 | 7 | 0 |
| `send_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `campaign_id` | SYN-CAMP-1 | SYN-CAMP-2 | SYN-CAMP-3 |
| `campaign_type` | department | deals_only | walmart_plus |
| `label_any_order_within_14d` | 1 | 3 | 0 |
| `label_any_order_within_30d` | syn_label_any_or_1 | syn_label_any_or_2 | syn_label_any_or_3 |
| `label_overall_spend_within_14d` | 12.48 | 3.97 | 0.0 |
| `label_overall_spend_within_30d` | 12.48 | 3.97 | 0.0 |
| `label_overall_net_spend_within_14d` | 12.48 | 3.97 | 0.0 |
| `label_overall_net_spend_within_30d` | 12.48 | 3.97 | 0.0 |

## Evidence

- TABLES: `5f917853-50ea-4981-a07a-d681441cabcb` (dataset metadata query).
- COLUMNS: `f9617b23-b6bb-466a-b584-b0b4a49e0beb` (dataset metadata query).
- COLUMN_FIELD_PATHS: `2a8607c4-504e-4d7f-a0eb-69fcccc64375` (dataset metadata query).
- TABLE_OPTIONS: `9e6f4d0e-49a0-4f57-9730-2e1c041bd682` (dataset metadata query).
- PARTITIONS: `69c39ba8-feb3-413b-b096-ec884b0698a0` (dataset metadata query).
- VIEWS: `805fcfc8-4995-4e28-9d6b-eccf8f7f855f` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
