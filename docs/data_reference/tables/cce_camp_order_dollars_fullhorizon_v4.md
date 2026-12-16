# wmt-rev-cdi-prod.persona_labeling_campaign.cce_camp_order_dollars_fullhorizon_v4

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2025-09-01 to 2026-11-17, daily (partition IDs). Gaps: none (no missing day between first and last).
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 4,331,866 rows, 855.3 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2025-09-01 (column `order_date`) |
| Last date | 2026-11-17 |
| Cadence | daily (partition IDs) |
| Gaps | none (no missing day between first and last) |
| Size of the date range | 443 partitions |
| Other date columns | none |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-12-12 |
| Last changed in BigQuery | 2026-12-12 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 62a2e7e7-8ebc-4b5a-9733-70e69c6ef34d) |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_labels.campaign_credited_order_dollars_full_horizon_v4](campaign_credited_order_dollars_full_horizon_v4.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `cust_uniq_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 2 |
| `bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable, cluster column 1 |
| `order_id` | STRING | Order id | not profiled | not profiled | — | nullable |
| `order_date` | DATE | Order date | not profiled | not profiled | — | nullable, partition column |
| `credit_dt` | DATE | Credit date | not profiled | not profiled | — | nullable |
| `credit_dt_last` | DATE | Credit date last | not profiled | not profiled | — | nullable |
| `dollars_free_gross` | FLOAT64 | Dollars free gross | not profiled | not profiled | — | nullable |
| `dollars_free_net` | FLOAT64 | Dollars free net | not profiled | not profiled | — | nullable |
| `dollars_returned` | FLOAT64 | Dollars returned | not profiled | not profiled | — | nullable |
| `n_lines` | INT64 | This is the number of product lines on the customer order. | not profiled | not profiled | — | nullable |
| `n_map_rows` | INT64 | This is the number of campaign mapping rows associated with the customer order. | not profiled | not profiled | — | nullable |
| `n_campaigns` | INT64 | The value counts campaigns associated with the record. | not profiled | not profiled | — | nullable |
| `campaigns` | ARRAY<STRUCT<campaign_name STRING, mv STRING, campaign_type STRING, credit_dt DATE, credit_dt_last DATE>> | Campaigns | not profiled | not profiled | — | not null |
| `n_cust_on_order` | INT64 | This counts the customers associated with the order. | not profiled | not profiled | — | nullable |
| `shared_order` | BOOL | Shared order | not profiled | not profiled | — | nullable |
| `ambiguous` | BOOL | Ambiguous | not profiled | not profiled | — | nullable |
| `cut_date` | DATE | Cut date | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `cust_uniq_id` | 1 | 3 | 0 |
| `bucket` | 3 | 7 | 0 |
| `order_id` | syn_order_id_1 | syn_order_id_2 | syn_order_id_3 |
| `order_date` | 2026-11-17 | 2026-11-08 | 2026-10-08 |
| `credit_dt` | 2026-11-17 | 2026-11-08 | 2026-10-08 |
| `credit_dt_last` | 2026-11-17 | 2026-11-08 | 2026-10-08 |
| `dollars_free_gross` | 12.48 | 3.97 | 0.0 |
| `dollars_free_net` | 12.48 | 3.97 | 0.0 |
| `dollars_returned` | 12.48 | 3.97 | 0.0 |
| `n_lines` | 1 | 3 | 0 |
| `n_map_rows` | 1 | 3 | 0 |
| `n_campaigns` | 1 | 3 | 0 |
| `campaigns` | [] | [] | [] |
| `n_cust_on_order` | 1 | 3 | 0 |
| `shared_order` | true | false | false |
| `ambiguous` | true | false | false |
| `cut_date` | 2026-11-17 | 2026-11-08 | 2026-10-08 |

## Evidence

- TABLES: `773b42e7-d16d-4516-8f60-ab1ab2ac089d` (dataset metadata query).
- COLUMNS: `6803b089-5f44-4930-9fc0-9d16f6553e18` (dataset metadata query).
- COLUMN_FIELD_PATHS: `5c8cb28c-f1fd-4a5f-a393-5cb5db1cf073` (dataset metadata query).
- TABLE_OPTIONS: `2ead557b-3918-4f32-8cf4-59276b76599e` (dataset metadata query).
- PARTITIONS: `1fbce3ed-5d49-49c9-be88-5331e9283eb5` (dataset metadata query).
- VIEWS: `73ef7705-e502-461b-858d-0e2dd8c2d81a` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
