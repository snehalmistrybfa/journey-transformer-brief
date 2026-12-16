# wmt-rev-cdi-prod.campaign_features_level_1.customer_id_map_v1

- **Logical names:** `customer_id_map@1`, `features.level_1.customer_id_map@1`
- **Layer/status:** features.level_1 / migrated_copy_only; BigQuery: **BASE TABLE**.
- **What a row means:** The frozen map from a send log id (the old `pcid`) to one customer and that customer's bucket, made before each cut (2026-05-31 and 2026-08-31).
- **Declared grain:** cut_date, campaign_send_log_id. This is not a uniqueness test.
- **Partition / cluster:** cut_date / customer_bucket, customer_id.
- **Coverage:** 2026-05-31 to 2026-08-31, irregular snapshots (2 dates, median 92 days apart) (partition IDs). Gaps: all dates: 2026-05-31, 2026-08-31.
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 76,397,656 rows, 4.9 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/features/level_1/customer_id_map/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2026-05-31 (column `cut_date`) |
| Last date | 2026-08-31 |
| Cadence | irregular snapshots (2 dates, median 92 days apart) (partition IDs) |
| Gaps | all dates: 2026-05-31, 2026-08-31 |
| Size of the date range | 2 partitions |
| Other date columns | none |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 2fb1a33a-6e47-40b3-ba3a-f03fc42948e7) |

## Lineage

BigQuery description: "1.2.A5 frozen pre-cut pcid -> cust_uniq_id map, cut 2026-05-31; feb26 snapshot wins, coim_precut fills gaps; strict 1-to-1 per source; buckets 0-9 and 20-159 only; sql harness/sql/a5_idmap/build_c0531.sql"


## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `customer_bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable, cluster column 1 |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 2 |
| `map_source` | STRING | Map source | not profiled | not profiled | — | nullable |
| `campaign_send_log_id` | STRING | This is the normalized identifier for a campaign send-log record. | not profiled | not profiled | — | nullable |
| `cut_date` | DATE | Cut date | not profiled | not profiled | — | nullable, partition column |

## Quirks and traps

- Switched off (enabled: false): a copy-only table; the runner never writes it and the migrated table is not replaced.
- The inventory pointed at the wrong builder file (a test). The real builders are `harness/sql/a5_idmap/build_c0531.sql` and `build_c0831.sql`.
- The two slices are told apart by the `cut_date` column. The names file marks the merge with the cut ids `cut_2026_05_31` and `cut_2026_08_31` but lists no `cut_id` column, so no such column is assumed here.
- The order records filled the gaps up to and including the cut day (`visit_date <= cut`), so a pre-cut map holds facts from the cut day itself.
- Only buckets 0-9, 20-119 and 120-159 were kept: other buckets need a later version.
- Both source tables live in project `wmt-mnm-core-intel` and are live tables; their rows can change after the map was made. Another order table of the same schema (`coim_rpt_lvl_4_wplus_cust_id`) was restated in December 2026 according to the leak guard register; whether `coim_rpt_lvl_2_cbb_id` was also restated was not checked, so the order-record fill may not repeat exactly today.
- The old tables sit in the scratch dataset (`persona_labeling_scratch`); the migrated copies are in `persona_labeling_campaign` before they move. Whether the copy kept a table expiry was not checked here (no table metadata was read).

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `customer_bucket` | 3 | 7 | 0 |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `map_source` | syn_map_source_1 | syn_map_source_2 | syn_map_source_3 |
| `campaign_send_log_id` | syn_campaign_sen_1 | syn_campaign_sen_2 | syn_campaign_sen_3 |
| `cut_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |

## Evidence

- TABLES: `4c9d50ad-e164-4cfb-842f-e001439ffab7` (dataset metadata query).
- COLUMNS: `3b09b2ef-a05f-43d7-ab5d-121ad657bf6f` (dataset metadata query).
- COLUMN_FIELD_PATHS: `7f93efb6-97db-4c65-9cad-bdc3ed80ee36` (dataset metadata query).
- TABLE_OPTIONS: `776804fe-79ec-42c8-95a4-8ac5c3a0f002` (dataset metadata query).
- PARTITIONS: `d9656a29-137a-4f55-a6ee-d3a45d05e13c` (dataset metadata query).
- VIEWS: `cb209182-63b2-4c23-bae2-b76d783fca57` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
