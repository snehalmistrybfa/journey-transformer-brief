# wmt-rev-cdi-prod.campaign_labels.campaign_credited_order_dollars_as_of_cut_v4

- **Logical names:** `campaign_credited_order_dollars_as_of_cut@4`
- **Layer/status:** labels / slice_versioned; BigQuery: **BASE TABLE**.
- **What a row means:** For each online order that a campaign got credit for, the health-free dollars of the order **as known on a cut day**: lines, returns and credits are filtered to the cut before they are added up, so a credit or return after the cut cannot reach the row.
- **Declared grain:** cut_date, customer_id, order_id. This is not a uniqueness test.
- **Partition / cluster:** cut_date / customer_bucket, customer_id.
- **Coverage:** 2026-05-31 to 2026-08-31, irregular snapshots (2 dates, median 92 days apart) (partition IDs). Gaps: all dates: 2026-05-31, 2026-08-31.
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** 6,203,769 rows, 1.2 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/labels/campaign_credited_order_dollars_as_of_cut_v4/spec.yaml` (see sibling README and SQL)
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
| Known lag | 1 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | input `raw.online_order_lines_health_free@1` known from 2026-08-31; input `raw.crm_order_campaign_map@1` known from 2026-11-15 |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 09fad5c5-7605-469b-ac1c-5fa88d0185c4) |

## Lineage

BigQuery description: "1.4a r3 v4: AS-OF 2026-05-31: lines, returns and credits filtered to <= cut before summing. Uses RULE.health_free_lines.v1 (depts 38/40/49/50 + PHARMACY). Order dollars start 2025-09-01 due to source coverage - do not treat earlier dates as 0 dollars spend. One row per customer x order; shared_order rows (order number on 2+ customers) are set aside: ambiguous = TRUE; ambiguous also when ANY retained credit is outside 0..1 days after the order; buckets 0-9, 20-99; sql harness/sql/send_spine_1_4a/r3/gen_r3.py"

- Spec input `raw.online_order_lines_health_free@1`. Lookback 30 days; known_from 2026-08-31.
- Spec input `raw.crm_order_campaign_map@1`. Lookback 0 days; known_from 2026-11-15.

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `ambiguous` | BOOL | Ambiguous | not profiled | not profiled | — | nullable |
| `customer_bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable, cluster column 1 |
| `campaigns` | ARRAY<STRUCT<campaign_name STRING, mv STRING, campaign_type STRING, credit_dt DATE, credit_dt_last DATE>> | Campaigns | not profiled | not profiled | — | not null |
| `credit_date` | DATE | Credit date | not profiled | not profiled | — | nullable |
| `credit_date_last` | DATE | Credit date last | not profiled | not profiled | — | nullable |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 2 |
| `dollars_free_gross` | FLOAT64 | Dollars free gross | not profiled | not profiled | — | nullable |
| `dollars_free_net` | FLOAT64 | Dollars free net | not profiled | not profiled | — | nullable |
| `dollars_returned` | FLOAT64 | Dollars returned | not profiled | not profiled | — | nullable |
| `campaign_count` | INT64 | The value counts campaigns associated with the record. | not profiled | not profiled | — | nullable |
| `customer_count_on_order` | INT64 | This counts the customers associated with the order. | not profiled | not profiled | — | nullable |
| `line_count` | INT64 | This is the number of product lines on the customer order. | not profiled | not profiled | — | nullable |
| `campaign_mapping_row_count` | INT64 | This is the number of campaign mapping rows associated with the customer order. | not profiled | not profiled | — | nullable |
| `order_date` | DATE | Order date | not profiled | not profiled | — | nullable |
| `order_id` | STRING | Order id | not profiled | not profiled | — | nullable |
| `shared_order` | BOOL | Shared order | not profiled | not profiled | — | nullable |
| `cut_date` | DATE | Cut date | not profiled | not profiled | — | nullable, partition column |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated version 4 table is not replaced.
- NOT a rebuild of the migrated table: only customers of buckets 0-9 are read, while the old table also held buckets 20-99 (6,203,769 rows in both cuts). The migrated version 4 stays the real one and this build must not fill it.
- The migrated table holds two cuts (2026-05-31 and 2026-08-31) in one table, told apart by `cut_date`; this table keeps that shape (one table per version, `cut_date` in the grain, partition `order_date`). Readers must filter on exactly one `cut_date`. Before a second cut can be written, the runner must count a day as present per (`cut_date`, `order_date`); today it counts per `order_date` only, so the second cut cannot be added yet.
- Credits come from a live copy of a Hive table that was copied once, so a credit that was added to an old day after the cut can still be in a row of an earlier cut. The copy day is not recorded.
- A row exists only for an order that has a credit by the cut. A missing order means 'no credit seen by the cut', not 'never credited'. An order placed on the last 1 day before the cut can still get a credit later.
- customer_count_on_order only counts customers of buckets 0-9, so an order shared with a customer in another bucket is not seen as shared.
- Order dollars start 2025-09-01 because of the source coverage; an earlier day is not 0 dollars of spend.
- Orders dated on the cut day have their 1-day credit window still open at the cut: readers should treat `order_date = cut_date` as not known yet.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `ambiguous` | true | false | false |
| `customer_bucket` | 3 | 7 | 0 |
| `campaigns` | [] | [] | [] |
| `credit_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `credit_date_last` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `dollars_free_gross` | 12.48 | 3.97 | 0.0 |
| `dollars_free_net` | 12.48 | 3.97 | 0.0 |
| `dollars_returned` | 12.48 | 3.97 | 0.0 |
| `campaign_count` | 1 | 3 | 0 |
| `customer_count_on_order` | 1 | 3 | 0 |
| `line_count` | 1 | 3 | 0 |
| `campaign_mapping_row_count` | 1 | 3 | 0 |
| `order_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `order_id` | syn_order_id_1 | syn_order_id_2 | syn_order_id_3 |
| `shared_order` | true | false | false |
| `cut_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |

## Evidence

- TABLES: `5f917853-50ea-4981-a07a-d681441cabcb` (dataset metadata query).
- COLUMNS: `f9617b23-b6bb-466a-b584-b0b4a49e0beb` (dataset metadata query).
- COLUMN_FIELD_PATHS: `2a8607c4-504e-4d7f-a0eb-69fcccc64375` (dataset metadata query).
- TABLE_OPTIONS: `9e6f4d0e-49a0-4f57-9730-2e1c041bd682` (dataset metadata query).
- PARTITIONS: `69c39ba8-feb3-413b-b096-ec884b0698a0` (dataset metadata query).
- VIEWS: `805fcfc8-4995-4e28-9d6b-eccf8f7f855f` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
