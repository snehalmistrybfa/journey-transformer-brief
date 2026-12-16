# wmt-rev-cdi-prod.campaign_raw.geo_usda_ruca_zip_v1

- **Logical names:** `geo_usda_ruca_zip@1`
- **Layer/status:** raw / migrated_copy_only; BigQuery: **CLONE**.
- **What a row means:** USDA Rural-Urban Commuting Area code for each ZIP code (2020 codes): primary code 1-10, secondary code, and a four-way class (metropolitan, micropolitan, small town, rural).
- **Declared grain:** zip. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** no date column to no date column, static table, written once (see Created date). Gaps: not applicable.
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 41,146 rows, 2.9 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/geo_usda_ruca_zip/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | no date column (column `none`) |
| Last date | no date column |
| Cadence | static table, written once (see Created date) |
| Gaps | not applicable |
| Size of the date range | none |
| Other date columns | none |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | table metadata |

## Lineage

BigQuery description: "USDA ERS 2020 Rural-Urban Commuting Area (RUCA) codes, ZIP code file (released July 2025; ZIP list as of June 2024). ruca_class4 is derived: 1-3 metropolitan, 4-6 micropolitan, 7-9 small_town, 10 rural. Source: https://www.ers.usda.gov/media/5444/2020-rural-urban-commuting-area-codes-zip-codes.csv (page https://www.ers.usda.gov/data-products/rural-urban-commuting-area-codes). Downloaded 2026-12-02. Licence: U.S. Government work, public domain; ERS recommended citation: USDA ERS, 2020 Rural-Urban Commuting Area Codes, July 2025."

- Upstream: [wmt-rev-cdi-prod.persona_labeling_scratch.cce_geo_usda_ruca_zip_v1](cce_geo_usda_ruca_zip_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `zip` | STRING | Zip | not profiled | not profiled | — | nullable |
| `state_abbreviation` | STRING | This holds the two-letter abbreviation for the state associated with the ZIP code. | not profiled | not profiled | — | nullable |
| `zip_type` | STRING | Zip type | not profiled | not profiled | — | nullable |
| `post_office_name` | STRING | The name of the post office associated with the ZIP code in the USDA commuting area file. | not profiled | not profiled | — | nullable |
| `rural_urban_commuting_area_primary_code` | INT64 | This holds the primary USDA Rural-Urban Commuting Area code for the ZIP code. | not profiled | not profiled | — | nullable |
| `rural_urban_commuting_area_secondary_code` | STRING | This holds the secondary USDA Rural-Urban Commuting Area code for the ZIP code. | not profiled | not profiled | — | nullable |
| `rural_urban_commuting_area_classification` | STRING | This gives the ZIP code's derived four-level classification as metropolitan, micropolitan, small town, or rural. | not profiled | not profiled | — | nullable |
| `rural_urban_commuting_area_year` | INT64 | This is the year associated with the ZIP code's Rural-Urban Commuting Area data. | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false): a copy-only table; the runner never writes it and the migrated v1 table is not replaced.
- The best table to join on the customer's ZIP directly: it covers PO-box ZIPs that have no ZCTA.
- 2020 codes are not comparable with 2010 codes.
- The old scratch table was loaded with an explicit expiry of 2027-05-31 00:00 UTC. Whether the migrated copy in campaign_raw kept it was not checked here (no table metadata was read). Project rules say none of our tables expires; check the copy's expiry before relying on it.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `zip` | syn_zip_1 | syn_zip_2 | syn_zip_3 |
| `state_abbreviation` | syn_state_abbrev_1 | syn_state_abbrev_2 | syn_state_abbrev_3 |
| `zip_type` | syn_zip_type_1 | syn_zip_type_2 | syn_zip_type_3 |
| `post_office_name` | syn_post_office__1 | syn_post_office__2 | syn_post_office__3 |
| `rural_urban_commuting_area_primary_code` | 1 | 3 | 0 |
| `rural_urban_commuting_area_secondary_code` | syn_rural_urban__1 | syn_rural_urban__2 | syn_rural_urban__3 |
| `rural_urban_commuting_area_classification` | syn_rural_urban__1 | syn_rural_urban__2 | syn_rural_urban__3 |
| `rural_urban_commuting_area_year` | 1 | 3 | 0 |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
