# wmt-rev-cdi-prod.persona_labeling_campaign.campaign_types_v1

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** no date column to no date column, static table, written once (see Created date). Gaps: not applicable.
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 6,594 rows, 1.5 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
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
| Created in BigQuery | 2026-11-18 |
| Last changed in BigQuery | 2026-11-18 |
| Evidence | table metadata |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_raw.crm_campaign_types_v1](crm_campaign_types_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `campaign_key` | STRING | Campaign key | not profiled | not profiled | — | nullable |
| `family` | STRING | Family | not profiled | not profiled | — | nullable |
| `purpose` | STRING | Purpose | not profiled | not profiled | — | nullable |
| `purpose_weight` | FLOAT64 | Purpose weight | not profiled | not profiled | — | nullable |
| `tie` | BOOL | Tie | not profiled | not profiled | — | nullable |
| `campaign_type` | STRING | Campaign type | not profiled | not profiled | — | nullable |
| `type_label` | STRING | Type label | not profiled | not profiled | — | nullable |
| `types_version` | STRING | Types version | not profiled | not profiled | — | nullable |
| `status` | STRING | Status | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `campaign_key` | syn_campaign_key_1 | syn_campaign_key_2 | syn_campaign_key_3 |
| `family` | syn_family_1 | syn_family_2 | syn_family_3 |
| `purpose` | syn_purpose_1 | syn_purpose_2 | syn_purpose_3 |
| `purpose_weight` | 12.48 | 3.97 | 0.0 |
| `tie` | true | false | false |
| `campaign_type` | department | deals_only | walmart_plus |
| `type_label` | syn_type_label_1 | syn_type_label_2 | syn_type_label_3 |
| `types_version` | syn_types_versio_1 | syn_types_versio_2 | syn_types_versio_3 |
| `status` | syn_status_1 | syn_status_2 | syn_status_3 |

## Evidence

- TABLES: `773b42e7-d16d-4516-8f60-ab1ab2ac089d` (dataset metadata query).
- COLUMNS: `6803b089-5f44-4930-9fc0-9d16f6553e18` (dataset metadata query).
- COLUMN_FIELD_PATHS: `5c8cb28c-f1fd-4a5f-a393-5cb5db1cf073` (dataset metadata query).
- TABLE_OPTIONS: `2ead557b-3918-4f32-8cf4-59276b76599e` (dataset metadata query).
- PARTITIONS: `1fbce3ed-5d49-49c9-be88-5331e9283eb5` (dataset metadata query).
- VIEWS: `73ef7705-e502-461b-858d-0e2dd8c2d81a` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
