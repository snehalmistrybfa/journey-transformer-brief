# wmt-rev-cdi-prod.campaign_features_level_1.customer_level_cutoffs_v2

- **Logical names:** `customer_level_cutoffs@2`
- **Layer/status:** features.level_1 / migrated_copy_only; BigQuery: **CLONE**.
- **What a row means:** The spend and trip counts that split buyers into levels: the 40th, 70th and 90th percentile of customer spend and of customer trips inside several fixed windows, for buyers with at least one trip.
- **Declared grain:** window, measure. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** no date column to no date column, static table, written once (see Created date). Gaps: not applicable.
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 4 rows, 284.0 B logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/features/level_1/customer_level_cutoffs/spec.yaml` (see sibling README and SQL)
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

BigQuery description: "plan v3 1.3b level cut-offs p40/p70/p90 among buyers, includes health lines, fitted on windows ending before 2026-06-01, sample A only; sql helpers/pop_1_3b/sql/p13b_02_cutoffs.sql"

- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.cce_p5_level_cutoffs_v2](cce_p5_level_cutoffs_v2.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `window` | STRING | This identifies the analysis window used for the customer level or cutoff measure. | not profiled | not profiled | — | nullable |
| `measure` | STRING | Measure | not profiled | not profiled | — | nullable |
| `source` | STRING | Source | not profiled | not profiled | — | nullable |
| `row_count` | INT64 | This is the number of rows in the relevant table or grouped result. | not profiled | not profiled | — | nullable |
| `percentile_40_cutoff` | FLOAT64 | The measure value at the 40th percentile among buyers. | not profiled | not profiled | — | nullable |
| `percentile_70_cutoff` | FLOAT64 | The measure value at the 70th percentile among buyers. | not profiled | not profiled | — | nullable |
| `percentile_90_cutoff` | FLOAT64 | Rounded 90th percentile of the buyer feature used as a cutoff for its level. | not profiled | not profiled | — | nullable |
| `includes_health_lines` | INT64 | Includes health lines | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false): a copy-only table; the runner never writes it and the migrated table is not replaced.
- `APPROX_QUANTILES` is approximate: a rerun on the same data can differ in the last digit.
- The windows and the 2026-06-01 limit are written in the old query, so the table cannot follow a new cut without a new version.
- The new column name `window` is a reserved word in BigQuery standard SQL: every query that reads it must write it with backticks (`window`).
- Only customers of buckets 0-4 were used (sample A). The inventory input list names a level 1 table that the SQL does not read.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `window` | syn_window_1 | syn_window_2 | syn_window_3 |
| `measure` | syn_measure_1 | syn_measure_2 | syn_measure_3 |
| `source` | syn_source_1 | syn_source_2 | syn_source_3 |
| `row_count` | 1 | 3 | 0 |
| `percentile_40_cutoff` | 12.48 | 3.97 | 0.0 |
| `percentile_70_cutoff` | 12.48 | 3.97 | 0.0 |
| `percentile_90_cutoff` | 12.48 | 3.97 | 0.0 |
| `includes_health_lines` | 1 | 3 | 0 |

## Evidence

- TABLES: `4c9d50ad-e164-4cfb-842f-e001439ffab7` (dataset metadata query).
- COLUMNS: `3b09b2ef-a05f-43d7-ab5d-121ad657bf6f` (dataset metadata query).
- COLUMN_FIELD_PATHS: `7f93efb6-97db-4c65-9cad-bdc3ed80ee36` (dataset metadata query).
- TABLE_OPTIONS: `776804fe-79ec-42c8-95a4-8ac5c3a0f002` (dataset metadata query).
- PARTITIONS: `d9656a29-137a-4f55-a6ee-d3a45d05e13c` (dataset metadata query).
- VIEWS: `cb209182-63b2-4c23-bae2-b76d783fca57` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
