# wmt-rev-cdi-prod.persona_labeling_scratch.cce_f37_demog_v1

- **Logical names:** `legacy.cce_f37_demog_v1`
- **Layer/status:** — / —; BigQuery: **BASE TABLE**.
- **What a row means:** "F37b customer demographics (modelled) from snapshot 2025-01-31 (19 months before as_of 2026-08-31); buckets 0-14 and 20-69; has_demog FALSE = own group; gender / marital sensitive (tagged in cce_f37_demog_columns_v1); GP"
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / bucket, cust_uniq_id.
- **Coverage:** 2025-01-31 to 2025-01-31, one date only (distinct values of `src_snapshot_dt`). Gaps: not applicable (one date).
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 13,341,849 rows, 2.8 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2025-01-31 (column `src_snapshot_dt`) |
| Last date | 2025-01-31 |
| Cadence | one date only (distinct values of `src_snapshot_dt`) |
| Gaps | not applicable (one date) |
| Size of the date range | 1 distinct dates; about 2,053,600 rows in buckets 0-9; NULL dates in 0 rows |
| Other date columns | `as_of` runs 2026-08-31 to 2026-08-31 |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-12-07 |
| Last changed in BigQuery | 2026-12-12 |
| Evidence | aggregate query job 161d680d-c6d2-4011-bb19-0f1887402180, buckets 0-9 only |

## Lineage

BigQuery description: "F37b customer demographics (modelled) from snapshot 2025-01-31 (19 months before as_of 2026-08-31); buckets 0-14 and 20-69; has_demog FALSE = own group; gender / marital sensitive (tagged in cce_f37_demog_columns_v1); GP"

- Downstream: [wmt-rev-cdi-prod.campaign_features_level_1.customer_demographics_v1](customer_demographics_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `cust_uniq_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 2 |
| `bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable, cluster column 1 |
| `sample` | STRING | Sample | not profiled | not profiled | — | nullable |
| `in_source` | BOOL | In source | not profiled | not profiled | — | nullable |
| `has_demog` | BOOL | This indicates whether modeled demographic information is available for the customer. | not profiled | not profiled | — | nullable |
| `demog_status` | STRING | The status of the modeled demographic information for the customer record. | not profiled | not profiled | — | nullable |
| `demog_group` | STRING | The modeled demographic group assigned to the customer record. | not profiled | not profiled | — | nullable |
| `age_asof` | FLOAT64 | Age as of | not profiled | not profiled | — | nullable |
| `age_band` | STRING | Age band | not profiled | not profiled | — | nullable |
| `generation` | STRING | Generation | not profiled | not profiled | — | nullable |
| `gender` | STRING | Gender | not profiled | not profiled | — | nullable |
| `marital` | STRING | Marital | not profiled | not profiled | — | nullable |
| `education` | STRING | Education | not profiled | not profiled | — | nullable |
| `income_desc` | STRING | Income description | not profiled | not profiled | — | nullable |
| `income_group` | STRING | Income group | not profiled | not profiled | — | nullable |
| `income_amt_k` | INT64 | This is the modeled income amount for the customer, expressed in thousands of dollars. | not profiled | not profiled | — | nullable |
| `income_top_coded` | BOOL | Income top coded | not profiled | not profiled | — | nullable |
| `income_band` | STRING | Income band | not profiled | not profiled | — | nullable |
| `adults_lvl` | STRING | Adults level | not profiled | not profiled | — | nullable |
| `children_lvl` | STRING | Children level | not profiled | not profiled | — | nullable |
| `has_hh_composition` | BOOL | Has household composition | not profiled | not profiled | — | nullable |
| `n_src_rows` | INT64 | This is the count of source rows contributing to the modeled customer demographic record. | not profiled | not profiled | — | nullable |
| `src_snapshot_dt` | DATE | Source snapshot date | not profiled | not profiled | — | nullable |
| `src_tag` | STRING | Source tag | not profiled | not profiled | — | nullable |
| `as_of` | DATE | As of | not profiled | not profiled | — | nullable |
| `version` | STRING | Version | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `cust_uniq_id` | 1 | 3 | 0 |
| `bucket` | 3 | 7 | 0 |
| `sample` | syn_sample_1 | syn_sample_2 | syn_sample_3 |
| `in_source` | true | false | false |
| `has_demog` | true | false | false |
| `demog_status` | syn_demog_status_1 | syn_demog_status_2 | syn_demog_status_3 |
| `demog_group` | syn_demog_group_1 | syn_demog_group_2 | syn_demog_group_3 |
| `age_asof` | 12.48 | 3.97 | 0.0 |
| `age_band` | syn_age_band_1 | syn_age_band_2 | syn_age_band_3 |
| `generation` | syn_generation_1 | syn_generation_2 | syn_generation_3 |
| `gender` | syn_gender_1 | syn_gender_2 | syn_gender_3 |
| `marital` | syn_marital_1 | syn_marital_2 | syn_marital_3 |
| `education` | syn_education_1 | syn_education_2 | syn_education_3 |
| `income_desc` | syn_income_desc_1 | syn_income_desc_2 | syn_income_desc_3 |
| `income_group` | syn_income_group_1 | syn_income_group_2 | syn_income_group_3 |
| `income_amt_k` | 1 | 3 | 0 |
| `income_top_coded` | true | false | false |
| `income_band` | syn_income_band_1 | syn_income_band_2 | syn_income_band_3 |
| `adults_lvl` | syn_adults_lvl_1 | syn_adults_lvl_2 | syn_adults_lvl_3 |
| `children_lvl` | syn_children_lvl_1 | syn_children_lvl_2 | syn_children_lvl_3 |
| `has_hh_composition` | true | false | false |
| `n_src_rows` | 1 | 3 | 0 |
| `src_snapshot_dt` | 2025-01-31 | 2025-01-31 | 2025-01-31 |
| `src_tag` | syn_src_tag_1 | syn_src_tag_2 | syn_src_tag_3 |
| `as_of` | 2025-01-31 | 2025-01-31 | 2025-01-31 |
| `version` | syn_version_1 | syn_version_2 | syn_version_3 |

## Evidence

- TABLES: `53c20673-5f52-4102-be31-dfa9978fb3ab` (dataset metadata query).
- COLUMNS: `ab39b48f-ec9b-4ddc-934e-d32be7f163fc` (dataset metadata query).
- COLUMN_FIELD_PATHS: `b0f5b017-5b37-4dab-9cf8-35f60c13d479` (dataset metadata query).
- TABLE_OPTIONS: `ea3f37c6-3f9a-4ab3-92a5-3684662d06ce` (dataset metadata query).
- PARTITIONS: `2fcf07ef-538b-48b8-80e6-dd1c1485e50c` (dataset metadata query).
- VIEWS: `58bea679-7087-4bf1-97bb-b2b8f777ed73` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
