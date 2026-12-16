# wmt-rev-cdi-prod.campaign_raw.purchase_lines_rich_v1

- **Logical names:** `purchase_lines_rich@1`
- **Layer/status:** raw / migrated_copy_only; BigQuery: **CLONE**.
- **What a row means:** Health-free store and online lines of two cuts with extra item fields (brand, brand type, seller, tender rank and others), clustered by cut date, bucket and customer.
- **Declared grain:** cut_date, customer_id, visit_date, visit_timestamp, item_number. This is not a uniqueness test.
- **Partition / cluster:** — / cut_date, customer_bucket, customer_id.
- **Coverage:** 2026-05-31 to 2026-08-31, irregular snapshots (2 dates, median 92 days apart) (distinct values of `cut_date`). Gaps: all dates: 2026-05-31, 2026-08-31.
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 9,505,606,039 rows, 1.7 TB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/purchase_lines_rich/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2026-05-31 (column `cut_date`) |
| Last date | 2026-08-31 |
| Cadence | irregular snapshots (2 dates, median 92 days apart) (distinct values of `cut_date`) |
| Gaps | all dates: 2026-05-31, 2026-08-31 |
| Size of the date range | 2 distinct dates; about 1,055,514,700 rows in buckets 0-9; NULL dates in 0 rows |
| Other date columns | `visit_date` runs 2025-09-01 to 2026-08-31 |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | aggregate query job 57cdcf4b-97d1-4c44-9c09-700a20d9f545, buckets 0-9 only |

## Lineage

BigQuery description: "9.5 billion rows (1.8 TB): clone, never copy."

- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.cce_l0_rich_lines_v1](cce_l0_rich_lines_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 3 |
| `customer_bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable, cluster column 2 |
| `cut_date` | DATE | Cut date | not profiled | not profiled | — | nullable, cluster column 1 |
| `channel` | STRING | vehicle: eml or push | not profiled | not profiled | — | nullable |
| `visit_date` | DATE | Visit date | not profiled | not profiled | — | nullable |
| `store_number` | STRING | Store number | not profiled | not profiled | — | nullable |
| `trip_or_order` | STRING | Trip or order | not profiled | not profiled | — | nullable |
| `item_number` | INT64 | Item number | not profiled | not profiled | — | nullable |
| `catalog_item_id` | INT64 | Catalog item id | not profiled | not profiled | — | nullable |
| `quantity` | FLOAT64 | Quantity | not profiled | not profiled | — | nullable |
| `amount` | FLOAT64 | Amount | not profiled | not profiled | — | nullable |
| `is_return` | BOOL | Is return | not profiled | not profiled | — | nullable |
| `merchandise_hierarchy_department_id` | INT64 | Department identifier assigned to the item in the source merchandise hierarchy. | not profiled | not profiled | — | nullable |
| `is_consumable` | INT64 | This indicates whether the item is classified as a consumable. | not profiled | not profiled | — | nullable |
| `associate_flag` | INT64 | Associate flag | not profiled | not profiled | — | nullable |
| `tender_type` | STRING | Tender type | not profiled | not profiled | — | nullable |
| `is_card_or_walmart_pay_tender` | BOOL | This indicates whether the transaction used a card or Walmart Pay as its tender. | not profiled | not profiled | — | nullable |
| `brand_type_line` | STRING | Brand type line | not profiled | not profiled | — | nullable |
| `brand_type_final` | STRING | Brand type final | not profiled | not profiled | — | nullable |
| `brand_type_source` | STRING | Brand type source | not profiled | not profiled | — | nullable |
| `canonical_brand_id` | INT64 | Identifies the canonical brand assigned to an item. | not profiled | not profiled | — | nullable |
| `brand_category_id` | INT64 | Identifies the category associated with a brand. | not profiled | not profiled | — | nullable |
| `is_no_brand` | BOOL | Is no brand | not profiled | not profiled | — | nullable |
| `app_type` | STRING | App type | not profiled | not profiled | — | nullable |
| `marketing_vehicle` | STRING | This identifies the marketing vehicle associated with the online order or item record. | not profiled | not profiled | — | nullable |
| `seller_type_name` | STRING | This identifies the seller's type. | not profiled | not profiled | — | nullable |
| `seller_group_name` | STRING | This identifies the group assigned to the seller. | not profiled | not profiled | — | nullable |
| `is_marketplace_seller_item` | BOOL | Whether the item was sold by a third-party marketplace seller. | not profiled | not profiled | — | nullable |
| `seller_known` | BOOL | Seller known | not profiled | not profiled | — | nullable |
| `is_fulfilled_by_walmart` | INT64 | Whether the online item line is marked as using Walmart Fulfillment Services. | not profiled | not profiled | — | nullable |
| `seller_discount_amount` | FLOAT64 | The discount amount attributed to the seller on the item transaction line. | not profiled | not profiled | — | nullable |
| `seller_key_first` | INT64 | Seller key first | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated table is not replaced.
- The table holds two cuts; the second is an INSERT into the first table's rows.
- The old table was cut at buckets 0-9 and 20-99.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `customer_bucket` | 3 | 7 | 0 |
| `cut_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `channel` | OG | DOTCOM | STORE |
| `visit_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `store_number` | SYN-STOR-1 | SYN-STOR-2 | SYN-STOR-3 |
| `trip_or_order` | syn_trip_or_orde_1 | syn_trip_or_orde_2 | syn_trip_or_orde_3 |
| `item_number` | SYN-ITEM-1 | SYN-ITEM-2 | SYN-ITEM-3 |
| `catalog_item_id` | SYN-CATA-1 | SYN-CATA-2 | SYN-CATA-3 |
| `quantity` | 12.48 | 3.97 | 0.0 |
| `amount` | 12.48 | 3.97 | 0.0 |
| `is_return` | true | false | false |
| `merchandise_hierarchy_department_id` | 1 | 3 | 0 |
| `is_consumable` | 1 | 3 | 0 |
| `associate_flag` | 1 | 3 | 0 |
| `tender_type` | syn_tender_type_1 | syn_tender_type_2 | syn_tender_type_3 |
| `is_card_or_walmart_pay_tender` | true | false | false |
| `brand_type_line` | syn_brand_type_l_1 | syn_brand_type_l_2 | syn_brand_type_l_3 |
| `brand_type_final` | syn_brand_type_f_1 | syn_brand_type_f_2 | syn_brand_type_f_3 |
| `brand_type_source` | syn_brand_type_s_1 | syn_brand_type_s_2 | syn_brand_type_s_3 |
| `canonical_brand_id` | 1 | 3 | 0 |
| `brand_category_id` | 1 | 3 | 0 |
| `is_no_brand` | true | false | false |
| `app_type` | IPHONE APP | ANDROID APP | CORESITE |
| `marketing_vehicle` | syn_marketing_ve_1 | syn_marketing_ve_2 | syn_marketing_ve_3 |
| `seller_type_name` | syn_seller_type__1 | syn_seller_type__2 | syn_seller_type__3 |
| `seller_group_name` | syn_seller_group_1 | syn_seller_group_2 | syn_seller_group_3 |
| `is_marketplace_seller_item` | true | false | false |
| `seller_known` | true | false | false |
| `is_fulfilled_by_walmart` | 1 | 3 | 0 |
| `seller_discount_amount` | 12.48 | 3.97 | 0.0 |
| `seller_key_first` | 1 | 3 | 0 |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
