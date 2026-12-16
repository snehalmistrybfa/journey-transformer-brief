# Feature recipe book (real tables, checked live on 2026-12-16)

Written for the outside coding agent that builds the features and labels in the brief.
Every table and column below was confirmed in live BigQuery metadata (`INFORMATION_SCHEMA`) or in a live
aggregate on buckets 0-9 today. The check queries and their outputs are in `out_claude/sql/`.

> **Main point:** purchase features can be built for every day from 2024-06-02 to 2026-12-01.
> Most other inputs are much shorter, and several brief tables do not exist yet as real tables.
> Browsing is **site level only** (not per category), and deal spend in the category table is always 0.

---

## 1. Summary

| | Count |
| --- | --- |
| Feature rows in this book (one row may cover several windows) | 132 |
| Possible on real data | 115 (2 of them need a table built first: `item_price_state_weekly`, `customer_geo_keys_v4`) |
| Possible in code but masked on every historical anchor (as-of unknown) | 7 |
| Not possible today (rows in section 4) | 10 |
| Items in the "not possible" list with what would unlock them (section 7) | 20 |
| GB billed for this book | 356 GB (18 jobs, worker frec02) |

### Five things that differ from the brief (measured today)

| Brief says | Live data says | What to do |
| --- | --- | --- |
| Browsing is daily per customer **per category node** | `daily_customer_browsing_v4` has only `hierarchy_level = 'site'`, `hierarchy_node_id = 'all'` (both cuts, buckets 0-9) | Browse token = one site-level daily token. Category browse tokens are **not possible**. |
| `sessions_email`, `sessions_push` give campaign visits | Both columns are NULL on every row (0 non-NULL rows, buckets 0-9) | Take campaign visits from `crm_visit_cmpgn_map_session_slim_copy_v1` instead. |
| `daily_customer_category_activity_v1.deal_spend` is deal spend | `deal_spend > 0` on 0 rows at every level | Never use it. Build the deal proxy from prices paid (section 4.12). |
| Tables `campaign_sends_v6`, `campaign_send_history_v4`, `item_attributes_v1`, `item_price_state_weekly_v1`, `item_deal_share_v1`, `customer_geo_keys_v4`, `category_hierarchy_v2`, `campaign_labels_v2`, `online_order_lines_with_health_v2` | **None of these exist** as real tables today. Only specs, or `test_`/`stage_test_` copies in `persona_labeling_scratch`. | Build from the real inputs named in this book. Do not read test copies. |
| Item-level browsing does not exist | `persona_labeling_scratch.cce_br_browse_event_v1` has item-level add-to-cart and search clicks with app/web surface, but **only 2026-08-01 to 2026-08-31** | One month only: not usable for training. Listed as an open question. |

---

## 2. Rules used in every recipe

- **Anchor day `S`.** Every feature is one row per customer per day. Any day can be an anchor. One customer has many anchors.
- **Trailing window.** An `N`-day window for `S` covers `[S-N, S-1]`. The anchor day itself is never read.
- **Known lag.** Purchase and browse facts of day `D` are usable from `D+1` (spec `known_lag_days: 1`). So the last anchor for a source that ends on day `E` is `E+1`.
- **Two kinds of date range per feature:**
  - **Data range**: the first and last anchor that the rows can fill.
  - **Strict as-of range**: the anchors allowed when the source's `known_from` rule is applied. Many sources are mapped to customers with an ID map frozen at the 2026-08-31 cut (`known_from: 2026-08-31` in their specs). Under the strict rule they cannot feed any anchor before 2026-08-31. This is an open owner question (section 8). Each table gives both.
- **Full window.** A window is "full" only when `S-N >= source start`. Before that, the status is `short_history`, not zero.
- **Coverage status on every feature:** `ok`, `short_history`, `no_data` (source absent for the date), `not_applicable` (for example, gap features with fewer than 2 trips).
- **Missing is never 0.** Before a source starts, the value is NULL and the availability flag is 0.
- **Names:** `<scope>_<what>_<measure>_last_<N>d`, following the brief. Scopes used: `overall`, `store`, `online`, `pickup`, `delivery`, `ship`, `department`, `category`, `subcategory`, `browse`, `email`, `push`, `walmart_plus`, `app`.
- **Buckets:** read only `customer_bucket BETWEEN 0 AND 9` (or the allowed training ranges in the pipeline). Never 10-19 or 160-179. Tables without a bucket column use `MOD(ABS(FARM_FINGERPRINT(CAST(customer_id AS STRING))),1000)`.
- **Windows:** purchases 1, 3, 7, 14, 15, 30, 60, 90, 120, 180, 365 days; campaigns 7, 30, 90, 180, 365 days.

### Source dates measured today

| Source (real table) | First | Last | How measured |
| --- | --- | --- | --- |
| `campaign_raw.purchase_lines_with_health_v1` (store + online lines, health flag) | 2024-06-01 | 2026-11-30 | live MIN/MAX `visit_date`, buckets 0-9 |
| `campaign_raw.purchase_lines_health_free_v1` | 2024-06 | 2026-08 | partition metadata |
| `campaign_raw.online_order_lines_with_health_v1` (brand, app, marketing vehicle, fulfilment type) | 2025-09-01 | 2026-11-30 | live, buckets 0-9 |
| `campaign_raw.store_order_lines_with_health_v1` (brand, store number) | 2025-09-01 | 2026-11-30 | live, buckets 0-9 |
| `campaign_raw.online_fulfilment_lines_with_health_v1` (Walmart+ status, platform) | 2025-09-01 | 2026-11-30 | live, buckets 0-9 |
| `campaign_features_level_1.daily_customer_category_activity_v1` | 2024-06-01 | 2026-11-30 | live, buckets 0-9 |
| `campaign_features_level_1.daily_customer_trips_v1` | 2024-06-01 | 2026-11-30 | partition metadata |
| `campaign_features_level_1.daily_customer_order_days_v3` | 2024-12-01 | 2026-11-15 | partition metadata |
| `campaign_features_level_1.daily_customer_browsing_v4`, cut `c0831` | 2025-08-01 | 2026-08-31 | live, buckets 0-9 |
| `campaign_features_level_1.daily_customer_browsing_v4`, cut `c0531` | 2025-08-01 | 2026-05-31 | live, buckets 0-9 |
| `campaign_raw.campaign_send_history_v3` (partitioned by `cut_date` 2026-05-31 and 2026-08-31) | sends 2024-12-01 | sends 2026-10-18 | table description (not re-measured: 1 TB scan) |
| `campaign_features_level_1.campaign_exposure_daily_v1` | 2026-06-01 | 2026-11-16 | partition metadata |
| `campaign_raw.crm_engagement_daily_v1` (opens, clicks) | 2025-08-03 | 2026-10-31 | partition metadata; gap about 2026-09-21 to 2026-10-08 per card |
| `campaign_raw.crm_activity_daily_v1` (per customer, incl. unsubscribes) | 2025-12-01 | 2026-05-15 | partition metadata |
| `campaign_raw.crm_unsubscribes_daily_v1` | 2025-12-01 | 2026-05-15 | partition metadata; **no customer column** |
| `persona_labeling_campaign.crm_visit_cmpgn_map_session_slim_copy_v1` | 2025-05-01 | 2026-11-30 | partition metadata; 30.8 billion rows |
| `campaign_raw.crm_order_campaign_map_v1` | 2024-02-01 | 2026-12-10 | partition metadata; 118.8 million rows |
| `campaign_raw.customer_track_snapshot_v1` | 2024-05-03 | 2026-07-31 | 10 snapshot days, live |
| `campaign_features_level_2.item_weekly_price_v1` | week 2025-08-30 | week 2026-11-28 | live; `known_at = week_start + 6` on every row |
| `campaign_raw.item_dimension_with_health_v2` | one state, `built_date` 2026-12-12 | | live |
| `campaign_features_level_1.campaign_text_labels_v3`, `campaign_department_category_v2` | campaigns starting 2025-11-04 | 2026-11-15 | live; 855 campaigns |
| `campaign_features_level_2.customer_data_store_scores_v1` | one propensity snapshot 2026-04-20 | | card + live columns |
| `persona_labeling_scratch.cce_h04_u02_pspc_v1` (PSPC) | no date column | | live columns |

---

## 3. One generic query shape (used by every daily group)

All daily features use the same three steps. The query takes `@from` and `@to` (any range) and computes every day in one pass.

1. **Sparse daily base:** one row per customer per active day (only days with activity).
2. **Anchor rows:** one row per customer per day in `[@from, @to]`. Default: every day for customers seen in the 365 days before `@from` or inside the range. For training rows, the agent may instead read `campaign_features_level_1.customer_day_rows_v2` (`customer_id`, `anchor_date`, `inverse_probability_weight`).
3. **Union, then window frames** ordered by `UNIX_DATE(day)`. A frame `RANGE BETWEEN N PRECEDING AND 1 PRECEDING` gives `[S-N, S-1]` for every anchor at once. Keep only the anchor rows at the end.

```sql
-- buckets: 0-9
-- Generic shape. @from, @to are DATE parameters. Read 366 extra days before @from for 365-day windows.
WITH lines AS (
  SELECT customer_id, visit_date AS d, trip_key, amount, quantity, is_return, is_health_line,
         channel, fulfillment_method, item_number,
         merchandise_hierarchy_department_id AS dept_id,
         merchandise_hierarchy_category_id AS cat_id,
         merchandise_hierarchy_subcategory_id AS subcat_id
  FROM `wmt-rev-cdi-prod.campaign_raw.purchase_lines_with_health_v1`
  WHERE customer_bucket BETWEEN 0 AND 9
    AND visit_date BETWEEN DATE_SUB(@from, INTERVAL 366 DAY) AND DATE_SUB(@to, INTERVAL 1 DAY)
),
daily AS (                                   -- step 1: sparse base
  SELECT customer_id, d,
         COUNT(DISTINCT IF(NOT is_return, trip_key, NULL))            AS trips,
         SUM(IF(NOT is_return, amount, 0))                            AS gross_spend,
         SUM(amount)                                                  AS net_spend,      -- returns are negative
         SUM(IF(is_return, -amount, 0))                               AS return_amount,  -- positive number
         SUM(IF(NOT is_return, quantity, 0))                          AS units,
         SUM(IF(NOT is_return AND is_health_line, amount, 0))         AS health_spend,
         SUM(IF(NOT is_return AND channel = 'online', amount, 0))     AS online_spend,
         SUM(IF(NOT is_return AND channel = 'store', amount, 0))      AS store_spend
  FROM lines GROUP BY customer_id, d
),
anchors AS (                                 -- step 2: every day in the range
  SELECT c.customer_id, s AS d
  FROM (SELECT DISTINCT customer_id FROM daily) c,
       UNNEST(GENERATE_DATE_ARRAY(@from, @to)) AS s
),
u AS (                                       -- step 3: union, anchors carry zeros
  SELECT customer_id, d, 0 AS is_anchor, trips, gross_spend, net_spend, return_amount, units,
         health_spend, online_spend, store_spend FROM daily
  UNION ALL
  SELECT customer_id, d, 1, 0, 0, 0, 0, 0, 0, 0, 0 FROM anchors
)
SELECT customer_id, d AS anchor_date,
  SUM(trips)       OVER w30  AS overall_trips_count_last_30d,
  SUM(gross_spend) OVER w30  AS overall_spend_gross_last_30d,
  SUM(net_spend)   OVER w30  AS overall_spend_net_last_30d,
  SUM(trips)       OVER w365 AS overall_trips_count_last_365d,
  CASE WHEN d <= DATE '2024-06-01' THEN 'no_data'
       WHEN DATE_SUB(d, INTERVAL 30 DAY) < DATE '2024-06-01' THEN 'short_history'
       ELSE 'ok' END AS coverage_status_30d
FROM u
WHERE TRUE
QUALIFY is_anchor = 1
WINDOW
  w30  AS (PARTITION BY customer_id ORDER BY UNIX_DATE(d) RANGE BETWEEN 30 PRECEDING AND 1 PRECEDING),
  w365 AS (PARTITION BY customer_id ORDER BY UNIX_DATE(d) RANGE BETWEEN 365 PRECEDING AND 1 PRECEDING)
```

- The anchor rows add zeros, so they never change a sum. They only give the frame a place to land.
- Same-day events are excluded because the frame stops at `1 PRECEDING`.
- Output is dense (every customer, every day). Partition by `anchor_date`, cluster by `customer_bucket, customer_id`.
- Split long backfills into month chunks only for cost. Each chunk still runs all its days in one query.

---

## 4. Feature groups

Column legend: **Possible** = yes / masked / no. **Data range** = first-last anchor with rows. **Strict** = range under the source `known_from` rule.

### 4.1 Purchases daily base (sparse, one row per customer per active day)

| Feature | Possible | Source table.column(s) | Formula | Window, as-of | Data range | NULL meaning, coverage | Hints |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `overall_trips_count_day` | yes | `purchase_lines_with_health_v1.trip_key`, `is_return` | distinct `trip_key` on non-return lines | day D, usable D+1 | days 2024-06-01 to 2026-11-30 | no row = no trip (only inside coverage) | store `trip_key` = customer + visit time: two baskets in the same second are one trip; repeated identical lines exist (no line id) |
| `overall_spend_gross_day` | yes | `amount`, `is_return` | sum `amount` where not return | same | same | same | amounts are already line totals |
| `overall_spend_net_day` | yes | `amount` | sum `amount` (returns are negative, checked live) | same | same | same | returns rows have `amount < 0` and `quantity < 0` |
| `overall_return_amount_day` | yes | `amount`, `is_return` | `-sum(amount)` on return lines | same | same | same | positive number |
| `overall_units_total_day` | yes | `quantity` | sum on non-return lines | same | same | same | about 1% of lines have `amount = 0` |
| `overall_health_spend_day` | yes | `is_health_line` | sum on health lines | same | same | same | health is allowed (ruling OP-158) |
| `store_spend_day`, `online_spend_day` | yes | `channel` (`store`, `online`) | split by channel | same | same | same | |
| `pickup_/delivery_/ship_/in_store_spend_day` | yes | `fulfillment_method` (`in_store`, `pickup`, `delivery`, `ship`) | split | same | same | same | values checked live |
| `overall_items_distinct_day` | yes | `item_number` | distinct items | same | same | same | |
| `overall_new_items_count_day` | yes | `item_number` | items whose first purchase by this customer is on D | same | same | `left_censored` before 2025-06-01 (less than a year of history) | "new" means first seen since 2024-06-01 |
| `overall_new_subcategories_count_day` | yes | `merchandise_hierarchy_subcategory_id` | first-seen subcategories on D | same | same | same | |
| `overall_private_brand_spend_day` | yes (from 2025-09) | `online_order_lines_with_health_v1.brand_type`, `store_order_lines_with_health_v1.brand_type` (`private`, `national`) | sum where `brand_type = 'private'` | same | days 2025-09-01 to 2026-11-30 | NULL before 2025-09-01 (`no_data`); store lines have NULL `brand_type` on 56% of rows: report a `brand_known_share` | before 2025-09 only a static item map exists (section 4.11) |
| `overall_deal_spend_day` | yes (proxy) | lines + `item_weekly_price_v1` | section 4.12 | same | 2025-08-30 to 2026-11-30 (existing table) | `no_data` before | **not** `daily_customer_category_activity_v1.deal_spend` (always 0) |
| `app_order_count_day` | yes (from 2025-09) | `online_order_lines_with_health_v1.platform_type` (`APP`, `CORESITE`) | distinct `group_order_number` with `platform_type = 'APP'` | same | 2025-09-01 to 2026-11-30 | `no_data` before | see 4.17 |

Health split: `purchase_lines_with_health_v1` already joins the older lines (2024-06 to 2025-08) and the newer store/online lines (2025-09 to 2026-11) into one table. Record the switch date 2025-09-01 as a feature (`source_switch_flag`) because columns behind it differ.

SQL: the `daily` CTE in section 3.

### 4.2 Windowed snapshots (1-365 days)

| Feature | Possible | Source | Formula | Window, as-of | Data range | NULL, coverage | Hints |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `overall_trips_count_last_{1,3,7,14,15,30,60,90,120,180,365}d` | yes | base 4.1 | `SUM(trips) OVER RANGE N PRECEDING AND 1 PRECEDING` | `[S-N, S-1]` | anchors 2024-06-02 to 2026-12-01; full window from 2024-06-01 + N | `short_history` until full | |
| `overall_spend_{gross,net}_last_{N}d` | yes | base | same | same | same | same | net can be negative |
| `overall_units_total_last_{N}d` | yes | base | same | same | same | same | |
| `overall_return_amount_last_{N}d` | yes | base | same | same | same | same | |
| `overall_health_spend_last_{N}d` | yes | base | same | same | same | same | |
| `{store,online,pickup,delivery,ship}_spend_last_{N}d`, `..._trips_count_last_{N}d` | yes | base | same | same | same | same | |
| `department_spend_last_{N}d` (69 departments, long table) | yes | `daily_customer_category_activity_v1` (`hierarchy_level = 'dept'`, `hierarchy_node_id`, `spend`, `trips`, `units`, `return_amount`) | windowed sums per node | same | 2024-06-02 to 2026-12-01 | same | `return_amount` is negative here (checked: about 26 positive rows only); levels are `all`, `dept`, `category`, `subcategory` (69 / 1,771 / 6,727 nodes in buckets 0-9) |
| `category_spend_last_{N}d`, `subcategory_spend_last_{N}d` | yes | same table, `category`, `subcategory` | same | same | same | same | long format, keep top K per customer |
| `overall_order_count_last_{N}d` (orders, not trips) | yes from 2024-12 | `daily_customer_order_days_v3` (`d`, `orders`, `online_orders`, `store_orders`, `spend`) | windowed sum | same | 2024-12-02 to 2026-11-16 | `no_data` before 2024-12-01 | this table has no bucket column: filter by hash |

SQL: section 3, add one `WINDOW` per N. For the node tables, add `hierarchy_node_id` to `PARTITION BY`.

### 4.3 Decay (half-lives 7, 30, 90 days)

| Feature | Possible | Source | Formula | Window, as-of | Data range | NULL, coverage | Hints |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `overall_spend_net_decayed_hl{7,30,90}` | yes | base | `sum_e x_e * 0.5^((S - d_e)/h)` over `d_e <= S-1` | all history before S | 2024-06-02 to 2026-12-01 | `left_censored` until 3 half-lives of history | |
| `overall_trips_count_decayed_hl{7,30,90}` | yes | base | same | same | same | same | |
| `department_spend_decayed_hl{30,90}` | yes | category activity | same per node | same | same | same | |

One-pass trick (no per-anchor loop): with `k = LN(2)/h` and a reference date `R = @from`,
`decayed(S) = EXP(-k * (UNIX_DATE(S) - UNIX_DATE(R))) * SUM(x_e * EXP(k * (UNIX_DATE(d_e) - UNIX_DATE(R))))` over `RANGE UNBOUNDED PRECEDING AND 1 PRECEDING`.
Keep chunks under about 2 years so `EXP` stays inside FLOAT64 (for `h = 7`, 1,100 days gives about e^109).

```sql
SUM(net_spend * EXP(LN(2)/7 * (UNIX_DATE(d) - UNIX_DATE(@from)))) OVER wall
  * EXP(-LN(2)/7 * (UNIX_DATE(d) - UNIX_DATE(@from))) AS overall_spend_net_decayed_hl7
-- wall AS (PARTITION BY customer_id ORDER BY UNIX_DATE(d) RANGE BETWEEN UNBOUNDED PRECEDING AND 1 PRECEDING)
```

### 4.4 Recency and gaps

| Feature | Possible | Source | Formula | Window, as-of | Data range | NULL, coverage | Hints |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `overall_days_since_last_trip` | yes | base | `S - MAX(IF(trips>0,d,NULL)) OVER wall` | before S | 2024-06-02 to 2026-12-01 | NULL = no trip since 2024-06-01 (`left_censored`) | |
| `{store,online,pickup,delivery,ship}_days_since_last_order` | yes | base | same per channel | same | same | same | |
| `department_days_since_last_purchase` | yes | category activity | same per node | same | same | same | |
| `overall_days_since_first_trip` (tenure in data) | yes | base | `S - MIN(d)` | same | same | left-censored at 2024-06-01 | |
| `overall_trip_gap_mean_days_last_365d`, `..._std_days_...` | yes | base | per active day `gap = d - LAG(d)`; then `AVG(gap)`, `STDDEV(gap)` over `[S-365,S-1]` | same | same | `not_applicable` with < 2 trips | |
| `overall_trip_gap_median_days_last_10_trips` | yes | base | `ARRAY_AGG(gap) OVER (ROWS 10 PRECEDING ...)` then middle value | same | same | same | `PERCENTILE_CONT` cannot take a window frame in BigQuery; use the array |
| `overall_trip_overdue_ratio` | yes | base | `days_since_last_trip / gap_median` | same | same | same | cap at 10 |
| `email_days_since_last_open`, `push_days_since_last_open` | yes | `crm_engagement_daily_v1` (`d`, `channel`, `open_messages`) | as above | same | 2025-08-04 to 2026-11-01 | NULL before source start; strict: from 2026-08-31 | channel values: check `eml` / `push` |

```sql
-- gaps: compute on active days only, then carry to anchors
WITH act AS (SELECT customer_id, d, d - LAG(d) OVER (PARTITION BY customer_id ORDER BY d) AS gap
             FROM daily WHERE trips > 0)
-- union act with anchors (gap NULL), then:
-- MAX(IF(is_anchor=0, d, NULL)) OVER wall            -> last trip date
-- AVG(gap) OVER w365, STDDEV(gap) OVER w365          -> mean and spread
-- ARRAY_AGG(gap IGNORE NULLS) OVER (PARTITION BY customer_id ORDER BY UNIX_DATE(d)
--   RANGE BETWEEN 365 PRECEDING AND 1 PRECEDING)     -> median via
-- (SELECT g FROM UNNEST(arr) g ORDER BY g LIMIT 1 OFFSET DIV(ARRAY_LENGTH(arr),2))
```

### 4.5 Trends and variability

| Feature | Possible | Source | Formula | Window, as-of | Data range | NULL, coverage | Hints |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `overall_spend_trend_30v30` | yes | base | `SUM w[30..1] / NULLIF(SUM w[60..31], 0)` | `[S-60,S-1]` | full from 2024-07-31 | NULL when prior is 0 | use log ratio `LN((a+1)/(b+1))` |
| `overall_spend_trend_90v90`, `overall_trips_trend_90v90` | yes | base | frames `90..1` vs `180..91` | `[S-180,S-1]` | full from 2024-11-28 | same | |
| `overall_weekly_spend_std_last_12w` | yes | base rolled to week | `STDDEV` of weekly spend over the last 12 full weeks before S | weekly value, from the last week that ends before S | full from 2024-08-24 | `short_history` | weeks start Saturday (same as price tables) |
| `overall_active_week_share_last_12w`, `_last_52w` | yes | same | weeks with a trip / 12 (or 52) | same | full from 2025-05-31 for 52w | same | |
| `overall_spend_cv_last_90d` | yes | base | `STDDEV/AVG` of daily spend over active days | `[S-90,S-1]` | full from 2024-08-30 | `not_applicable` with < 2 active days | |

```sql
SUM(net_spend) OVER (PARTITION BY customer_id ORDER BY UNIX_DATE(d) RANGE BETWEEN 30 PRECEDING AND 1 PRECEDING) AS a,
SUM(net_spend) OVER (PARTITION BY customer_id ORDER BY UNIX_DATE(d) RANGE BETWEEN 60 PRECEDING AND 31 PRECEDING) AS b
-- weekly: aggregate daily to DATE_TRUNC(d, WEEK(SATURDAY)), window over weeks with RANGE 84 PRECEDING AND 7 PRECEDING,
-- then join each anchor to the last week whose end (week_start + 6) <= S - 1.
```

### 4.6 Shares (department, channel, fulfilment, deal, private brand, price tier)

| Feature | Possible | Source | Formula | Window, as-of | Data range | NULL, coverage | Hints |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `department_spend_share_last_{30,90,365}d` (long, 69 depts) | yes | category activity `dept` / `all` | node spend / `all` spend | `[S-N,S-1]` | 2024-06-02 to 2026-12-01 | NULL when total = 0 | same-level only; do not add dept to its categories |
| `super_department_spend_share_last_{N}d` | yes | `category_hierarchy_v1` (`hierarchy_level = 'super_dept'`, 7 nodes, `parent_node_id`) | roll dept up via parent | same | same | same | levels in v1 are `super_dept`, `dept`, `catg`, `subcatg`, `fineline`, `brand_cat` |
| `{online,store}_spend_share_last_{N}d` | yes | base | channel / total | same | same | same | |
| `{pickup,delivery,ship,in_store}_spend_share_last_{N}d` | yes | base `fulfillment_method` | method / total | same | same | same | |
| `{scheduled,unscheduled,express}_{pickup,delivery}_order_share_last_{N}d` | yes from 2025-09 | `online_fulfilment_lines_with_health_v1.fulfillment_level_1`, `fulfillment_level_2` | orders by level / online orders | same | 2025-09-02 to 2026-12-01 | `no_data` before | values seen: `SCHEDULED_DELIVERY`, `SCHEDULED_PICKUP`, `UNSCHEDULED_DELIVERY`, `UNSCHEDULED_PICKUP`; level 2 adds `EXPRESS_DELIVERY`, `EXPRESS_PICKUP` (from 2026-01-12) |
| `overall_private_brand_spend_share_last_{N}d` | yes from 2025-09 | order lines `brand_type` | private / (private + national) | same | 2025-09-02 to 2026-12-01 | NULL when no known brand type | carry `brand_known_share` |
| `overall_deal_spend_share_last_{N}d` | yes (proxy) | 4.12 | deal-proxy spend / spend | same | 2025-08-31 to 2026-12-01 (existing weekly table); from 2024-08-25 if rebuilt | `no_data` before | name it `..._proxy` |
| `overall_price_tier_{value,mid,premium}_share_last_{N}d` | yes | lines + dated price tier (4.11) | spend by tier / spend | same | 2025-06-02 (tier needs 365 days of prices) | `no_data` before | |
| `online_third_party_share_last_{N}d` (1P/3P) | no | — | — | — | — | no seller column on the live order lines | see section 7 |

### 4.7 Breadth and newness

| Feature | Possible | Source | Formula | Window, as-of | Data range | NULL, coverage | Hints |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `{department,category,subcategory}_distinct_count_last_{30,90,365}d` | yes | category activity | interval trick below | `[S-N,S-1]` | 2024-06-02 to 2026-12-01 | `short_history` | `COUNT(DISTINCT)` cannot take a frame |
| `overall_items_distinct_count_last_{N}d` | yes | lines `item_number` | same trick | same | same | same | |
| `overall_brands_distinct_count_last_{N}d` | yes from 2025-09 | order lines `brand_id` | same trick | same | 2025-09-02 to 2026-12-01 | `no_data` before | |
| `overall_new_items_count_last_{N}d` | yes | base `new_items` | windowed sum of first-ever buys | same | same as purchases | `left_censored` before 2025-06-01 | |
| `overall_new_subcategories_count_last_{N}d`, `..._new_departments_...` | yes | same | same | same | same | same | |

Distinct count over a frame in one pass: per `(customer, node)`, each purchase day `e` keeps the node "live" for anchors in `[e+1, LEAST(e+N, next_e)]`. Emit `+1` at `e+1` and `-1` at `LEAST(e+N, next_e)+1`, then a running sum.

```sql
WITH ev AS (
  SELECT customer_id, hierarchy_node_id, event_date AS e,
         LEAD(event_date) OVER (PARTITION BY customer_id, hierarchy_node_id ORDER BY event_date) AS next_e
  FROM `wmt-rev-cdi-prod.campaign_features_level_1.daily_customer_category_activity_v1`
  WHERE customer_bucket BETWEEN 0 AND 9 AND hierarchy_level = 'category'
    AND event_date BETWEEN DATE_SUB(@from, INTERVAL 31 DAY) AND DATE_SUB(@to, INTERVAL 1 DAY) AND trips > 0),
steps AS (
  SELECT customer_id, DATE_ADD(e, INTERVAL 1 DAY) AS d, 1 AS delta FROM ev
  UNION ALL
  SELECT customer_id, DATE_ADD(LEAST(DATE_ADD(e, INTERVAL 30 DAY), IFNULL(next_e, DATE '9999-01-01')), INTERVAL 1 DAY), -1 FROM ev)
-- union with anchor rows (delta 0), then:
-- SUM(delta) OVER (PARTITION BY customer_id ORDER BY UNIX_DATE(d) RANGE BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW)
--   AS category_distinct_count_last_30d
```

### 4.8 Same period last year

| Feature | Possible | Source | Formula | Window, as-of | Data range | NULL, coverage | Hints |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `overall_spend_total_year_ago_next_{14,30}d` | yes | base | spend in `[S-365, S-365+N-1]` | frame `RANGE BETWEEN 365 PRECEDING AND (365-N+1) PRECEDING` | 2025-06-01 to 2026-12-01 | `no_data` before 2025-06-01 | reuse names of `spend_same_period_last_year_v1` (`overall_spend_total_year_ago_14d`, `_30d`); that table is send-keyed, so build the daily version |
| `overall_trips_count_year_ago_next_{14,30}d` | yes | base | same | same | same | same | |
| `overall_spend_total_year_ago_holiday_buffer_{14,30}d` | yes | base | same window widened 7 days each side, scaled | same | 2025-06-08 to 2026-12-01 | same | the existing table has a 7-day buffer version |
| `overall_spend_yoy_ratio_last_365d` | yes | base | `last 365d / prior 365d` | `[S-730,S-1]` | 2026-06-02 to 2026-12-01 | `no_data` before | only 6 months of anchors |

### 4.9 Level history

| Feature | Possible | Source | Formula | Window, as-of | Data range | NULL, coverage | Hints |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `overall_level_now` | yes (cut-offs retrospective) | `daily_customer_trips_v1.trip_count_including_health`, base spend, `customer_level_cutoffs_v2.percentile_{40,70,90}_cutoff` | `LEAST(trip level, spend level)` on `[S-30,S-1]`; level = 0 with no trips, else 1 + cut-offs passed | `[S-30,S-1]` | 2024-07-01 to 2026-12-01 | `short_history` before 2024-07-01 | cut-offs were fitted once on data to 2026-05-30: earlier levels use later knowledge. Make cut-offs a dated input or flag `level_cutoff_retrospective = 1` |
| `overall_level_days_at_current` | yes | weekly grid of level | days since the level last changed (Saturday grid) | weekly | 2024-07-06 to 2026-12-01 | same | daily run-length needs a dense grid; weekly is enough |
| `overall_level_moves_up_count_last_365d`, `..._down_...` | yes | weekly grid | count of week-to-week changes | `[S-365,S-1]` | full from 2025-07-01 | `short_history` | |
| `overall_level_max_last_365d` | yes | weekly grid | max | same | same | same | |

**Label input fix (owner rule):** in `label_stage_move_within_{30,91}d`, start level 0 and no trips in the end window = `stay_inactive` (counted as stay). `go_inactive` only when start level >= 1.

```sql
CASE
  WHEN start_level IS NULL OR end_trips IS NULL THEN NULL
  WHEN start_level = 0 AND end_trips = 0 THEN 'stay'      -- stay_inactive
  WHEN end_trips = 0 THEN 'go_inactive'
  WHEN end_level > start_level THEN 'grow'
  WHEN end_level < start_level THEN 'decline'
  ELSE 'stay' END
```

### 4.10 Repeat-item signals (customer-item, customer-brand, customer-subcategory)

These are kept at event grain (one row per customer, key, purchase day). A reader takes the last row with `d <= S-1` (as-of join). This also serves per-item inputs inside basket tokens.

| Feature | Possible | Source | Formula | As-of | Data range | NULL, coverage | Hints |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `item_times_bought_before` | yes | lines `customer_id`, `item_number`, `visit_date` | `ROW_NUMBER() - 1` per (customer, item) | last row before S | 2024-06-02 to 2026-12-01 | `left_censored` at 2024-06-01 | repeated identical lines: count days, not lines |
| `item_days_since_last_buy` | yes | same | `S - last d` | same | same | NULL = never bought | |
| `item_gap_median_days` | yes | same | median of past gaps (array, last 10) | same | same | `not_applicable` with < 2 buys | |
| `item_overdue_ratio` | yes | same | days since / median gap | same | same | same | |
| `item_buy_decayed_hl{30,90}` | yes | same | decay trick 4.3 | same | same | same | |
| `item_quantity_usual` | yes | `quantity` | median past quantity | same | same | same | |
| `subcategory_*` (same six) | yes | `merchandise_hierarchy_subcategory_id` | same | same | same | same | |
| `brand_*` (same six) | yes from 2025-09 (dated); full range with static map | order lines `brand_id`; or `item_dimension_with_health_v2.canonical_brand_id` via `source_item_id` | same | same | dated: 2025-09-02 to 2026-12-01 | `no_data` before 2025-09 unless the static map is approved | static map is one state built 2026-12-12 (open question) |

```sql
WITH buys AS (
  SELECT DISTINCT customer_id, item_number, visit_date AS d          -- buy days, not lines (lines repeat)
  FROM `wmt-rev-cdi-prod.campaign_raw.purchase_lines_with_health_v1`
  WHERE customer_bucket BETWEEN 0 AND 9 AND NOT is_return
    AND visit_date BETWEEN DATE '2024-06-01' AND DATE_SUB(@to, INTERVAL 1 DAY)),
g AS (
  SELECT *, DATE_DIFF(d, LAG(d) OVER (PARTITION BY customer_id, item_number ORDER BY d), DAY) AS gap
  FROM buys)
SELECT customer_id, item_number, d,
  ROW_NUMBER() OVER p - 1                                              AS item_times_bought_before,
  gap                                                                  AS item_gap_days_at_this_buy,
  ARRAY_AGG(gap IGNORE NULLS) OVER (p ROWS BETWEEN 9 PRECEDING AND CURRENT ROW) AS last_10_gaps  -- median -> item_gap_median_days
FROM g
WINDOW p AS (PARTITION BY customer_id, item_number ORDER BY d)
-- Reader: for anchor S take the last row with d <= S-1; item_days_since_last_buy = S - d.
```

### 4.11 Item side features and text

Items are shared across customers. Build them from the item pool (buckets 120-159 are allowed for item statistics per the existing specs) and never from test buckets.

| Feature | Possible | Source | Formula | As-of | Data range | NULL, coverage | Hints |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `item_department_id`, `_category_id`, `_subcategory_id` | yes | purchase lines `merchandise_hierarchy_*_id` (dated on each line) | from the line itself | line date | 2024-06-01 to 2026-11-30 | | |
| `item_fineline_number` | yes from 2025-09 | order lines `merchandise_hierarchy_fine_line_number` | | | 2025-09-01 onward | | |
| `item_brand_id`, `item_brand_type` | yes from 2025-09 (dated); static otherwise | order lines `brand_id`, `brand_type`; `item_dimension_with_health_v2` (`canonical_brand_id`, `brand_type_filled`: national / private / NULL 33,200 items) | | static map known from 2026-12-12 | | NULL = unknown brand | join key: `source_item_id` = line `item_number`, with `source_channel` (`online`, `store`) |
| `item_median_unit_price_last_365d`, `item_price_spread_last_365d` | yes | lines `amount / quantity` | median and IQR over pool lines | `[S-365,S-1]`, weekly refresh | 2025-06-01 onward full | `short_history` before | drop returns and zero-amount lines |
| `item_price_tier_quartile_in_subcategory` | yes | the above | quartile of item median price within its subcategory | weekly | 2025-06-01 onward | | brief definition of price point |
| `item_buyers_count_last_90d`, `item_units_last_90d` (popularity) | yes | pool lines | distinct buyers, units | `[S-90,S-1]` weekly | 2024-08-30 onward | | |
| `item_repeat_buy_rate_last_365d` | yes | pool lines | buyers with 2+ buy days / buyers | weekly | 2025-06-01 onward | | |
| `item_deal_share_last_90d` | yes (proxy) | 4.12 | reduced-price weeks / weeks sold | weekly | 2025-11-28 onward (existing weekly table), 2024-11-23 if rebuilt | | |
| `item_text_embedding` (name) | yes, static | `persona_labeling_scratch.cce_vtext_item_names_v1` (`catlg_item_id`, `prod_nm`, 8.96 million rows); `cce_item_attr_v1.prod_nm` | sentence embedding | static, undated | | NULL = no name | key is `catlg_item_id`: map `item_number` through `item_dimension_with_health_v2.source_item_id -> catalog_item_id`. Scratch tables have no spec and no date: approve before use |
| `item_size_qty`, `item_pack_count`, `item_size_band`, `item_is_food`, `item_private_label` | yes, static | `persona_labeling_scratch.cce_item_attr_v1` (10.5 million rows) | as stored | static | | | same approval need |
| `item_description_text` | no | — | — | — | — | no description column found in any of our datasets | |
| `{department,category,subcategory}_name_text` | yes | `category_hierarchy_v1.node_name` | embed name | static (`taxonomy_version = 'v1'`) | | | |

### 4.12 Price state and deal proxy

| Feature | Possible | Source | Formula | As-of | Data range | NULL, coverage | Hints |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `item_week_median_price` | yes | `campaign_features_level_2.item_weekly_price_v1.week_median_price` | as stored | usable from `known_at` (= `week_start + 6`) + 1 day | weeks 2025-08-30 to 2026-11-28 | no row = not sold that week | keyed `(item_number, channel, week_start)`; channel `online` / `store` |
| `item_trailing_reference_price` | yes | `trailing_reference_price`, `prior_weeks` | as stored | same | same | NULL when `prior_weeks` too small | |
| `item_price_drop_flag` | yes | `price_drop_flag` | as stored | same | same | | |
| `item_discount_depth` | yes | above | `1 - week_median_price / trailing_reference_price` | same | same | | |
| `line_on_deal_proxy` (per past purchase line) | yes | lines + `item_weekly_price_v1` | `amount/quantity < 0.9 * trailing_reference_price` of the line's week | the reference uses only prior weeks, so it is known before the line; the line is usable D+1 | 2025-08-30 to 2026-11-30; from 2024-08-24 if the weekly table is rebuilt from `purchase_lines_with_health_v1` | `no_data` before | it is a proxy: name ends `_proxy`; never call it an actual deal |
| `price_state` (`reduced` / `regular`) | not as a table | spec `item_price_state_weekly_v1` | | | | the table does not exist; only test copies (`test_item_price_state_weekly_v1_jvw2`) | build it from the spec; do not read the test copy |

Do not use the week's own state for a feature before the week ends (`known_at`). A week that is still open is "unknown", not "regular".

### 4.13 Browsing daily tokens

| Feature | Possible | Source | Formula | As-of | Data range | NULL, coverage | Hints |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `browse_page_views_day`, `browse_searches_day`, `browse_add_to_cart_day`, `browse_sessions_day`, `browse_checkout_attempts_day`, `browse_session_orders_day` | yes, **site level only** | `daily_customer_browsing_v4` (`page_views`, `search`, `add_to_cart_count`, `sessions`, `checkout_attempts`, `session_orders`), one `cut_id` | as stored | D usable D+1 | days 2025-08-01 to 2026-08-31 (`cut_id = 'c0831'`) | no row inside coverage = no browsing; before 2025-08-01 = `no_data` | pick one `cut_id`, never add the two cuts; `add_to_cart_count` is FLOAT64. Strict: `known_from` 2026-08-31 |
| `browse_*_last_{7,30,90}d`, `browse_days_since_last_session` | yes | same | windows (section 3) | `[S-N,S-1]` | anchors 2025-08-02 to 2026-09-01 | same | 1,363,200 customers in buckets 0-9 have rows |
| `browse_category_tokens` (views per category node) | **no** | — | — | — | — | v4 has only `site/all` rows | section 7 |
| `browse_sessions_from_email`, `..._push` | **no** (from browsing) | `sessions_email`, `sessions_push` are always NULL | — | — | — | use 4.14 visits | |
| browse items, app vs web browsing, session times | **no** | — | — | — | — | | section 7 |

### 4.14 Campaign sends, opens, clicks, unsubscribes, visits

| Feature | Possible | Source | Formula | As-of | Data range | NULL, coverage | Hints |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `{email,push}_sends_count_last_{7,30,90,180,365}d` | yes | `campaign_raw.campaign_send_history_v3` (`customer_id`, `send_date`, `channel`, `message_id`, `send_rows`; filter `cut_date = '2026-08-31'`) | windowed count of distinct messages | `[S-N,S-1]` | anchors 2024-12-02 to 2026-10-19 | `no_data` before 2024-12-01; email 2024-12-21 is missing data (not zero) | strict `known_from` 2026-08-31 (frozen ID map). 2026-02-01 double load already halved |
| `overall_days_since_last_send`, `..._sends_decayed_hl{7,30}` (send fatigue) | yes | same | 4.3, 4.4 | same | same | same | |
| `{type}_sends_count_last_{N}d` by campaign type | partly | type from `campaign_text_labels_v3.campaign_type` (`walmart_plus`, `department`, `deals_and_event`, `delivery_first_order`, `multi_department_deal`, `other`, `app`, `services_health`, `account`) joined by `campaign_id` from `campaign_features_level_1.campaign_sends_v5` (view: `customer_send_id`, `campaign_id`, `campaign_type`, `message_id`, `send_date`, `cut_date`) | windowed count per type | same | labels cover campaigns starting 2025-11-04 to 2026-11-15 only | `untyped` before | `campaign_sends_v5` date range not measured (view over a 1 TB source). Use only labels where `is_campaign_type_agreement` or the brief's trust rule holds |
| `{type}_messages_last_{N}d` from exposure | yes, short | `campaign_exposure_daily_v1` (`messages_any`, `messages_batch`, `messages_trigger`, `batch_deals_message_count`, ... `copy_gap_day`) | windowed sums | same | days 2026-06-01 to 2026-11-16 | `copy_gap_day = TRUE` days are missing | only 5.5 months |
| `{email,push}_opens_count_last_{N}d`, `..._clicks_count_...`, open rate | yes | `crm_engagement_daily_v1` (`d`, `channel`, `send_messages`, `open_messages`, `click_messages`) | windowed sums; rate = opens / sends | `[S-N,S-1]` | anchors 2025-08-04 to 2026-11-01 | `no_data` before 2025-08-03; days 2026-09-21 to 2026-10-08 absent (count covered days) | machine opens are **not** removed here; `crm_activity_daily_v1.machine_open_row_count` exists only 2025-12-01 to 2026-05-15. Strict: from 2026-08-31 |
| `{email,push}_unsubscribes_count_last_{N}d` | yes, short | `crm_activity_daily_v1` (`customer_id`, `activity_date`, `channel`, `unsubscribe_rows`) | windowed sum | same | anchors 2025-12-02 to 2026-05-16 | `no_data` outside | `crm_unsubscribes_daily_v1` has no customer column: use it only for totals |
| `{email,push}_campaign_visits_count_last_{N}d` | yes | `crm_visit_cmpgn_map_session_slim_copy_v1` (`dt`, `mv` = `eml` / `push`, `pg_cust_acct_id`, `campaign_name`, `campaign_start_dt`, `visit_id`) + ID map `persona_labeling_campaign.cce_idmap_precut_c0831_v1` (`pcid`, `cust_uniq_id`, `bucket`) | distinct `visit_id` per day, then windows | same | anchors 2025-05-02 to 2026-12-01 | `no_data` before 2025-05-01 | join `pg_cust_acct_id = pcid` checked live: about 1% of ids map to buckets 0-9, as expected for 10 of 1,000 buckets. Hive copy known from its copy day (about 2026-11-17); strict: mask before it |
| `overall_days_since_last_campaign_visit` | yes | same | 4.4 | same | same | same | |
| past response rates by type / department (visits or orders within 7 days after a send of that type) | yes | sends + visits/orders + labels | count of sends with a response in `[send+1, send+7]` / sends, only sends with `send_date + 7 <= S-1` | window closed before S | anchors from 2024-12-09 (orders), 2025-05-09 (visits), labels from 2025-11 | NULL with no closed sends | never use the response of the send being predicted |

```sql
-- buckets: 0-9
WITH s AS (
  SELECT customer_id, send_date AS d, channel, COUNT(DISTINCT message_id) AS sends
  FROM `wmt-rev-cdi-prod.campaign_raw.campaign_send_history_v3`
  WHERE customer_bucket BETWEEN 0 AND 9 AND cut_date = DATE '2026-08-31'
    AND send_date BETWEEN DATE_SUB(@from, INTERVAL 366 DAY) AND DATE_SUB(@to, INTERVAL 1 DAY)
  GROUP BY 1, 2, 3),
v AS (
  SELECT m.cust_uniq_id AS customer_id, x.dt AS d, x.mv AS channel, COUNT(DISTINCT x.visit_id) AS visits
  FROM `wmt-rev-cdi-prod.persona_labeling_campaign.crm_visit_cmpgn_map_session_slim_copy_v1` x
  JOIN `wmt-rev-cdi-prod.persona_labeling_campaign.cce_idmap_precut_c0831_v1` m
    ON x.pg_cust_acct_id = m.pcid AND m.bucket BETWEEN 0 AND 9
  WHERE x.dt BETWEEN DATE_SUB(@from, INTERVAL 366 DAY) AND DATE_SUB(@to, INTERVAL 1 DAY)
  GROUP BY 1, 2, 3)
-- union s, v, engagement rows and anchor rows; then windowed SUMs as in section 3,
-- one PARTITION BY customer_id, channel per channel-specific feature.
```

### 4.15 Credited orders inside baskets

| Feature | Possible | Source | Formula | As-of | Data range | NULL, coverage | Hints |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `line_campaign_credited` (per online item line) | masked | `crm_order_campaign_map_v1.sales_order_number` = `online_order_lines_with_health_v1.group_order_number` | 1 when the order has a map row | copy date not recorded: known only from the copy (table last modified 2026-12-12) | rows 2024-02-01 to 2026-12-10 | masked (availability 0) for every anchor before the copy day | order join checked live (about 1% of map orders land in buckets 0-9, as expected); order lines start 2025-09, so before that the items are unknown. Never a label |
| `session_campaign_credited`, `session_credited_spend_share` | masked | `order_sales_amount`, `placed_order_sales_amount` | credited amount / basket | same | same | same | Hive amounts, refunds not applied; one row per order x campaign x business unit: dedupe by order first |
| `crediting_campaign_type`, `days_since_crediting_send` | masked | `campaign_name`, `campaign_start_date` (STRING), `campaign_marketing_vehicle`, `customer_account_map_id` (send log id = `pcid`) | map campaign by name + start date to labels | same | same | same | 3.7% of rows have no send log id |
| `{email,push}_credited_orders_count_last_{N}d` | masked | same + ID map `cce_idmap_precut_c0831_v1` on `customer_account_map_id = pcid` | windowed count | same | same | same | |

These stay in code and in the simulator. On real data the availability flag is 0 on all training anchors, as the owner set.

### 4.16 Walmart+ life cycle (proxies)

Membership code meaning, **inferred today** from member status on online orders (buckets 0-9, snapshot 2026-01-30, orders 2025-11-01 to 2026-01-30):

| `customer_walmart_plus_membership_code` | Customers (buckets 0-9) | Of those with online orders: share with a PAID order | share with a TRIAL order | Reading |
| --- | --- | --- | --- | --- |
| 1 | 82,600 | 97.9% | 3.6% | paid member |
| 2 | 82,800 | 94.2% | 6.6% | paid member (second kind; possibly monthly vs annual) |
| 3 | 7,900 | 1.2% | 82.4% | trial |
| 4 | 309,200 | 10.1% | 6.7% | former member (lapsed) |
| 5 | 2,054,100 | 0.4% | 0.1% | never a member |
| NULL | 167,500 | (only 1,000 with orders) | | no persona row; from 2025-05-02 onward |

The code labels are inferred, not documented. Confirm with the source owner (section 8).

| Feature | Possible | Source | Formula | As-of | Data range | NULL, coverage | Hints |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `walmart_plus_status_snapshot` (paid / trial / former / never) | yes (proxy) | `customer_track_snapshot_v1.customer_walmart_plus_membership_code`, `snapshot_end_dt` | code from the last snapshot with `snapshot_end_dt <= S-1` | load lag unknown | anchors 2024-05-04 to 2026-12-01 (value goes stale after 2026-07-31) | NULL = no snapshot row | 10 snapshot days: 2024-05-03, 08-02, 11-01, 2025-01-31, 05-02, 08-01, 10-31, 2026-01-30, 05-01, 07-31. Carry `walmart_plus_snapshot_age_days` |
| `walmart_plus_order_status_last` | yes from 2025-09 | `online_fulfilment_lines_with_health_v1.walmart_plus_status` (`PAID`, `TRIAL`, NULL) | status on the last online order before S | D+1 | 2025-09-02 to 2026-12-01 | NULL = no online order | |
| `walmart_plus_member_order_share_last_{90,365}d` | yes from 2025-09 | same | orders with PAID or TRIAL / online orders | `[S-N,S-1]` | same | NULL with no orders | count distinct `group_order_number` |
| `walmart_plus_days_since_last_member_order` | yes from 2025-09 | same | 4.4 | same | same | same | |
| `walmart_plus_days_as_member` | yes (proxy) | snapshots + orders | S - first date seen as paid (first snapshot with code 1/2, or first PAID order) | same | 2024-05-04 onward | `left_censored` at 2024-05-03 | |
| `walmart_plus_past_leaves_count`, `..._rejoins_count` | yes (proxy) | snapshots | count of paid→former and former→paid moves between consecutive snapshots up to S | same | from 2024-08-03 (needs 2 snapshots) | | dates are snapshot dates, late by up to 3 months |
| events: trial start, paid sign-up, trial to paid, leave, rejoin | yes (proxy, `event_source: proxy`) | first order with TRIAL / PAID after orders without it; snapshot code changes | event dated at the first order or snapshot that shows it | | orders: 2025-09 onward; snapshots: 2024-08-02 onward | `left_censored` | label windows 30 / 90 days use the same rule |
| exact sign-up or cancel day | no | — | — | — | — | | section 7 |

```sql
-- buckets: 0-9
WITH snap AS (
  SELECT customer_id, snapshot_end_dt AS d, customer_walmart_plus_membership_code AS code,
         LAG(customer_walmart_plus_membership_code) OVER (PARTITION BY customer_id ORDER BY snapshot_end_dt) AS prev_code
  FROM `wmt-rev-cdi-prod.campaign_raw.customer_track_snapshot_v1`
  WHERE MOD(ABS(FARM_FINGERPRINT(CAST(customer_id AS STRING))), 1000) BETWEEN 0 AND 9),
ord AS (
  SELECT customer_id, visit_date AS d,
         COUNT(DISTINCT group_order_number) AS online_orders,
         COUNT(DISTINCT IF(walmart_plus_status IN ('PAID','TRIAL'), group_order_number, NULL)) AS member_orders
  FROM `wmt-rev-cdi-prod.campaign_raw.online_fulfilment_lines_with_health_v1`
  WHERE customer_bucket BETWEEN 0 AND 9 AND visit_date BETWEEN DATE_SUB(@from, INTERVAL 366 DAY) AND DATE_SUB(@to, INTERVAL 1 DAY)
  GROUP BY 1, 2)
-- union snap, ord, anchors; then:
-- LAST_VALUE(code IGNORE NULLS) OVER wall                                   -> walmart_plus_status_snapshot
-- SUM(IF(prev_code IN (1,2) AND code = 4, 1, 0)) OVER wall                  -> past leaves
-- SUM(member_orders) OVER w90 / NULLIF(SUM(online_orders) OVER w90, 0)      -> member order share
```

### 4.17 App proxy

Browsing has no app column. The app proxy comes from order-line channel fields only.

| Feature | Possible | Source | Formula | As-of | Data range | NULL, coverage | Hints |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `app_order_share_last_{30,90,365}d` | yes from 2025-09 | `online_order_lines_with_health_v1.platform_type` (`APP`, `CORESITE`); `app_type` (`IPHONE APP`, `ANDROID APP`, `CORESITE`) | app orders / online orders (distinct `group_order_number`) | `[S-N,S-1]` | 2025-09-02 to 2026-12-01 | `no_data` before 2025-09-01; NULL with no online orders | `online_fulfilment_lines_with_health_v1.platform_type_bucketed` (`APP`, `WEB`, `OTHER`) agrees and can cross-check |
| `app_first_order_days_since` | yes (proxy) | same | S - first APP order | same | same | `left_censored` at 2025-09-01 | "first seen", not "first ever" |
| `app_{ios,android}_order_share_last_{N}d` | yes from 2025-09 | `app_type` | split | same | same | same | |
| `online_marketing_vehicle_{apps,push,email,sem,organic,...}_share_last_{N}d` | yes from 2025-09 | `marketing_vehicle` (`Apps`, `SEM`, `DisplayAds`, `Organic`, `Affiliates`, `SEO`, `Push`, `Email`, `AEO` from 2026-05, `Social`) | orders per vehicle / online orders | same | same | same | brief device target uses this column |
| app installs, app browsing days | no | — | — | — | — | | section 7 |

### 4.18 First channel orders

| Feature | Possible | Source | Formula | As-of | Data range | NULL, coverage | Hints |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `{in_store,pickup,delivery,ship}_first_order_days_since` | yes | `purchase_lines_with_health_v1.fulfillment_method` | S - first day with that method | before S | 2024-06-02 to 2026-12-01 | NULL = not seen; `left_censored` at 2024-06-01 | |
| `online_first_order_days_since` | yes | `channel = 'online'` | same | same | same | same | |
| `express_first_order_days_since` | yes from 2025-09 | `online_fulfilment_lines_with_health_v1.fulfillment_level_2` (`EXPRESS_DELIVERY`, `EXPRESS_PICKUP`) | same | same | 2025-09-02 onward | `left_censored` at 2025-09-01 | |
| event tokens: first online, first pickup, first delivery, store-to-online switch | yes (proxy) | same | event on the first day seen | | same | `left_censored` | |

`MIN(IF(fulfillment_method = 'pickup', d, NULL)) OVER wall` gives the first day; it is NULL until the first pickup.

### 4.19 Geo (home ZIP)

| Feature | Possible | Source | Formula | As-of | Data range | NULL, coverage | Hints |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `geo_*` ZIP features (income, rent, poverty, broadband, age mix, RUCA-like, store density, unemployment, FEMA risk, NOAA normals, food access, SNAP household share; about 120 columns) | yes, static | `campaign_raw.geo_g1_zcta_v1` (33,791 rows; key `zip_code_tabulation_area_5_id`, `county_fips`, `state_fips`; e.g. `zip_area_census_median_household_income`, `snap_household_share`, `zcta_national_risk_index_risk_score`, `annual_heating_degree_days_fahrenheit`) | join on the customer's home ZCTA | static | one snapshot | NULL with no home ZCTA; `has_geography = FALSE` means no geography, never average | other raw geo tables (`geo_irs_soi_zip_v1`, `geo_usda_ruca_zip_v1`, `geo_zbp_zip_v1`, `geo_bls_laus_county_v1`, ...) add more |
| customer home ZCTA | **not built** | spec `customer_geo_keys_v4` (input `legacy.cce_geo_cust_keys_v2`, `known_from: 2026-08-31`) | — | strict: from 2026-08-31 | — | the v4 table does not exist (only `test_customer_geo_keys_v4_*` in scratch) | `customer_geo_keys_v1`-`v3` are **banned** (preferred-store columns). Build v4 first |
| home ZIP by month, ZIP change events | no | — | — | — | — | only one current ZIP exists | section 7 |
| daily actual weather | no | — | — | — | — | | section 7 |

### 4.20 Calendar

| Feature | Possible | Source | Formula | As-of | Data range | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `calendar_day_of_week`, `calendar_month`, `calendar_week_of_year`, `calendar_season` | yes | computed from the anchor date | | known in advance | any date | |
| `calendar_is_us_holiday`, `calendar_days_to_next_holiday`, `calendar_days_since_last_holiday` | yes | a holiday list generated in code (for example the Python `holidays` package) and loaded as a small dated table | | known in advance | any date | no holiday table exists in our datasets |
| `calendar_is_payday`, `calendar_is_snap_day` | no | — | | | | not in our tables; optional public SNAP schedule by state (needs home state from geo) |

### 4.21 Scores (PSPC and CDS)

| Feature | Possible | Source | Formula | As-of | Data range | NULL, coverage | Hints |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `cds_{paid_walmart_plus,online_purchase,online_general_merchandise,app_engagement,scheduled_pickup,scheduled_delivery,fast_delivery,pickup_and_delivery}_propensity` | masked by default | `campaign_features_level_2.customer_data_store_scores_v1` (`customer_data_paid_walmart_plus_propensity_score`, `online_purchase_propensity_score`, ... `snapshot_date`, `cut_date`) | as stored | propensity snapshot 2026-04-20; customer list from the 2026-08-31 cut | anchors after 2026-08-31 only (strict) | table note: "three-arm use only, never in default features"; includes health spend | scores do not move between cuts |
| `cds_predicted_{store,online}_sales_amount` | masked by default | same | | spend snapshots known from 2026-08-06 | after 2026-08-06 | same | |
| `pspc_pred_online_purchase_gmv_period_{0..5}` | masked | `persona_labeling_scratch.cce_h04_u02_pspc_v1` (`cust_uniq_id`, `time_period` 0-5, `pred_online_purchase_gmv`; 2.84 million customers per period) | as stored | **no date column**: as-of unknown | — | masked on all anchors until a score date is known | input only, never a target. Scratch table, not in the data contract |

### 4.22 Availability flags (one per input group, per anchor)

| Flag | 1 when | Source dates |
| --- | --- | --- |
| `has_purchase_data` | `S-1 >= 2024-06-01` and `S-1 <= 2026-11-30` | purchase lines |
| `has_order_line_detail` (brand, app, fulfilment level, Walmart+ order status) | `S-1` in 2025-09-01..2026-11-30 | order and fulfilment lines |
| `has_browse` | `S-1` in 2025-08-01..2026-08-31 | browsing v4 `c0831` |
| `has_sends` | `S-1` in 2024-12-01..2026-10-18, not 2024-12-21 for email | send history v3 |
| `has_engagement` | `S-1` in 2025-08-03..2026-10-31 and the day is not in the copy gap | engagement daily |
| `has_unsubscribe` | `S-1` in 2025-12-01..2026-05-15 | activity daily |
| `has_campaign_visits` | `S-1` in 2025-05-01..2026-11-30 | visit map copy |
| `has_credited_orders` | `S` after the order-map copy day (not recorded): **0 on every historical anchor** | order map |
| `has_walmart_plus_snapshot` | a snapshot exists on or before `S-1` | track snapshot |
| `has_geo` | home ZCTA known (after v4 is built) | geo keys |
| `has_scores` | `S > 2026-08-31` and the arm is switched on | CDS scores |
| `asof_strict_ok_<group>` | `S >= known_from` of the group's ID map (2026-08-31 for sends, engagement, browsing, visit map) | spec `known_from` |
| `feature_left_censored_<group>` | the history window starts before the source start | per source |

---

## 5. Label inputs checked

| Label | Inputs (real) | Ready? |
| --- | --- | --- |
| next basket, next 14 / 30 days items | `purchase_lines_with_health_v1` (2024-06-01 to 2026-11-30) | yes |
| channel and delivery method target | `fulfillment_method`, `fulfillment_type_id` (values 6, 7, 8, 9, 11, 14, 15 on online lines) | yes |
| device (app or web) target | `online_order_lines_with_health_v1.marketing_vehicle`, `platform_type` | yes from 2025-09 |
| stage move 30 / 91 days | `daily_customer_trips_v1`, base spend, `customer_level_cutoffs_v2`, `customer_day_rows_v2` | yes, with the `stay_inactive` fix in 4.9 |
| campaign any order / spend 14 / 30 | sends v3 + `daily_customer_category_activity_v1` (`hierarchy_level = 'all'`) | yes; `campaign_sends_v6` does not exist, build from v5 / v3 |
| open / click 2 / 7 days | `crm_engagement_daily_v1` | yes 2025-08-03 to 2026-10-31 |
| unsubscribe 2 / 7 days | `crm_activity_daily_v1.unsubscribe_rows` | yes 2025-12-01 to 2026-05-15 |
| Walmart+ life cycle labels | snapshots + order status (4.16) | proxy only |
| deals-only outcome | 4.12 proxy | proxy only |

---

## 6. Feature selection

### Start set (recommended defaults)

| Group | Default on? | Why |
| --- | --- | --- |
| Purchases base, windows 7/30/90/365, decay half-life 30 | on | longest history, every task needs it |
| Recency, gaps, overdue | on | strongest signals for next trip and transitions in our past screens |
| Trends 30v30 and 90v90, active-week share | on | cheap, helps transitions |
| Department shares 90/365, fulfilment shares, channel shares | on | brief targets are per department and channel |
| Breadth and newness 90/365 | on | helps new-item recall |
| Same period last year | on, but only for anchors from 2025-06-01 | otherwise `no_data` |
| Level history | on | transitions; mark retrospective cut-offs |
| Repeat-item signals (item, subcategory) | on | core of next-basket repeat recall |
| Item side features (hierarchy, price, popularity, repeat rate) | on | tail items need them |
| Item text, brand from static map | off until approved | static, undated scratch tables |
| Deal proxy | on, named `_proxy` | only price-based source |
| Browsing site level | on for anchors 2025-08-02 onward, with `has_browse` | short source |
| Sends, opens, clicks, visits | on with availability flags | campaign tasks need them |
| Unsubscribes | on, flags | very short |
| Credited orders | off (masked) | as-of unknown |
| Walmart+ proxies | on, `event_source: proxy` | Walmart+ heads |
| App proxy, first channel orders | on | device target, cold-start help |
| Geo | on after `customer_geo_keys_v4` is built | static |
| Calendar | on | known ahead |
| CDS and PSPC scores | off | as-of unknown or three-arm only |

### Ablation groups (group-level switches in YAML)

Test each as on / off against the start set: `browse`, `campaign_history`, `campaign_visits`, `walmart_plus`, `app_proxy`, `deal_proxy`, `same_period_last_year`, `level_history`, `item_text`, `geo`, `scores`, `decay` (vs plain windows), `long_windows` (180/365 vs up to 90).

### Leakage tests (must pass before any feature is kept)

- **Shift test:** move every source row dated `S` or later by +1 year. No feature value on `S` may change.
- **Frame test:** for 20 simulated customers, a slow Python reference must match the SQL exactly.
- **Known-from test:** a feature with `known_from` after `S` must be NULL with its flag 0.
- **Label overlap:** no feature may read any day inside its own label window (check `max source date < S`).
- **Same-session check:** removing the session-`t` browse token must not change the next-basket score.
- **Response test:** campaign response features may only use sends whose response window closed before `S`.

### Missing-rate and coverage limits

- Measure on training anchors that fall inside the source's date range.
- Drop a feature if it is NULL on more than 95 of every 100 in-range anchors.
- Drop a feature if fewer than 1,000 customers (in buckets 0-4 and 20-99) have a non-NULL value.
- Keep the availability flag even when its feature is dropped.

### Redundancy pruning

- Within a group, compute Spearman correlation on a sample of the training buckets.
- If two features correlate above 0.95, keep the one with the shorter window or the simpler formula.
- Do not prune across groups before ablation; groups are switched as a whole.

### Importance

- Permutation importance on the **tuning buckets 7-8** only, per task.
- Permute a whole group at once as well as single features.
- **Never** select features using test data: buckets 9 and the final time-split test (last 3 months on buckets 7-9) are read only once, at the end.

---

## 7. Not possible today

| Feature | Why not | What would make it possible |
| --- | --- | --- |
| Browse tokens per category node | `daily_customer_browsing_v4` holds only `site/all` rows; its work table `cce_browse_v3_work_pcid_day` has no category column | a rebuild from `ecomm_session_daily_summary` with category (403 today), or a category-level browse source |
| Browsed items, item-level add-to-cart, search words | full clickstream not reachable; `acc_page_clickstream` (42,286 rows) and `cpc_clickstream` (306 rows) are one-off extracts; `cce_br_browse_event_v1` covers only 2026-08-01..31 | access to the full clickstream source behind the extracts, or extend `cce_br_browse_event_v1` with a documented builder |
| App vs web browsing | no platform column in browsing v4 | same as above (the August table has `surface`) |
| Session times and session stats | `cdi_dqg_biglake.interactions_l3_session_stats_daily` keys on `cbbid_set`, which needs the banned `cust_decode_cbbid` map | an approved, dated id map for `cbbid` |
| `sessions_email`, `sessions_push` from browsing | always NULL | use campaign visit map (done in 4.14) |
| Deal spend from `daily_customer_category_activity_v1.deal_spend` | always 0 | use the price proxy |
| Actual store deals and promo codes | no bound feed (`order_line_price_delivery_v2.has_promo_code` exists only per cut, online only) | a dated promo feed |
| 1P / 3P share | no seller column on live order lines | add seller fields to the order line builders |
| Item description text | no description column in our datasets | a catalog description copy |
| Exact Walmart+ sign-up or cancel day | only 10 snapshots and order status | access to a dated membership event log |
| App installs | no source | an install feed |
| Push opt-in before 2026-07-30 | `daily_customer_push_optin_v1` starts 2026-07-30 | longer opt-in history |
| Opens and clicks before 2025-08-03 | engagement starts 2025-08-03 | older CRM activity copy |
| Unsubscribes outside 2025-12-01..2026-05-15 | source window | longer activity copy |
| Credited-order features on historical anchors | copy date of the Hive map not recorded | a dated copy log, or daily copies |
| Home ZIP by month, ZIP change events | only one current home ZIP | dated address history |
| Daily actual weather | not in our tables | a public weather feed by ZIP and day |
| Payday and SNAP day flags | not in our tables | a public SNAP schedule by state |
| PSPC scores as dated inputs | no date column | the score date per period |
| Campaign types before 2025-11 | LLM labels cover campaigns starting 2025-11-04 onward | label older campaigns |

---

## 8. Open questions for the owner

1. **Strict as-of for frozen ID maps.** Sends, opens, clicks, browsing and the visit map all go through ID maps frozen at 2026-08-31 (`known_from: 2026-08-31`). Under the strict rule they feed no anchor before 2026-08-31. Do we accept them for earlier anchors with a flag, or mask them?
2. **Walmart+ code meaning.** The codes 1-5 above are inferred from order status. Can the source owner confirm (and say what makes code 1 differ from 2)?
3. **Static item maps.** `item_dimension_with_health_v2` (built 2026-12-12), `cce_item_attr_v1` and `cce_vtext_item_names_v1` are undated. May brand, private label and item names be used as static attributes for all dates?
4. **`cce_br_browse_event_v1`.** It has item-level add-to-cart and search clicks with app/web surface for August 2026. Who built it, and can it be extended back to 2025-08?
5. **Snapshot load lag.** When was each `customer_track_snapshot_v1` snapshot loaded? Today we use the snapshot date + 1 day.
6. **Send source range.** `campaign_send_history_v3` rows were not re-measured (1 TB scan). Confirm sends run 2024-12-01 to 2026-10-18 as the description says, and the date range of the view `campaign_sends_v5`.
7. **Level cut-offs.** Fitted once on data to 2026-05-30. Refit per date, or keep and flag?

---

## 9. Files

- Check queries and outputs: `/home/s0m0ohl/smart_seg_latest/session_guard/workers/jobs/20261213_v5_migration/coord_pipeline/jobs/feature_recipes/out_claude/sql/` (`m*` = metadata, `v*` = value checks on buckets 0-9; every count rounded to 100, groups under 50 customers dropped).
- Billing ledger: `/home/s0m0ohl/wt/docrec/review_kit/tools/bq_build_log.tsv` (worker `frec02`, step `featrecipe`).
