# wmt-rev-cdi-prod.campaign_raw.geo_store_points_v1

- **Logical names:** `geo_store_points@1`
- **Layer/status:** raw / migrated_copy_only; BigQuery: **CLONE**.
- **What a row means:** One row for each store or competitor location in the United States (brand, store group, format, county, latitude and longitude, map point), cleaned and de-duplicated from OpenStreetMap.
- **Declared grain:** store_id. This is not a uniqueness test.
- **Partition / cluster:** — / feature_location.
- **Coverage:** 2007-10-20 to 2021-11-08, daily (distinct values of `openstreetmap_timestamp`). Gaps: days with no row: 524 gap(s): 2007-10-21 to 2008-03-13 missing; 2008-03-15 to 2008-04-22 missing; 2008-04-24 to 2008-05-27 missing; 2008-05-29 to 2008-06-24 missing; 2008-06-26 to 2008-09-13 missing; 2008-09-15 to 2008-09-26 missing; 2008-09-28 to 2008-11-01 missing; 2008-11-03 to 2008-11-25 missing; plus 516 more gaps (this is an event date in a small table, so a day with no row is normal, not missing data).
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 57,783 rows, 12.3 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/geo_store_points/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2007-10-20 (column `openstreetmap_timestamp`) |
| Last date | 2021-11-08 |
| Cadence | daily (distinct values of `openstreetmap_timestamp`) |
| Gaps | days with no row: 524 gap(s): 2007-10-21 to 2008-03-13 missing; 2008-03-15 to 2008-04-22 missing; 2008-04-24 to 2008-05-27 missing; 2008-05-29 to 2008-06-24 missing; 2008-06-26 to 2008-09-13 missing; 2008-09-15 to 2008-09-26 missing; 2008-09-28 to 2008-11-01 missing; 2008-11-03 to 2008-11-25 missing; plus 516 more gaps (this is an event date in a small table, so a day with no row is normal, not missing data) |
| Size of the date range | 3704 distinct dates; about 57,800 rows; NULL dates in 0 rows |
| Other date columns | none |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | aggregate query job d644883b-b1f4-4624-80ca-5981fa5ad608 |

## Lineage

BigQuery description: "bigquery-public-data.geo_openstreetmap.planet_features via wmt-rev-cdi-prod.persona_labeling_scratch.cce_geo_osm_us_shops_v1 (OSM ODbL, (c) OpenStreetMap contributors); sql=geo_store_points.sql; as_of=2026-08-31; slice_max_bucket=99; built=2026-12-03T06:07:57Z"

- Upstream: [wmt-rev-cdi-prod.persona_labeling_scratch.cce_geo_store_points_v1](cce_geo_store_points_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `store_id` | STRING | Store id | not profiled | not profiled | — | nullable |
| `brand` | STRING | Brand | not profiled | not profiled | — | nullable |
| `store_group` | STRING | Store group | not profiled | not profiled | — | nullable |
| `brand_family` | STRING | Brand family | not profiled | not profiled | — | nullable |
| `is_walmart_owned_store` | BOOL | Whether the mapped store is classified as a Walmart location or a Sam’s Club. | not profiled | not profiled | — | nullable |
| `walmart_format_source` | STRING | Walmart format source | not profiled | not profiled | — | nullable |
| `name` | STRING | Name | not profiled | not profiled | — | nullable |
| `brand_tag` | STRING | Brand tag | not profiled | not profiled | — | nullable |
| `brand_wikidata` | STRING | Brand wikidata | not profiled | not profiled | — | nullable |
| `shop` | STRING | Shop | not profiled | not profiled | — | nullable |
| `amenity` | STRING | Amenity | not profiled | not profiled | — | nullable |
| `openstreetmap_layer` | STRING | The OpenStreetMap layer associated with this feature. | not profiled | not profiled | — | nullable |
| `openstreetmap_feature_id` | INT64 | The identifier assigned to this feature in OpenStreetMap. | not profiled | not profiled | — | nullable |
| `openstreetmap_way_id` | INT64 | The identifier of the OpenStreetMap way associated with this point. | not profiled | not profiled | — | nullable |
| `openstreetmap_timestamp` | TIMESTAMP | The timestamp recorded for this OpenStreetMap feature. | not profiled | not profiled | — | nullable |
| `openstreetmap_feature_count` | INT64 | This is the count of OpenStreetMap features represented in the source data. | not profiled | not profiled | — | nullable |
| `store_deduplication_distance_meters` | INT64 | The distance threshold in meters used to group nearby map features into one store. | not profiled | not profiled | — | nullable |
| `area_square_meters` | FLOAT64 | This records the area of the mapped feature in square meters. | not profiled | not profiled | — | nullable |
| `county_fips` | STRING | County fips | not profiled | not profiled | — | nullable |
| `state_fips` | STRING | State fips | not profiled | not profiled | — | nullable |
| `postal_code` | STRING | The postal code for the mapped store or place address. | not profiled | not profiled | — | nullable |
| `feature_location` | GEOGRAPHY | Stores the geographic location of the mapped OpenStreetMap feature. | not profiled | not profiled | — | nullable, cluster column 1 |
| `longitude` | FLOAT64 | This gives the east-west geographic coordinate of the location or ZCTA. | not profiled | not profiled | — | nullable |
| `latitude` | FLOAT64 | This gives the north-south coordinate of the location in decimal degrees. | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false): a copy-only table; the runner never writes it and the migrated v1 table is not replaced.
- A late-2021 picture. Closures after that are still listed and later openings are missing.
- Brand and group come from regular-expression rules on names and tags. A few same-brand pairs within 250 m remain (CVS 25, Walgreens 34, unbranded supermarkets 449).
- The staging table `cce_geo_osm_us_shops_v1` is not in this plan, so the build chain has a gap.
- The old scratch table was loaded with an explicit expiry of 2027-05-31 00:00 UTC. Whether the migrated copy in campaign_raw kept it was not checked here (no table metadata was read). Project rules say none of our tables expires; check the copy's expiry before relying on it.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `store_id` | syn_store_id_1 | syn_store_id_2 | syn_store_id_3 |
| `brand` | syn_brand_1 | syn_brand_2 | syn_brand_3 |
| `store_group` | syn_store_group_1 | syn_store_group_2 | syn_store_group_3 |
| `brand_family` | syn_brand_family_1 | syn_brand_family_2 | syn_brand_family_3 |
| `is_walmart_owned_store` | true | false | false |
| `walmart_format_source` | syn_walmart_form_1 | syn_walmart_form_2 | syn_walmart_form_3 |
| `name` | syn_name_1 | syn_name_2 | syn_name_3 |
| `brand_tag` | syn_brand_tag_1 | syn_brand_tag_2 | syn_brand_tag_3 |
| `brand_wikidata` | syn_brand_wikida_1 | syn_brand_wikida_2 | syn_brand_wikida_3 |
| `shop` | syn_shop_1 | syn_shop_2 | syn_shop_3 |
| `amenity` | syn_amenity_1 | syn_amenity_2 | syn_amenity_3 |
| `openstreetmap_layer` | syn_openstreetma_1 | syn_openstreetma_2 | syn_openstreetma_3 |
| `openstreetmap_feature_id` | 1 | 3 | 0 |
| `openstreetmap_way_id` | 1 | 3 | 0 |
| `openstreetmap_timestamp` | 2021-11-08 10:10:00 | 2021-10-30 10:11:00 | 2021-09-29 10:12:00 |
| `openstreetmap_feature_count` | 1 | 3 | 0 |
| `store_deduplication_distance_meters` | 1 | 3 | 0 |
| `area_square_meters` | 12.48 | 3.97 | 0.0 |
| `county_fips` | syn_county_fips_1 | syn_county_fips_2 | syn_county_fips_3 |
| `state_fips` | syn_state_fips_1 | syn_state_fips_2 | syn_state_fips_3 |
| `postal_code` | syn_postal_code_1 | syn_postal_code_2 | syn_postal_code_3 |
| `feature_location` | syn_feature_loca_1 | syn_feature_loca_2 | syn_feature_loca_3 |
| `longitude` | 12.48 | 3.97 | 0.0 |
| `latitude` | 12.48 | 3.97 | 0.0 |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
