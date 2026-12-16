# wmt-rev-cdi-prod.persona_labeling_scratch.cce_geo_usda_ruca_zip_v1

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** no date column to no date column, static table, written once (see Created date). Gaps: not applicable.
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 41,146 rows, 2.9 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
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

- Downstream: [wmt-rev-cdi-prod.campaign_raw.geo_usda_ruca_zip_v1](geo_usda_ruca_zip_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `zip` | STRING | Zip | not profiled | not profiled | — | nullable |
| `state_abbr` | STRING | This holds the two-letter abbreviation for the state associated with the ZIP code. | not profiled | not profiled | — | nullable |
| `zip_type` | STRING | Zip type | not profiled | not profiled | — | nullable |
| `po_name` | STRING | The name of the post office associated with the ZIP code in the USDA commuting area file. | not profiled | not profiled | — | nullable |
| `ruca_primary` | INT64 | This holds the primary USDA Rural-Urban Commuting Area code for the ZIP code. | not profiled | not profiled | — | nullable |
| `ruca_secondary` | STRING | This holds the secondary USDA Rural-Urban Commuting Area code for the ZIP code. | not profiled | not profiled | — | nullable |
| `ruca_class4` | STRING | This gives the ZIP code's derived four-level classification as metropolitan, micropolitan, small town, or rural. | not profiled | not profiled | — | nullable |
| `ruca_year` | INT64 | This is the year associated with the ZIP code's Rural-Urban Commuting Area data. | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `zip` | syn_zip_1 | syn_zip_2 | syn_zip_3 |
| `state_abbr` | syn_state_abbr_1 | syn_state_abbr_2 | syn_state_abbr_3 |
| `zip_type` | syn_zip_type_1 | syn_zip_type_2 | syn_zip_type_3 |
| `po_name` | syn_po_name_1 | syn_po_name_2 | syn_po_name_3 |
| `ruca_primary` | 1 | 3 | 0 |
| `ruca_secondary` | syn_ruca_seconda_1 | syn_ruca_seconda_2 | syn_ruca_seconda_3 |
| `ruca_class4` | syn_ruca_class4_1 | syn_ruca_class4_2 | syn_ruca_class4_3 |
| `ruca_year` | 1 | 3 | 0 |

## Evidence

- TABLES: `53c20673-5f52-4102-be31-dfa9978fb3ab` (dataset metadata query).
- COLUMNS: `ab39b48f-ec9b-4ddc-934e-d32be7f163fc` (dataset metadata query).
- COLUMN_FIELD_PATHS: `b0f5b017-5b37-4dab-9cf8-35f60c13d479` (dataset metadata query).
- TABLE_OPTIONS: `ea3f37c6-3f9a-4ab3-92a5-3684662d06ce` (dataset metadata query).
- PARTITIONS: `2fcf07ef-538b-48b8-80e6-dd1c1485e50c` (dataset metadata query).
- VIEWS: `58bea679-7087-4bf1-97bb-b2b8f777ed73` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
