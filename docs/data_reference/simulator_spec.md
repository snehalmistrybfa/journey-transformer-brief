# Simulator requirements

> The simulator must make synthetic tables with the same names, columns, types, date ranges, gaps and rough sizes as the real ones. This file gives the measured numbers to copy. All numbers are aggregates over buckets 0-9 (about 1 in 100 customers), rounded to 100, checked 2026-12-16.

To scale a count to all customers, multiply by about 100. Raw numbers: `profile_data/rows_per_customer_month_20261216.tsv` and `profile_data/checks_20261216/`.

---

## 1. Calendar to reproduce

- Use the first date, last date and gaps from [coverage_timeline.md](coverage_timeline.md) for every table. Do not fill gaps.
- Gaps that must exist in the simulator:
  - `crm_activity_slim_v1` has no rows from 2025-12-01 to 2026-05-02; `crm_activity_daily_v1` covers 2025-12-01 to 2026-05-15 instead.
  - `customer_track_snapshot_v1` has only 10 snapshot days (2024-05-03, 2024-08-02, 2024-11-01, 2025-01-31, 2025-05-02, 2025-08-01, 2025-10-31, 2026-01-30, 2026-05-01, 2026-07-31).
  - Health lines exist only from 2025-09-01 in the new line tables; before that only in `purchase_lines_older_with_health_v1` (2024-06-01 to 2025-08-31).
  - Browsing ends 2026-08-31 (cut `c0831`) or 2026-05-31 (cut `c0531`).
  - The Walmart+ sign-up label view is empty.
- End dates differ by table: store and online lines end 2026-11-30; order days end 2026-11-15; sends end 2026-08-31 (cut) or 2026-11-17 (CRM slim). Test that code handles a window that runs past a table's last day (the label must be NULL, not 0).

---

## 2. Rows per customer per month (customer tables)

Buckets 0-9, months from 2025-06 (or the table start). "Customers" = customers with at least one row that month.

| Table | Months | Customers per month (low to high) | Median rows per customer | 95th percentile rows per customer | Job |
| --- | --- | --- | --- | --- | --- |
| `purchase_lines_health_free_v1` | 2025-06 to 2026-08 | 978,600 (2026-02) to 1,127,300 (2025-12) | 20 to 22 | 173 to 196 | 940b732e-3681-47e0-8745-b7207fdda294 |
| `store_order_lines_with_health_v1` | 2025-09 to 2026-11 | 934,900 (2026-11) to 1,080,200 (2025-12) | 20 to 22 | 128 to 144 | 4a0eae36-8266-4b0e-b52f-595cb960c8ea |
| `online_order_lines_with_health_v1` | 2025-09 to 2026-11 | 280,300 (2025-09) to 395,000 (2026-11) | 8 to 15 | 146 to 162 | daf7178b-2028-4b6e-996c-fef7964e649b |
| `daily_customer_trips_v1` | 2025-06 to 2026-11 | 983,700 (2026-02) to 1,131,600 (2025-12) | 2 to 3 | 11 to 12 | 858a6e5e-4940-4276-b14c-4152eb4a58c3 |
| `daily_customer_order_days_v3` | 2025-06 to 2026-11 | 754,800 (2026-11, half month) to 1,184,100 (2025-12) | 2 to 3 | 6 to 11 | 53e307c0-5f95-427f-b01f-8768fbe6b945 |
| `daily_customer_category_activity_v1` (all levels) | 2025-06 to 2026-11 | 985,300 (2026-02) to 1,133,500 (2025-12) | 46 to 50 | 310 to 349 | 04c788ab-92b3-405a-bb6b-a51d0dee34df |
| `daily_customer_browsing_v4` (cut `c0831`) | 2025-08 to 2026-08 | 769,100 (2026-02) to 881,600 (2025-12) | 4 to 5 days | 21 to 25 days | 147af42e-4d0f-4fba-a3d9-51e42f8253c6 |
| `campaign_send_history_v3` | 2025-06 to 2026-10 | 693,200 (2026-10) to 809,500 (2025-12) | 30 to 88 | 124 to 244 | 6dfc534d-9dd1-48c7-8ae6-77ea573b3a5b |
| `campaign_outcomes_v3` (capped sends) | 2025-06 to 2026-08 | 720,400 (2026-08) to 808,800 (2025-12) | 9 to 16 | 19 to 35 | 23a5d15a-b714-4f94-b446-8fd654c1bcff |
| `crm_activity_daily_v1` | 2025-12 to 2026-05 | 601,700 (2026-05) to 639,100 (2025-12) | 13 to 45 | 56 to 154 | 5cb5c21d-4900-4f71-acd5-ad1893608294 |
| `crm_engagement_daily_v1` | 2025-08 to 2026-10 | 587,500 (2025-08) to 638,400 (2025-12) | 16 to 27 | 53 to 60 | 53dd0272-83da-479d-b102-11c4ae07e101 |
| `customer_day_rows_v2` (anchors) | 2025-06 to 2026-12 | 883,100 (2026-02) to 1,553,600 (2025-11) | 1 | 2 to 3 | bc442e91-c294-4ca9-a898-6d93608844ad |

What this means for the simulator:

- **Seasonality:** December is the peak month for buying, browsing and sends. February is the low month. Make December about 15 in 100 busier than February.
- **Sparsity:** a typical customer shops on 2 to 3 days a month; 1 in 20 customers shops on 11 or more days.
- **Online is a minority:** about 3 to 4 in 10 monthly shoppers place an online order; online buyers have far more lines per month at the top end (95th percentile about 150).
- **Sends are heavy:** a median customer gets 30 to 88 sends a month in the raw history; the capped send table keeps 9 to 16.

---

## 3. Value mixes to copy

**Online order lines** (October 2026, job 6a6945a0-89e8-4666-b356-42070f905558), share of lines:

| Column | Values |
| --- | --- |
| `channel` | OG 90.1, DOTCOM 9.9 |
| `platform_type` / `app_type` | APP + IPHONE APP 61.5, APP + ANDROID APP 24.0, CORESITE + CORESITE 14.5 |
| `fulfillment_method` + `fulfillment_type_id` + `fulfillment_description` | delivery 7 SCHEDULED_DELIVERY 39.1; pickup 6 SCHEDULED_PICKUP 27.5; delivery 9 EXPRESS_DELIVERY 21.8; ship 15 UNSCHEDULED_DELIVERY 8.4; pickup 14 UNSCHEDULED_PICKUP 1.4; pickup 8 EXPRESS_PICKUP 1.1; delivery 11 INHOME 0.6 |
| `service_name` | SI 94.4, MP 2.8, S2H 2.6, PHARMACY 0.1, 1HRPHOTO 0.1 |
| `marketing_vehicle` | Apps 52.6, SEM 10.6, Affiliates 10.2, DisplayAds 10.0, Organic 8.0, SEO 5.3, Push 2.2, Email 0.6, AEO 0.5, Social 0.2 |

Rule: OG lines are only `delivery` or `pickup`; DOTCOM lines are mostly `ship` with some `pickup`.

**Online fulfilment lines** (October 2026, job 13358932-4fa6-4bf3-847b-c389f7204d60): `walmart_plus_status` PAID 70.8, NULL 27.9, TRIAL 1.3; `platform_type_bucketed` APP 85.1, WEB 14.9, OTHER 0.1.

**Store lines** (2026-10-01 to 2026-10-07, job f163885c-1d50-485e-8af6-aa7574ea643e): `channel` always STORE, `fulfillment_method` always in_store, `platform_type`, `fulfillment_description` and `service_name` always NULL; `scan_type` '0' 99.8, '3' 0.2; `tender_type` codes 8: 44.7, 46: 29.4, 1: 14.2, 2: 6.1, 6: 1.6, 9: 1.5, 20: 1.0, others under 1.

**Walmart+ code on the 2026-07-31 snapshot** (job 40818ab1-dccb-4935-9df3-5187f3f83538), customers in buckets 0-9: code 5 about 2,048,600; code 4 about 333,000; NULL about 225,000; code 1 about 94,300; code 2 about 88,900; code 3 about 6,900. About 7 in 100 scored customers are paid members.

**Browsing** (job 147af42e-4d0f-4fba-a3d9-51e42f8253c6): every row `hierarchy_level = 'site'`, `hierarchy_node_id = 'all'`; `sessions_email` and `sessions_push` always NULL; `session_orders` NULL on about 48 in 100 rows. The earlier profile of 2026-08-31 (job 642ba657-d8db-4ebf-a4e4-e10c5fbfe5ee) gives: sessions mean 2.15, median 1, 95th percentile 6; add-to-cart mean 3.6, median 0, 95th percentile 21.

---

## 4. Keys and ids in the simulator

- Use fake ids with the real types: `customer_id` INT64, `item_number` INT64, `group_order_number` STRING, `visit_number` STRING, `store_number` STRING on lines but INT64 in `store_dim`, `message_id` STRING, `campaign_id` INT64, `pcid` STRING.
- Give each fake customer a bucket using the real formula, and keep it the same in every table.
- Put some customers in buckets 10-19 and 160-179 in the simulator too, so tests can prove the code never reads them.

---

## 5. Design notes from the earlier run

Kept from `out/simulator_spec.md` (worker dataref01). Its section "Not available in this offline reference" is now partly answered by sections 2 and 3 above.


## Contract and clocks

- Load versioned logical and physical names, types (including nested fields), grain, layouts, and dependencies from the repo catalogue/specs and any independently verified schema manifest. Keep the brief's dataset names. `02_data_contract_tables.md` is partial: unnamed or untyped columns are blockers, not permission to invent columns. A migration rename is not evidence that a column is still live. Mark each binding as inventory-observed, repo-declared, brief-only, or unbound. Permit a clearly separate simulator-only adapter for an unbound source. Do not quietly deploy it as production SQL.
- Generate only synthetic facts. Keep stable fictional customer, order, item, session, message, send, store and geography keys. Carry the stored `customer_bucket` consistently across all customer facts. Test BigQuery `MOD(ABS(FARM_FINGERPRINT(CAST(cust_uniq_id AS STRING))),1000)` compatibility rather than silently rehashing. Enforce bucket scope before scans and in the local SQL path. Never read 10–19 or 160–179. Use 0–4 and 20–99 for train, 5–6 early stop, 7–8 tune, 9 calibrate, 120–159 pool only. Keep spare or unapproved buckets disabled. Reserve the brief's last three months of each simulation for time testing. Do not train on the test tail or on labels crossing its start.
- Track event time, partition/build coverage, availability time and cutoff separately. A trailing N-day feature covers `[S-N,S-1]`; only read facts usable by S under the documented lag and `known_from`. Do not fill historical gaps from a later copy. Track source day coverage separately from sparse per-customer activity, including for frozen, weekly, monthly, and snapshot sources. Preserve `ok`, `short_history`, `no_data`, `not_applicable`; keep observed zero, masked NULL, and an absent entity/day distinct. A final partition does not imply label maturity.
- Use the same versioned tables and date-range SQL locally and in production where bindings are verified. Use DuckDB or a BigQuery emulator with a small, tested translation layer. Cover date/timestamp arithmetic, arrays/structs, `UNNEST`, nulls, date-range windows and hashing where used. If the harness substitutes hash or approximate quantile behavior, record the limitation and don't claim BigQuery parity. Generate a seeded CPU profile and a scalable larger profile for GPU tests. Use no external calls or copied real records for fixture generation.

## Source generation and coverage

Here **inventory** means `physical_inventory.tsv` and `view_lineage.tsv`. Dates are inclusive bounds at the displayed precision. Preserve listed gaps and distinguish them from an intentional lack of observed activity. A statement marked **brief** is a design input, not an inventory finding.

| Source | Calendar to reproduce | Shape and behavior to generate, not measured rates |
| --- | --- | --- |
| `purchase_lines_health_free_v1`; `purchase_lines_older_with_health_v1`; store and online `*_order_lines_with_health_v1`; `online_fulfilment_lines_with_health_v1` | Inventory: health-free monthly 2024-06–2026-08; older with-health 2024-06–2025-08; recent store/online with-health and online fulfillment 2025-09–2026-11. | Generate a shared order/visit spine with multiple lines per basket, repeated staples, new items, sparse casual and active shoppers, transitions in cadence, seasonality, quantities, price changes, signed returns and cancel cases. Health-free omits health lines. Preserve separate fulfillment segment grain; include joinable and unjoinable lines. Use synthetic domain settings pending approved codes. |
| `purchase_lines_with_health_v1`; store/online with-health v2 wrappers; health-free store/online/universe views; CSOL upstream | Inventory view lineage and repo stitch: older window uses health-free plus health-only add-on through 2025-08-31; recent with-health from 2025-09-01. Brief gives CSOL family bounds 2023-08-01–2026-12-14, not proof of point-in-time source history. | Generate upstream facts once and derive views from them. Do not generate mutually inconsistent duplicate universes. Exercise overlapping source dates and exactly one output branch per era. For post-2026-08-31 store rows include a mask for unapproved identity coverage. The repo one-day lag for CSOL lines isn't evidence that late loads or revisions are known in one day. |
| `order_line_price_delivery_v1`/`v2`; item dimension, `item_attributes_v1`, hierarchy, brand and price-position sources | Lookup/copy and version rules from local specs. The local item-attribute fixture has one dated state; normal output not listed. | Support item and order lookups at their own grain, item tail, brand/category correlations, price and quantity variation within category and channel. Keep date-bounded attributes, unmapped keys, and partial pack/size/device/private-brand/marketplace hints only where the contract provides fields. Don't invent live enum codes. |
| `item_price_state_weekly_v1`; item weekly price, item deal share, popularity, repeat rate, item and brand profiles | Saturday price-state cadence and trailing reference per spec; no listed normal price-state output. Other outputs follow their versioned specs, not assumed common coverage. | Generate price variation and missing reference weeks in the source lines, then derive state. At the repo threshold, generate regular and reduced cases and NULL for unknown state. Do not reveal a final weekly state before the week and its lag have closed. Derive popularity, repeat and deal features from the same history. |
| `daily_customer_browsing_v4`; upstream sessions and browsing | Inventory 2025-08-01–2026-08-31. Enforce the later identity-map eligibility in the logical inputs. Underlying `wmt-ecomm-analytics.ecomm_traffic` metadata had a reported 403; do not extrapolate its coverage. | Generate sessions with actions and item sets where supported; derive daily counts at the documented grain. Include browse-before-buy, browse-only, buy with no browse, no-browse coverage, and actual source holes. Daily counts cannot recreate untimed item/action sets. Mask absent raw action binding. |
| `crm_activity_daily_v1`; `crm_activity_slim_v1`; `crm_engagement_daily_v1` | Inventory: daily 2025-12-01–2026-05-15; slim 2024-12-01–2026-11-17 with missing partitions 2025-12-01–2026-05-02; engagement 2025-08-03–2026-10-31. Derive the slim gap from saved partition IDs, not older notes. Test repo engagement split after 2026-05-15 and frozen ID-map date. | Generate sends and later open/click actions from the same source events. Include machine-only opens, repeated sends, missed identity match, explicit source duplication, same-day actions and overlapping windows. Generate daily customer/channel counts from the proper grain; don't use those counts as per-send truth. Test known duplicate-load handling per the exact producer's spec; sources disagree on some days. |
| `crm_unsubscribes_daily_v1`; `daily_customer_push_optin_v1`; `crm_program_windows_v1` | Inventory unsubscribe 2025-12-01–2026-05-15; push opt-in is level 1, 2026-07-30–2026-08-31. Program windows follow repo spec. | Generate opt-in states and unsubscribes with enough pre- and post-anchor cases to test masks. Preserve message-level summary versus recipient-level facts, and channel and program bounds. No zero opt-in before coverage. |
| `crm_campaign_daily_v1`, `crm_order_campaign_map_v1`; raw send histories and `campaign_sends_v6`; Segment R and Braze | Inventory CRM campaign daily 2025-01-01–2026-11-15, CRM credit map 2024-02-01–2026-12-10 (excluded from model). Raw send versions have different lineage and inventories; v4 and normal sends v6 not listed. The repo's v6 input cut freezes its send history on 2026-08-31. | Generate campaigns, messages and capped send histories from a shared event spine. Include synthetic eligible treatment/control assignment for uplift separately from modeling split. Give campaigns varying synthetic effects and preserve untreated baselines. Brief-only campaign-info and message adapter: campaign key, what, text, why, rule, audience, receivers and send date. Keep it in config until actual table bindings are verified. Don't use an order-credit map even as a feature. |
| `campaign_category_map_*`, `campaign_department_category_v3`, `campaign_labels_v2` | Version/date bounds per spec; v3 target map and label v2 not listed. | Generate hierarchical targets, missing node markers, types, catch-all and trust fields. Generate confirmable and unconfirmed labels; only confirmed department targets are eligible. Don't run LLMs. Keep legacy and newer maps separate until a bridge is approved. |
| `customer_track_snapshot_v1`; membership/payment/tender/household sources | Inventory snapshots only: 2024-05-03, 2024-08-02, 2024-11-01, 2025-01-31, 2025-05-02, 2025-08-01, 2025-10-31, 2026-01-30, 2026-05-01, 2026-07-31. Other sources use their own manifest; no inferred continuity. | Generate synthetic membership history separately, with eligibility and paid change timestamps for a simulator-only sign-up test. Observe it in snapshots and order status only at their own dates. Include tender and household availability gaps at the documented grain. Never infer a paid change day from these sparse observations in live mode. |
| Geography and `customer_geo_keys_v4` | Brief: BLS county 2024-11–2026-10, FEMA declarations 2024-09–2026-08; other geo feeds single snapshots, store map late 2021. Inventory did not list customer geo v4. | Use local specs for `geo_g1_zcta`, `geo_irs_soi_zip`, `geo_usda_ruca_zip`, `geo_zbp_zip`, `geo_food_access_zcta`, `geo_fema_nri_zcta`, `geo_fema_declarations`, `geo_bls_laus_county`, `geo_noaa_normals_zip`, `geo_store_comp_zcta`, `geo_store_points`, `geo_census_zcta_county`, `geo_cdc_places_zcta`, store ZIP map and derived geo tables. Use the declared ZIP/ZCTA/county/store crosswalks, not string equality across key types. Generate sparse contextual fields, geography-dependent basket mixes, unknown geography, and dated moves/updates where the approved schema supports them. Don't reveal later geography early or proxy it from preferred store. |
| `daily_customer_category_activity_v1`; `daily_customer_trips_v1`; `daily_customer_order_days_v3`; `daily_customer_activity_with_health_v1`; `monthly_customer_spend_by_business_unit_v1` | Inventory: category/trips daily 2024-06-01–2026-11-30; order days daily 2024-12-01–2026-11-15; with-health activity monthly partitions 2025-03–2026-11 (daily grain); business unit monthly 2025-08–2026-10. | Derive totals together from compatible source lines; preserve version-specific scopes and return treatment. Generate hierarchy rollups with `all` separately; never sum across levels. Sparse customer rows don't erase a covered partition. Include a missing build day fixture separate from the historical calendar. |
| Other L1/L2 features and Journey families | Use `logical_inventory.tsv`, `graph.json`, specs and the coordinator report. Normal Journey family outputs and M1/B1/M2 were not listed in that inventory; no fitted distributions or coverage verified. | Derive campaign exposure, response history, frequency, recency, repeat, spend history, returns/cancels, business-unit metrics, category affinity and calendar history from the same dated facts. Preserve registered lags, masks and grain per spec. Cover the 11 brief families: purchase history, category affinity, deals, past response, send fatigue, campaign context, calendar season, membership, payment/household, last year, journey behavior. Reuse a pinned Journey SVD in production (44 inputs to 32 outputs per brief). A simulator-only transform may test shape and masks, not prove live basis availability or justify refitting it. |
| `customer_day_rows_v2`, `customer_level_cutoffs_v2`, `customer_day_outcomes_*`, `campaign_outcomes_v4`/`v6`, training rows | Use versions and dates in [Label sources](label_sources.md). Do not infer availability from the existence of SQL. | Generate sampled anchors with consistent inverse-probability weights. Test fixed retrospective cutoff rejection and dated refits. Build supported labels from generated facts, and test explicitly masked unsupported labels in real-mode runs. Simulate known outcomes for all target branches, but never create a shortcut feature from fixture truth. |

Banned: `cust_decode_cbbid` (restricted identity linkage), `customer_geo_keys` v1–v3 and preferred-store proxies (not approved geography), race/ethnicity/language/religion tables and sensitive demographic inputs (brief ban). Record them only as exclusions; do not inspect values, generate corresponding features, or run matching logic on them. Health/pharmacy purchases are allowed under the brief, subject to the same as-of and bucket rules.

## Behavior and checks

- Use one dated event spine. Seed configurable differences in frequency, category and price mix, seasonality, gaps, repeat intervals, campaign exposure, churn and conversion. Generate clear cases for all four stage classes, first basket, cold start, new/repeat and returns. Keep probabilities and counts tuneable for testing; do not describe them as representative of production. Attach one coverage manifest per run with source versions, ranges, known dates, seed and fixture-only overrides.
- Use the six-hour visit gap. Build GEO, window and history tokens from only earlier facts, then ordered event/browse/basket tokens for recent sessions. Test purchase lookbacks 15/30/90/120/365 and campaign lookbacks 7/30/90/365. Test geo moves, browse-only sessions, sparse days, horizon boundaries and end-of-data. Removing or shuffling the target session's browse token must not change its next-basket prediction. Browse prediction is off except the explicitly optional add-to-cart test. Verify the vocabulary is formed from distinct buyers in the 365 days before training, not test or pool rows.
- Compare each range label query against an independent slow reference. Test send-day exclusion, the final included day, one-day-known lag, unbuilt days, covered no-event windows, right-censored next basket, negative net spend, repeated sends, attribution ambiguity, duplicate-load handling, and avoiding line fanout. Assert scope, key uniqueness where guaranteed, referential coverage where declared, no banned fields, as-of snapshots, and CPU repeatability. Verify label masks remain separate from model inputs.

## Not available in this offline reference

No table-level row or customer counts, bytes, customer activity quantiles, measured seasonality, null shares, distincts, ranges, observed value mixes, key match/duplication rates, or verified arrival lag distributions were gathered. No complete verified type/field-path manifest or end-to-end qualified schema parity is available. These are calibration requirements, not defaults to fill in. For each approved table, future aggregate evidence must identify the version, scope, date slice/cadence and query provenance. Measure row/customer density and sparsity by month, seasonal activity, null and domain mixes, coverage/internal gaps, and safe aggregate join rates. Keep small groups, real identifiers, free text, and raw rows out of calibration artifacts. Resolve the label binding gaps separately before treating a working simulator as a live release gate.
