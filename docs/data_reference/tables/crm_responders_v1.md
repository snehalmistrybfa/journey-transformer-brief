# wmt-rev-cdi-prod.campaign_raw.crm_responders_v1

- **Logical names:** `crm_responders@1`
- **Layer/status:** raw / slice_versioned; BigQuery: **CLONE**.
- **What a row means:** One row for each response day, channel, send log id and campaign drop (campaign name and start day): how many visits, page views, orders, units and sales came from CRM click-through.
- **Declared grain:** response_date, channel, campaign_send_log_id, campaign_name, campaign_start_date. This is not a uniqueness test.
- **Partition / cluster:** response_date / channel, campaign_name, campaign_send_log_id.
- **Coverage:** 2025-01-01 to 2026-11-15, daily (partition IDs). Gaps: none (no missing day between first and last).
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** 623,026,614 rows, 95.2 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/crm_responders/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2025-01-01 (column `response_date`) |
| Last date | 2026-11-15 |
| Cadence | daily (partition IDs) |
| Gaps | none (no missing day between first and last) |
| Size of the date range | 684 partitions |
| Other date columns | none |
| Known lag | 1 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | input `legacy.cce_idmap_precut_c0831_v1` known from 2026-08-31 |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 1fe12f90-0dfb-4494-ab2a-0a59384357ab) |

## Lineage

BigQuery description: "campaign_response_v1: responders from crm_visit/order_cmpgn_map_session. sql/90_campaign/13-14 CRM attribution credit (click-through visits and orders), NOT FOR USE AS OUTCOMES of effect designs."

- Spec input `legacy.cce_idmap_precut_c0831_v1`. Lookback 0 days; known_from 2026-08-31.
- Spec input `raw.crm_visit_campaign_map@1`. Lookback 0 days; known_from not set.
- Spec input `raw.crm_order_campaign_map@1`. Lookback 0 days; known_from not set.
- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.campaign_response_v1](campaign_response_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `response_date` | DATE | dt of the map row (session date) | not profiled | not profiled | — | nullable, partition column |
| `channel` | STRING | mv: eml or push | not profiled | not profiled | — | nullable, cluster column 1 |
| `campaign_send_log_id` | STRING | This is the normalized identifier for a campaign send-log record. | not profiled | not profiled | — | nullable, cluster column 3 |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable |
| `campaign_name` | STRING | Campaign name | not profiled | not profiled | — | nullable, cluster column 2 |
| `campaign_start_date` | DATE | Campaign start date | not profiled | not profiled | — | nullable |
| `visits` | INT64 | distinct visit_id | not profiled | not profiled | — | nullable |
| `page_views` | INT64 | visit map rows (one per page view) | not profiled | not profiled | — | nullable |
| `orders` | INT64 | distinct sales_order_num | not profiled | not profiled | — | nullable |
| `units` | INT64 | sum plcd_units over order rows | not profiled | not profiled | — | nullable |
| `campaign_order_sales_amount` | FLOAT64 | This is the sales amount from orders associated with the campaign. | not profiled | not profiled | — | nullable |
| `placed_sales_amount` | FLOAT64 | This is the sales amount for orders placed in the campaign reporting data. | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated v1 table is not replaced. Sample build only: see the known issues.
- The leak guard bans the November PCID-to-customer map, which was created after the cut. It is not a runner input; use only the declared frozen ID map.
- CRM click-through credit (visits and orders after a click), NOT FOR USE AS OUTCOMES of effect designs.
- The order map covers about 3% of online orders and no store orders.
- Rows without a send log id are kept in the old table; here only ids that map to a customer in buckets 0-9 are kept.
- NOT a v1 rebuild of the migrated table: only customers of buckets 0-9 whose id is in the frozen id map are read, while the old builder kept every id. The migrated v1 table stays the real one and this build must not fill it. A faithful full build needs a bucket-range placeholder and a safe way to keep unmapped ids (a later version).
- OWNER DECISION: the id map is frozen at the 2026-08-31 cut (cce_idmap_precut_c0831_v1; orders to 2026-08-31 fill gaps) and is applied to every date in the range. For an earlier date (March, 17 August) a customer can be matched, or given a different customer, from facts known later. Kept as is for v1; not for historical features before 2026-08-31.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `response_date` | 2026-11-15 | 2026-11-06 | 2026-10-06 |
| `channel` | OG | DOTCOM | STORE |
| `campaign_send_log_id` | syn_campaign_sen_1 | syn_campaign_sen_2 | syn_campaign_sen_3 |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `campaign_name` | syn_campaign_nam_1 | syn_campaign_nam_2 | syn_campaign_nam_3 |
| `campaign_start_date` | 2026-11-15 | 2026-11-06 | 2026-10-06 |
| `visits` | 1 | 3 | 0 |
| `page_views` | 1 | 3 | 0 |
| `orders` | 1 | 3 | 0 |
| `units` | 1 | 3 | 0 |
| `campaign_order_sales_amount` | 12.48 | 3.97 | 0.0 |
| `placed_sales_amount` | 12.48 | 3.97 | 0.0 |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
