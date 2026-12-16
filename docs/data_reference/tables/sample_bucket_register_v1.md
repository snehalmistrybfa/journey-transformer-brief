# wmt-rev-cdi-prod.campaign_features_level_1.sample_bucket_register_v1

- **Logical names:** `features.level_1.sample_bucket_register@1`, `sample_bucket_register@1`
- **Layer/status:** features.level_1 / migrated_copy_only; BigQuery: **CLONE**.
- **What a row means:** The register of customer hash ranges and what each one is for: training, early stopping, tuning, calibration, the item pool, or locked and never read.
- **Declared grain:** range_low. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** no date column to no date column, static table, written once (see Created date). Gaps: not applicable.
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 11 rows, 1.0 KB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/features/level_1/sample_bucket_register/spec.yaml` (see sibling README and SQL)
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

BigQuery description: "Plan v3 task 1.3.3 (2026-12-12): hash ranges MOD(ABS(FARM_FINGERPRINT(CAST(cust_uniq_id AS STRING))),1000), role, read rule, customers counted in the health-free line views (NULL = not counted on purpose or not built). Code copy: infra/leak_guard/buckets.yaml"

- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.cce_sample_register_v1](cce_sample_register_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `range_low` | INT64 | This is the lower hash value that defines the customer range. | not profiled | not profiled | — | nullable |
| `hash_range_upper_bound` | INT64 | This is the upper bound of the hash range assigned to the sample register entry. | not profiled | not profiled | — | nullable |
| `sample_name` | STRING | Sample name | not profiled | not profiled | — | nullable |
| `role` | STRING | Role | not profiled | not profiled | — | nullable |
| `read_rule` | STRING | Read rule | not profiled | not profiled | — | nullable |
| `customers_counted` | INT64 | This records the number of customers counted in the health-free line views for the sample. | not profiled | not profiled | — | nullable |
| `counted_on` | STRING | Counted on | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false): a copy-only table; the runner never writes it and the migrated table is not replaced.
- The customer counts were measured once (2026-12-12, job 6bbb949b-eb9f-42c8-95a2-97bc51a59153 for the ranges 0-9 and 20-99) and are typed into the old query. They go stale as customers change.
- The range edges are also kept in `infra/leak_guard/buckets.yaml`. Two copies can drift apart; the test of this folder compares them.
- The rows only list the locked ranges; no customer row of a locked range is read to make or check this table.
- The old table was created with a description option; whether the migrated copy kept a table expiry was not checked here (no table metadata was read).
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `range_low` | 1 | 3 | 0 |
| `hash_range_upper_bound` | 1 | 3 | 0 |
| `sample_name` | syn_sample_name_1 | syn_sample_name_2 | syn_sample_name_3 |
| `role` | syn_role_1 | syn_role_2 | syn_role_3 |
| `read_rule` | syn_read_rule_1 | syn_read_rule_2 | syn_read_rule_3 |
| `customers_counted` | 1 | 3 | 0 |
| `counted_on` | syn_counted_on_1 | syn_counted_on_2 | syn_counted_on_3 |

## Evidence

- TABLES: `4c9d50ad-e164-4cfb-842f-e001439ffab7` (dataset metadata query).
- COLUMNS: `3b09b2ef-a05f-43d7-ab5d-121ad657bf6f` (dataset metadata query).
- COLUMN_FIELD_PATHS: `7f93efb6-97db-4c65-9cad-bdc3ed80ee36` (dataset metadata query).
- TABLE_OPTIONS: `776804fe-79ec-42c8-95a4-8ac5c3a0f002` (dataset metadata query).
- PARTITIONS: `d9656a29-137a-4f55-a6ee-d3a45d05e13c` (dataset metadata query).
- VIEWS: `cb209182-63b2-4c23-bae2-b76d783fca57` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
