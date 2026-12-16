# wmt-rev-cdi-prod.persona_labeling_campaign.cce_l0_lines_ext2y_withhealth_v1

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **VIEW**.
- **What a row means:** "task 2.4b (D128): with-health lines, buckets 0-9, 20-64, 120-159. 2024-06..2025-08 = norx ext2y + health delta (0-9, 120-159) and all lines (20-64); 2025-09..2026-11 = cce_l0_store_lines_withhealth_v1 + cce_l0_online_lines_withhealth_v1. includes health lines (OP-158). Purchase-date filtered only; no ingestion timestamp."
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2024-06-01 to 2026-11-01, view over 4 base table(s); monthly partitions (partition IDs). Gaps: `cce_l0_lines_ext2y_norx_v1` 2024-06-01 to 2026-08-01 (gaps: none (no missing month between first and last)); `cce_l0_lines_ext2y_older_withhealth_v1` 2024-06-01 to 2025-08-01 (gaps: none (no missing month between first and last)); `cce_l0_online_lines_withhealth_v1` 2025-09-01 to 2026-11-01 (gaps: none (no missing month between first and last)); `cce_l0_store_lines_withhealth_v1` 2025-09-01 to 2026-11-01 (gaps: none (no missing month between first and last)).
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** view (no stored rows) rows, 0 logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2024-06-01 (column `visit_date`) |
| Last date | 2026-11-01 |
| Cadence | view over 4 base table(s); monthly partitions (partition IDs) |
| Gaps | `cce_l0_lines_ext2y_norx_v1` 2024-06-01 to 2026-08-01 (gaps: none (no missing month between first and last)); `cce_l0_lines_ext2y_older_withhealth_v1` 2024-06-01 to 2025-08-01 (gaps: none (no missing month between first and last)); `cce_l0_online_lines_withhealth_v1` 2025-09-01 to 2026-11-01 (gaps: none (no missing month between first and last)); `cce_l0_store_lines_withhealth_v1` 2025-09-01 to 2026-11-01 (gaps: none (no missing month between first and last)) |
| Size of the date range | none |
| Other date columns | none |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-12-12 |
| Last changed in BigQuery | 2026-12-12 |
| Evidence | view: dates follow its base tables `wmt-rev-cdi-prod.persona_labeling_campaign.cce_l0_lines_ext2y_norx_v1`, `wmt-rev-cdi-prod.persona_labeling_campaign.cce_l0_lines_ext2y_older_withhealth_v1`, `wmt-rev-cdi-prod.persona_labeling_campaign.cce_l0_online_lines_withhealth_v1`, `wmt-rev-cdi-prod.persona_labeling_campaign.cce_l0_store_lines_withhealth_v1` |

## Lineage

BigQuery description: "task 2.4b (D128): with-health lines, buckets 0-9, 20-64, 120-159. 2024-06..2025-08 = norx ext2y + health delta (0-9, 120-159) and all lines (20-64); 2025-09..2026-11 = cce_l0_store_lines_withhealth_v1 + cce_l0_online_lines_withhealth_v1. includes health lines (OP-158). Purchase-date filtered only; no ingestion timestamp."

- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.cce_l0_lines_ext2y_norx_v1](cce_l0_lines_ext2y_norx_v1.md).
- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.cce_l0_lines_ext2y_older_withhealth_v1](cce_l0_lines_ext2y_older_withhealth_v1.md).
- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.cce_l0_online_lines_withhealth_v1](cce_l0_online_lines_withhealth_v1.md).
- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.cce_l0_store_lines_withhealth_v1](cce_l0_store_lines_withhealth_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_features_level_1.daily_customer_category_activity_v1](daily_customer_category_activity_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_features_level_1.daily_customer_trips_v1](daily_customer_trips_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `cust_uniq_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable |
| `bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable |
| `bucket_role` | STRING | Bucket role | not profiled | not profiled | — | nullable |
| `line_source` | STRING | Line source | not profiled | not profiled | — | nullable |
| `channel` | STRING | vehicle: eml or push | not profiled | not profiled | — | nullable |
| `visit_date` | DATE | Visit date | not profiled | not profiled | — | nullable |
| `month` | DATE | Month | not profiled | not profiled | — | nullable |
| `trip_key` | STRING | Trip key | not profiled | not profiled | — | nullable |
| `fulfil_method` | STRING | Fulfillment method | not profiled | not profiled | — | nullable |
| `is_return` | BOOL | Is return | not profiled | not profiled | — | nullable |
| `visit_ts` | DATETIME | Visit timestamp | not profiled | not profiled | — | nullable |
| `item_nbr` | INT64 | Item number | not profiled | not profiled | — | nullable |
| `qty` | FLOAT64 | Quantity | not profiled | not profiled | — | nullable |
| `amount` | FLOAT64 | Amount | not profiled | not profiled | — | nullable |
| `ofh_dept_id` | INT64 | Department identifier assigned to the item in the source merchandise hierarchy. | not profiled | not profiled | — | nullable |
| `ofh_catg_id` | INT64 | Category identifier assigned to the item in the source merchandise hierarchy. | not profiled | not profiled | — | nullable |
| `ofh_subcatg_id` | INT64 | Subcategory identifier assigned to the item in the source merchandise hierarchy. | not profiled | not profiled | — | nullable |
| `svc_nm` | STRING | Service name | not profiled | not profiled | — | nullable |
| `is_health_line` | BOOL | Is health line | not profiled | not profiled | — | nullable |

## Quirks and traps

- This is a view. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `cust_uniq_id` | 1 | 3 | 0 |
| `bucket` | 3 | 7 | 0 |
| `bucket_role` | 3 | 7 | 0 |
| `line_source` | syn_line_source_1 | syn_line_source_2 | syn_line_source_3 |
| `channel` | OG | DOTCOM | STORE |
| `visit_date` | 2026-11-01 | 2026-10-23 | 2026-09-22 |
| `month` | 2026-11-01 | 2026-10-23 | 2026-09-22 |
| `trip_key` | syn_trip_key_1 | syn_trip_key_2 | syn_trip_key_3 |
| `fulfil_method` | syn_fulfil_metho_1 | syn_fulfil_metho_2 | syn_fulfil_metho_3 |
| `is_return` | true | false | false |
| `visit_ts` | 2026-11-01 10:10:00 | 2026-10-23 10:11:00 | 2026-09-22 10:12:00 |
| `item_nbr` | SYN-ITEM-1 | SYN-ITEM-2 | SYN-ITEM-3 |
| `qty` | 12.48 | 3.97 | 0.0 |
| `amount` | 12.48 | 3.97 | 0.0 |
| `ofh_dept_id` | 1 | 3 | 0 |
| `ofh_catg_id` | 1 | 3 | 0 |
| `ofh_subcatg_id` | 1 | 3 | 0 |
| `svc_nm` | syn_svc_nm_1 | syn_svc_nm_2 | syn_svc_nm_3 |
| `is_health_line` | true | false | false |

## Evidence

- TABLES: `773b42e7-d16d-4516-8f60-ab1ab2ac089d` (dataset metadata query).
- COLUMNS: `6803b089-5f44-4930-9fc0-9d16f6553e18` (dataset metadata query).
- COLUMN_FIELD_PATHS: `5c8cb28c-f1fd-4a5f-a393-5cb5db1cf073` (dataset metadata query).
- TABLE_OPTIONS: `2ead557b-3918-4f32-8cf4-59276b76599e` (dataset metadata query).
- PARTITIONS: `1fbce3ed-5d49-49c9-be88-5331e9283eb5` (dataset metadata query).
- VIEWS: `73ef7705-e502-461b-858d-0e2dd8c2d81a` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
