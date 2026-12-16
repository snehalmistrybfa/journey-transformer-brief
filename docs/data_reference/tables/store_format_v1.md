# wmt-rev-cdi-prod.campaign_features_level_1.store_format_v1

- **Logical names:** `features.level_1.store_format@1`, `store_format@1`
- **Layer/status:** features.level_1 / slice_versioned; BigQuery: **CLONE**.
- **What a row means:** One row per store with its format (supercenter, discount store, Puerto Rico store or unknown), the raw store type code, a flag for stores whose name says they are closed or special, and the state.
- **Declared grain:** store_number. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2025-10-22 to 2025-10-22, one date only (distinct values of `known_at`). Gaps: not applicable (one date).
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 4,326 rows, 452.6 KB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/features/level_1/store_format/spec.yaml` (see sibling README and SQL)
- **Profile:** 76f2c08a-dbd1-4abc-a4fb-52ee78a814f8.

## Dates

| Item | Value |
| --- | --- |
| First date | 2025-10-22 (column `known_at`) |
| Last date | 2025-10-22 |
| Cadence | one date only (distinct values of `known_at`) |
| Gaps | not applicable (one date) |
| Size of the date range | 1 distinct dates; about 4,300 rows; NULL dates in 0 rows |
| Other date columns | none |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | input `legacy.store_dim` known from 2025-10-22 |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | aggregate query job d67c3e3f-5cf1-4120-a92d-af87a4053f96 |

## Lineage

BigQuery description: "optin_storefmt: store format from ecomm_ops_tables.store_dim; known_at = source last-modified 2025-10-22; usable at cuts 2026-05-31 and 2026-08-31; sql harness/sql/optin_storefmt/01_storefmt_v1.sql"

- Spec input `legacy.store_dim`. Lookback 0 days; known_from 2025-10-22.
- Upstream: [wmt-ecommerce-operations.ecomm_ops_tables.store_dim](store_dim.md).
- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.cce_store_format_v1](cce_store_format_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `store_number` | INT64 | Store number | 0.000 | 4325 | — | nullable |
| `store_number_text` | STRING | This holds the store number as text. | 0.000 | 4331 | — | nullable |
| `financial_report_code` | STRING | This is the financial report code associated with the store. | 0.000 | 3 | — | nullable |
| `store_type_code_raw` | STRING | Store type code raw | 0.000 | 2 | — | nullable |
| `store_format` | STRING | Store format | 0.000 | 3 | — | nullable |
| `name_flags_closed_or_special` | BOOL | Name flags closed or special | not profiled | not profiled | — | nullable |
| `state_province_code` | STRING | This holds the state or province code for the store's location. | 0.000 | 52 | — | nullable |
| `known_at` | DATE | Known at | 0.000 | 1 | min_value 2025-10-22, max_value 2025-10-22 | nullable |
| `known_at_source` | STRING | Known at source | 0.000 | 1 | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated table is not replaced.
- NOT checked against the migrated table: no comparison has been run (that needs a snapshot of the store list and real writes, which this step does not do). Same query as the old builder with new column names, so the same rows are expected on the same store list.
- `known_at` (2025-10-22) and `known_at_source` are typed into the SQL, as the old build did. They are not read from the source. If the store list is replaced, they stay wrong until the SQL is changed.
- The source `store_dim` is a live outside table, not a dated snapshot. Its rows are known as of 2025-10-22 only while nobody changes it; the leak guard registers it as a snapshot of that day (status ok).
- Only the report code decides the format. The store type code (R or U) is kept as written because its meaning is not confirmed. `store_dim` has no Neighborhood Market stores: the old cross-check against scan banners matched 3,560 of 3,790 SC stores (job report) and 344 of 482 WM stores called `other`.
- The name flag is NULL for a store with no name (the regular expression of a NULL is NULL), as in the old query.
- Build once (full_window_only): the key has no date.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `store_number` | SYN-STOR-1 | SYN-STOR-2 | SYN-STOR-3 |
| `store_number_text` | syn_store_number_1 | syn_store_number_2 | syn_store_number_3 |
| `financial_report_code` | syn_financial_re_1 | syn_financial_re_2 | syn_financial_re_3 |
| `store_type_code_raw` | syn_store_type_c_1 | syn_store_type_c_2 | syn_store_type_c_3 |
| `store_format` | syn_store_format_1 | syn_store_format_2 | syn_store_format_3 |
| `name_flags_closed_or_special` | true | false | false |
| `state_province_code` | syn_state_provin_1 | syn_state_provin_2 | syn_state_provin_3 |
| `known_at` | 2025-10-22 | 2025-10-22 | 2025-10-22 |
| `known_at_source` | syn_known_at_sou_1 | syn_known_at_sou_2 | syn_known_at_sou_3 |

## Evidence

- TABLES: `4c9d50ad-e164-4cfb-842f-e001439ffab7` (dataset metadata query).
- COLUMNS: `3b09b2ef-a05f-43d7-ab5d-121ad657bf6f` (dataset metadata query).
- COLUMN_FIELD_PATHS: `7f93efb6-97db-4c65-9cad-bdc3ed80ee36` (dataset metadata query).
- TABLE_OPTIONS: `776804fe-79ec-42c8-95a4-8ac5c3a0f002` (dataset metadata query).
- PARTITIONS: `d9656a29-137a-4f55-a6ee-d3a45d05e13c` (dataset metadata query).
- VIEWS: `cb209182-63b2-4c23-bae2-b76d783fca57` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
