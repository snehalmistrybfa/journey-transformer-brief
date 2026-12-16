# wmt-rev-cdi-prod.campaign_features_level_1.monthly_customer_spend_by_business_unit_v1

- **Logical names:** `features.level_1.monthly_customer_spend_by_business_unit@1`, `monthly_customer_spend_by_business_unit@1`
- **Layer/status:** features.level_1 / slice_versioned; BigQuery: **CLONE**.
- **What a row means:** For each customer and each calendar month: gross order spend in five business units (food, consumables, hardlines, style, health) and other, for online orders and store trips apart.
- **Declared grain:** customer_id, month_start. This is not a uniqueness test.
- **Partition / cluster:** month_start / customer_id.
- **Coverage:** 2025-08-01 to 2026-10-01, monthly (partition IDs). Gaps: none (no missing month between first and last).
- **Known lag:** 32 days per spec; not a measured freshness guarantee.
- **Rows and size:** 1,639,481,497 rows, 171.0 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/features/level_1/monthly_customer_spend_by_business_unit/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2025-08-01 (column `month_start`) |
| Last date | 2026-10-01 |
| Cadence | monthly (partition IDs) |
| Gaps | none (no missing month between first and last) |
| Size of the date range | 15 partitions |
| Other date columns | none |
| Known lag | 32 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | input `legacy.cce_camp_send_mapstatus_c0831_v3` known from 2026-08-31 |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 2fb1a33a-6e47-40b3-ba3a-f03fc42948e7) |

## Lineage

BigQuery description: "campaign_cust_sbu_month_v1: spend per customer x month by 5 SBUs + other, online and store (coim_rpt_lvl_2, cust_scan_rpt_lvl_0). sql/90_campaign/19s"

- Spec input `legacy.campaign_cust_sbu_month_v1`. Lookback 0 days; known_from not set.
- Spec input `legacy.cce_camp_send_mapstatus_c0831_v3`. Lookback 0 days; known_from 2026-08-31.
- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.campaign_cust_sbu_month_v1](campaign_cust_sbu_month_v1.md).
- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.cce_camp_send_mapstatus_c0831_v3](cce_camp_send_mapstatus_c0831_v3.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 1 |
| `month_start` | DATE | Month start | not profiled | not profiled | — | nullable, partition column |
| `online_food` | FLOAT64 | Online food | not profiled | not profiled | — | nullable |
| `online_consumables` | FLOAT64 | Online consumables | not profiled | not profiled | — | nullable |
| `online_hardlines` | FLOAT64 | Online hardlines | not profiled | not profiled | — | nullable |
| `online_style` | FLOAT64 | Online style | not profiled | not profiled | — | nullable |
| `online_health` | FLOAT64 | Online health | not profiled | not profiled | — | nullable |
| `online_other` | FLOAT64 | Online other | not profiled | not profiled | — | nullable |
| `store_food` | FLOAT64 | Store food | not profiled | not profiled | — | nullable |
| `store_consumables` | FLOAT64 | Store consumables | not profiled | not profiled | — | nullable |
| `store_hardlines` | FLOAT64 | Store hardlines | not profiled | not profiled | — | nullable |
| `store_style` | FLOAT64 | Store style | not profiled | not profiled | — | nullable |
| `store_health` | FLOAT64 | Store health | not profiled | not profiled | — | nullable |
| `store_other` | FLOAT64 | Store other | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false): the runner does not know the old input table name yet (tables/TODO.md); the migrated table is not replaced.
- Same values as the old table for the customers of buckets 0-9 that are in the key table; NOT a rebuild from sources. The old table has no bucket column, so the bucket comes from the key table, which holds the customers of the 2026-08-31 send source only. A customer with spend who never got a send before that cut has no row here.
- The output has one column more than the migrated table: customer_bucket (clustering needs it).
- Same key table date issue as in raw.crm_sent_customer_totals (where the owner decided to keep it): the bucket key table was made at the 2026-08-31 cut and is applied to every month in the range. For an earlier month a customer can be placed in a bucket from facts known later. Kept as is for v1; not for historical features before 2026-08-31. The input has known_from 2026-08-31, so the runner refuses earlier dates.
- The old builder reads two outside order sources (online orders and store trips, with the business unit number and gross order amount) that have no folder in the pipeline. Spend is the sum of the gross order amount over lines.
- The business unit is set by its number: 80000 food, 40000 consumables, 20000 hardlines, 50000 style, 100000 health; every other number or NULL goes to other.
- The date column is the first day of the month. A fill range must contain the first day of every month it wants; a range without one has no rows.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `month_start` | 2026-10-01 | 2026-09-22 | 2026-08-22 |
| `online_food` | 12.48 | 3.97 | 0.0 |
| `online_consumables` | 12.48 | 3.97 | 0.0 |
| `online_hardlines` | 12.48 | 3.97 | 0.0 |
| `online_style` | 12.48 | 3.97 | 0.0 |
| `online_health` | 12.48 | 3.97 | 0.0 |
| `online_other` | 12.48 | 3.97 | 0.0 |
| `store_food` | 12.48 | 3.97 | 0.0 |
| `store_consumables` | 12.48 | 3.97 | 0.0 |
| `store_hardlines` | 12.48 | 3.97 | 0.0 |
| `store_style` | 12.48 | 3.97 | 0.0 |
| `store_health` | 12.48 | 3.97 | 0.0 |
| `store_other` | 12.48 | 3.97 | 0.0 |

## Evidence

- TABLES: `4c9d50ad-e164-4cfb-842f-e001439ffab7` (dataset metadata query).
- COLUMNS: `3b09b2ef-a05f-43d7-ab5d-121ad657bf6f` (dataset metadata query).
- COLUMN_FIELD_PATHS: `7f93efb6-97db-4c65-9cad-bdc3ed80ee36` (dataset metadata query).
- TABLE_OPTIONS: `776804fe-79ec-42c8-95a4-8ac5c3a0f002` (dataset metadata query).
- PARTITIONS: `d9656a29-137a-4f55-a6ee-d3a45d05e13c` (dataset metadata query).
- VIEWS: `cb209182-63b2-4c23-bae2-b76d783fca57` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
