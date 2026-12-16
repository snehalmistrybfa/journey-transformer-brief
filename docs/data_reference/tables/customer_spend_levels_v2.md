# wmt-rev-cdi-prod.campaign_features_level_2.customer_spend_levels_v2

- **Logical names:** `customer_spend_levels@2`
- **Layer/status:** features.level_2 / migrated_copy_only; BigQuery: **CLONE**.
- **What a row means:** For each customer who made at least one trip in the 365 days up to a cut: spend and trip counts in the window ending at the cut (`*_now`) and in the window before it (`*_earlier`), turned into levels 0 to 4 (none, light, medium, heavy, top) by fixed cut-offs.
- **Declared grain:** customer_id, cut_date, window. This is not a uniqueness test.
- **Partition / cluster:** cut_date / customer_bucket, window, customer_id.
- **Coverage:** 2026-02-28 to 2026-08-31, irregular snapshots (3 dates, median 92 days apart) (partition IDs). Gaps: all dates: 2026-02-28, 2026-05-31, 2026-08-31.
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 65,904,910 rows, 9.6 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/features/level_2/customer_spend_levels_v2/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2026-02-28 (column `cut_date`) |
| Last date | 2026-08-31 |
| Cadence | irregular snapshots (3 dates, median 92 days apart) (partition IDs) |
| Gaps | all dates: 2026-02-28, 2026-05-31, 2026-08-31 |
| Size of the date range | 3 partitions |
| Other date columns | none |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 5d87fdeb-8577-4f1a-afde-dc23a7849832) |

## Lineage

BigQuery description: "plan v3 1.3b: customer x cut x window (d91, d30) levels now / earlier and LABEL level next (lbl_ columns read after the cut by design), includes health lines, frozen pre-2026-06 cut-offs; sql helpers/pop_1_3b/sql/p13b_03_levels.sql"

- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.cce_p5_levels_v2](cce_p5_levels_v2.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `cut_date` | DATE | Cut date | not profiled | not profiled | — | nullable, partition column |
| `send_date` | DATE | From the name: send date. | not profiled | not profiled | — | nullable |
| `window` | STRING | This identifies the analysis window used for the customer level or cutoff measure. | not profiled | not profiled | — | nullable, cluster column 2 |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 3 |
| `customer_bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable, cluster column 1 |
| `spend_now` | FLOAT64 | Spend now | not profiled | not profiled | — | nullable |
| `trips_now` | INT64 | Trips now | not profiled | not profiled | — | nullable |
| `level_trips_now` | INT64 | Level trips now | not profiled | not profiled | — | nullable |
| `level_spend_now` | INT64 | Level spend now | not profiled | not profiled | — | nullable |
| `level_now` | INT64 | Level now | not profiled | not profiled | — | nullable |
| `spend_earlier` | FLOAT64 | Spend earlier | not profiled | not profiled | — | nullable |
| `trips_earlier` | INT64 | Trips earlier | not profiled | not profiled | — | nullable |
| `level_earlier` | INT64 | Level earlier | not profiled | not profiled | — | nullable |
| `label_spend_next` | FLOAT64 | Label spend next | not profiled | not profiled | — | nullable |
| `label_trips_next` | INT64 | Label trips next | not profiled | not profiled | — | nullable |
| `label_level_trips_next` | INT64 | Label level trips next | not profiled | not profiled | — | nullable |
| `label_level_spend_next` | INT64 | Label level spend next | not profiled | not profiled | — | nullable |
| `label_level_next` | INT64 | Label level next | not profiled | not profiled | — | nullable |
| `label_zero_purchase_next` | INT64 | Label zero purchase next | not profiled | not profiled | — | nullable |
| `includes_health_lines` | INT64 | Includes health lines | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated table is not replaced.
- LABEL COLUMNS INSIDE A FEATURE TABLE. `label_spend_next`, `label_trips_next`, `label_level_spend_next`, `label_level_trips_next`, `label_level_next` and `label_zero_purchase_next` are computed from the days AFTER the cut. Never read them as features. A feature reader must use only the `*_now` and `*_earlier` columns, `level_now` and `level_earlier`.
- The date column of the migrated table is named `send_date`. It holds the old `row_date`, which is the cut day plus one (the as-of date), not a send date.
- Look-ahead in the levels for two cuts. The cut-offs table (`customer_level_cutoffs@2`) was fitted once on days up to 2026-05-30, buckets 0-4. For the cuts 2026-02-28 and 2026-05-31 the cut-offs therefore use days after the cut. Only the cut 2026-08-31 (as-of 2026-09-01) is clean.
- Population: a customer has rows only when they had at least one trip in the 365 days up to the cut.
- The old table holds buckets 0-9 and 20-64.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `cut_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `send_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `window` | syn_window_1 | syn_window_2 | syn_window_3 |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `customer_bucket` | 3 | 7 | 0 |
| `spend_now` | 12.48 | 3.97 | 0.0 |
| `trips_now` | 1 | 3 | 0 |
| `level_trips_now` | 1 | 3 | 0 |
| `level_spend_now` | 1 | 3 | 0 |
| `level_now` | 1 | 3 | 0 |
| `spend_earlier` | 12.48 | 3.97 | 0.0 |
| `trips_earlier` | 1 | 3 | 0 |
| `level_earlier` | 1 | 3 | 0 |
| `label_spend_next` | 12.48 | 3.97 | 0.0 |
| `label_trips_next` | 1 | 3 | 0 |
| `label_level_trips_next` | 1 | 3 | 0 |
| `label_level_spend_next` | 1 | 3 | 0 |
| `label_level_next` | 1 | 3 | 0 |
| `label_zero_purchase_next` | 1 | 3 | 0 |
| `includes_health_lines` | 1 | 3 | 0 |

## Evidence

- TABLES: `f25fdd9c-3b3e-4055-b627-64772fd82835` (dataset metadata query).
- COLUMNS: `b8ce7dd1-4de6-418b-ba8f-eaafc96ba518` (dataset metadata query).
- COLUMN_FIELD_PATHS: `282a95a4-7d4f-4a9c-bbc8-2c763a21b491` (dataset metadata query).
- TABLE_OPTIONS: `851501d4-2bb7-4a37-9b83-bfa45ce54045` (dataset metadata query).
- PARTITIONS: `cf7ff785-fdee-4fba-b2f2-4a8003399f3c` (dataset metadata query).
- VIEWS: `50bc1010-bb2f-4cb5-b58f-12dace6e5651` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
