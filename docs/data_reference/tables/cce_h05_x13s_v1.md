# wmt-rev-cdi-prod.persona_labeling_scratch.cce_h05_x13s_v1

- **Logical names:** `legacy.cce_h05_x13s_v1`
- **Layer/status:** — / —; BigQuery: **BASE TABLE**.
- **What a row means:** "FE H05 X01-X03 store lines: cbbid x ofh_dept_id x super_dept(mapped) x brand_own, 2025-09-01..2026-08-31 positive-line spend/qty 12m and 3m; Rx depts 38/49/50 collapsed (RX_DENYLIST v2.1); buckets 0-14 and 20-999 only"
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / bucket, cust_uniq_id.
- **Coverage:** 2025-09-01 to 2026-08-31, daily (distinct values of `max_visit_date`). Gaps: none (no missing day between first and last).
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 5,269,034,867 rows, 472.9 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2025-09-01 (column `max_visit_date`) |
| Last date | 2026-08-31 |
| Cadence | daily (distinct values of `max_visit_date`) |
| Gaps | none (no missing day between first and last) |
| Size of the date range | 365 distinct dates; about 52,907,400 rows in buckets 0-9; NULL dates in 0 rows |
| Other date columns | none |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-12-08 |
| Last changed in BigQuery | 2026-12-12 |
| Evidence | aggregate query job bf2470eb-6872-4af7-bbef-08ee129352b7, buckets 0-9 only |

## Lineage

BigQuery description: "FE H05 X01-X03 store lines: cbbid x ofh_dept_id x super_dept(mapped) x brand_own, 2025-09-01..2026-08-31 positive-line spend/qty 12m and 3m; Rx depts 38/49/50 collapsed (RX_DENYLIST v2.1); buckets 0-14 and 20-999 only"

- Downstream: [wmt-rev-cdi-prod.campaign_features_level_1.department_super_department_map_v2](department_super_department_map_v2.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `cust_uniq_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 2 |
| `bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable, cluster column 1 |
| `ofh_dept_id` | INT64 | Department identifier assigned to the item in the source merchandise hierarchy. | not profiled | not profiled | — | nullable |
| `super_dept` | STRING | Super department | not profiled | not profiled | — | nullable |
| `brand_own` | STRING | From the name: brand own. | not profiled | not profiled | — | nullable |
| `n_lines` | INT64 | This is the number of product lines on the customer order. | not profiled | not profiled | — | nullable |
| `spend_pos_12m` | FLOAT64 | From the name: spend pos 12m. | not profiled | not profiled | — | nullable |
| `qty_pos_12m` | FLOAT64 | From the name: qty pos 12m. | not profiled | not profiled | — | nullable |
| `spend_pos_3m` | FLOAT64 | From the name: spend pos 3m. | not profiled | not profiled | — | nullable |
| `qty_pos_3m` | FLOAT64 | From the name: qty pos 3m. | not profiled | not profiled | — | nullable |
| `spend_ret_12m` | FLOAT64 | From the name: spend ret 12m. | not profiled | not profiled | — | nullable |
| `max_visit_date` | DATE | From the name: max visit date. | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `cust_uniq_id` | 1 | 3 | 0 |
| `bucket` | 3 | 7 | 0 |
| `ofh_dept_id` | 1 | 3 | 0 |
| `super_dept` | syn_super_dept_1 | syn_super_dept_2 | syn_super_dept_3 |
| `brand_own` | syn_brand_own_1 | syn_brand_own_2 | syn_brand_own_3 |
| `n_lines` | 1 | 3 | 0 |
| `spend_pos_12m` | 12.48 | 3.97 | 0.0 |
| `qty_pos_12m` | 12.48 | 3.97 | 0.0 |
| `spend_pos_3m` | 12.48 | 3.97 | 0.0 |
| `qty_pos_3m` | 12.48 | 3.97 | 0.0 |
| `spend_ret_12m` | 12.48 | 3.97 | 0.0 |
| `max_visit_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |

## Evidence

- TABLES: `53c20673-5f52-4102-be31-dfa9978fb3ab` (dataset metadata query).
- COLUMNS: `ab39b48f-ec9b-4ddc-934e-d32be7f163fc` (dataset metadata query).
- COLUMN_FIELD_PATHS: `b0f5b017-5b37-4dab-9cf8-35f60c13d479` (dataset metadata query).
- TABLE_OPTIONS: `ea3f37c6-3f9a-4ab3-92a5-3684662d06ce` (dataset metadata query).
- PARTITIONS: `2fcf07ef-538b-48b8-80e6-dd1c1485e50c` (dataset metadata query).
- VIEWS: `58bea679-7087-4bf1-97bb-b2b8f777ed73` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
