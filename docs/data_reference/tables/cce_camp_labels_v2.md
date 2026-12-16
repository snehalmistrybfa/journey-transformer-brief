# wmt-rev-cdi-prod.persona_labeling_scratch.cce_camp_labels_v2

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2026-08-31 to 2026-08-31, one date only (distinct values of `as_of`). Gaps: not applicable (one date).
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 30,173,276 rows, 3.3 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2026-08-31 (column `as_of`) |
| Last date | 2026-08-31 |
| Cadence | one date only (distinct values of `as_of`) |
| Gaps | not applicable (one date) |
| Size of the date range | 1 distinct dates; about 10,071,800 rows in buckets 0-9; NULL dates in 0 rows |
| Other date columns | `order_window_end_date` runs 2026-11-14 to 2026-11-14 |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-12-08 |
| Last changed in BigQuery | 2026-12-12 |
| Evidence | aggregate query job 8c97e254-48d6-46c2-882b-3aa00ae6c8ce (run on the twin copy `wmt-rev-cdi-prod.campaign_labels.campaign_credit_labels_health_free_v4`, same rows and columns), buckets 0-9 only |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_labels.campaign_credit_labels_v2](campaign_credit_labels_v2.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `cust_uniq_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable |
| `bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable, cluster column 3 |
| `sample` | STRING | Sample | not profiled | not profiled | — | nullable |
| `scope` | STRING | Scope | not profiled | not profiled | — | nullable, cluster column 1 |
| `level` | STRING | Level | not profiled | not profiled | — | nullable, cluster column 2 |
| `state_win` | STRING | Whether the eligible customer was sent a campaign between September 1 and October 17, 2026, using overall send status on category and purpose rows. | not profiled | not profiled | — | nullable |
| `y_credit_last` | INT64 | Whether the customer had a qualifying order with health items excluded credited to the most recent campaign send for that order day, for the row’s channel, category group or purpose. | not profiled | not profiled | — | nullable |
| `y_credit_any` | INT64 | This indicates whether the customer had any response credited to the campaign, without specifying a fixed time window. | not profiled | not profiled | — | nullable |
| `y_credit_7d` | INT64 | This indicates whether the customer had a response credited to the campaign within 7 days. | not profiled | not profiled | — | nullable |
| `y_credit_28d` | INT64 | This indicates whether the customer had a response credited to the campaign within 28 days. | not profiled | not profiled | — | nullable |
| `y_sent` | INT64 | This indicates whether the customer was sent the campaign. | not profiled | not profiled | — | nullable |
| `y_order_given_sent_7d` | INT64 | This indicates whether the customer placed an order within 7 days after a campaign was sent. | not profiled | not profiled | — | nullable |
| `y_sent_and_order_7d` | INT64 | For a campaign, this indicates whether it was sent and the customer placed an order within 7 days. | not profiled | not profiled | — | nullable |
| `credit_without_known_send` | BOOL | Credit without known send | not profiled | not profiled | — | nullable |
| `crm_gap_unknown` | BOOL | Crm gap unknown | not profiled | not profiled | — | nullable |
| `as_of` | DATE | As of | not profiled | not profiled | — | nullable |
| `order_win_end` | DATE | The date when the period for evaluating customer order outcomes ends. | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `cust_uniq_id` | 1 | 3 | 0 |
| `bucket` | 3 | 7 | 0 |
| `sample` | syn_sample_1 | syn_sample_2 | syn_sample_3 |
| `scope` | syn_scope_1 | syn_scope_2 | syn_scope_3 |
| `level` | syn_level_1 | syn_level_2 | syn_level_3 |
| `state_win` | syn_state_win_1 | syn_state_win_2 | syn_state_win_3 |
| `y_credit_last` | 1 | 3 | 0 |
| `y_credit_any` | 1 | 3 | 0 |
| `y_credit_7d` | 1 | 3 | 0 |
| `y_credit_28d` | 1 | 3 | 0 |
| `y_sent` | 1 | 3 | 0 |
| `y_order_given_sent_7d` | 1 | 3 | 0 |
| `y_sent_and_order_7d` | 1 | 3 | 0 |
| `credit_without_known_send` | true | false | false |
| `crm_gap_unknown` | true | false | false |
| `as_of` | 2026-08-31 | 2026-08-31 | 2026-08-31 |
| `order_win_end` | 2026-08-31 | 2026-08-31 | 2026-08-31 |

## Evidence

- TABLES: `53c20673-5f52-4102-be31-dfa9978fb3ab` (dataset metadata query).
- COLUMNS: `ab39b48f-ec9b-4ddc-934e-d32be7f163fc` (dataset metadata query).
- COLUMN_FIELD_PATHS: `b0f5b017-5b37-4dab-9cf8-35f60c13d479` (dataset metadata query).
- TABLE_OPTIONS: `ea3f37c6-3f9a-4ab3-92a5-3684662d06ce` (dataset metadata query).
- PARTITIONS: `2fcf07ef-538b-48b8-80e6-dd1c1485e50c` (dataset metadata query).
- VIEWS: `58bea679-7087-4bf1-97bb-b2b8f777ed73` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
