# wmt-rev-cdi-prod.campaign_features_level_2.campaign_text_customer_features_v3

- **Logical names:** `campaign_text_customer_features@3`
- **Layer/status:** features.level_2 / migrated_copy_only; BigQuery: **CLONE**.
- **What a row means:** The text of the campaigns a customer was sent, as 32 numbers: the average of the campaigns' text vectors, weighted by how many sends of each campaign the customer got.
- **Declared grain:** customer_id. This is not a uniqueness test.
- **Partition / cluster:** — / customer_bucket, customer_id.
- **Coverage:** 2026-05-15 to 2026-05-15, one date only (distinct values of `window_end`). Gaps: not applicable (one date).
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 2,434,218 rows, 724.3 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/features/level_2/campaign_text_customer_features_v3/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2026-05-15 (column `window_end`) |
| Last date | 2026-05-15 |
| Cadence | one date only (distinct values of `window_end`) |
| Gaps | not applicable (one date) |
| Size of the date range | 1 distinct dates; about 696,900 rows in buckets 0-9; NULL dates in 0 rows |
| Other date columns | `window_start` runs 2025-12-01 to 2025-12-01 |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | aggregate query job 3981daad-87ac-4f80-9f18-ae86a099eff4, buckets 0-9 only |

## Lineage

BigQuery description: "F.camp_text_cust.v3: 6-month window (2025-12-01..2026-05-15), health-free: send-weighted mean of V.text.v1 campaign vectors (PCA32) per customer from message-level sends, health-held campaigns dropped in weights and vectors, build_camp_text_cust_v3.sql"

- Upstream: [wmt-rev-cdi-prod.persona_labeling_scratch.cce_camp_text_cust_v3](cce_camp_text_cust_v3.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 2 |
| `customer_bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable, cluster column 1 |
| `campaign_text_vector_component_00` | FLOAT64 | Component 0 of the customer’s average campaign text vector, weighted by non-health campaign sends from December 1, 2025 through May 15, 2026. | not profiled | not profiled | — | nullable |
| `campaign_text_vector_component_01` | FLOAT64 | Component 1 of the customer’s average campaign text vector, weighted by non-health campaign sends from December 1, 2025 through May 15, 2026. | not profiled | not profiled | — | nullable |
| `campaign_text_vector_component_02` | FLOAT64 | Component 2 of the customer’s average campaign text vector, weighted by non-health campaign sends from December 1, 2025 through May 15, 2026. | not profiled | not profiled | — | nullable |
| `campaign_text_vector_component_03` | FLOAT64 | Component 3 of the customer’s average campaign text vector, weighted by non-health campaign sends from December 1, 2025 through May 15, 2026. | not profiled | not profiled | — | nullable |
| `campaign_text_vector_component_04` | FLOAT64 | Component 4 of the customer’s average campaign text vector, weighted by non-health campaign sends from December 1, 2025 through May 15, 2026. | not profiled | not profiled | — | nullable |
| `campaign_text_vector_component_05` | FLOAT64 | Component 5 of the customer’s average campaign text vector, weighted by non-health campaign sends from December 1, 2025 through May 15, 2026. | not profiled | not profiled | — | nullable |
| `campaign_text_vector_component_06` | FLOAT64 | Component 6 of the customer’s average campaign text vector, weighted by non-health campaign sends from December 1, 2025 through May 15, 2026. | not profiled | not profiled | — | nullable |
| `campaign_text_vector_component_07` | FLOAT64 | The send-weighted mean value of campaign-text vector component 7 for the customer across message sends in the six-month window. | not profiled | not profiled | — | nullable |
| `campaign_text_vector_component_08` | FLOAT64 | The send-weighted mean value of campaign-text vector component 8 for the customer across message sends in the six-month window. | not profiled | not profiled | — | nullable |
| `campaign_text_vector_component_09` | FLOAT64 | The send-weighted mean value of campaign-text vector component 9 for the customer across message sends in the six-month window. | not profiled | not profiled | — | nullable |
| `campaign_text_vector_component_10` | FLOAT64 | The send-weighted mean value of campaign-text vector component 10 for the customer across message sends in the six-month window. | not profiled | not profiled | — | nullable |
| `campaign_text_vector_component_11` | FLOAT64 | The send-weighted mean value of campaign-text vector component 11 for the customer across message sends in the six-month window. | not profiled | not profiled | — | nullable |
| `campaign_text_vector_component_12` | FLOAT64 | The send-weighted mean value of campaign-text vector component 12 for the customer across message sends in the six-month window. | not profiled | not profiled | — | nullable |
| `campaign_text_vector_component_13` | FLOAT64 | The send-weighted mean value of campaign-text vector component 13 for the customer across message sends in the six-month window. | not profiled | not profiled | — | nullable |
| `campaign_text_vector_component_14` | FLOAT64 | The send-weighted mean value of campaign-text vector component 14 for the customer across message sends in the six-month window. | not profiled | not profiled | — | nullable |
| `campaign_text_vector_component_15` | FLOAT64 | The send-weighted mean value of campaign-text vector component 15 for the customer across message sends in the six-month window. | not profiled | not profiled | — | nullable |
| `campaign_text_vector_component_16` | FLOAT64 | The send-weighted mean value of campaign-text vector component 16 for the customer across message sends in the six-month window. | not profiled | not profiled | — | nullable |
| `campaign_text_vector_component_17` | FLOAT64 | The send-weighted mean value of campaign-text vector component 17 for the customer across message sends in the six-month window. | not profiled | not profiled | — | nullable |
| `campaign_text_vector_component_18` | FLOAT64 | The send-weighted mean value of campaign-text vector component 18 for the customer across message sends in the six-month window. | not profiled | not profiled | — | nullable |
| `campaign_text_vector_component_19` | FLOAT64 | The send-weighted mean value of campaign-text vector component 19 for the customer across message sends in the six-month window. | not profiled | not profiled | — | nullable |
| `campaign_text_vector_component_20` | FLOAT64 | The send-weighted mean value of campaign-text vector component 20 for the customer across message sends in the six-month window. | not profiled | not profiled | — | nullable |
| `campaign_text_vector_component_21` | FLOAT64 | The send-weighted mean value of campaign-text vector component 21 for the customer across message sends in the six-month window. | not profiled | not profiled | — | nullable |
| `campaign_text_vector_component_22` | FLOAT64 | The send-weighted mean value of campaign-text vector component 22 for the customer across message sends in the six-month window. | not profiled | not profiled | — | nullable |
| `campaign_text_vector_component_23` | FLOAT64 | The send-weighted mean value of campaign-text vector component 23 for the customer across message sends in the six-month window. | not profiled | not profiled | — | nullable |
| `campaign_text_vector_component_24` | FLOAT64 | The send-weighted mean value of campaign-text vector component 24 for the customer across message sends in the six-month window. | not profiled | not profiled | — | nullable |
| `campaign_text_vector_component_25` | FLOAT64 | The send-weighted mean value of campaign-text vector component 25 for the customer across message sends in the six-month window. | not profiled | not profiled | — | nullable |
| `campaign_text_vector_component_26` | FLOAT64 | The send-weighted mean value of campaign-text vector component 26 for the customer across message sends in the six-month window. | not profiled | not profiled | — | nullable |
| `campaign_text_vector_component_27` | FLOAT64 | This is the customer’s send-weighted mean for component 27 of campaign text vectors during the table’s six-month window. | not profiled | not profiled | — | nullable |
| `campaign_text_vector_component_28` | FLOAT64 | This is the customer’s send-weighted mean for component 28 of campaign text vectors during the table’s six-month window. | not profiled | not profiled | — | nullable |
| `campaign_text_vector_component_29` | FLOAT64 | This is the customer’s send-weighted mean for component 29 of campaign text vectors during the table’s six-month window. | not profiled | not profiled | — | nullable |
| `campaign_text_vector_component_30` | FLOAT64 | This is the customer’s send-weighted mean for component 30 of campaign text vectors during the table’s six-month window. | not profiled | not profiled | — | nullable |
| `campaign_text_vector_component_31` | FLOAT64 | This is the customer’s send-weighted mean for component 31 of campaign text vectors during the table’s six-month window. | not profiled | not profiled | — | nullable |
| `campaign_send_count_with_text_vectors` | INT64 | The number of sends to the customer from December 1, 2025 through May 15, 2026 that matched a campaign text vector and were not from health campaigns. | not profiled | not profiled | — | nullable |
| `typed_share` | FLOAT64 | Typed share | not profiled | not profiled | — | nullable |
| `flag_known` | INT64 | Flag known | not profiled | not profiled | — | nullable |
| `window_end` | DATE | Window end | not profiled | not profiled | — | nullable |
| `window_start` | DATE | Window start | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated table is not replaced.
- The old table holds customers of buckets 10-14. Buckets 10-19 are locked test samples that nobody may read. Read only buckets 0-9 or 20-39. Use `-- buckets: 0-9` with `customer_bucket BETWEEN 0 AND 9`, or `-- buckets: 20-99` with `customer_bucket BETWEEN 20 AND 39`. Leave locked buckets out of any new version.
- The old table sits in the scratch dataset and was made with a table expiry of 2027-05-31 (see the old builder). Check that the migrated copy has no expiry; project rules say none of our tables expires.
- The campaign text vectors were made once, on all campaigns, with a text model and a reduction fitted on all of them; the fit date is not recorded. A vector for a campaign sent in 2025-12 carries information from campaigns sent later. Treat the table as known only from the vector table's date, which is unknown.
- `typed_share` is meant as covered non-health sends over all non-health sends, but its denominator is built only from messages that appear in the category table, so sends of messages missing from that table are in neither part.
- `campaign_send_count_with_text_vectors` sums send rows (a send can have more than one row), not distinct sends.
- Push sends are in the table too (`eml` and `push` are read).
- The window ends 2026-05-15 although the cut is 2026-08-31: 108 days of sends are missing.
- Its main source is a scratch table that has no new name and no folder in the pipeline.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `customer_bucket` | 3 | 7 | 0 |
| `campaign_text_vector_component_00` | 12.48 | 3.97 | 0.0 |
| `campaign_text_vector_component_01` | 12.48 | 3.97 | 0.0 |
| `campaign_text_vector_component_02` | 12.48 | 3.97 | 0.0 |
| `campaign_text_vector_component_03` | 12.48 | 3.97 | 0.0 |
| `campaign_text_vector_component_04` | 12.48 | 3.97 | 0.0 |
| `campaign_text_vector_component_05` | 12.48 | 3.97 | 0.0 |
| `campaign_text_vector_component_06` | 12.48 | 3.97 | 0.0 |
| `campaign_text_vector_component_07` | 12.48 | 3.97 | 0.0 |
| `campaign_text_vector_component_08` | 12.48 | 3.97 | 0.0 |
| `campaign_text_vector_component_09` | 12.48 | 3.97 | 0.0 |
| `campaign_text_vector_component_10` | 12.48 | 3.97 | 0.0 |
| `campaign_text_vector_component_11` | 12.48 | 3.97 | 0.0 |
| `campaign_text_vector_component_12` | 12.48 | 3.97 | 0.0 |
| `campaign_text_vector_component_13` | 12.48 | 3.97 | 0.0 |
| `campaign_text_vector_component_14` | 12.48 | 3.97 | 0.0 |
| `campaign_text_vector_component_15` | 12.48 | 3.97 | 0.0 |
| `campaign_text_vector_component_16` | 12.48 | 3.97 | 0.0 |
| `campaign_text_vector_component_17` | 12.48 | 3.97 | 0.0 |
| `campaign_text_vector_component_18` | 12.48 | 3.97 | 0.0 |
| `campaign_text_vector_component_19` | 12.48 | 3.97 | 0.0 |
| `campaign_text_vector_component_20` | 12.48 | 3.97 | 0.0 |
| `campaign_text_vector_component_21` | 12.48 | 3.97 | 0.0 |
| `campaign_text_vector_component_22` | 12.48 | 3.97 | 0.0 |
| `campaign_text_vector_component_23` | 12.48 | 3.97 | 0.0 |
| `campaign_text_vector_component_24` | 12.48 | 3.97 | 0.0 |
| `campaign_text_vector_component_25` | 12.48 | 3.97 | 0.0 |
| `campaign_text_vector_component_26` | 12.48 | 3.97 | 0.0 |
| `campaign_text_vector_component_27` | 12.48 | 3.97 | 0.0 |
| `campaign_text_vector_component_28` | 12.48 | 3.97 | 0.0 |
| `campaign_text_vector_component_29` | 12.48 | 3.97 | 0.0 |
| `campaign_text_vector_component_30` | 12.48 | 3.97 | 0.0 |
| `campaign_text_vector_component_31` | 12.48 | 3.97 | 0.0 |
| `campaign_send_count_with_text_vectors` | 1 | 3 | 0 |
| `typed_share` | 12.48 | 3.97 | 0.0 |
| `flag_known` | 1 | 3 | 0 |
| `window_end` | 2026-05-15 | 2026-05-15 | 2026-05-15 |
| `window_start` | 2026-05-15 | 2026-05-15 | 2026-05-15 |

## Evidence

- TABLES: `f25fdd9c-3b3e-4055-b627-64772fd82835` (dataset metadata query).
- COLUMNS: `b8ce7dd1-4de6-418b-ba8f-eaafc96ba518` (dataset metadata query).
- COLUMN_FIELD_PATHS: `282a95a4-7d4f-4a9c-bbc8-2c763a21b491` (dataset metadata query).
- TABLE_OPTIONS: `851501d4-2bb7-4a37-9b83-bfa45ce54045` (dataset metadata query).
- PARTITIONS: `cf7ff785-fdee-4fba-b2f2-4a8003399f3c` (dataset metadata query).
- VIEWS: `50bc1010-bb2f-4cb5-b58f-12dace6e5651` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
