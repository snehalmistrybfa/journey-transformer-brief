# wmt-rev-cdi-prod.campaign_labels.campaign_credit_labels_health_free_v4

- **Logical names:** `campaign_credit_labels_health_free@4`
- **Layer/status:** labels / migrated_copy_only; BigQuery: **CLONE**.
- **What a row means:** The health-free twin of `campaign_credit_labels` version 2: the same columns and the same customers, but the credited orders come from a table where health and pharmacy lines were taken out first. 30,173,276 rows.
- **Declared grain:** customer_id, scope, level. This is not a uniqueness test.
- **Partition / cluster:** — / scope, level, customer_bucket.
- **Coverage:** 2026-08-31 to 2026-08-31, one date only (distinct values of `as_of`). Gaps: not applicable (one date).
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** 30,173,276 rows, 3.3 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/labels/campaign_credit_labels_health_free/spec.yaml` (see sibling README and SQL)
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
| Known lag | 1 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | aggregate query job 8c97e254-48d6-46c2-882b-3aa00ae6c8ce, buckets 0-9 only |

## Lineage

BigQuery description: "campaign labels v4 HEALTH-FREE (OUTCOME): same columns as cce_camp_labels_v2, built from cce_camp_credit_rows_norx_v4 (RULE.health_free_lines.v1), health-held campaigns dropped, buckets 0-9 and 20-39, task 1.2.A1, build_camp_labels_norx_v4.sql"

- Upstream: [wmt-rev-cdi-prod.persona_labeling_scratch.cce_camp_labels_norx_v4](cce_camp_labels_norx_v4.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable |
| `customer_bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable, cluster column 3 |
| `sample` | STRING | Sample | not profiled | not profiled | — | nullable |
| `scope` | STRING | Scope | not profiled | not profiled | — | nullable, cluster column 1 |
| `level` | STRING | Level | not profiled | not profiled | — | nullable, cluster column 2 |
| `campaign_send_window_status` | STRING | Whether the eligible customer was sent a campaign between September 1 and October 17, 2026, using overall send status on category and purpose rows. | not profiled | not profiled | — | nullable |
| `label_campaign_last_touch_order` | INT64 | Whether the customer had a qualifying order with health items excluded credited to the most recent campaign send for that order day, for the row’s channel, category group or purpose. | not profiled | not profiled | — | nullable |
| `label_campaign_any_credited_response` | INT64 | This indicates whether the customer had any response credited to the campaign, without specifying a fixed time window. | not profiled | not profiled | — | nullable |
| `label_campaign_credited_response_within_7d` | INT64 | This indicates whether the customer had a response credited to the campaign within 7 days. | not profiled | not profiled | — | nullable |
| `label_campaign_credited_response_within_28d` | INT64 | This indicates whether the customer had a response credited to the campaign within 28 days. | not profiled | not profiled | — | nullable |
| `label_campaign_sent` | INT64 | This indicates whether the customer was sent the campaign. | not profiled | not profiled | — | nullable |
| `label_order_given_campaign_send_within_7d` | INT64 | This indicates whether the customer placed an order within 7 days after a campaign was sent. | not profiled | not profiled | — | nullable |
| `label_sent_and_order_within_7d` | INT64 | For a campaign, this indicates whether it was sent and the customer placed an order within 7 days. | not profiled | not profiled | — | nullable |
| `credit_without_known_send` | BOOL | Credit without known send | not profiled | not profiled | — | nullable |
| `crm_gap_unknown` | BOOL | Crm gap unknown | not profiled | not profiled | — | nullable |
| `as_of` | DATE | As of | not profiled | not profiled | — | nullable |
| `order_window_end_date` | DATE | The date when the period for evaluating customer order outcomes ends. | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it; the migrated version 4 table is not replaced. Copy only: nothing is built.
- OUTCOME table, never an input of any feature. It holds labels of a send window after the 2026-08-31 cut.
- The migrated table holds buckets 0-9 and 20-39 (column `sample`: A is 0-4, A2 is 5-9, pool20_39 is 20-39). Any use must keep `customer_bucket BETWEEN 0 AND 9` unless the owner says otherwise.
- One row for each customer, scope and level (scope `channel`: email, push, any; `cat_grp`: 7 category groups; `purpose`: 10 purposes). For `cat_grp` rows `label_campaign_sent` is NULL, which means 'sends not known', never 'not sent'.
- `crm_gap_unknown` is FALSE on every row because the CRM gap (2025-12-01 to 2026-05-02) does not touch the dates read.
- Every window is closed by construction: the send window ends 2026-10-17 and the order window ends 2026-11-14, which is 28 days later. A 0 is a real 'no credited order', not 'not known yet'.
- Orders credited to a health-held campaign are removed from every label (rule h1-L2c).
- Health-free version: the credited rows come from `cce_camp_credit_rows_norx_v4`, where a credited row on a day whose online orders were all health or pharmacy lines is removed and the order count is capped at the health-free order count. The day-level filter is not the order-level join that was planned.
- The columns are the same as version 2 and so are the row keys, so the two tables can be compared row by row.
- The `purpose` rows get `y_sent` from a monthly send count table that the leak guard bans (`infra/leak_guard/rules.yaml`, `banned_tables`: its customer ids were grouped through a November id map). Four columns are built from it: `label_campaign_sent`, `label_sent_and_order_within_7d`, `label_order_given_campaign_send_within_7d` and `credit_without_known_send`. Not usable on `purpose` rows: the source is banned by the leak guard. `channel` and `cat_grp` rows are not affected.
- The `purpose` `y_sent` counts sends in all of October, after the send window ended on 2026-10-17.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `customer_bucket` | 3 | 7 | 0 |
| `sample` | syn_sample_1 | syn_sample_2 | syn_sample_3 |
| `scope` | syn_scope_1 | syn_scope_2 | syn_scope_3 |
| `level` | syn_level_1 | syn_level_2 | syn_level_3 |
| `campaign_send_window_status` | syn_campaign_sen_1 | syn_campaign_sen_2 | syn_campaign_sen_3 |
| `label_campaign_last_touch_order` | 1 | 3 | 0 |
| `label_campaign_any_credited_response` | 1 | 3 | 0 |
| `label_campaign_credited_response_within_7d` | 1 | 3 | 0 |
| `label_campaign_credited_response_within_28d` | 1 | 3 | 0 |
| `label_campaign_sent` | 1 | 3 | 0 |
| `label_order_given_campaign_send_within_7d` | 1 | 3 | 0 |
| `label_sent_and_order_within_7d` | 1 | 3 | 0 |
| `credit_without_known_send` | true | false | false |
| `crm_gap_unknown` | true | false | false |
| `as_of` | 2026-08-31 | 2026-08-31 | 2026-08-31 |
| `order_window_end_date` | 2026-08-31 | 2026-08-31 | 2026-08-31 |

## Evidence

- TABLES: `5f917853-50ea-4981-a07a-d681441cabcb` (dataset metadata query).
- COLUMNS: `f9617b23-b6bb-466a-b584-b0b4a49e0beb` (dataset metadata query).
- COLUMN_FIELD_PATHS: `2a8607c4-504e-4d7f-a0eb-69fcccc64375` (dataset metadata query).
- TABLE_OPTIONS: `9e6f4d0e-49a0-4f57-9730-2e1c041bd682` (dataset metadata query).
- PARTITIONS: `69c39ba8-feb3-413b-b096-ec884b0698a0` (dataset metadata query).
- VIEWS: `805fcfc8-4995-4e28-9d6b-eccf8f7f855f` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
