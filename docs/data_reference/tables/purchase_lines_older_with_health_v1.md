# wmt-rev-cdi-prod.campaign_raw.purchase_lines_older_with_health_v1

- **Logical names:** `purchase_lines_older_with_health@1`, `raw.purchase_lines_older_with_health@1`
- **Layer/status:** raw / slice_versioned; BigQuery: **CLONE**.
- **What a row means:** One row per HEALTH store or online purchase line (department 38, 40, 49 or 50, or the pharmacy service) with the same columns as the health-free table plus the channel and `is_health_line`.
- **Declared grain:** customer_id, visit_date, visit_timestamp, item_number, line_source. This is not a uniqueness test.
- **Partition / cluster:** visit_date / customer_bucket, customer_id.
- **Coverage:** 2024-06-01 to 2025-08-31, daily (distinct values of `visit_date`). Gaps: none (no missing day between first and last).
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** 3,409,442,488 rows, 526.7 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/purchase_lines_older_with_health/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2024-06-01 (column `visit_date`) |
| Last date | 2025-08-31 |
| Cadence | daily (distinct values of `visit_date`) |
| Gaps | none (no missing day between first and last) |
| Size of the date range | 457 distinct dates; about 18,081,400 rows in buckets 0-9; NULL dates in 0 rows |
| Other date columns |  Table is partitioned by month (15 monthly partitions, 2024-06 to 2025-08); dates below are day values inside them. |
| Known lag | 1 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | aggregate query job 55f66aa2-96b7-4b29-bb96-8e2798b99dbd, buckets 0-9 only |

## Lineage

BigQuery description: "task 2.4b older part: csol_v4_store + csol_v4_online, visit_date 2024-06-01..2025-08-31. Buckets 0-9 and 120-159: health lines only (dept 38/40/49/50 or svc_nm PHARMACY; the lines cce_l0_lines_ext2y_norx_v1 left out). Buckets 20-64: all lines. Columns = norx table + channel + is_health_line. Read through views cce_l0_lines_ext2y_health_delta_v1, cce_l0_lines_ext2y_b20_64_v1, cce_l0_lines_ext2y_withhealth_v1. includes health lines (OP-158). Purchase-date filtered only; no ingestion timestamp."

- Spec input `legacy.csol_v4_store`. Lookback 0 days; known_from not set.
- Spec input `legacy.csol_v4_online`. Lookback 0 days; known_from not set.
- Upstream: [wmt-marketing-gcia-prod.cai_core_tables.csol_v4_online](csol_v4_online.md).
- Upstream: [wmt-marketing-gcia-prod.cai_core_tables.csol_v4_store](csol_v4_store.md).
- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.cce_l0_lines_ext2y_older_withhealth_v1](cce_l0_lines_ext2y_older_withhealth_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_raw.purchase_lines_with_health_v1](purchase_lines_with_health_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 2 |
| `customer_bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable, cluster column 1 |
| `bucket_role` | STRING | Bucket role | not profiled | not profiled | — | nullable |
| `line_source` | STRING | Line source | not profiled | not profiled | — | nullable |
| `channel` | STRING | vehicle: eml or push | not profiled | not profiled | — | nullable |
| `visit_date` | DATE | Visit date | not profiled | not profiled | — | nullable, partition column |
| `month` | DATE | Month | not profiled | not profiled | — | nullable |
| `trip_key` | STRING | Trip key | not profiled | not profiled | — | nullable |
| `fulfillment_method` | STRING | Fulfillment method | not profiled | not profiled | — | nullable |
| `is_return` | BOOL | Is return | not profiled | not profiled | — | nullable |
| `visit_timestamp` | DATETIME | Visit timestamp | not profiled | not profiled | — | nullable |
| `item_number` | INT64 | Item number | not profiled | not profiled | — | nullable |
| `quantity` | FLOAT64 | Quantity | not profiled | not profiled | — | nullable |
| `amount` | FLOAT64 | Amount | not profiled | not profiled | — | nullable |
| `merchandise_hierarchy_department_id` | INT64 | Department identifier assigned to the item in the source merchandise hierarchy. | not profiled | not profiled | — | nullable |
| `merchandise_hierarchy_category_id` | INT64 | Category identifier assigned to the item in the source merchandise hierarchy. | not profiled | not profiled | — | nullable |
| `merchandise_hierarchy_subcategory_id` | INT64 | Subcategory identifier assigned to the item in the source merchandise hierarchy. | not profiled | not profiled | — | nullable |
| `service_name` | STRING | Service name | not profiled | not profiled | — | nullable |
| `is_health_line` | BOOL | Is health line | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated table is not replaced.
- NOT a rebuild of the migrated table: only customers of buckets 0-9 are read, while the old table also held other buckets. The migrated table stays the real one and this build must not fill it.
- The old table also held buckets 20-64 (every line) and 120-159 (health lines); this slice stops at bucket 9.
- The old table was filled in 3-month chunks (five files `b00` to `b04`, visit dates 2024-06-01 to 2025-08-31; checked in D2 on the partitions of the old table and the migrated copy, both 202406 to 202508 with equal row counts). Later lines are in the with-health month tables (2025-09 on). The pipeline fills by the date range instead.
- Health lines are allowed model inputs (ruling OP-158, `infra/leak_guard/rules.yaml` `health_inputs`: the old health-free rule is retired as an input ban). The health-free tables stay so that old health-free labels stay true.
- Together with `purchase_lines_health_free` this table covers every line of buckets 0-9 once; the health rule here is the exact complement of the health-free rule.
- The id of a store trip is the customer id plus the visit time (`trip_key`); two different baskets at the same second are one trip.
- The csol tables are not dated snapshots: a later load can change old lines. Their real delay is not documented, so `known_lag_days: 1` is a guess.
- No unique grain exists (d1_rest check on the migrated table and the d1r2 test table, 2025-08-25..31, buckets 0-9: 273,229 rows on each side; the grain above leaves 261 extra rows over 260 repeated keys; all 19 columns still leave 15 exact copies of whole rows, the same on both sides). The csol sources have no line id, so repeated identical lines stay repeated. The grain is kept as declared and no line number is added. DECISION 2026-12-14 (d2_decide_opus5, rule extended to this folder by d1_rest): parity uses the multiset row check (`parity_baseline.duplicate_rows: multiset`): compare also counts every full row on each side, and the grade accepts the repeated keys only when both sides hold the same rows the same number of times (0 rows only in old, 0 only in new; exact values). Any other difference is still a FAIL.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `customer_bucket` | 3 | 7 | 0 |
| `bucket_role` | 3 | 7 | 0 |
| `line_source` | syn_line_source_1 | syn_line_source_2 | syn_line_source_3 |
| `channel` | OG | DOTCOM | STORE |
| `visit_date` | 2025-08-31 | 2025-08-22 | 2025-07-22 |
| `month` | 2025-08-31 | 2025-08-22 | 2025-07-22 |
| `trip_key` | syn_trip_key_1 | syn_trip_key_2 | syn_trip_key_3 |
| `fulfillment_method` | delivery | pickup | ship |
| `is_return` | true | false | false |
| `visit_timestamp` | 2025-08-31 10:10:00 | 2025-08-22 10:11:00 | 2025-07-22 10:12:00 |
| `item_number` | SYN-ITEM-1 | SYN-ITEM-2 | SYN-ITEM-3 |
| `quantity` | 12.48 | 3.97 | 0.0 |
| `amount` | 12.48 | 3.97 | 0.0 |
| `merchandise_hierarchy_department_id` | 1 | 3 | 0 |
| `merchandise_hierarchy_category_id` | 1 | 3 | 0 |
| `merchandise_hierarchy_subcategory_id` | 1 | 3 | 0 |
| `service_name` | syn_service_name_1 | syn_service_name_2 | syn_service_name_3 |
| `is_health_line` | true | false | false |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
