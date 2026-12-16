# wmt-rev-cdi-prod.persona_labeling_scratch.cce_camp_resp_v2_p2_credit

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2026-08-31 to 2026-08-31, one date only (distinct values of `as_of`). Gaps: not applicable (one date).
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 2,546,115 rows, 333.7 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2026-08-31 (column `as_of`) |
| Last date | 2026-08-31 |
| Cadence | one date only (distinct values of `as_of`) |
| Gaps | not applicable (one date) |
| Size of the date range | 1 distinct dates; about 729,600 rows in buckets 0-9; NULL dates in 0 rows |
| Other date columns | none |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-12-10 |
| Last changed in BigQuery | 2026-12-12 |
| Evidence | aggregate query job a34e63cf-dbdc-4599-a45c-bbe360181f8b, buckets 0-9 only |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_features_level_2.campaign_response_history_p2_credit_v2](campaign_response_history_p2_credit_v2.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `cust_uniq_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 2 |
| `bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable, cluster column 1 |
| `scope` | STRING | Scope | not profiled | not profiled | — | nullable |
| `level` | STRING | Level | not profiled | not profiled | — | nullable |
| `ord_30d` | INT64 | Order over the last 30 days | not profiled | not profiled | — | nullable |
| `gmv_30d` | FLOAT64 | The customer's overall sales amount during the last 30 days. | not profiled | not profiled | — | nullable |
| `vis_30d` | INT64 | Visit over the last 30 days | not profiled | not profiled | — | nullable |
| `ord_90d` | INT64 | Order over the last 90 days | not profiled | not profiled | — | nullable |
| `gmv_90d` | FLOAT64 | This is the sales amount credited to campaigns for the customer over the last 90 days. | not profiled | not profiled | — | nullable |
| `vis_90d` | INT64 | Visit over the last 90 days | not profiled | not profiled | — | nullable |
| `ord_365d` | INT64 | Order over the last 365 days | not profiled | not profiled | — | nullable |
| `gmv_365d` | FLOAT64 | This is the sales amount credited to campaigns for the customer over the last 365 days. | not profiled | not profiled | — | nullable |
| `vis_365d` | INT64 | Visit over the last 365 days | not profiled | not profiled | — | nullable |
| `ord_fade14` | FLOAT64 | The recency-weighted count of customer orders credited to campaigns, using a 14-day fade. | not profiled | not profiled | — | nullable |
| `ord_fade60` | FLOAT64 | The recency-weighted count of customer orders credited to campaigns, using a 60-day fade. | not profiled | not profiled | — | nullable |
| `days_since_order` | INT64 | days from the last order to window_month, look-back 364 days; NULL = none | not profiled | not profiled | — | nullable |
| `as_of` | DATE | As of | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `cust_uniq_id` | 1 | 3 | 0 |
| `bucket` | 3 | 7 | 0 |
| `scope` | syn_scope_1 | syn_scope_2 | syn_scope_3 |
| `level` | syn_level_1 | syn_level_2 | syn_level_3 |
| `ord_30d` | 1 | 3 | 0 |
| `gmv_30d` | 12.48 | 3.97 | 0.0 |
| `vis_30d` | 1 | 3 | 0 |
| `ord_90d` | 1 | 3 | 0 |
| `gmv_90d` | 12.48 | 3.97 | 0.0 |
| `vis_90d` | 1 | 3 | 0 |
| `ord_365d` | 1 | 3 | 0 |
| `gmv_365d` | 12.48 | 3.97 | 0.0 |
| `vis_365d` | 1 | 3 | 0 |
| `ord_fade14` | 12.48 | 3.97 | 0.0 |
| `ord_fade60` | 12.48 | 3.97 | 0.0 |
| `days_since_order` | 1 | 3 | 0 |
| `as_of` | 2026-08-31 | 2026-08-31 | 2026-08-31 |

## Evidence

- TABLES: `53c20673-5f52-4102-be31-dfa9978fb3ab` (dataset metadata query).
- COLUMNS: `ab39b48f-ec9b-4ddc-934e-d32be7f163fc` (dataset metadata query).
- COLUMN_FIELD_PATHS: `b0f5b017-5b37-4dab-9cf8-35f60c13d479` (dataset metadata query).
- TABLE_OPTIONS: `ea3f37c6-3f9a-4ab3-92a5-3684662d06ce` (dataset metadata query).
- PARTITIONS: `2fcf07ef-538b-48b8-80e6-dd1c1485e50c` (dataset metadata query).
- VIEWS: `58bea679-7087-4bf1-97bb-b2b8f777ed73` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
