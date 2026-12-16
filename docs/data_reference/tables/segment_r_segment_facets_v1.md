# wmt-rev-cdi-prod.campaign_raw.segment_r_segment_facets_v1

- **Logical names:** `segment_r_segment_facets@1`
- **Layer/status:** raw / migrated_copy_only; BigQuery: **CLONE**.
- **What a row means:** The rules of each Segment R segment cut into single conditions: for each segment, whether the condition includes or excludes people, its block and rule number, the subject (for example a persona or a place), the operator (`is`, `is one of`) and the value as JSON.
- **Declared grain:** segment_id, include, block, rule. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** no date column to no date column, static table, written once (see Created date). Gaps: not applicable.
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 6,717 rows, 11.0 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/segment_r_segment_facets/spec.yaml` (see sibling README and SQL)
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

BigQuery description: "Segment R segment definitions copied from the source."

- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.segmentr_segment_facets_v1](segmentr_segment_facets_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `segment_id` | STRING | Segment id | not profiled | not profiled | — | nullable |
| `include` | BOOL | Include | not profiled | not profiled | — | nullable |
| `block` | INT64 | Block | not profiled | not profiled | — | nullable |
| `customer_bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable |
| `rule` | INT64 | Rule | not profiled | not profiled | — | nullable |
| `subject` | STRING | Subject | not profiled | not profiled | — | nullable |
| `operator` | STRING | Operator | not profiled | not profiled | — | nullable |
| `value_json` | STRING | Value json | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated v1 table is not replaced.
- The grain is a guess from the column names.
- The old column `bucket` is `customer_bucket` here. Its meaning is not clear (it may number a part of the rule). It is not known to be the customer bucket of our test samples; do not join it to customer buckets.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `segment_id` | syn_segment_id_1 | syn_segment_id_2 | syn_segment_id_3 |
| `include` | true | false | false |
| `block` | 1 | 3 | 0 |
| `customer_bucket` | 3 | 7 | 0 |
| `rule` | 1 | 3 | 0 |
| `subject` | syn_subject_1 | syn_subject_2 | syn_subject_3 |
| `operator` | syn_operator_1 | syn_operator_2 | syn_operator_3 |
| `value_json` | syn_value_json_1 | syn_value_json_2 | syn_value_json_3 |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
