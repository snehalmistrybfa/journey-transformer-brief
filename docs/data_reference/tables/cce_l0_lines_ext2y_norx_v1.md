# wmt-rev-cdi-prod.persona_labeling_campaign.cce_l0_lines_ext2y_norx_v1

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **BASE TABLE**.
- **What a row means:** "task 2.4 plan v3: one-time health-free 2-year line extension, visit_date 2024-06-01..2026-08-31, csol_v4_store + csol_v4_online, RULE.health_free_lines.v1 (depts 38/40/49/50 and svc_nm PHARMACY out), buckets 0-9 (model) and 120-159 (item pool, never training: bucket_role); bucket = FARM_FINGERPRINT hash of cbbid, not filtered through the survivor universe table; filled by month chunks; consumers read the per-cut views cce_l0_lines_ext2y_norx_c<mmdd>_cust_v1 (0-9) or _pool_v1 (120-159), never this table; sql helpers/lines_ext2y_20261212. Purchase-date filtered only — no ingestion timestamp; late-arriving records or post-cutoff updates near the cut are not excluded."
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** visit_date / bucket, cust_uniq_id.
- **Coverage:** 2024-06-01 to 2026-08-01, monthly partitions (partition IDs). Gaps: none (no missing month between first and last).
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 6,625,613,491 rows, 1.0 TB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2024-06-01 (column `visit_date`) |
| Last date | 2026-08-01 |
| Cadence | monthly partitions (partition IDs) |
| Gaps | none (no missing month between first and last) |
| Size of the date range | 27 partitions |
| Other date columns | none |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-12-12 |
| Last changed in BigQuery | 2026-12-12 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 62a2e7e7-8ebc-4b5a-9733-70e69c6ef34d) |

## Lineage

BigQuery description: "task 2.4 plan v3: one-time health-free 2-year line extension, visit_date 2024-06-01..2026-08-31, csol_v4_store + csol_v4_online, RULE.health_free_lines.v1 (depts 38/40/49/50 and svc_nm PHARMACY out), buckets 0-9 (model) and 120-159 (item pool, never training: bucket_role); bucket = FARM_FINGERPRINT hash of cbbid, not filtered through the survivor universe table; filled by month chunks; consumers read the per-cut views cce_l0_lines_ext2y_norx_c<mmdd>_cust_v1 (0-9) or _pool_v1 (120-159), never this table; sql helpers/lines_ext2y_20261212. Purchase-date filtered only — no ingestion timestamp; late-arriving records or post-cutoff updates near the cut are not excluded."

- Downstream: [wmt-rev-cdi-prod.campaign_raw.purchase_lines_health_free_v1](purchase_lines_health_free_v1.md).
- Downstream: [wmt-rev-cdi-prod.persona_labeling_campaign.cce_l0_lines_ext2y_withhealth_v1](cce_l0_lines_ext2y_withhealth_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `cust_uniq_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 2 |
| `bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable, cluster column 1 |
| `bucket_role` | STRING | Bucket role | not profiled | not profiled | — | nullable |
| `line_source` | STRING | Line source | not profiled | not profiled | — | nullable |
| `visit_date` | DATE | Visit date | not profiled | not profiled | — | nullable, partition column |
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

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `cust_uniq_id` | 1 | 3 | 0 |
| `bucket` | 3 | 7 | 0 |
| `bucket_role` | 3 | 7 | 0 |
| `line_source` | syn_line_source_1 | syn_line_source_2 | syn_line_source_3 |
| `visit_date` | 2026-08-01 | 2026-07-23 | 2026-06-22 |
| `month` | 2026-08-01 | 2026-07-23 | 2026-06-22 |
| `trip_key` | syn_trip_key_1 | syn_trip_key_2 | syn_trip_key_3 |
| `fulfil_method` | syn_fulfil_metho_1 | syn_fulfil_metho_2 | syn_fulfil_metho_3 |
| `is_return` | true | false | false |
| `visit_ts` | 2026-08-01 10:10:00 | 2026-07-23 10:11:00 | 2026-06-22 10:12:00 |
| `item_nbr` | SYN-ITEM-1 | SYN-ITEM-2 | SYN-ITEM-3 |
| `qty` | 12.48 | 3.97 | 0.0 |
| `amount` | 12.48 | 3.97 | 0.0 |
| `ofh_dept_id` | 1 | 3 | 0 |
| `ofh_catg_id` | 1 | 3 | 0 |
| `ofh_subcatg_id` | 1 | 3 | 0 |
| `svc_nm` | syn_svc_nm_1 | syn_svc_nm_2 | syn_svc_nm_3 |

## Evidence

- TABLES: `773b42e7-d16d-4516-8f60-ab1ab2ac089d` (dataset metadata query).
- COLUMNS: `6803b089-5f44-4930-9fc0-9d16f6553e18` (dataset metadata query).
- COLUMN_FIELD_PATHS: `5c8cb28c-f1fd-4a5f-a393-5cb5db1cf073` (dataset metadata query).
- TABLE_OPTIONS: `2ead557b-3918-4f32-8cf4-59276b76599e` (dataset metadata query).
- PARTITIONS: `1fbce3ed-5d49-49c9-be88-5331e9283eb5` (dataset metadata query).
- VIEWS: `73ef7705-e502-461b-858d-0e2dd8c2d81a` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
