# Data reference for the journey transformer build

> Every table card in `tables/` now has real column names and types (or says plainly that the table is not designed yet), and explicit first and last dates. The cards were checked against BigQuery on 2026-12-16. A coding agent can build the simulator from these cards without seeing BigQuery.

Updated 2026-12-16 by worker dataref02. It builds on the earlier run in `out/` (worker dataref01). Nothing in `out/` was changed.

| What | Count |
| --- | --- |
| Table cards in `tables/` | 419 files: 414 with a BigQuery name, 5 notes for banned source groups |
| Columns read from BigQuery metadata | 330 cards |
| Columns from build SQL, an older migrated copy or a README (table not in BigQuery yet) | 80 cards |
| No column list, because the columns are not designed yet | 4 cards: `campaign_response_training_v1`, `customer_journey_svd_basis_v1`, `customer_persona_v1`, `item_regular_price_v1` |
| Real first and last dates | 269 cards |
| Lookup tables with no date column (creation date given instead) | 69 cards |
| Not built in BigQuery yet | 73 cards |
| Empty for buckets 0-9, or holding other buckets only | 3 cards |

Files at the top level:

- [coverage_timeline.md](coverage_timeline.md): first date, last date, cadence and gaps for every table.
- [label_sources.md](label_sources.md): every label, with exact tables, real columns, keys, filters and gaps.
- [simulator_spec.md](simulator_spec.md): what the simulator must reproduce, with measured numbers.
- [upstream_sources.md](upstream_sources.md): the original tables in other projects, and access status.
- `profile_data/`: the aggregate results behind every number. `billing_dataref02.tsv` has the job ids and bytes of this run; `billing.tsv` has the earlier run.

---

## 1. Join map

The text on each arrow is the real column name.

```mermaid
flowchart LR
    CUST["Customer<br/>customer_id INT64<br/>customer_bucket INT64"]
    PCID["Dated login-id map<br/>cce_idmap_precut_c0531_v1 / c0831_v1<br/>pcid STRING to cust_uniq_id INT64"]
    LINES["Purchase lines<br/>purchase_lines_* and *_order_lines_with_health_v1<br/>visit_date, item_number, group_order_number, visit_number"]
    FUL["Online fulfilment lines<br/>online_fulfilment_lines_with_health_v1<br/>group_order_number"]
    ITEM["Item dimension and map<br/>item_dimension_with_health_v2, item_category_map_v2<br/>source_channel + source_item_id"]
    HIER["Category tree<br/>category_hierarchy_v1<br/>hierarchy_level + node_id"]
    PRICE["Weekly item price<br/>item_weekly_price_v1<br/>item_number + channel + week_start"]
    DAY["Customer-day facts<br/>daily_customer_trips_v1, daily_customer_category_activity_v1, daily_customer_order_days_v3"]
    BROW["Daily browsing<br/>daily_customer_browsing_v4<br/>cut_id + customer_id + event_date"]
    SESS["Session source, 403 today<br/>ecomm_session_daily_summary<br/>cust_id is a PCID"]
    SEND["Sends<br/>campaign_send_history_v3, campaign_sends_v5 and v6<br/>customer_id, send_date, message_id"]
    ACT["CRM events<br/>crm_activity_daily_v1, crm_activity_slim_v1<br/>customer_id, message_id, campaign_send_log_id"]
    CAMP["Campaign list<br/>segment_r_campaigns_v1 = segr_campaign_info_v1<br/>campaign_id, message_ids ARRAY"]
    CLAB["Campaign labels<br/>campaign_department_category_v2, campaign_text_labels_v3<br/>campaign_id"]
    VISIT["CRM visit and order credit, Hive copies<br/>crm_visit_cmpgn_map_session_slim_copy_v1: pg_cust_acct_id<br/>crm_order_campaign_map_v1: sales_order_number"]
    STORE["Store<br/>store_dim.STORE_NBR INT64<br/>geo_store_zip_map_v1.store_number INT64"]
    GEO["Geography<br/>ZIP, ZCTA and county tables"]
    SNAP["Snapshots<br/>customer_track_snapshot_v1<br/>customer_id + snapshot_end_dt"]

    CUST -->|customer_id| LINES
    CUST -->|customer_id| DAY
    CUST -->|customer_id| SNAP
    CUST -->|customer_id + cut_id| BROW
    SESS -->|"LOWER(REPLACE(cust_id,'-','')) = pcid"| PCID
    PCID -->|cust_uniq_id = customer_id| BROW
    LINES -->|"group_order_number, online only"| FUL
    LINES -->|"line_source = source_channel, item_number = source_item_id"| ITEM
    ITEM -->|"canonical_node_id = node_id"| HIER
    LINES -->|"item_number + channel + week of visit_date"| PRICE
    LINES -->|"store_number STRING cast to INT64"| STORE
    STORE -->|store_number| GEO
    CUST -->|customer_id| SEND
    SEND -->|"message_id IN UNNEST(message_ids)"| CAMP
    CAMP -->|campaign_id| CLAB
    SEND -->|"customer_id + message_id + day"| ACT
    VISIT -.->|"pg_cust_acct_id needs the PCID map; sales_order_number has no proved bridge"| PCID
```

Join rules in words:

| Join | Keys | Watch out for |
| --- | --- | --- |
| Customer to anything | `customer_id` INT64. Old `persona_labeling_*` copies call the same id `cust_uniq_id`, and the bucket `bucket` or `bucket_id`. | Filter the bucket first. |
| Purchase line to item | `line_source` (or `channel`) = `source_channel`, and `item_number` = `source_item_id` in `item_dimension_with_health_v2` and `item_category_map_v2`. | Item numbers are INT64. One item number can map to more than one catalog id. |
| Item to category tree | `item_category_map_v2.canonical_node_id` = `category_hierarchy_v1.node_id`, same `taxonomy_version`. | Node ids are STRING. |
| Online line to fulfilment line | `group_order_number` (STRING). | Fulfilment lines are not item grain: one row per order and department group. Do not multiply items. |
| Store line to store | `store_number` is STRING on lines and INT64 in `store_dim.STORE_NBR`. Cast before joining. | `store_dim.POSTAL_CODE` is the store's ZIP, never the customer's home ZIP. |
| Send to campaign | `message_id` in `segment_r_campaigns_v1.message_ids` (ARRAY of STRING). A message in exactly one campaign gets that `campaign_id`. | Many sends have no Segment R campaign. Keep them with `campaign_id` NULL and type `untyped`. |
| Send to open, click, unsubscribe | `customer_id` + `message_id` + `activity_date` on or after `send_date`, in `crm_activity_daily_v1` (2025-12-01 to 2026-05-15) or `crm_activity_slim_v1` (2024-12-01 to 2026-11-17, gap 2025-12-01 to 2026-05-02). | Repeat sends of one message to one customer cannot be told apart by these keys. |
| Browsing to customer | `daily_customer_browsing_v4` already has `customer_id`. Pick one `cut_id` (`c0531` or `c0831`). | Each cut holds the same days again. Never add the two. |
| CRM visit or order credit | `pg_cust_acct_id` is a login id (PCID), not `customer_id`. `sales_order_number` is not `group_order_number`. | No proved bridge. Not used by the model. |

---

## 2. Bucket rule

- Every customer has a bucket from 0 to 999: `MOD(ABS(FARM_FINGERPRINT(CAST(customer_id AS STRING))), 1000)`.
- Pipeline tables store it as `customer_bucket` (INT64). Old copies call it `bucket` or `bucket_id`.
- Some raw tables have no bucket column (`customer_track_snapshot_v1`, `crm_activity_daily_v1`, `crm_engagement_daily_v1`, `daily_customer_order_days_v3`). Compute the bucket with the formula in a subquery, then filter on it.
- The pipeline reads buckets **0-9 only**. Buckets 10-19 and 160-179 are held-back samples and must never be read. Buckets 20-159 exist in some old copies for other studies.
- The `split_role` in `campaign_sends_*` and `customer_day_rows_v2` comes from the bucket: 0-4 `fit`, 5-6 `early_stop`, 7-8 `tune`, 9 `calibrate`. It is a model split, not a treatment or control group.

---

## 3. Time rules (as-of and known_from)

- A feature for anchor day `S` may use facts dated up to `S-1` only. A `W`-day window is `[S-W, S-1]`.
- A label for anchor day `d` uses `[d+1, d+N]`. The send day or anchor day itself is not in the window.
- `known_lag_days` (in each spec) says how many days after the event a fact can be used. It is a rule, not a measured delay. Most raw line tables use 1 day.
- `known_from` on a spec input is the day the input was frozen. The runner refuses a build that starts before it. The big ones:
  - The send source `cce_camp_send_spine_c0831_v3` (read by `campaign_send_history_v3` and `campaign_sends_v5`/`v6`) is known from **2026-08-31**.
  - The login-id maps `cce_idmap_precut_c0531_v1` and `cce_idmap_precut_c0831_v1` are known from **2026-05-31** and **2026-08-31**. Browsing rows of a cut are only usable from that cut date on.
  - The campaign type and department labels were made on **2026-12-12** and have no `known_from` yet. Using them for earlier sends is an open owner question.
- A missing day is not a zero. Mask a feature when a day it needs has no data.
- Past response becomes a feature only after its label window has closed.

---

## 4. Date coverage of the main sources

All dates checked on 2026-12-16. "No gap" means every day between first and last has rows. Full list: [coverage_timeline.md](coverage_timeline.md).

| Source | First | Last | Cadence | Gaps and notes |
| --- | --- | --- | --- | --- |
| `csol_v4_online`, `csol_v4_store` (outside raw lines) | 2023-08-01 | 2026-12-14 | daily | no gap |
| `purchase_lines_health_free_v1` | 2024-06-01 | 2026-08-31 | daily rows, monthly partitions | no gap; health lines removed |
| `purchase_lines_older_with_health_v1` | 2024-06-01 | 2025-08-31 | daily rows, monthly partitions | no gap |
| `online_order_lines_with_health_v1`, `store_order_lines_with_health_v1` | 2025-09-01 | 2026-11-30 | daily rows, monthly partitions | no gap |
| `online_fulfilment_lines_with_health_v1` | 2025-09-01 | 2026-11-30 | daily rows, monthly partitions | no gap |
| `purchase_lines_with_health_v1` (view) | 2024-06-01 | 2026-11-30 | daily | stitched: older era to 2025-08-31, newer era from 2025-09-01 |
| `daily_customer_category_activity_v1`, `daily_customer_trips_v1` | 2024-06-01 | 2026-11-30 | daily | no gap |
| `daily_customer_order_days_v3` | 2024-12-01 | 2026-11-15 | daily | no gap |
| `daily_customer_activity_with_health_v1` | 2025-03-01 | 2026-11-30 | daily | no gap |
| `item_weekly_price_v1` | 2025-08-30 | 2026-11-28 | weekly (weeks start Saturday) | no gap |
| `daily_customer_browsing_v4` | 2025-08-01 | 2026-08-31 | daily | no gap; cut `c0531` ends 2026-05-31 |
| `campaign_outcomes_v3` (sends with labels) | 2024-12-01 | 2026-08-31 | daily `send_date` | no gap |
| `crm_activity_daily_v1` | 2025-12-01 | 2026-05-15 | daily | no gap |
| `crm_activity_slim_v1` | 2024-12-01 | 2026-11-17 | daily | **gap 2025-12-01 to 2026-05-02**, which `crm_activity_daily_v1` fills |
| `crm_engagement_daily_v1` | 2025-08-03 | 2026-10-31 | daily | no gap |
| `crm_campaign_daily_v1` | 2025-01-01 | 2026-11-15 | daily | no gap |
| `crm_visit_cmpgn_map_session_slim_copy_v1` | 2025-05-01 | 2026-11-30 | daily | no gap; one-time copy |
| `crm_order_campaign_map_v1` | 2024-02-01 | 2026-12-10 | daily | no gap; one-time Hive copy, copy date not recorded |
| `segment_r_campaigns_v1` (880 campaigns) | 2025-11-04 | 2026-11-23 | `campaign_start` values | a day without a campaign start is normal |
| `customer_track_snapshot_v1` | 2024-05-03 | 2026-07-31 | 10 snapshots about 13 weeks apart | 2024-05-03, 2024-08-02, 2024-11-01, 2025-01-31, 2025-05-02, 2025-08-01, 2025-10-31, 2026-01-30, 2026-05-01, 2026-07-31 |
| `daily_customer_push_optin_v1` | 2026-07-30 | 2026-08-31 | daily | no gap |
| `customer_day_rows_v2` (anchors) | 2024-06-04 | 2026-12-26 | 196 sampled anchor days | sampled, not daily |
| `customer_day_walmart_plus_signup_outcomes_v2` | none | none | empty | **0 rows in buckets 0-9** |
| `ecomm_session_daily_summary` (session source) | 2023-09-01 or earlier | 2026-12-07 or later | daily | **a real read returns 403 on 2026-12-16** |

---

## 5. Facts checked on 2026-12-16

Each fact has its job id. The detail is in the table cards.

- **Walmart+ membership code** (`customer_track_snapshot_v1.customer_walmart_plus_membership_code`): 1 and 2 = paid member, 3 = free trial, 4 = not a member now but with past Walmart+ traces (our best reading), 5 = never a member, NULL = not scored. No official code list was found. Job 40818ab1-dccb-4935-9df3-5187f3f83538. See [customer_track_snapshot_v1](tables/customer_track_snapshot_v1.md).
- **App orders:** `platform_type = 'APP'` on `online_order_lines_with_health_v1` marks an app order (85.5 in 100 online lines in October 2026: iPhone 61.5, Android 24.0). `'CORESITE'` is the website. `marketing_vehicle` is a traffic source, not the app flag. On fulfilment lines the flag is `platform_type_bucketed` (`APP`, `WEB`, `OTHER`). Store lines have no app flag. Job 6a6945a0-89e8-4666-b356-42070f905558.
- **Fulfilment values:** `fulfillment_method` is `delivery`, `pickup` or `ship` online, and always `in_store` on store lines. It summarises `fulfillment_type_id`: 7 scheduled delivery, 9 express delivery, 11 in-home, 6 scheduled pickup, 8 express pickup, 14 unscheduled pickup, 15 unscheduled delivery (shipping). Jobs 6a6945a0-89e8-4666-b356-42070f905558, f163885c-1d50-485e-8af6-aa7574ea643e, 13358932-4fa6-4bf3-847b-c389f7204d60.
- **Browsing** (`daily_customer_browsing_v4`, same rows as `cce_daily_cust_browse_v4`): the key is cut, customer, day and category node, but every row is the site level (`'site'`, `'all'`). Columns with values: page views, search, add-to-cart count, sessions, checkout attempts, session orders. `sessions_email` and `sessions_push` are always NULL. No item column and no app or platform column. 2025-08-01 to 2026-08-31. Job 147af42e-4d0f-4fba-a3d9-51e42f8253c6.
- **Item-level clickstream** exists only as two tiny extracts: `cdi_anallytics_ms.acc_page_clickstream` (42,286 rows, 2025-07-28 to 2025-08-03) and `cdi_anallytics_ms.cpc_clickstream` (306 rows, 2025-08-06 to 2025-08-08). Their item id column is empty on every row (job 336755e9-2dd7-42d6-bd57-7ac759c0ebb4). `cdi_dqg_biglake.interactions_l3_session_stats_daily` is external, session-level and keyed by `cbbid_set`, which needs the banned `cust_decode_cbbid` map. `wmt-ecomm-analytics.ecomm_traffic.ecomm_session_daily_summary` returns 403.
- **CRM Hive copies:** `persona_labeling_campaign.crm_visit_cmpgn_map_session_slim_copy_v1` has `dt`, `mv`, `pg_cust_acct_id`, `campaign_name`, `campaign_start_dt`, `visit_id`. `crm_order_campaign_map_v1` is a one-time Hive copy, and the copy date is not recorded.
- **The Walmart+ sign-up label view is empty:** `campaign_labels.customer_day_walmart_plus_signup_outcomes_v2` returns 0 rows in buckets 0-9 (job ed933e88-e3cf-4cc9-b1bf-9e17dfdc3641).

---

## 6. Spec names that differ from the real tables

Some build.sql files use new column names that the migrated BigQuery tables do not have yet. Code written against the spec will fail on the real table. Use the real name, or map it.

| Table | Name in build.sql | Real name in BigQuery |
| --- | --- | --- |
| `daily_customer_trips_v1` | `activity_date`, `trip_count` | `event_date`, `trip_count_including_health` |
| `daily_customer_order_days_v3` | `activity_date`, `order_count`, `online_order_count`, `store_order_count`, `line_count`, `spend_total` | `d`, `orders`, `online_orders`, `store_orders`, `order_lines`, `spend`; no `customer_bucket` column |
| `daily_customer_category_activity_v1` | `activity_date`, `node_id`, `any_online_line`, `any_pharmacy_line` | `event_date`, `hierarchy_node_id`, `online_flag`, `is_prescription` |
| `campaign_sends_v1` to `v5` | `row_date`, `cap_q`, `cut_id` | `send_row_date`, `quarterly_send_sample_cap`, `cut_date` |
| `campaign_send_history_v3` | `customer_send_id`, `message_send_id`, `campaign_id`, `cut_id` | not present; it has `send_rows`, `source`, `cut_date`, `campaign_id_count` |
| `campaign_send_match_status_v3` | `n_pcid_feb26`, `n_pcid_fill` | `february_2026_customer_mapping_count`, `fallback_customer_mapping_count` |
| `customer_returns_cancels_v2`, `customer_data_store_store_v2` | `as_of_date`, `max_input_known_date` | not present |

---

## 7. Banned sources

Listed only. No values were read.

| Source | Why |
| --- | --- |
| `cust_decode_cbbid` | identity decode from CBB id; restricted |
| `customer_geo_keys_v1`, `v2`, `v3` and `cce_geo_cust_keys_v1` to `v3` | home geography built in a way that is not approved |
| preferred-store proxy | stands in for home location; not approved |
| ethnicity, religion and language tables | sensitive traits; never model inputs |

`customer_geo_keys_v4` is the approved home-geography table, but it is not built in BigQuery yet.

---

## 8. How to read a table card

Each card has: BigQuery name, layer and status, what one row means, grain, partition and cluster columns, rows and size, a **Dates** table (first, last, cadence, gaps, known lag, known_from, created, last changed, evidence), lineage, a column table (name, type, description, null share, distinct, range or top values, notes), checked facts where they exist, synthetic example rows (marked SYNTHETIC), quirks and traps, and evidence job ids.

- "Schema source" in each card says where the columns came from: BigQuery, build.sql, an older migrated copy, or a README.
- A type described as guessed comes from the same column name elsewhere in our datasets.
- "not profiled" means no value query was run for that column. It is not a zero.
- A description starting "From the name:" means no written description exists anywhere; it only restates the column name.
