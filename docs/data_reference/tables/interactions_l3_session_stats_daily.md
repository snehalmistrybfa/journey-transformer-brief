# wmt-rev-cdi-prod.cdi_dqg_biglake.interactions_l3_session_stats_daily

- **Logical names:** none (outside the pipeline).
- **Layer/status:** outside source; BigQuery: **EXTERNAL** (BigLake over files in Cloud Storage).
- **What a row means:** one site session: first and last request time, landing page and referral, and counts of product, browse, add-to-cart and topic pages.
- **Declared grain:** `session_id` (not checked).
- **Partition / cluster:** not visible in metadata (external table).
- **Coverage:** not measured. The table is external, so a date query bills the whole file set; it was not run.
- **Known lag:** unknown.
- **Rows and size:** not stored in BigQuery (external).
- **Spec:** none.
- **Profile:** not profiled (external table, and the customer key needs a banned map).

## Dates

| Item | Value |
| --- | --- |
| First date | unknown (not queried; no date column, times are in `first_rqst_strt_ts` as INT64 epoch values) |
| Last date | unknown |
| Cadence | daily per the table name; not checked |
| Gaps | unknown |
| Known lag | unknown |
| known_from | not applicable; not usable (see below) |
| Evidence | INFORMATION_SCHEMA.COLUMNS job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; dry run passes (0 bytes shown, as for every external table) |

## Why it is not usable

- The customer key is `cbbid_set` (an array of CBB ids). Turning a CBB id into our `customer_id` needs `cust_decode_cbbid`, which is **BANNED**.
- It is session-level only. There is no item id.
- External table: a dry run shows 0 bytes, but a real query bills the files it reads.

## Lineage

- Upstream: the site interaction logs (another team's BigLake table). Not read by any pipeline table.

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410).

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `cbbid_set` | ARRAY<STRING> | From the name: cbbid set. | not profiled | not profiled | — | nullable |
| `session_id` | STRING | From the name: session id. | not profiled | not profiled | — | nullable |
| `first_rqst_strt_ts` | INT64 | From the name: first rqst strt ts. | not profiled | not profiled | — | nullable |
| `last_rqst_strt_ts` | INT64 | From the name: last rqst strt ts. | not profiled | not profiled | — | nullable |
| `btc_set` | ARRAY<STRING> | From the name: btc set. | not profiled | not profiled | — | nullable |
| `vtc_set` | ARRAY<STRING> | From the name: vtc set. | not profiled | not profiled | — | nullable |
| `vid_set` | ARRAY<STRING> | From the name: vid set. | not profiled | not profiled | — | nullable |
| `first_landing_page_url` | STRING | From the name: first landing page url. | not profiled | not profiled | — | nullable |
| `first_referral_url` | STRING | From the name: first referral url. | not profiled | not profiled | — | nullable |
| `product_pg_cnt` | INT64 | From the name: product pg cnt. | not profiled | not profiled | — | nullable |
| `browse_pg_cnt` | INT64 | From the name: browse pg cnt. | not profiled | not profiled | — | nullable |
| `atc_pg_cnt` | INT64 | From the name: atc pg cnt. | not profiled | not profiled | — | nullable |
| `topic_pg_cnt` | INT64 | From the name: topic pg cnt. | not profiled | not profiled | — | nullable |
| `total_non_performance_metrics_view` | INT64 | From the name: total non performance metrics view. | not profiled | not profiled | — | nullable |
| `mkt_veh` | STRING | From the name: mkt veh. | not profiled | not profiled | — | nullable |

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.**

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `cbbid_set` | [SYN-CBB-1] | [] | [SYN-CBB-2, SYN-CBB-3] |
| `session_id` | SYN-SESS-1 | SYN-SESS-2 | SYN-SESS-3 |
| `product_pg_cnt` | 4 | 0 | 12 |
| `browse_pg_cnt` | 2 | 1 | 5 |
| `atc_pg_cnt` | 1 | 0 | 3 |
| `mkt_veh` | syn_vehicle_a | syn_vehicle_b | syn_vehicle_a |

## Quirks and traps

- Banned join path (cbbid decode). Do not use.
- External table billing: dry run 0 bytes is not the real cost.

## Evidence

- Columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410 (2026-12-16).
