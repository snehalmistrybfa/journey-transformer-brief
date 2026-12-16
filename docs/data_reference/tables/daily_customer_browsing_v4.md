# wmt-rev-cdi-prod.campaign_features_level_1.daily_customer_browsing_v4

- **Logical names:** `daily_customer_browsing@4`, `features.level_1.daily_customer_browsing@4`
- **Layer/status:** features.level_1 / slice_versioned; BigQuery: **CLONE**.
- **What a row means:** For each customer and each day with signed-in browsing on the site: page views, searches, add-to-cart events, sessions, checkout attempts and orders placed in a session.
- **Declared grain:** cut_id, customer_id, customer_bucket, event_date, hierarchy_level, hierarchy_node_id. This is not a uniqueness test.
- **Partition / cluster:** event_date / cut_id, customer_bucket, customer_id.
- **Coverage:** 2025-08-01 to 2026-08-31, daily (partition IDs). Gaps: none (no missing day between first and last).
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** 744,110,430 rows, 65.3 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/features/level_1/daily_customer_browsing/spec.yaml` (see sibling README and SQL)
- **Profile:** 642ba657-d8db-4ebf-a4e4-e10c5fbfe5ee.

## Dates

| Item | Value |
| --- | --- |
| First date | 2025-08-01 (column `event_date`) |
| Last date | 2026-08-31 |
| Cadence | daily (partition IDs) |
| Gaps | none (no missing day between first and last) |
| Size of the date range | 396 partitions |
| Other date columns | none |
| Known lag | 1 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | input `legacy.cce_daily_cust_browse_v4` known from 2026-08-31 |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 2fb1a33a-6e47-40b3-ba3a-f03fc42948e7) |

## Lineage

BigQuery description: "Plan v3 item 3.0a browse rollup v4 (replaces v3, which also used coim_precut map rows; and v2, linked by the November pcid map). Only pre-cut map rows with map_source = feb26 are used (Gate G1 C1/C3). Grain (cut_id, cust_uniq_id, bucket_id, event_date, hier_level, hier_node_id); site level only (hier_level='site', hier_node_id='all'). Source: raw wmt-ecomm-analytics.ecomm_traffic.ecomm_session_daily_summary (signed-in sessions, pcid in cust_id), via work table persona_labeling_scratch.cce_browse_v3_work_pcid_day. cut_id='c0531': days 2025-08-01..2026-05-31, pcid linked through persona_labeling_campaign.cce_idmap_precut_c0531_v1. cut_id='c0831': days 2025-08-01..2026-08-31, pcid linked through persona_labeling_campaign.cce_idmap_precut_c0831_v1. Buckets 0-9 and 20-64 (from the map). pv = item_pv_cnt, search = search_pv_cnt, atc = a2c_cnt, sessions = session count, checkout_attempts = checkout_attempt_cnt, session_orders = sessn_plcd_order_cnt. sessions_email/push always NULL (never logged). max_source_date = event_date when the day has any activity, else NULL. Browse only, no store lines. sql=features/rollups/cce_daily_cust_browse_v4/build.sql"

- Spec input `legacy.cce_daily_cust_browse_v4`. Lookback 0 days; known_from 2026-08-31.
- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.cce_daily_cust_browse_v4](cce_daily_cust_browse_v4.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `cut_id` | STRING | From the name: cut id. | 0.000 | 1 | — | nullable, cluster column 1 |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | 0.000 | 194161 | — | nullable, cluster column 3 |
| `customer_bucket` | INT64 | Customer bucket | 0.000 | 10 | — | nullable, cluster column 2 |
| `event_date` | DATE | From the name: event date. | 0.000 | 1 | — | nullable, partition column |
| `hierarchy_level` | STRING | Identifies the level of the hierarchy assigned to the campaign or category node. | 0.000 | 1 | — | nullable |
| `hierarchy_node_id` | STRING | Holds the identifier for the hierarchy node assigned to the campaign or category. | 0.000 | 1 | — | nullable |
| `page_views` | INT64 | This is the number of page views recorded for the customer on the browse event date. | 0.000 | 221 | — | nullable |
| `search` | INT64 | Search | 0.000 | 263 | — | nullable |
| `add_to_cart_count` | FLOAT64 | This records the number of add-to-cart actions in the customer's browse activity for the event date. | 0.000 | 196 | mean 3.591, p50 0, p95 21 | nullable |
| `sessions` | INT64 | Sessions | 0.000 | 46 | mean 2.152, p50 1, p95 6 | nullable |
| `sessions_email` | INT64 | Sessions email | not profiled | not profiled | — | nullable |
| `sessions_push` | INT64 | Sessions push | not profiled | not profiled | — | nullable |
| `checkout_attempts` | INT64 | Checkout attempts | 0.000 | 25 | — | nullable |
| `session_orders` | INT64 | Session orders | 0.488 | 12 | mean 0.332, p50 0, p95 1 | nullable |
| `max_source_date` | DATE | Max source date | 0.000 | 1 | — | nullable |

## Checked on 2026-12-16: what this table really holds

Job 147af42e-4d0f-4fba-a3d9-51e42f8253c6 (16.5 GB), buckets 0-9, counts rounded to 100. Results: `profile_data/checks_20261216/browsing_v4_levels_and_months.tsv`.

- **Grain:** one row per cut, customer, day and category node (`hierarchy_level`, `hierarchy_node_id`). But in practice every row is `hierarchy_level = 'site'`, `hierarchy_node_id = 'all'`. There are **no category rows** in either cut. So it is one row per customer per day with any signed-in browsing.
- **Columns with values:** `page_views` (item page views), `search`, `add_to_cart_count` (FLOAT64), `sessions`, `checkout_attempts`, `session_orders`, `max_source_date`.
- **Always NULL:** `sessions_email` and `sessions_push` (0 non-NULL rows in both cuts).
- `session_orders` is NULL on about 48 in 100 rows (NULL means no order count, not zero; treat as 0 only if you decide so on purpose).
- **No item column and no app/platform column.** You cannot tell which items a customer looked at, or app versus web, from this table.
- **Dates:** cut `c0831`: 2025-08-01 to 2026-08-31, 396 days, no missing day, about 76,660,000 rows in buckets 0-9. Cut `c0531`: 2025-08-01 to 2026-05-31, 304 days, no missing day, about 58,668,900 rows. The two cuts hold the same days up to 2026-05-31; pick one.
- **Activity:** about 770,000 to 880,000 browsing customers a month in buckets 0-9 (peak 2025-12: about 881,600). A browsing customer browses on a median of 4 to 5 days a month; the 95th percentile is 21 to 25 days.
- **Upstream:** `wmt-ecomm-analytics.ecomm_traffic.ecomm_session_daily_summary` (one row per session). A real read of it returns 403 today (owner check 2026-12-16); its dry run still passes. So this table cannot be rebuilt or extended now.
- **Item-level clickstream** exists only as tiny one-off extracts: `cdi_anallytics_ms.acc_page_clickstream` (42,286 rows, 2025-07-28 to 2025-08-03) and `cdi_anallytics_ms.cpc_clickstream` (306 rows, 2025-08-06 to 2025-08-08); both have the item id column empty. `cdi_dqg_biglake.interactions_l3_session_stats_daily` is session-level, external, and keyed by `cbbid_set`, which needs the banned `cust_decode_cbbid` map.

## Quirks and traps

- Switched off (enabled: false): the runner does not know the old input table name yet (tables/TODO.md); the migrated table is not replaced.
- Same rows and values as the old table for buckets 0-9; NOT a rebuild from sources. The old table holds buckets 0-9 and 20-64; only 0-9 is read.
- One slice per cut: the same customer and day can appear once for each cut_id (each cut links sessions to customers through its own frozen ID map, rows up to that cut's date). A reader must choose one cut_id; never add the slices.
- Only ID map rows with map_source feb26 are used (rule G1 C1/C3). The older browse tables (v1, v2, v3) are banned (leak guard banned_tables).
- Sessions with an email or push link are never logged: sessions_email and sessions_push are always NULL.
- add_to_cart_count is a floating point column in the old table (the other counts are whole numbers). Kept as written.
- The sessions come from the work table persona_labeling_scratch.cce_browse_v3_work_pcid_day (a signed-in session summary), which has no folder in the pipeline.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `cut_id` | c0831 | c0831 | c0531 |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `customer_bucket` | 3 | 7 | 0 |
| `event_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `hierarchy_level` | site | site | site |
| `hierarchy_node_id` | all | all | all |
| `page_views` | 1 | 3 | 0 |
| `search` | 1 | 3 | 0 |
| `add_to_cart_count` | 12.48 | 3.97 | 0.0 |
| `sessions` | 1 | 3 | 0 |
| `sessions_email` | 1 | 3 | 0 |
| `sessions_push` | 1 | 3 | 0 |
| `checkout_attempts` | 1 | 3 | 0 |
| `session_orders` | 1 | 3 | 0 |
| `max_source_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |

## Evidence

- TABLES: `4c9d50ad-e164-4cfb-842f-e001439ffab7` (dataset metadata query).
- COLUMNS: `3b09b2ef-a05f-43d7-ab5d-121ad657bf6f` (dataset metadata query).
- COLUMN_FIELD_PATHS: `7f93efb6-97db-4c65-9cad-bdc3ed80ee36` (dataset metadata query).
- TABLE_OPTIONS: `776804fe-79ec-42c8-95a4-8ac5c3a0f002` (dataset metadata query).
- PARTITIONS: `d9656a29-137a-4f55-a6ee-d3a45d05e13c` (dataset metadata query).
- VIEWS: `cb209182-63b2-4c23-bae2-b76d783fca57` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
