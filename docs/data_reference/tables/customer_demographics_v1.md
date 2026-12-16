# wmt-rev-cdi-prod.campaign_features_level_1.customer_demographics_v1

- **Logical names:** `customer_demographics@1`, `features.level_1.customer_demographics@1`
- **Layer/status:** features.level_1 / slice_versioned; BigQuery: **CLONE**.
- **What a row means:** One row for each customer: modelled demographics (age and age band, generation, gender, marital status, education, income, household size).
- **Declared grain:** customer_id. This is not a uniqueness test.
- **Partition / cluster:** — / customer_bucket, customer_id.
- **Coverage:** 2025-01-31 to 2025-01-31, one date only (distinct values of `source_snapshot_date`). Gaps: not applicable (one date).
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 13,341,849 rows, 2.8 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/features/level_1/customer_demographics/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2025-01-31 (column `source_snapshot_date`) |
| Last date | 2025-01-31 |
| Cadence | one date only (distinct values of `source_snapshot_date`) |
| Gaps | not applicable (one date) |
| Size of the date range | 1 distinct dates; about 2,053,600 rows in buckets 0-9; NULL dates in 0 rows |
| Other date columns | `as_of` runs 2026-08-31 to 2026-08-31 |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | input `legacy.cce_f37_demog_v1` known from 2026-08-31 |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | aggregate query job 9790eeca-2f4d-4b0e-87da-9fe1a33f5420, buckets 0-9 only |

## Lineage

BigQuery description: "F37b customer demographics (modelled) from snapshot 2025-01-31 (19 months before as_of 2026-08-31); buckets 0-14 and 20-69; has_demog FALSE = own group; gender / marital sensitive (tagged in cce_f37_demog_columns_v1); GP"

- Spec input `legacy.cce_f37_demog_v1`. Lookback 0 days; known_from 2026-08-31.
- Upstream: [wmt-rev-cdi-prod.persona_labeling_scratch.cce_f37_demog_v1](cce_f37_demog_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 2 |
| `customer_bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable, cluster column 1 |
| `sample` | STRING | Sample | not profiled | not profiled | — | nullable |
| `in_source` | BOOL | In source | not profiled | not profiled | — | nullable |
| `has_demographics` | BOOL | This indicates whether modeled demographic information is available for the customer. | not profiled | not profiled | — | nullable |
| `demographic_status` | STRING | The status of the modeled demographic information for the customer record. | not profiled | not profiled | — | nullable |
| `demographic_group` | STRING | The modeled demographic group assigned to the customer record. | not profiled | not profiled | — | nullable |
| `age_as_of` | FLOAT64 | Age as of | not profiled | not profiled | — | nullable |
| `age_band` | STRING | Age band | not profiled | not profiled | — | nullable |
| `generation` | STRING | Generation | not profiled | not profiled | — | nullable |
| `gender` | STRING | Gender | not profiled | not profiled | — | nullable |
| `marital` | STRING | Marital | not profiled | not profiled | — | nullable |
| `education` | STRING | Education | not profiled | not profiled | — | nullable |
| `income_description` | STRING | Income description | not profiled | not profiled | — | nullable |
| `income_group` | STRING | Income group | not profiled | not profiled | — | nullable |
| `income_amount_thousands` | INT64 | This is the modeled income amount for the customer, expressed in thousands of dollars. | not profiled | not profiled | — | nullable |
| `income_top_coded` | BOOL | Income top coded | not profiled | not profiled | — | nullable |
| `income_band` | STRING | Income band | not profiled | not profiled | — | nullable |
| `adults_level` | STRING | Adults level | not profiled | not profiled | — | nullable |
| `children_level` | STRING | Children level | not profiled | not profiled | — | nullable |
| `has_household_composition` | BOOL | Has household composition | not profiled | not profiled | — | nullable |
| `source_row_count` | INT64 | This is the count of source rows contributing to the modeled customer demographic record. | not profiled | not profiled | — | nullable |
| `source_snapshot_date` | DATE | Source snapshot date | not profiled | not profiled | — | nullable |
| `source_tag` | STRING | Source tag | not profiled | not profiled | — | nullable |
| `as_of` | DATE | As of | not profiled | not profiled | — | nullable |
| `version` | STRING | Version | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false): the runner does not know the old input table name yet (tables/TODO.md); the migrated v1 table is not replaced.
- Same rows and values as the old table for buckets 0-9; NOT a rebuild from sources. The old builder read the CDS demographics snapshot (project wmt-mnm-core-intel, dataset cds_core) and a customer list, both outside the pipeline. The old table keeps more buckets; only 0-9 is read here.
- The demographics are modelled and come from one snapshot dated 2025-01-31, 19 months before the as-of date. The table says so in `source_tag`. Age is the snapshot age plus 1.58 years, then cut into 10-year bands.
- Gender and marital status are marked sensitive in the column manifest. The old rule: use them only as a share with a count in label wording, never as a segment name.
- has_demographics FALSE (a customer with fewer than six of the six core fields) is its own group. It is never filled in.
- Income 999 (thousand dollars) is a top code, not a value: it has its own band (TOP_CODED) and no amount. Income 0 means no estimate.
- The old scratch table was created with an explicit expiry of 2027-05-31 00:00 UTC. Whether the migrated copy kept it was not checked (no table metadata was read). Project rules say none of our tables expires.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `customer_bucket` | 3 | 7 | 0 |
| `sample` | syn_sample_1 | syn_sample_2 | syn_sample_3 |
| `in_source` | true | false | false |
| `has_demographics` | true | false | false |
| `demographic_status` | syn_demographic__1 | syn_demographic__2 | syn_demographic__3 |
| `demographic_group` | syn_demographic__1 | syn_demographic__2 | syn_demographic__3 |
| `age_as_of` | 12.48 | 3.97 | 0.0 |
| `age_band` | syn_age_band_1 | syn_age_band_2 | syn_age_band_3 |
| `generation` | syn_generation_1 | syn_generation_2 | syn_generation_3 |
| `gender` | syn_gender_1 | syn_gender_2 | syn_gender_3 |
| `marital` | syn_marital_1 | syn_marital_2 | syn_marital_3 |
| `education` | syn_education_1 | syn_education_2 | syn_education_3 |
| `income_description` | syn_income_descr_1 | syn_income_descr_2 | syn_income_descr_3 |
| `income_group` | syn_income_group_1 | syn_income_group_2 | syn_income_group_3 |
| `income_amount_thousands` | 1 | 3 | 0 |
| `income_top_coded` | true | false | false |
| `income_band` | syn_income_band_1 | syn_income_band_2 | syn_income_band_3 |
| `adults_level` | syn_adults_level_1 | syn_adults_level_2 | syn_adults_level_3 |
| `children_level` | syn_children_lev_1 | syn_children_lev_2 | syn_children_lev_3 |
| `has_household_composition` | true | false | false |
| `source_row_count` | 1 | 3 | 0 |
| `source_snapshot_date` | 2025-01-31 | 2025-01-31 | 2025-01-31 |
| `source_tag` | syn_source_tag_1 | syn_source_tag_2 | syn_source_tag_3 |
| `as_of` | 2025-01-31 | 2025-01-31 | 2025-01-31 |
| `version` | syn_version_1 | syn_version_2 | syn_version_3 |

## Evidence

- TABLES: `4c9d50ad-e164-4cfb-842f-e001439ffab7` (dataset metadata query).
- COLUMNS: `3b09b2ef-a05f-43d7-ab5d-121ad657bf6f` (dataset metadata query).
- COLUMN_FIELD_PATHS: `7f93efb6-97db-4c65-9cad-bdc3ed80ee36` (dataset metadata query).
- TABLE_OPTIONS: `776804fe-79ec-42c8-95a4-8ac5c3a0f002` (dataset metadata query).
- PARTITIONS: `d9656a29-137a-4f55-a6ee-d3a45d05e13c` (dataset metadata query).
- VIEWS: `cb209182-63b2-4c23-bae2-b76d783fca57` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
