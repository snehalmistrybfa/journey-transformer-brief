# wmt-rev-cdi-prod.campaign_raw.crm_campaign_name_types_v1

- **Logical names:** `crm_campaign_name_types@1`
- **Layer/status:** raw / migrated_copy_only; BigQuery: **CLONE**.
- **What a row means:** For each campaign name in upper case (names from window A and the new names of window B): the campaign key, family (planned or trigger), campaign type, whether it is an internal test, and where the type came from.
- **Declared grain:** uppercase_campaign_name. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** no date column to no date column, static table, written once (see Created date). Gaps: not applicable.
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 9,654 rows, 1.5 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/crm_campaign_name_types/spec.yaml` (see sibling README and SQL)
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
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | table metadata |

## Lineage

BigQuery description: "campaign_name_type_v1 (r6-types-1): upper-case campaign name -> campaign type, window A names and new window B names (names and setup only). draft: from campaign_groups_v1 (names and setup only), not checked by a CRM manager. scripts/campaign_exposure.py name_types"

- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.campaign_name_type_v1](campaign_name_type_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `uppercase_campaign_name` | STRING | Contains the campaign name in uppercase letters. | not profiled | not profiled | — | nullable |
| `campaign_key` | STRING | Campaign key | not profiled | not profiled | — | nullable |
| `family` | STRING | Family | not profiled | not profiled | — | nullable |
| `campaign_type` | STRING | Campaign type | not profiled | not profiled | — | nullable |
| `is_internal_test` | BOOL | Is internal test | not profiled | not profiled | — | nullable |
| `type_origin` | STRING | Type origin | not profiled | not profiled | — | nullable |
| `types_version` | STRING | Types version | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated v1 table is not replaced.
- Draft: made from campaign names and setup only, not checked by a CRM manager.
- It joins window A and window B names. The window B names come from the slim copy, which has gaps (see `raw.crm_activity_slim`).
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `uppercase_campaign_name` | syn_uppercase_ca_1 | syn_uppercase_ca_2 | syn_uppercase_ca_3 |
| `campaign_key` | syn_campaign_key_1 | syn_campaign_key_2 | syn_campaign_key_3 |
| `family` | syn_family_1 | syn_family_2 | syn_family_3 |
| `campaign_type` | department | deals_only | walmart_plus |
| `is_internal_test` | true | false | false |
| `type_origin` | syn_type_origin_1 | syn_type_origin_2 | syn_type_origin_3 |
| `types_version` | syn_types_versio_1 | syn_types_versio_2 | syn_types_versio_3 |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
