# wmt-rev-cdi-prod.persona_labeling_scratch.cce_geo_store_points_v1

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2007-10-20 to 2021-11-08, daily (distinct values of `osm_timestamp`). Gaps: days with no row: 524 gap(s): 2007-10-21 to 2008-03-13 missing; 2008-03-15 to 2008-04-22 missing; 2008-04-24 to 2008-05-27 missing; 2008-05-29 to 2008-06-24 missing; 2008-06-26 to 2008-09-13 missing; 2008-09-15 to 2008-09-26 missing; 2008-09-28 to 2008-11-01 missing; 2008-11-03 to 2008-11-25 missing; plus 516 more gaps (this is an event date in a small table, so a day with no row is normal, not missing data).
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 57,783 rows, 12.3 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2007-10-20 (column `osm_timestamp`) |
| Last date | 2021-11-08 |
| Cadence | daily (distinct values of `osm_timestamp`) |
| Gaps | days with no row: 524 gap(s): 2007-10-21 to 2008-03-13 missing; 2008-03-15 to 2008-04-22 missing; 2008-04-24 to 2008-05-27 missing; 2008-05-29 to 2008-06-24 missing; 2008-06-26 to 2008-09-13 missing; 2008-09-15 to 2008-09-26 missing; 2008-09-28 to 2008-11-01 missing; 2008-11-03 to 2008-11-25 missing; plus 516 more gaps (this is an event date in a small table, so a day with no row is normal, not missing data) |
| Size of the date range | 3704 distinct dates; about 57,800 rows; NULL dates in 0 rows |
| Other date columns | none |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-12-03 |
| Last changed in BigQuery | 2026-12-12 |
| Evidence | aggregate query job ff76f1ce-190a-48a9-8fe0-15db9a203695 |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_raw.geo_store_points_v1](geo_store_points_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `store_id` | STRING | Store id | not profiled | not profiled | — | nullable |
| `brand` | STRING | Brand | not profiled | not profiled | — | nullable |
| `store_group` | STRING | Store group | not profiled | not profiled | — | nullable |
| `brand_family` | STRING | Brand family | not profiled | not profiled | — | nullable |
| `is_walmart_inc` | BOOL | Whether the mapped store is classified as a Walmart location or a Sam’s Club. | not profiled | not profiled | — | nullable |
| `walmart_format_source` | STRING | Walmart format source | not profiled | not profiled | — | nullable |
| `name` | STRING | Name | not profiled | not profiled | — | nullable |
| `brand_tag` | STRING | Brand tag | not profiled | not profiled | — | nullable |
| `brand_wikidata` | STRING | Brand wikidata | not profiled | not profiled | — | nullable |
| `shop` | STRING | Shop | not profiled | not profiled | — | nullable |
| `amenity` | STRING | Amenity | not profiled | not profiled | — | nullable |
| `osm_layer` | STRING | The OpenStreetMap layer associated with this feature. | not profiled | not profiled | — | nullable |
| `osm_id` | INT64 | The identifier assigned to this feature in OpenStreetMap. | not profiled | not profiled | — | nullable |
| `osm_way_id` | INT64 | The identifier of the OpenStreetMap way associated with this point. | not profiled | not profiled | — | nullable |
| `osm_timestamp` | TIMESTAMP | The timestamp recorded for this OpenStreetMap feature. | not profiled | not profiled | — | nullable |
| `n_osm_features` | INT64 | This is the count of OpenStreetMap features represented in the source data. | not profiled | not profiled | — | nullable |
| `dedupe_eps_m` | INT64 | The distance threshold in meters used to group nearby map features into one store. | not profiled | not profiled | — | nullable |
| `area_m2` | FLOAT64 | This records the area of the mapped feature in square meters. | not profiled | not profiled | — | nullable |
| `county_fips` | STRING | County fips | not profiled | not profiled | — | nullable |
| `state_fips` | STRING | State fips | not profiled | not profiled | — | nullable |
| `addr_postcode` | STRING | The postal code for the mapped store or place address. | not profiled | not profiled | — | nullable |
| `pt` | GEOGRAPHY | Stores the geographic location of the mapped OpenStreetMap feature. | not profiled | not profiled | — | nullable, cluster column 1 |
| `lon` | FLOAT64 | This gives the east-west geographic coordinate of the location or ZCTA. | not profiled | not profiled | — | nullable |
| `lat` | FLOAT64 | This gives the north-south coordinate of the location in decimal degrees. | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `store_id` | syn_store_id_1 | syn_store_id_2 | syn_store_id_3 |
| `brand` | syn_brand_1 | syn_brand_2 | syn_brand_3 |
| `store_group` | syn_store_group_1 | syn_store_group_2 | syn_store_group_3 |
| `brand_family` | syn_brand_family_1 | syn_brand_family_2 | syn_brand_family_3 |
| `is_walmart_inc` | true | false | false |
| `walmart_format_source` | syn_walmart_form_1 | syn_walmart_form_2 | syn_walmart_form_3 |
| `name` | syn_name_1 | syn_name_2 | syn_name_3 |
| `brand_tag` | syn_brand_tag_1 | syn_brand_tag_2 | syn_brand_tag_3 |
| `brand_wikidata` | syn_brand_wikida_1 | syn_brand_wikida_2 | syn_brand_wikida_3 |
| `shop` | syn_shop_1 | syn_shop_2 | syn_shop_3 |
| `amenity` | syn_amenity_1 | syn_amenity_2 | syn_amenity_3 |
| `osm_layer` | syn_osm_layer_1 | syn_osm_layer_2 | syn_osm_layer_3 |
| `osm_id` | 1 | 3 | 0 |
| `osm_way_id` | 1 | 3 | 0 |
| `osm_timestamp` | 2021-11-08 10:10:00 | 2021-10-30 10:11:00 | 2021-09-29 10:12:00 |
| `n_osm_features` | 1 | 3 | 0 |
| `dedupe_eps_m` | 1 | 3 | 0 |
| `area_m2` | 12.48 | 3.97 | 0.0 |
| `county_fips` | syn_county_fips_1 | syn_county_fips_2 | syn_county_fips_3 |
| `state_fips` | syn_state_fips_1 | syn_state_fips_2 | syn_state_fips_3 |
| `addr_postcode` | syn_addr_postcod_1 | syn_addr_postcod_2 | syn_addr_postcod_3 |
| `pt` | syn_pt_1 | syn_pt_2 | syn_pt_3 |
| `lon` | 12.48 | 3.97 | 0.0 |
| `lat` | 12.48 | 3.97 | 0.0 |

## Evidence

- TABLES: `53c20673-5f52-4102-be31-dfa9978fb3ab` (dataset metadata query).
- COLUMNS: `ab39b48f-ec9b-4ddc-934e-d32be7f163fc` (dataset metadata query).
- COLUMN_FIELD_PATHS: `b0f5b017-5b37-4dab-9cf8-35f60c13d479` (dataset metadata query).
- TABLE_OPTIONS: `ea3f37c6-3f9a-4ab3-92a5-3684662d06ce` (dataset metadata query).
- PARTITIONS: `2fcf07ef-538b-48b8-80e6-dd1c1485e50c` (dataset metadata query).
- VIEWS: `58bea679-7087-4bf1-97bb-b2b8f777ed73` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
