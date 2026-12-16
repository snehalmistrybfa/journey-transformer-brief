# wmt-rev-cdi-prod.persona_labeling_scratch.cce_u_universe_v0

- **Logical names:** `legacy.cce_u_universe_v0`
- **Layer/status:** — / —; BigQuery: **BASE TABLE**.
- **What a row means:** "csol_v4_store + csol_v4_online (cbbid, total_auth_amount > 0, visit_date 2025-09-01..2026-08-31); sql=u_universe.sql; as_of=2026-08-31; slice_max_bucket=99; built=2026-12-03T04:33:31Z"
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** bucket / cust_uniq_id.
- **Coverage:** no date column to no date column, static table, written once (see Created date). Gaps: not applicable.
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 205,292,994 rows, 5.7 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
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
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-12-03 |
| Last changed in BigQuery | 2026-12-12 |
| Evidence | table metadata |

## Lineage

BigQuery description: "csol_v4_store + csol_v4_online (cbbid, total_auth_amount > 0, visit_date 2025-09-01..2026-08-31); sql=u_universe.sql; as_of=2026-08-31; slice_max_bucket=99; built=2026-12-03T04:33:31Z"

- Downstream: [wmt-rev-cdi-prod.campaign_raw.online_order_lines_full_universe_v1](online_order_lines_full_universe_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_raw.online_order_lines_universe_v1](online_order_lines_universe_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_raw.store_order_lines_full_universe_v1](store_order_lines_full_universe_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_raw.store_order_lines_universe_v1](store_order_lines_universe_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `cust_uniq_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 1 |
| `bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable, partition column |
| `sample` | STRING | Sample | not profiled | not profiled | — | nullable |
| `in_dev_slice` | BOOL | From the name: in dev slice. | not profiled | not profiled | — | nullable |
| `has_store_f` | BOOL | From the name: has store f. | not profiled | not profiled | — | nullable |
| `has_online_f` | BOOL | From the name: has online f. | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `cust_uniq_id` | 1 | 3 | 0 |
| `bucket` | 3 | 7 | 0 |
| `sample` | syn_sample_1 | syn_sample_2 | syn_sample_3 |
| `in_dev_slice` | true | false | false |
| `has_store_f` | true | false | false |
| `has_online_f` | true | false | false |

## Evidence

- TABLES: `53c20673-5f52-4102-be31-dfa9978fb3ab` (dataset metadata query).
- COLUMNS: `ab39b48f-ec9b-4ddc-934e-d32be7f163fc` (dataset metadata query).
- COLUMN_FIELD_PATHS: `b0f5b017-5b37-4dab-9cf8-35f60c13d479` (dataset metadata query).
- TABLE_OPTIONS: `ea3f37c6-3f9a-4ab3-92a5-3684662d06ce` (dataset metadata query).
- PARTITIONS: `2fcf07ef-538b-48b8-80e6-dd1c1485e50c` (dataset metadata query).
- VIEWS: `58bea679-7087-4bf1-97bb-b2b8f777ed73` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
