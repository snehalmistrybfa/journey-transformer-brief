# wmt-rev-cdi-prod.persona_labeling_scratch.cce_camp_text_cust_v3

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2026-05-15 to 2026-05-15, one date only (distinct values of `window_end`). Gaps: not applicable (one date).
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 2,434,218 rows, 724.3 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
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
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-12-09 |
| Last changed in BigQuery | 2026-12-12 |
| Evidence | aggregate query job 39912ff4-6e1a-474e-8826-fc6859d3f6dd, buckets 0-9 only |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_features_level_2.campaign_text_customer_features_v3](campaign_text_customer_features_v3.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `cust_uniq_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 2 |
| `bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable, cluster column 1 |
| `ctx_00` | FLOAT64 | Component 0 of the customer’s average campaign text vector, weighted by non-health campaign sends from December 1, 2025 through May 15, 2026. | not profiled | not profiled | — | nullable |
| `ctx_01` | FLOAT64 | Component 1 of the customer’s average campaign text vector, weighted by non-health campaign sends from December 1, 2025 through May 15, 2026. | not profiled | not profiled | — | nullable |
| `ctx_02` | FLOAT64 | Component 2 of the customer’s average campaign text vector, weighted by non-health campaign sends from December 1, 2025 through May 15, 2026. | not profiled | not profiled | — | nullable |
| `ctx_03` | FLOAT64 | Component 3 of the customer’s average campaign text vector, weighted by non-health campaign sends from December 1, 2025 through May 15, 2026. | not profiled | not profiled | — | nullable |
| `ctx_04` | FLOAT64 | Component 4 of the customer’s average campaign text vector, weighted by non-health campaign sends from December 1, 2025 through May 15, 2026. | not profiled | not profiled | — | nullable |
| `ctx_05` | FLOAT64 | Component 5 of the customer’s average campaign text vector, weighted by non-health campaign sends from December 1, 2025 through May 15, 2026. | not profiled | not profiled | — | nullable |
| `ctx_06` | FLOAT64 | Component 6 of the customer’s average campaign text vector, weighted by non-health campaign sends from December 1, 2025 through May 15, 2026. | not profiled | not profiled | — | nullable |
| `ctx_07` | FLOAT64 | The send-weighted mean value of campaign-text vector component 7 for the customer across message sends in the six-month window. | not profiled | not profiled | — | nullable |
| `ctx_08` | FLOAT64 | The send-weighted mean value of campaign-text vector component 8 for the customer across message sends in the six-month window. | not profiled | not profiled | — | nullable |
| `ctx_09` | FLOAT64 | The send-weighted mean value of campaign-text vector component 9 for the customer across message sends in the six-month window. | not profiled | not profiled | — | nullable |
| `ctx_10` | FLOAT64 | The send-weighted mean value of campaign-text vector component 10 for the customer across message sends in the six-month window. | not profiled | not profiled | — | nullable |
| `ctx_11` | FLOAT64 | The send-weighted mean value of campaign-text vector component 11 for the customer across message sends in the six-month window. | not profiled | not profiled | — | nullable |
| `ctx_12` | FLOAT64 | The send-weighted mean value of campaign-text vector component 12 for the customer across message sends in the six-month window. | not profiled | not profiled | — | nullable |
| `ctx_13` | FLOAT64 | The send-weighted mean value of campaign-text vector component 13 for the customer across message sends in the six-month window. | not profiled | not profiled | — | nullable |
| `ctx_14` | FLOAT64 | The send-weighted mean value of campaign-text vector component 14 for the customer across message sends in the six-month window. | not profiled | not profiled | — | nullable |
| `ctx_15` | FLOAT64 | The send-weighted mean value of campaign-text vector component 15 for the customer across message sends in the six-month window. | not profiled | not profiled | — | nullable |
| `ctx_16` | FLOAT64 | The send-weighted mean value of campaign-text vector component 16 for the customer across message sends in the six-month window. | not profiled | not profiled | — | nullable |
| `ctx_17` | FLOAT64 | The send-weighted mean value of campaign-text vector component 17 for the customer across message sends in the six-month window. | not profiled | not profiled | — | nullable |
| `ctx_18` | FLOAT64 | The send-weighted mean value of campaign-text vector component 18 for the customer across message sends in the six-month window. | not profiled | not profiled | — | nullable |
| `ctx_19` | FLOAT64 | The send-weighted mean value of campaign-text vector component 19 for the customer across message sends in the six-month window. | not profiled | not profiled | — | nullable |
| `ctx_20` | FLOAT64 | The send-weighted mean value of campaign-text vector component 20 for the customer across message sends in the six-month window. | not profiled | not profiled | — | nullable |
| `ctx_21` | FLOAT64 | The send-weighted mean value of campaign-text vector component 21 for the customer across message sends in the six-month window. | not profiled | not profiled | — | nullable |
| `ctx_22` | FLOAT64 | The send-weighted mean value of campaign-text vector component 22 for the customer across message sends in the six-month window. | not profiled | not profiled | — | nullable |
| `ctx_23` | FLOAT64 | The send-weighted mean value of campaign-text vector component 23 for the customer across message sends in the six-month window. | not profiled | not profiled | — | nullable |
| `ctx_24` | FLOAT64 | The send-weighted mean value of campaign-text vector component 24 for the customer across message sends in the six-month window. | not profiled | not profiled | — | nullable |
| `ctx_25` | FLOAT64 | The send-weighted mean value of campaign-text vector component 25 for the customer across message sends in the six-month window. | not profiled | not profiled | — | nullable |
| `ctx_26` | FLOAT64 | The send-weighted mean value of campaign-text vector component 26 for the customer across message sends in the six-month window. | not profiled | not profiled | — | nullable |
| `ctx_27` | FLOAT64 | This is the customer’s send-weighted mean for component 27 of campaign text vectors during the table’s six-month window. | not profiled | not profiled | — | nullable |
| `ctx_28` | FLOAT64 | This is the customer’s send-weighted mean for component 28 of campaign text vectors during the table’s six-month window. | not profiled | not profiled | — | nullable |
| `ctx_29` | FLOAT64 | This is the customer’s send-weighted mean for component 29 of campaign text vectors during the table’s six-month window. | not profiled | not profiled | — | nullable |
| `ctx_30` | FLOAT64 | This is the customer’s send-weighted mean for component 30 of campaign text vectors during the table’s six-month window. | not profiled | not profiled | — | nullable |
| `ctx_31` | FLOAT64 | This is the customer’s send-weighted mean for component 31 of campaign text vectors during the table’s six-month window. | not profiled | not profiled | — | nullable |
| `n_typed_sends` | INT64 | The number of sends to the customer from December 1, 2025 through May 15, 2026 that matched a campaign text vector and were not from health campaigns. | not profiled | not profiled | — | nullable |
| `typed_share` | FLOAT64 | Typed share | not profiled | not profiled | — | nullable |
| `flag_known` | INT64 | Flag known | not profiled | not profiled | — | nullable |
| `window_end` | DATE | last day of the window read; the month end or the send-log end | not profiled | not profiled | — | nullable |
| `window_start` | DATE | Window start | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `cust_uniq_id` | 1 | 3 | 0 |
| `bucket` | 3 | 7 | 0 |
| `ctx_00` | 12.48 | 3.97 | 0.0 |
| `ctx_01` | 12.48 | 3.97 | 0.0 |
| `ctx_02` | 12.48 | 3.97 | 0.0 |
| `ctx_03` | 12.48 | 3.97 | 0.0 |
| `ctx_04` | 12.48 | 3.97 | 0.0 |
| `ctx_05` | 12.48 | 3.97 | 0.0 |
| `ctx_06` | 12.48 | 3.97 | 0.0 |
| `ctx_07` | 12.48 | 3.97 | 0.0 |
| `ctx_08` | 12.48 | 3.97 | 0.0 |
| `ctx_09` | 12.48 | 3.97 | 0.0 |
| `ctx_10` | 12.48 | 3.97 | 0.0 |
| `ctx_11` | 12.48 | 3.97 | 0.0 |
| `ctx_12` | 12.48 | 3.97 | 0.0 |
| `ctx_13` | 12.48 | 3.97 | 0.0 |
| `ctx_14` | 12.48 | 3.97 | 0.0 |
| `ctx_15` | 12.48 | 3.97 | 0.0 |
| `ctx_16` | 12.48 | 3.97 | 0.0 |
| `ctx_17` | 12.48 | 3.97 | 0.0 |
| `ctx_18` | 12.48 | 3.97 | 0.0 |
| `ctx_19` | 12.48 | 3.97 | 0.0 |
| `ctx_20` | 12.48 | 3.97 | 0.0 |
| `ctx_21` | 12.48 | 3.97 | 0.0 |
| `ctx_22` | 12.48 | 3.97 | 0.0 |
| `ctx_23` | 12.48 | 3.97 | 0.0 |
| `ctx_24` | 12.48 | 3.97 | 0.0 |
| `ctx_25` | 12.48 | 3.97 | 0.0 |
| `ctx_26` | 12.48 | 3.97 | 0.0 |
| `ctx_27` | 12.48 | 3.97 | 0.0 |
| `ctx_28` | 12.48 | 3.97 | 0.0 |
| `ctx_29` | 12.48 | 3.97 | 0.0 |
| `ctx_30` | 12.48 | 3.97 | 0.0 |
| `ctx_31` | 12.48 | 3.97 | 0.0 |
| `n_typed_sends` | 1 | 3 | 0 |
| `typed_share` | 12.48 | 3.97 | 0.0 |
| `flag_known` | 1 | 3 | 0 |
| `window_end` | 2026-05-15 | 2026-05-15 | 2026-05-15 |
| `window_start` | 2026-05-15 | 2026-05-15 | 2026-05-15 |

## Evidence

- TABLES: `53c20673-5f52-4102-be31-dfa9978fb3ab` (dataset metadata query).
- COLUMNS: `ab39b48f-ec9b-4ddc-934e-d32be7f163fc` (dataset metadata query).
- COLUMN_FIELD_PATHS: `b0f5b017-5b37-4dab-9cf8-35f60c13d479` (dataset metadata query).
- TABLE_OPTIONS: `ea3f37c6-3f9a-4ab3-92a5-3684662d06ce` (dataset metadata query).
- PARTITIONS: `2fcf07ef-538b-48b8-80e6-dd1c1485e50c` (dataset metadata query).
- VIEWS: `58bea679-7087-4bf1-97bb-b2b8f777ed73` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
