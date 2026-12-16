# wmt-ecommerce-operations.ecomm_ops_tables.store_dim

- **Logical names:** `legacy.store_dim`
- **Layer/status:** — / —; BigQuery: **BASE TABLE**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** no date column to no date column, static table, written once (see Created date). Gaps: not applicable.
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** not readable from `__TABLES__` (other project); see the dates section.
- **Spec:** None matched.
- **Profile:** 390d6d22-b812-45f5-9651-c19233cec8d5.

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
| Created in BigQuery | unknown |
| Last changed in BigQuery | unknown |
| Evidence | table metadata |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_features_level_1.store_format_v1](store_format_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 91709993-3bad-4f72-b0e6-4b1f12ba1404). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `STORE_NBR` | INT64 | Store number | 0.000 | 4325 | — | nullable |
| `STORE_NAME` | STRING | From the name: store name. | not profiled | not profiled | — | nullable |
| `Financial_rpt_code` | STRING | This is the financial report code associated with the store. | 0.000 | 3 | — | nullable |
| `STATE_PROV_CODE` | STRING | This holds the state or province code for the store's location. | 0.000 | 52 | — | nullable |
| `POSTAL_CODE` | STRING | The postal code for the mapped store or place address. | 0.000 | 4027 | — | nullable |
| `STORE_TYPE_CODE` | STRING | From the name: store type code. | 0.000 | 2 | — | nullable |
| `LATITUDE_DGR` | NUMERIC | From the name: latitude dgr. | not profiled | not profiled | — | nullable |
| `LONGITUDE_DGR` | NUMERIC | From the name: longitude dgr. | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `STORE_NBR` | SYN-STOR-1 | SYN-STOR-2 | SYN-STOR-3 |
| `STORE_NAME` | syn_store_name_1 | syn_store_name_2 | syn_store_name_3 |
| `Financial_rpt_code` | syn_financial_rp_1 | syn_financial_rp_2 | syn_financial_rp_3 |
| `STATE_PROV_CODE` | syn_state_prov_c_1 | syn_state_prov_c_2 | syn_state_prov_c_3 |
| `POSTAL_CODE` | syn_postal_code_1 | syn_postal_code_2 | syn_postal_code_3 |
| `STORE_TYPE_CODE` | syn_store_type_c_1 | syn_store_type_c_2 | syn_store_type_c_3 |
| `LATITUDE_DGR` | 12.48 | 3.97 | 0.0 |
| `LONGITUDE_DGR` | 12.48 | 3.97 | 0.0 |

## Evidence

- TABLES: `5a767ec7-dc08-49fc-bf9b-840951f1d75a` (dataset metadata query).
- COLUMNS: `798a28f3-4d54-47bb-942d-85f1920a10aa` (dataset metadata query).
- COLUMN_FIELD_PATHS: `8c764826-4791-49e3-a2f4-fff93bb6c4f9` (dataset metadata query).
- TABLE_OPTIONS: `093aa678-acbe-44dc-90f4-53180b8c9eda` (dataset metadata query).
- PARTITIONS: `03318e64-608d-43fd-83bb-42bd73f2a8fc` (dataset metadata query).
- VIEWS: `70d46107-9f66-40d4-9a90-f14bc3318efa` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
