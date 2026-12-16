# wmt-rev-cdi-prod.campaign_raw.online_order_lines_with_health_v1

- **Logical names:** `online_order_lines_with_health@1`, `raw.online_order_lines_with_health@1`
- **Layer/status:** raw / slice_versioned; BigQuery: **CLONE**.
- **What a row means:** One row per online order line with the stored flag `is_health_line`.
- **Declared grain:** customer_id, visit_date, visit_timestamp, item_number, group_order_number. This is not a uniqueness test.
- **Partition / cluster:** visit_date / customer_bucket, customer_id.
- **Coverage:** 2025-09-01 to 2026-11-30, daily (distinct values of `visit_date`). Gaps: none (no missing day between first and last).
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 1,760,299,776 rows, 524.8 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/online_order_lines_with_health/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2025-09-01 (column `visit_date`) |
| Last date | 2026-11-30 |
| Cadence | daily (distinct values of `visit_date`) |
| Gaps | none (no missing day between first and last) |
| Size of the date range | 456 distinct dates; about 185,177,800 rows in buckets 0-9; NULL dates in 0 rows |
| Other date columns |  Table is partitioned by month (15 monthly partitions, 2025-09 to 2026-11); dates below are day values inside them. |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | aggregate query job 51a6d921-b1b5-453b-9267-3beb04557440, buckets 0-9 only |

## Lineage

BigQuery description: "Line copy with or without health lines. Views recreated. Older versions superseded: frozen."

- Spec input `raw.online_order_lines_full_universe@1`. Lookback 0 days; known_from not set.
- Upstream: [wmt-rev-cdi-prod.campaign_raw.online_order_lines_full_universe_v1](online_order_lines_full_universe_v1.md).
- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.cce_l0_online_lines_withhealth_v1](cce_l0_online_lines_withhealth_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_raw.online_order_lines_with_health_v2](online_order_lines_with_health_v2.md).
- Downstream: [wmt-rev-cdi-prod.campaign_raw.purchase_lines_with_health_v1](purchase_lines_with_health_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 2 |
| `customer_bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable, cluster column 1 |
| `in_universe` | BOOL | In universe | not profiled | not profiled | — | nullable |
| `household_id` | INT64 | Household id | not profiled | not profiled | — | nullable |
| `visit_date` | DATE | Visit date | not profiled | not profiled | — | nullable, partition column |
| `month` | DATE | Month | not profiled | not profiled | — | nullable |
| `period` | STRING | Period | not profiled | not profiled | — | nullable |
| `visit_timestamp` | DATETIME | Visit timestamp | not profiled | not profiled | — | nullable |
| `visit_hour` | INT64 | Visit hour | not profiled | not profiled | — | nullable |
| `group_order_number` | STRING | Group order number | not profiled | not profiled | — | nullable |
| `visit_number` | STRING | Visit number | not profiled | not profiled | — | nullable |
| `store_number` | STRING | Store number | not profiled | not profiled | — | nullable |
| `scan_type` | STRING | Scan type | not profiled | not profiled | — | nullable |
| `item_number` | INT64 | Item number | not profiled | not profiled | — | nullable |
| `item_key_type` | STRING | Item key type | not profiled | not profiled | — | nullable |
| `quantity` | FLOAT64 | Quantity | not profiled | not profiled | — | nullable |
| `amount` | FLOAT64 | Amount | not profiled | not profiled | — | nullable |
| `is_return` | BOOL | Is return | not profiled | not profiled | — | nullable |
| `brand_id` | INT64 | Brand id | not profiled | not profiled | — | nullable |
| `brand_name` | STRING | Brand name | not profiled | not profiled | — | nullable |
| `brand_type` | STRING | Brand type | not profiled | not profiled | — | nullable |
| `merchandise_hierarchy_segment_id` | INT64 | Segment identifier assigned to the item in the source merchandise hierarchy. | not profiled | not profiled | — | nullable |
| `merchandise_hierarchy_subgroup_id` | INT64 | Subgroup identifier assigned to the item in the source merchandise hierarchy. | not profiled | not profiled | — | nullable |
| `merchandise_hierarchy_department_id` | INT64 | Department identifier assigned to the item in the source merchandise hierarchy. | not profiled | not profiled | — | nullable |
| `merchandise_hierarchy_category_group_id` | INT64 | Category group identifier assigned to the item in the source merchandise hierarchy. | not profiled | not profiled | — | nullable |
| `merchandise_hierarchy_category_id` | INT64 | Category identifier assigned to the item in the source merchandise hierarchy. | not profiled | not profiled | — | nullable |
| `merchandise_hierarchy_subcategory_id` | INT64 | Subcategory identifier assigned to the item in the source merchandise hierarchy. | not profiled | not profiled | — | nullable |
| `merchandise_hierarchy_fine_line_number` | INT64 | Fine line number assigned to the item in the source merchandise hierarchy. | not profiled | not profiled | — | nullable |
| `is_consumable` | INT64 | This indicates whether the item is classified as a consumable. | not profiled | not profiled | — | nullable |
| `channel` | STRING | vehicle: eml or push | not profiled | not profiled | — | nullable |
| `fulfillment_type_id` | INT64 | Fulfillment type id | not profiled | not profiled | — | nullable |
| `fulfillment_description` | STRING | Fulfillment description | not profiled | not profiled | — | nullable |
| `service_name` | STRING | Service name | not profiled | not profiled | — | nullable |
| `fulfillment_method` | STRING | Fulfillment method | not profiled | not profiled | — | nullable |
| `platform_type` | STRING | Platform type | not profiled | not profiled | — | nullable |
| `app_type` | STRING | App type | not profiled | not profiled | — | nullable |
| `marketing_vehicle` | STRING | This identifies the marketing vehicle associated with the online order or item record. | not profiled | not profiled | — | nullable |
| `tender_type` | STRING | Tender type | not profiled | not profiled | — | nullable |
| `associate_flag` | INT64 | Associate flag | not profiled | not profiled | — | nullable |
| `zip` | STRING | Zip | not profiled | not profiled | — | nullable |
| `ship_zip` | STRING | Ship zip | not profiled | not profiled | — | nullable |
| `is_health_line` | BOOL | Is health line | not profiled | not profiled | — | nullable |

## Checked on 2026-12-16: app orders and fulfilment values

One month (2026-10-01 to 2026-10-31), buckets 0-9, only value groups with 50 or more customers. Job 6a6945a0-89e8-4666-b356-42070f905558 (1.5 GB). Results: `profile_data/checks_20261216/online_lines_app_fulfilment_2026_10.tsv`.

**Which column marks an app order: `platform_type`.** `platform_type = 'APP'` is an app order; `'CORESITE'` is the website. `app_type` splits app orders into `'IPHONE APP'` and `'ANDROID APP'` (for web rows it repeats `'CORESITE'`). `marketing_vehicle` is NOT the app flag: its value `'Apps'` is a traffic source, and app orders also come with `SEM`, `Affiliates`, `DisplayAds`, `Push` and others.

| Value | Share of lines |
| --- | --- |
| platform_type APP, app_type IPHONE APP | 61.5 in 100 |
| platform_type APP, app_type ANDROID APP | 24.0 in 100 |
| platform_type CORESITE (web) | 14.5 in 100 |

**Fulfilment.** `fulfillment_method` is a 3-value summary of `fulfillment_type_id` / `fulfillment_description`:

| fulfillment_method | fulfillment_type_id | fulfillment_description | Share of lines |
| --- | --- | --- | --- |
| delivery | 7 | SCHEDULED_DELIVERY | 39.1 in 100 |
| pickup | 6 | SCHEDULED_PICKUP | 27.5 in 100 |
| delivery | 9 | EXPRESS_DELIVERY | 21.8 in 100 |
| ship | 15 | UNSCHEDULED_DELIVERY | 8.4 in 100 |
| pickup | 14 | UNSCHEDULED_PICKUP | 1.4 in 100 |
| pickup | 8 | EXPRESS_PICKUP | 1.1 in 100 |
| delivery | 11 | INHOME | 0.6 in 100 |

- `channel`: `OG` (online grocery, scheduled pickup and delivery) 90.1 in 100 lines; `DOTCOM` (general merchandise, mostly shipped) 9.9 in 100.
- `service_name`: `SI` (sold by Walmart) 94.4 in 100; `MP` (marketplace seller) 2.8; `S2H` (ship to home) 2.6; `PHARMACY`, `1HRPHOTO`, `S2S`, `SDPHOTO` are tiny.
- `marketing_vehicle` (traffic source): Apps 52.6, SEM 10.6, Affiliates 10.2, DisplayAds 10.0, Organic 8.0, SEO 5.3, Push 2.2, Email 0.6, AEO 0.5, Social 0.2 (in 100 lines).

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated table is not replaced.
- NOT a rebuild of the migrated table: only customers of buckets 0-9 are read, while the old table also held other buckets. The migrated table stays the real one and this build must not fill it.
- The old table also held buckets 20-64 and 120-159; this slice stops at bucket 9.
- The old table was a table; the pipeline builds a table.
- Health lines are allowed model inputs (ruling OP-158, `infra/leak_guard/rules.yaml` `health_inputs`: the old health-free rule is retired as an input ban). The health-free tables stay so that old health-free labels stay true.
- The stored `is_health_line` is wrong on purpose here: it is kept as the migrated table has it. Online it looks at the department only (a pharmacy line in another department is not flagged, and a missing department gives NULL). Read version 2, not this flag.
- The old with-health tables were filled in month chunks (visit dates 2025-09-01 to 2026-11-30); the pipeline fills by the date range instead.
- No unique grain exists (D2 check on the migrated table, W0 2026-08-17..23, buckets 0-9: 2,886,082 rows; the grain above leaves 14,399 repeated keys; adding visit, store, scan type, fulfilment type, quantity and amount still leaves 3,151 extra rows, and all columns together still leave 4 exact copies). The source csol line tables have no line id either, so repeated identical lines stay repeated. The grain is kept as declared and no line number is added. DECISION 2026-12-14 (d2_decide_opus5): parity for this folder uses the multiset row check (`parity_baseline.duplicate_rows: multiset`): compare also counts every full row on each side, and the grade accepts the repeated keys only when both sides hold the same rows the same number of times (0 rows only in old, 0 only in new; exact values, no live tolerance on this check). Any other difference is still a FAIL.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `customer_bucket` | 3 | 7 | 0 |
| `in_universe` | true | false | false |
| `household_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `visit_date` | 2026-11-30 | 2026-11-21 | 2026-10-21 |
| `month` | 2026-11-30 | 2026-11-21 | 2026-10-21 |
| `period` | syn_period_1 | syn_period_2 | syn_period_3 |
| `visit_timestamp` | 2026-11-30 10:10:00 | 2026-11-21 10:11:00 | 2026-10-21 10:12:00 |
| `visit_hour` | 1 | 3 | 0 |
| `group_order_number` | SYN-GROU-1 | SYN-GROU-2 | SYN-GROU-3 |
| `visit_number` | SYN-VISI-1 | SYN-VISI-2 | SYN-VISI-3 |
| `store_number` | SYN-STOR-1 | SYN-STOR-2 | SYN-STOR-3 |
| `scan_type` | syn_scan_type_1 | syn_scan_type_2 | syn_scan_type_3 |
| `item_number` | SYN-ITEM-1 | SYN-ITEM-2 | SYN-ITEM-3 |
| `item_key_type` | syn_item_key_typ_1 | syn_item_key_typ_2 | syn_item_key_typ_3 |
| `quantity` | 12.48 | 3.97 | 0.0 |
| `amount` | 12.48 | 3.97 | 0.0 |
| `is_return` | true | false | false |
| `brand_id` | 1 | 3 | 0 |
| `brand_name` | syn_brand_name_1 | syn_brand_name_2 | syn_brand_name_3 |
| `brand_type` | syn_brand_type_1 | syn_brand_type_2 | syn_brand_type_3 |
| `merchandise_hierarchy_segment_id` | 1 | 3 | 0 |
| `merchandise_hierarchy_subgroup_id` | 1 | 3 | 0 |
| `merchandise_hierarchy_department_id` | 1 | 3 | 0 |
| `merchandise_hierarchy_category_group_id` | 1 | 3 | 0 |
| `merchandise_hierarchy_category_id` | 1 | 3 | 0 |
| `merchandise_hierarchy_subcategory_id` | 1 | 3 | 0 |
| `merchandise_hierarchy_fine_line_number` | SYN-MERC-1 | SYN-MERC-2 | SYN-MERC-3 |
| `is_consumable` | 1 | 3 | 0 |
| `channel` | OG | DOTCOM | STORE |
| `fulfillment_type_id` | 1 | 3 | 0 |
| `fulfillment_description` | syn_fulfillment__1 | syn_fulfillment__2 | syn_fulfillment__3 |
| `service_name` | syn_service_name_1 | syn_service_name_2 | syn_service_name_3 |
| `fulfillment_method` | delivery | pickup | ship |
| `platform_type` | APP | CORESITE | APP |
| `app_type` | IPHONE APP | ANDROID APP | CORESITE |
| `marketing_vehicle` | syn_marketing_ve_1 | syn_marketing_ve_2 | syn_marketing_ve_3 |
| `tender_type` | syn_tender_type_1 | syn_tender_type_2 | syn_tender_type_3 |
| `associate_flag` | 1 | 3 | 0 |
| `zip` | syn_zip_1 | syn_zip_2 | syn_zip_3 |
| `ship_zip` | syn_ship_zip_1 | syn_ship_zip_2 | syn_ship_zip_3 |
| `is_health_line` | true | false | false |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
