# wmt-rev-cdi-prod.campaign_features_level_2.customer_data_store_store_v2

- **Logical names:** `customer_data_store_store@2`
- **Layer/status:** features.level_2 / slice_versioned; BigQuery: **BASE TABLE**.
- **What a row means:** For each customer and as-of date D: the share of the customer's store trip days that went to their main store over the 365 days before D (D-365 to D-1), and a few more store columns that are always empty (see below).
- **Declared grain:** customer_id, as_of_date. This is not a uniqueness test.
- **Partition / cluster:** cut_date / customer_bucket, customer_id.
- **Coverage:** 2026-05-31 to 2026-08-31, irregular snapshots (2 dates, median 92 days apart) (partition IDs). Gaps: all dates: 2026-05-31, 2026-08-31.
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** 3,683,187 rows, 1009.3 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/features/level_2/customer_data_store_store_v2/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2026-05-31 (column `cut_date`) |
| Last date | 2026-08-31 |
| Cadence | irregular snapshots (2 dates, median 92 days apart) (partition IDs) |
| Gaps | all dates: 2026-05-31, 2026-08-31 |
| Size of the date range | 2 partitions |
| Other date columns | none |
| Known lag | 1 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | input `raw.store_order_lines_health_free@1` known from 2026-08-31 |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 5d87fdeb-8577-4f1a-afde-dc23a7849832) |

## Lineage

BigQuery description: "plan v3 task 2.3.2 store component v2; buckets 0-9; cut 2026-05-31; survey, competitor, remodel and moved-ZIP columns NULL by rule (ANSWER_2_3_round2 S1/S5/S6); traceable share from the 2026-07-30 store dimensions table at 08-31 only; do not read v1"

- Spec input `raw.store_order_lines_health_free@1`. Lookback 365 days; known_from 2026-08-31.

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `average_product_availability_rating` | FLOAT64 | This records the average rating for product availability associated with the customer’s store data. | not profiled | not profiled | — | nullable |
| `customer_bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable, cluster column 1 |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 2 |
| `has_zip_change_last_1y` | INT64 | Whether the customer's ZIP code changed during the preceding year. | not profiled | not profiled | — | nullable |
| `has_main_store` | BOOL | Has main store | not profiled | not profiled | — | nullable |
| `preferred_store_traceable_share` | FLOAT64 | This is the share of a customer’s preferred-store activity that can be traced in the store data. | not profiled | not profiled | — | nullable |
| `preferred_store_traceable_share_null_reason` | STRING | This gives the reason a customer’s preferred-store traceable share is missing. | not profiled | not profiled | — | nullable |
| `competitor_store_data_null_reason` | STRING | This explains why competitor-store information is missing for the customer’s store-related features. | not profiled | not profiled | — | nullable |
| `store_competitor_openings_within_5_miles_count_last_12m` | INT64 | Number of competitor stores opened within five miles of the main store in the preceding 12 months; left empty when unavailable. | not profiled | not profiled | — | nullable |
| `store_competitor_openings_within_5_miles_count_last_6m` | INT64 | Number of competitor stores opened within five miles of the main store in the preceding 6 months; left empty when unavailable. | not profiled | not profiled | — | nullable |
| `store_customer_experience_days_since_last_week` | INT64 | This records how many days have passed since the latest available weekly store customer-experience data. | not profiled | not profiled | — | nullable |
| `store_days_since_competitor_open_within_5_miles` | INT64 | This records the number of days since a competitor opened within 5 miles of the store. | not profiled | not profiled | — | nullable |
| `store_days_since_remodel_start` | INT64 | Store days since remodel start | not profiled | not profiled | — | nullable |
| `store_instock_delta` | FLOAT64 | Store instock delta | not profiled | not profiled | — | nullable |
| `store_main_location_trip_share_last_12m` | FLOAT64 | Share of the customer's store trips made to their main store over 12 months. | not profiled | not profiled | — | nullable |
| `store_net_promoter_score_last_12w` | FLOAT64 | This measures the store's net promoter score over the prior 12 weeks. | not profiled | not profiled | — | nullable |
| `store_net_promoter_score_change_12w_vs_52w` | FLOAT64 | Difference between the store's 12-week and 52-week net promoter scores; left empty when unavailable. | not profiled | not profiled | — | nullable |
| `store_net_promoter_score_last_52w` | FLOAT64 | This measures the store's net promoter score over the prior 52 weeks. | not profiled | not profiled | — | nullable |
| `store_net_promoter_score_response_count_last_12w` | INT64 | This counts the responses used to calculate the store's net promoter score over the prior 12 weeks. | not profiled | not profiled | — | nullable |
| `store_remodel_completion_count_last_6m` | INT64 | Number of store remodels completed in the preceding six months; left empty when unavailable. | not profiled | not profiled | — | nullable |
| `store_remodel_null_reason` | STRING | Store remodel null reason | not profiled | not profiled | — | nullable |
| `store_remodels_open_as_of_cutoff_count` | INT64 | This counts remodels at the store that were open as of the data cutoff. | not profiled | not profiled | — | nullable |
| `store_remodel_start_count_last_6m` | INT64 | Number of store remodels started in the preceding six months; left empty when unavailable. | not profiled | not profiled | — | nullable |
| `store_survey_null_reason` | STRING | Store survey null reason | not profiled | not profiled | — | nullable |
| `cut_date` | DATE | Cut date | not profiled | not profiled | — | nullable, partition column |

## Quirks and traps

- Switched off (enabled: false): the migrated table is not replaced, and the runner cannot yet run an input that carries both a lookback and a known_from date (tables/TODO.md).
- Same rule as the old build, except the traceable share (next line), but no parity record and no comparison with the migrated table yet. The old table was built from the scratch view of store lines; this reads the raw table, a slice of that view (buckets 0-9).
- `preferred_store_traceable_share` is NULL on every row. The old table fills it for the 2026-08-31 cut from `cds_core.BIS_cbb_id_fy27_q1_store_dimensions` (created 2026-07-30), which has no raw folder and so is not an input here. The reason column for that NULL has new text at both cuts (`store dimensions table is not an input of this build`); the old 05-31 cut wrote `S3: only source written 2026-07-30, after the 05-31 cut`. A known difference for parity.
- The survey, competitor, remodel and moved-ZIP columns are typed NULL with their old reason text, as in the old table: those sources were loaded after both cuts.
- The lines input is limited to the customer universe made at the 2026-08-31 cut for every date (`known_from: 2026-08-31`). With the 365-day lookback the runner refuses every as-of date before 2027-08-31.
- The old table holds the two cuts 2026-05-31 and 2026-08-31, which are the as-of dates 2026-06-01 and 2026-09-01. One build computes every as-of date in the range.
- The reason text of the traceable share differs from the old text (the old 2026-08-31 text said "main store not in store dimensions or zero gmv").

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `average_product_availability_rating` | 12.48 | 3.97 | 0.0 |
| `customer_bucket` | 3 | 7 | 0 |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `has_zip_change_last_1y` | 1 | 3 | 0 |
| `has_main_store` | true | false | false |
| `preferred_store_traceable_share` | 12.48 | 3.97 | 0.0 |
| `preferred_store_traceable_share_null_reason` | syn_preferred_st_1 | syn_preferred_st_2 | syn_preferred_st_3 |
| `competitor_store_data_null_reason` | syn_competitor_s_1 | syn_competitor_s_2 | syn_competitor_s_3 |
| `store_competitor_openings_within_5_miles_count_last_12m` | 1 | 3 | 0 |
| `store_competitor_openings_within_5_miles_count_last_6m` | 1 | 3 | 0 |
| `store_customer_experience_days_since_last_week` | 1 | 3 | 0 |
| `store_days_since_competitor_open_within_5_miles` | 1 | 3 | 0 |
| `store_days_since_remodel_start` | 1 | 3 | 0 |
| `store_instock_delta` | 12.48 | 3.97 | 0.0 |
| `store_main_location_trip_share_last_12m` | 12.48 | 3.97 | 0.0 |
| `store_net_promoter_score_last_12w` | 12.48 | 3.97 | 0.0 |
| `store_net_promoter_score_change_12w_vs_52w` | 12.48 | 3.97 | 0.0 |
| `store_net_promoter_score_last_52w` | 12.48 | 3.97 | 0.0 |
| `store_net_promoter_score_response_count_last_12w` | 1 | 3 | 0 |
| `store_remodel_completion_count_last_6m` | 1 | 3 | 0 |
| `store_remodel_null_reason` | syn_store_remode_1 | syn_store_remode_2 | syn_store_remode_3 |
| `store_remodels_open_as_of_cutoff_count` | 1 | 3 | 0 |
| `store_remodel_start_count_last_6m` | 1 | 3 | 0 |
| `store_survey_null_reason` | syn_store_survey_1 | syn_store_survey_2 | syn_store_survey_3 |
| `cut_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |

## Evidence

- TABLES: `f25fdd9c-3b3e-4055-b627-64772fd82835` (dataset metadata query).
- COLUMNS: `b8ce7dd1-4de6-418b-ba8f-eaafc96ba518` (dataset metadata query).
- COLUMN_FIELD_PATHS: `282a95a4-7d4f-4a9c-bbc8-2c763a21b491` (dataset metadata query).
- TABLE_OPTIONS: `851501d4-2bb7-4a37-9b83-bfa45ce54045` (dataset metadata query).
- PARTITIONS: `cf7ff785-fdee-4fba-b2f2-4a8003399f3c` (dataset metadata query).
- VIEWS: `50bc1010-bb2f-4cb5-b58f-12dace6e5651` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
