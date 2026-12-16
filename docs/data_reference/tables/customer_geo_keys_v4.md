# wmt-rev-cdi-prod.campaign_features_level_1.customer_geo_keys_v4

- **Logical names:** `customer_geo_keys@4`, `features.level_1.customer_geo_keys@4`
- **Layer/status:** features.level_1 / slice_versioned; BigQuery: **Not listed in current metadata**.
- **What a row means:** The columns of version 2 without the two preferred store columns: version 1's home ZIP columns plus a fallback for customers whose home ZIP is not a ZIP area.
- **Declared grain:** customer_id. This is not a uniqueness test.
- **Partition / cluster:** — / customer_bucket, customer_id (spec).
- **Coverage:** 2026-12-07 to 2026-12-07, planned window in spec.yaml; not built in BigQuery. Gaps: unknown (not built).
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** not in BigQuery yet (checked in `__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, 2026-12-16).
- **Spec:** `tables/features/level_1/customer_geo_keys_v4/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2026-12-07 (column `none`) |
| Last date | 2026-12-07 |
| Cadence | planned window in spec.yaml; not built in BigQuery |
| Gaps | unknown (not built) |
| Size of the date range | none |
| Other date columns | none |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | input `legacy.cce_geo_cust_keys_v2` known from 2026-08-31 |
| Created in BigQuery | not in BigQuery yet |
| Last changed in BigQuery | not in BigQuery yet |
| Evidence | spec.yaml window |

## Lineage

- Spec input `legacy.cce_geo_cust_keys_v2`. Lookback 0 days; known_from 2026-08-31.
- Upstream: [wmt-rev-cdi-prod.persona_labeling_scratch.cce_geo_cust_keys_v2](cce_geo_cust_keys_v2.md) (BANNED).

## Columns

Schema source: final SELECT of `tables/features/level_1/customer_geo_keys_v4/build.sql` (table not in BigQuery yet; types guessed from the same column name elsewhere, else from the name). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable |
| `customer_bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable |
| `zip_code_tabulation_area_5_id` | STRING | The five-digit identifier for the ZIP Code Tabulation Area. | not profiled | not profiled | — | nullable |
| `county_fips` | STRING | County fips | not profiled | not profiled | — | nullable |
| `state_fips` | STRING | State fips | not profiled | not profiled | — | nullable |
| `level` | STRING | Level | not profiled | not profiled | — | nullable |
| `zip_source` | STRING | Zip source | not profiled | not profiled | — | nullable |
| `zip_day_share` | FLOAT64 | Zip day share | not profiled | not profiled | — | nullable |
| `home_zip_window` | STRING | Home zip window | not profiled | not profiled | — | nullable |
| `as_of` | DATE | As of | not profiled | not profiled | — | nullable |
| `home_zip_first_3_digits` | STRING | First three digits of the customer's assigned home ZIP code. | not profiled | not profiled | — | nullable |
| `fallback_county_fips_code` | STRING | This is the county FIPS code used as a geographic fallback for the customer. | not profiled | not profiled | — | nullable |
| `fallback_state_fips_code` | STRING | This is the state FIPS code used as a geographic fallback for the customer. | not profiled | not profiled | — | nullable |
| `home_geography_match_level_2` | STRING | How the customer's home geography was matched: ZIP area, a county or state worked out from the ZIP prefix, or no match. | not profiled | not profiled | — | nullable |
| `has_geography` | BOOL | This indicates whether geographic information is available for the customer. | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false): no migrated v4 table and no old builder for v4 exist (the old v2 builder also writes the banned preferred store columns), and the runner does not know the old input table name yet (tables/TODO.md).
- Same rows and values as the old v2 table for buckets 0-9, except the two preferred store columns. This is a NEW version (4): there is no migrated v4 table and no old builder for it. It is NOT a rebuild from sources: the old builder read the old version 1 table and the Census ZIP-to-county table, and a home ZIP table outside the pipeline.
- The preferred store columns (the store number and its has-a-store flag) are left out on purpose. They come from a copy of an undated store table made in December 2026, and the leak guard bans them. So this table has two columns fewer than v2, which is why it is version 4 and not version 2 (a version is a fixed set of columns).
- The fallback fills a missing home ZIP area with the county or state that holds at least 80% (county) or 95% (state) of the land of the customer's ZIP3. It uses the home ZIP only; no other ZIP is substituted.
- has_geography is FALSE when the match level with fallback is none. The model must read that as no geography, never as average geography.
- The old scratch table was created with an explicit expiry of 2027-05-31 00:00 UTC. Whether the migrated copy kept it was not checked (no table metadata was read). Project rules say none of our tables expires.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `customer_bucket` | 3 | 7 | 0 |
| `zip_code_tabulation_area_5_id` | syn_zip_code_tab_1 | syn_zip_code_tab_2 | syn_zip_code_tab_3 |
| `county_fips` | syn_county_fips_1 | syn_county_fips_2 | syn_county_fips_3 |
| `state_fips` | syn_state_fips_1 | syn_state_fips_2 | syn_state_fips_3 |
| `level` | syn_level_1 | syn_level_2 | syn_level_3 |
| `zip_source` | syn_zip_source_1 | syn_zip_source_2 | syn_zip_source_3 |
| `zip_day_share` | 12.48 | 3.97 | 0.0 |
| `home_zip_window` | syn_home_zip_win_1 | syn_home_zip_win_2 | syn_home_zip_win_3 |
| `as_of` | 2026-12-07 | 2026-12-07 | 2026-12-07 |
| `home_zip_first_3_digits` | syn_home_zip_fir_1 | syn_home_zip_fir_2 | syn_home_zip_fir_3 |
| `fallback_county_fips_code` | syn_fallback_cou_1 | syn_fallback_cou_2 | syn_fallback_cou_3 |
| `fallback_state_fips_code` | syn_fallback_sta_1 | syn_fallback_sta_2 | syn_fallback_sta_3 |
| `home_geography_match_level_2` | syn_home_geograp_1 | syn_home_geograp_2 | syn_home_geograp_3 |
| `has_geography` | true | false | false |

## Evidence

- TABLES: `4c9d50ad-e164-4cfb-842f-e001439ffab7` (dataset metadata query).
- COLUMNS: `3b09b2ef-a05f-43d7-ab5d-121ad657bf6f` (dataset metadata query).
- COLUMN_FIELD_PATHS: `7f93efb6-97db-4c65-9cad-bdc3ed80ee36` (dataset metadata query).
- TABLE_OPTIONS: `776804fe-79ec-42c8-95a4-8ac5c3a0f002` (dataset metadata query).
- PARTITIONS: `d9656a29-137a-4f55-a6ee-d3a45d05e13c` (dataset metadata query).
- VIEWS: `cb209182-63b2-4c23-bae2-b76d783fca57` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
