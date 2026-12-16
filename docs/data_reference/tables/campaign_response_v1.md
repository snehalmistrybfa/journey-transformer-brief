# wmt-rev-cdi-prod.persona_labeling_campaign.campaign_response_v1

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2025-01-01 to 2026-11-15, daily (partition IDs). Gaps: none (no missing day between first and last).
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 623,026,614 rows, 95.2 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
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
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-11-17 |
| Last changed in BigQuery | 2026-11-17 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 62a2e7e7-8ebc-4b5a-9733-70e69c6ef34d) |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_raw.crm_responders_v1](crm_responders_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `response_date` | DATE | dt of the map row (session date) | not profiled | not profiled | — | nullable, partition column |
| `channel` | STRING | mv: eml or push | not profiled | not profiled | — | nullable, cluster column 1 |
| `pcid` | STRING | normalised PCID; NULL when the map row has none | not profiled | not profiled | — | nullable, cluster column 3 |
| `cust_uniq_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable |
| `campaign_name` | STRING | Campaign name | not profiled | not profiled | — | nullable, cluster column 2 |
| `campaign_start_dt` | DATE | Campaign start date | not profiled | not profiled | — | nullable |
| `visits` | INT64 | distinct visit_id | not profiled | not profiled | — | nullable |
| `page_views` | INT64 | visit map rows (one per page view) | not profiled | not profiled | — | nullable |
| `orders` | INT64 | distinct sales_order_num | not profiled | not profiled | — | nullable |
| `units` | INT64 | sum plcd_units over order rows | not profiled | not profiled | — | nullable |
| `gmv_order` | FLOAT64 | sum gmv_order_amt over order rows (rows split an order by business unit) | not profiled | not profiled | — | nullable |
| `gmv_placed` | FLOAT64 | sum gmv_plcd_amt over order rows | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `response_date` | 2026-11-15 | 2026-11-06 | 2026-10-06 |
| `channel` | OG | DOTCOM | STORE |
| `pcid` | syn_pcid_1 | syn_pcid_2 | syn_pcid_3 |
| `cust_uniq_id` | 1 | 3 | 0 |
| `campaign_name` | syn_campaign_nam_1 | syn_campaign_nam_2 | syn_campaign_nam_3 |
| `campaign_start_dt` | 2026-11-15 | 2026-11-06 | 2026-10-06 |
| `visits` | 1 | 3 | 0 |
| `page_views` | 1 | 3 | 0 |
| `orders` | 1 | 3 | 0 |
| `units` | 1 | 3 | 0 |
| `gmv_order` | 12.48 | 3.97 | 0.0 |
| `gmv_placed` | 12.48 | 3.97 | 0.0 |

## Evidence

- TABLES: `773b42e7-d16d-4516-8f60-ab1ab2ac089d` (dataset metadata query).
- COLUMNS: `6803b089-5f44-4930-9fc0-9d16f6553e18` (dataset metadata query).
- COLUMN_FIELD_PATHS: `5c8cb28c-f1fd-4a5f-a393-5cb5db1cf073` (dataset metadata query).
- TABLE_OPTIONS: `2ead557b-3918-4f32-8cf4-59276b76599e` (dataset metadata query).
- PARTITIONS: `1fbce3ed-5d49-49c9-be88-5331e9283eb5` (dataset metadata query).
- VIEWS: `73ef7705-e502-461b-858d-0e2dd8c2d81a` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
