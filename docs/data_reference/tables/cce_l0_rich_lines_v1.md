# wmt-rev-cdi-prod.persona_labeling_campaign.cce_l0_rich_lines_v1

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2026-05-31 to 2026-08-31, irregular snapshots (2 dates, median 92 days apart) (distinct values of `cut_date`). Gaps: all dates: 2026-05-31, 2026-08-31.
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 9,505,606,039 rows, 1.7 TB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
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
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-12-12 |
| Last changed in BigQuery | 2026-12-12 |
| Evidence | aggregate query job ed705380-4759-46e5-b1a6-a2d36e190eed, buckets 0-9 only |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_raw.purchase_lines_rich_v1](purchase_lines_rich_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `cust_uniq_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 3 |
| `bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable, cluster column 2 |
| `cut_date` | DATE | Cut date | not profiled | not profiled | — | nullable, cluster column 1 |
| `channel` | STRING | vehicle: eml or push | not profiled | not profiled | — | nullable |
| `visit_date` | DATE | Visit date | not profiled | not profiled | — | nullable |
| `store_nbr` | STRING | Store number | not profiled | not profiled | — | nullable |
| `trip_or_order` | STRING | Trip or order | not profiled | not profiled | — | nullable |
| `item_nbr` | INT64 | Item number | not profiled | not profiled | — | nullable |
| `catlg_item_id` | INT64 | Catalog item id | not profiled | not profiled | — | nullable |
| `qty` | FLOAT64 | Quantity | not profiled | not profiled | — | nullable |
| `amount` | FLOAT64 | Amount | not profiled | not profiled | — | nullable |
| `is_return` | BOOL | Is return | not profiled | not profiled | — | nullable |
| `ofh_dept_id` | INT64 | Department identifier assigned to the item in the source merchandise hierarchy. | not profiled | not profiled | — | nullable |
| `cnsmbl_ind` | INT64 | This indicates whether the item is classified as a consumable. | not profiled | not profiled | — | nullable |
| `associate_flag` | INT64 | Associate flag | not profiled | not profiled | — | nullable |
| `tender_type` | STRING | Tender type | not profiled | not profiled | — | nullable |
| `tender_card_or_wpay` | BOOL | This indicates whether the transaction used a card or Walmart Pay as its tender. | not profiled | not profiled | — | nullable |
| `brand_type_line` | STRING | Brand type line | not profiled | not profiled | — | nullable |
| `brand_type_final` | STRING | Brand type final | not profiled | not profiled | — | nullable |
| `brand_type_source` | STRING | Brand type source | not profiled | not profiled | — | nullable |
| `brand_canon_id` | INT64 | Identifies the canonical brand assigned to an item. | not profiled | not profiled | — | nullable |
| `brand_cat_id` | INT64 | Identifies the category associated with a brand. | not profiled | not profiled | — | nullable |
| `is_no_brand` | BOOL | Is no brand | not profiled | not profiled | — | nullable |
| `app_type` | STRING | App type | not profiled | not profiled | — | nullable |
| `mkt_veh` | STRING | This identifies the marketing vehicle associated with the online order or item record. | not profiled | not profiled | — | nullable |
| `slr_type_nm` | STRING | This identifies the seller's type. | not profiled | not profiled | — | nullable |
| `slr_grp_nm` | STRING | This identifies the group assigned to the seller. | not profiled | not profiled | — | nullable |
| `is_3p` | BOOL | Whether the item was sold by a third-party marketplace seller. | not profiled | not profiled | — | nullable |
| `seller_known` | BOOL | Seller known | not profiled | not profiled | — | nullable |
| `wfs_ind` | INT64 | Whether the online item line is marked as using Walmart Fulfillment Services. | not profiled | not profiled | — | nullable |
| `seller_disc_amt` | FLOAT64 | The discount amount attributed to the seller on the item transaction line. | not profiled | not profiled | — | nullable |
| `seller_key_first` | INT64 | Seller key first | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `cust_uniq_id` | 1 | 3 | 0 |
| `bucket` | 3 | 7 | 0 |
| `cut_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `channel` | OG | DOTCOM | STORE |
| `visit_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `store_nbr` | SYN-STOR-1 | SYN-STOR-2 | SYN-STOR-3 |
| `trip_or_order` | syn_trip_or_orde_1 | syn_trip_or_orde_2 | syn_trip_or_orde_3 |
| `item_nbr` | SYN-ITEM-1 | SYN-ITEM-2 | SYN-ITEM-3 |
| `catlg_item_id` | SYN-CATL-1 | SYN-CATL-2 | SYN-CATL-3 |
| `qty` | 12.48 | 3.97 | 0.0 |
| `amount` | 12.48 | 3.97 | 0.0 |
| `is_return` | true | false | false |
| `ofh_dept_id` | 1 | 3 | 0 |
| `cnsmbl_ind` | 1 | 3 | 0 |
| `associate_flag` | 1 | 3 | 0 |
| `tender_type` | syn_tender_type_1 | syn_tender_type_2 | syn_tender_type_3 |
| `tender_card_or_wpay` | true | false | false |
| `brand_type_line` | syn_brand_type_l_1 | syn_brand_type_l_2 | syn_brand_type_l_3 |
| `brand_type_final` | syn_brand_type_f_1 | syn_brand_type_f_2 | syn_brand_type_f_3 |
| `brand_type_source` | syn_brand_type_s_1 | syn_brand_type_s_2 | syn_brand_type_s_3 |
| `brand_canon_id` | 1 | 3 | 0 |
| `brand_cat_id` | 1 | 3 | 0 |
| `is_no_brand` | true | false | false |
| `app_type` | IPHONE APP | ANDROID APP | CORESITE |
| `mkt_veh` | syn_mkt_veh_1 | syn_mkt_veh_2 | syn_mkt_veh_3 |
| `slr_type_nm` | syn_slr_type_nm_1 | syn_slr_type_nm_2 | syn_slr_type_nm_3 |
| `slr_grp_nm` | syn_slr_grp_nm_1 | syn_slr_grp_nm_2 | syn_slr_grp_nm_3 |
| `is_3p` | true | false | false |
| `seller_known` | true | false | false |
| `wfs_ind` | 1 | 3 | 0 |
| `seller_disc_amt` | 12.48 | 3.97 | 0.0 |
| `seller_key_first` | 1 | 3 | 0 |

## Evidence

- TABLES: `773b42e7-d16d-4516-8f60-ab1ab2ac089d` (dataset metadata query).
- COLUMNS: `6803b089-5f44-4930-9fc0-9d16f6553e18` (dataset metadata query).
- COLUMN_FIELD_PATHS: `5c8cb28c-f1fd-4a5f-a393-5cb5db1cf073` (dataset metadata query).
- TABLE_OPTIONS: `2ead557b-3918-4f32-8cf4-59276b76599e` (dataset metadata query).
- PARTITIONS: `1fbce3ed-5d49-49c9-be88-5331e9283eb5` (dataset metadata query).
- VIEWS: `73ef7705-e502-461b-858d-0e2dd8c2d81a` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
