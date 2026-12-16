# wmt-rev-cdi-prod.persona_labeling_campaign.campaign_cust_sbu_month_v1

- **Logical names:** `legacy.campaign_cust_sbu_month_v1`
- **Layer/status:** — / —; BigQuery: **BASE TABLE**.
- **What a row means:** "campaign_cust_sbu_month_v1: spend per customer x month by 5 SBUs + other, online and store (coim_rpt_lvl_2, cust_scan_rpt_lvl_0). sql/90_campaign/19s"
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** month_start / cust_uniq_id.
- **Coverage:** 2025-08-01 to 2026-10-01, monthly (partition IDs). Gaps: none (no missing month between first and last).
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 1,639,481,497 rows, 171.0 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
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
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-11-18 |
| Last changed in BigQuery | 2026-11-18 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 62a2e7e7-8ebc-4b5a-9733-70e69c6ef34d) |

## Lineage

BigQuery description: "campaign_cust_sbu_month_v1: spend per customer x month by 5 SBUs + other, online and store (coim_rpt_lvl_2, cust_scan_rpt_lvl_0). sql/90_campaign/19s"

- Downstream: [wmt-rev-cdi-prod.campaign_features_level_1.monthly_customer_spend_by_business_unit_v1](monthly_customer_spend_by_business_unit_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `cust_uniq_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 1 |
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


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `cust_uniq_id` | 1 | 3 | 0 |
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

- TABLES: `773b42e7-d16d-4516-8f60-ab1ab2ac089d` (dataset metadata query).
- COLUMNS: `6803b089-5f44-4930-9fc0-9d16f6553e18` (dataset metadata query).
- COLUMN_FIELD_PATHS: `5c8cb28c-f1fd-4a5f-a393-5cb5db1cf073` (dataset metadata query).
- TABLE_OPTIONS: `2ead557b-3918-4f32-8cf4-59276b76599e` (dataset metadata query).
- PARTITIONS: `1fbce3ed-5d49-49c9-be88-5331e9283eb5` (dataset metadata query).
- VIEWS: `73ef7705-e502-461b-858d-0e2dd8c2d81a` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
