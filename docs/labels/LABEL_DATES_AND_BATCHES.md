# Label dates, generic label queries, and the batch plan for sequence data

Written 2026-12-16 by worker lbd02 (Claude Code, Opus). Plain English, short sentences.

> Every label below has exact dates, a one-pass SQL that takes `@anchor_from`, `@anchor_to`, `@data_end`, and a daily fill rule.
> All table and column names were checked with INFORMATION_SCHEMA today. Several names in the brief and the old repo SQL do not exist; they are listed in section 1.

All counts are from buckets 0-9, rounded to 100, groups of 50+ customers only. BigQuery billed: 368.6 GB (ledger lines `labeldates / lbd02`).

Files:

- This file: `/home/s0m0ohl/smart_seg_latest/session_guard/workers/jobs/20261213_v5_migration/coord_pipeline/jobs/label_dates_batches/out_claude/LABEL_DATES_AND_BATCHES.md`
- Generic label queries: `.../label_dates_batches/out_claude/queries/L01..L08_*.sql`
- Check queries and dry-run copies (literal dates): `.../label_dates_batches/out_claude/sql/`

---

## 0. The idea in one picture

Each customer has many positions. Each position has its own date. Each label looks forward from that date.

```
customer timeline   ──s1────s2──a1───send──s3──────a2────s4──send──s5──▶ time
                       │        │      │                  │
position type       session  sampled  send             sampled ...
labels on it        next     stage     open/click/      stage move,
                    basket,  move,     unsubscribe,     spend, W+ ...
                    14/30d   spend,    order 14/30d
                    items    W+ 30/91
```

- **Session position** (purchase session): next-purchase labels.
- **Sampled day** (`customer_day_rows_v2`, about 10 per customer per year): stage move, spend, Walmart+ sign-up, add-to-cart.
- **Send position** (one per message sent): campaign order and spend, open, click, unsubscribe.
- Label tables are keyed by **customer + position** (session start, anchor date + anchor id, or send keys).
- A label is NULL until its whole window is over and the data is there. NULL never means 0.

---

## 1. What INFORMATION_SCHEMA showed (names you must use)

**Names that do not exist** (the brief or the old SQL uses them):

| Named in brief or repo | Real today | What to do |
| --- | --- | --- |
| `campaign_features_level_1.campaign_sends_v6` | only `campaign_sends_v1`..`v5` | use `campaign_raw.campaign_send_history_v3` for all sends; `campaign_sends_v5` is a capped sample |
| `campaign_raw.campaign_send_history_v4` | only `v1`..`v3` | use `v3`, `cut_date = 2026-08-31` |
| `campaign_labels.campaign_outcomes_v4/v5/v6` | only `v1`..`v3` | the v6 build SQL is not published |
| `daily_customer_category_activity_v1.activity_date` | column is `event_date` | the repo v6 SQL would fail as written |
| `daily_customer_trips_v1.trip_count` | `trip_count_including_health`, `trip_count_without_health` | use the first |
| `crm_engagement_daily_v1.open_messages` etc. | present; no `customer_bucket` column | join a roster for bucket runs |

**Other facts measured today:**

- `campaign_features_level_1.campaign_sends_v5` is a **view** that rebuilds sends from the 2026-05-31 cut. A dry run of `MIN/MAX(send_date)` is 743 GB. Do not read it in daily jobs.
- `campaign_raw.campaign_send_history_v3` is partitioned by `cut_date` (2 partitions, about 750 GB each), clustered by bucket and customer. Every read pays for the whole cut. Sends run 2024-12-01 to 2026-10-18 in both cuts. Channel values are `email` and `push` here, but `eml` and `push` in the CRM tables.
- `daily_customer_browsing_v4` has **only `hierarchy_level = 'site'` rows** (two cut copies, `c0531` to 2026-05-31 and `c0831` to 2026-08-31). The brief's "add-to-cart per category" is not possible. Only a site-level count is.
- `crm_activity_slim_v1` has no `customer_id` (only `hashed_email`). Per-send open/click with a customer id exists only in `crm_sends_v1` + `crm_activity_daily_v1`, 2025-12-01 to 2026-05-15.
- Push clicks are always 0 in both `crm_sends_v1` and `crm_engagement_daily_v1`. Push has no machine opens. So there is **no push click label**.
- `customer_day_rows_v2.walmart_plus_is_eligible` is NULL on every row in buckets 0-9.
- `customer_day_rows_v2` has anchors up to **2026-12-26**, past today. They stay NULL until their windows close.
- `online_fulfilment_lines_with_health_v1.walmart_plus_status` values: `PAID`, `TRIAL`, NULL.
- `customer_track_snapshot_v1.customer_walmart_plus_membership_code` values: 1 to 5 and NULL. No code map is documented, so this is not used for labels.
- `customer_level_cutoffs_v2` has one fit only (`source = 'refit_pre_2026_06'`). 30 days: trips 2 / 5 / 11, spend 114.55 / 330.37 / 849.95. 91 days: trips 4 / 11 / 27, spend 199.69 / 681.63 / 1962.64.

**Measured source date ranges** (partitions or MIN/MAX on buckets 0-9):

| Source | First day | Last day |
| --- | --- | --- |
| `campaign_raw.purchase_lines_with_health_v1` (view, stitched) | 2024-06-01 | 2026-11-30 |
| `campaign_raw.purchase_lines_health_free_v1` | 2024-06-01 | 2026-08-31 |
| `campaign_features_level_1.daily_customer_category_activity_v1` | 2024-06-01 | 2026-11-30 |
| `campaign_features_level_1.daily_customer_trips_v1` | 2024-06-01 | 2026-11-30 |
| `campaign_features_level_1.daily_customer_activity_with_health_v1` | 2025-03-01 | 2026-11-30 |
| `campaign_raw.online_fulfilment_lines_with_health_v1` | 2025-09 | 2026-11 |
| `campaign_raw.campaign_send_history_v3` | 2024-12-01 | 2026-10-18 |
| `campaign_raw.crm_sends_v1`, `crm_activity_daily_v1`, `crm_unsubscribes_daily_v1` | 2025-12-01 | 2026-05-15 |
| `campaign_raw.crm_engagement_daily_v1` | 2025-08-03 | 2026-10-31 |
| `campaign_raw.crm_activity_slim_v1` | 2024-12-01 | 2026-11-17 |
| `campaign_features_level_1.daily_customer_browsing_v4` (`c0831`) | 2025-08-01 | 2026-08-31 |
| `campaign_features_level_1.customer_day_rows_v2` (anchors) | 2024-06-04 | 2026-12-26 |
| `campaign_raw.customer_track_snapshot_v1` | 11 snapshots 2024-05-03 | 2026-07-31 |

---

## 2. Labels: dates, windows, rows and masks

### 2.1 The date rules (same for every label)

- Window for anchor day `d` and length `N`: days `d+1` to `d+N`. The anchor day is out.
  - **Exception asked for: open, click, unsubscribe.** About 70 in 100 human email opens happen on the send day (measured below). So these queries include the send day by default (`@first_lag = 0`, window lag 0 to N). Set `@first_lag = 1` to follow the "send day excluded" rule. This is an open question for the owner.
- **First anchor** = first day where the label source and the needed history both exist.
- **Last closed anchor** = `effective_data_end - N`. `effective_data_end` = last loaded day of the source minus its known lag. Today the copies are frozen, so the lag is already inside the last loaded day.
- **Known lags:** order and activity tables 1 day; CRM tables 1 day (Hive load the next day). Both are guesses in the specs (`known_lag_days: 1`), not measured.
- **Revision period:** the order source (csol) can change old lines; the delay is not documented. Default: refill the last **7 days of closed anchors** each day, and refill a whole month once at month end + 7 days. Treat a label as final 7 days after its window closes.

### 2.2 One table per label family

Measured rows and NULL shares come from the check queries in `out_claude/sql/chk_*.sql`.

| Label family (names) | Position type and key | Window | First anchor and why | Last closed anchor today and formula | Rows per customer per year (measured) | NULL share (measured) | Mask rule |
| --- | --- | --- | --- | --- | --- | --- | --- |
| **Next basket**: `label_next_basket_items`, `_fulfillment`, `_spend`, `label_hours_to_next_session` | session; `customer_id, session_start` | next session, if within 30 days | 2024-07-01 (lines start 2024-06-01; one month of history before the first labelled session) | 2026-10-31 = 2026-11-30 − 30 (a next session after 30 days is "none") | about 26 sessions (1.0M sessions in one week for about 2.0M customers) | 7.9% of sessions have no next session within 30 days (week of 2026-03-01) | 1 when a next session exists in 30 days; NULL rows are masked, never "empty basket" |
| **Items, subcategories, categories, units, spend in 14/30 days**: `label_items_within_{14,30}d`, `label_subcategories_within_…`, `label_categories_within_…`, `label_units_within_…`, `label_spend_within_…` | session; same key | `[d+1, d+N]`, N = 14, 30 | 2024-07-01 | 14d: 2026-11-16; 30d: 2026-10-31 (= 2026-11-30 − N) | about 26 | 17% of sessions bought nothing in the next 14 days (that is a real 0, not NULL) | 1 when `d+N <= data_end` |
| **Next-purchase on health-free lines only** (if a run must stay health-free) | session | as above | 2024-07-01 | 14d: 2026-08-17; 30d: 2026-08-01 (data end 2026-08-31) | about 26 | as above | as above |
| **Stage move** `label_stage_move_within_{30,91}d` (grow, stay, decline, go_inactive, **stay_inactive**) | sampled day; `customer_id, anchor_date, anchor_id` | start `[d-w, d-1]`, end `[d+1, d+w]`, prior year `[d-365, d-1]` | **2025-06-01** = history floor 2024-06-01 + 365 days | 30d: 2026-10-31; 91d: 2026-08-31 (= 2026-11-30 − w) | about 10 (4.1 seasonal + 5.9 weekly) | 40% of closed March 2026 anchors are NULL (no trip in the prior year) | 1 when not NULL and `d` in `[2025-06-01, data_end − w]` |
| **Spend** `label_spend_gross_within_{30,91}d`, `label_spend_net_within_…`, `label_spend_by_department` | sampled day | `[d+1, d+N]`, N = 30, 91 | 2024-07-01 (needs a little input history; the label itself needs none) | 30d: 2026-10-31; 91d: 2026-08-31 | about 10 | 0 for closed windows (no spend = 0) | 1 when `d+N <= data_end` |
| **Walmart+ paid sign-up (proxy)** `label_walmart_plus_paid_signup_within_{30,91}d`, `label_source = 'proxy'` | sampled day | `[d+1, d+N]`, N = 30, 91 | **2025-11-30** = order status source 2025-09-01 + 90-day look-back for "was not paid" | 30d: 2026-10-31; 91d: 2026-08-31 | about 10 | 83% NULL: only 17% of anchors are eligible (an online order in the last 90 days, none `PAID`) | 1 when eligible and closed; positive rate 1.3% (30d), 3.4% (91d) among eligible |
| **Campaign any order, spend, net spend** `label_any_order_within_{14,30}d`, `label_overall_spend_within_…`, `label_overall_net_spend_within_…` | send; `customer_id, send_date, channel, message_id` | `[send+1, send+N]`, N = 14, 30 | 2024-12-01 (first send) | **2026-10-18** for both (last send; 2026-10-18 + 30 <= 2026-11-30) | about 130 sends (514M send rows for buckets 0-9 over 686 days) | 0 for closed windows | 1 when closed; every send of a day shares that day's outcome (no credit split) |
| **Open, click, unsubscribe per send** `label_campaign_open_within_{2,7}d`, `label_campaign_click_within_…`, `label_campaign_unsubscribe_within_{2,7}d` | send; `campaign_send_log_id, message_id, channel` | lag 0..N (see 2.1) | 2025-12-01 | 2d: 2026-05-13; 7d: 2026-05-08 (= 2026-05-15 − N) | about 80 sends (Feb 2026: 13.8M sends to buckets 0-9 customers in one month) | 0 for closed windows | 1 only for sends in 2025-12-01..2026-05-08 (7d); push click always masked |
| **Open, click per send day** (same label names, `anchor_type = 'send_day'`) | customer + channel + send day; `customer_id, channel, anchor_date` | lag 0..N | 2025-08-03 | 2d: 2026-10-29; 7d: 2026-10-24 (= 2026-10-31 − N) | about 70 send days | 0 for closed windows | 1 for 2025-08-03..2026-10-24; push click masked |
| **Add-to-cart (optional, off)** `label_site_add_to_cart_count_within_7d` | sampled day (or any position day) | `[d+1, d+7]` | 2025-07-31 (browsing starts 2025-08-01) | 2026-08-24 = 2026-08-31 − 7 | about 10 | 0 for closed windows | 1 for 2025-07-31..2026-08-24 |
| **Per-campaign-type outcomes, uplift** | send | 14/30 | — | — | — | — | always masked on real data (no confirmed department map, no control roster) |
| **Push opt-in** | — | — | — | — | — | — | no head (one month of data) |

### 2.3 The dated timeline (closed anchor ranges on real data today)

```
                     2024-06    2024-12    2025-06    2025-12    2026-06    2026-12
next basket / 14-30d  |==========================================================|  2024-07-01 .. 2026-10-31 (14d to 11-16)
spend 30 / 91         |==========================================================|  2024-07-01 .. 2026-10-31 / 08-31
stage move 30 / 91                          |====================================|  2025-06-01 .. 2026-10-31 / 08-31
campaign order 14/30             |===============================================|  2024-12-01 .. 2026-10-18
open/click send-day                            |=================================|    2025-08-03 .. 2026-10-24 (7d)
open/click/unsub per send                                 |=======|                 2025-12-01 .. 2026-05-08 (7d)
Walmart+ proxy 30/91                                         |===================| 2025-11-30 .. 2026-10-31 / 08-31
add-to-cart site 7d                            |=======================|            2025-07-31 .. 2026-08-24
```

| Label | Closed from | Closed to (shortest window) | Closed to (longest window) |
| --- | --- | --- | --- |
| next basket | 2024-07-01 | 2026-10-31 | 2026-10-31 |
| items / sets / units / spend 14, 30 days | 2024-07-01 | 2026-11-16 | 2026-10-31 |
| stage move 30, 91 days | 2025-06-01 | 2026-10-31 | 2026-08-31 |
| spend 30, 91 days | 2024-07-01 | 2026-10-31 | 2026-08-31 |
| Walmart+ proxy 30, 91 days | 2025-11-30 | 2026-10-31 | 2026-08-31 |
| campaign order, spend 14, 30 days | 2024-12-01 | 2026-10-18 | 2026-10-18 |
| open, click 2, 7 days (send day) | 2025-08-03 | 2026-10-29 | 2026-10-24 |
| open, click, unsubscribe 2, 7 days (per send) | 2025-12-01 | 2026-05-13 | 2026-05-08 |
| add-to-cart site 7 days | 2025-07-31 | 2026-08-24 | 2026-08-24 |

### 2.4 Test periods: keep 91 days between train and test

- Rule: **last training anchor = first test anchor − 91 days**. Then no training label window reaches into the test period.
- Example with today's data, for 91-day tasks: test anchors 2026-06-01..2026-08-31; training anchors up to 2026-03-02.
- For 30-day tasks the same gap works: test anchors 2026-08-01..2026-10-31; training anchors up to 2026-05-02.
- Keep the gap the same for all tasks in one run (the longest window, 91 days), so one cut date serves every head.
- Customer buckets keep their roles: 10-19 and 160-179 are never read in builds.

### 2.5 Measured checks behind the numbers

**Stage move with the stay_inactive fix** (new query `L02`, anchors 2026-03-01..2026-03-31, buckets 0-9):

| 30-day class | rows (rounded) | share of known |
| --- | --- | --- |
| stay_inactive | 363,100 | 32.3% |
| stay | 288,400 | 25.7% |
| grow | 241,600 | 21.5% |
| go_inactive | 117,500 | 10.5% |
| decline | 113,700 | 10.1% |
| NULL | 757,100 | (40% of all rows) |

- The same fix applied to the existing `campaign_labels.customer_day_stage_outcomes_v3` (all dates): stay_inactive 27.8%, stay 28.1%, grow 21.0%, go_inactive 12.1%, decline 11.1% of known 30-day rows. At 91 days: stay 43.2%, grow 19.1%, stay_inactive 13.7%, decline 12.3%, go_inactive 11.6%.
- So after the fix, go_inactive drops from about 40% to about 11-12% of known rows. Class weights must be recomputed.
- The new query and v3 agree within a few points. They differ a bit because the new query takes spend from `daily_customer_category_activity_v1` ('all' rows, health in) for every date, while v3's spend source is not documented.

**Opens by days after send** (sends on 2026-02-03, buckets 0-9, `crm_sends_v1` + `crm_activity_daily_v1`):

| Days after send | Email human opens | Email clicks | Push opens |
| --- | --- | --- | --- |
| 0 (send day) | 10,300 | 800 | 3,100 |
| 1 | 1,900 | 200 | 500 |
| 2 | 700 | 100 | 200 |
| 3-7 | 1,400 | under 100 | 900 |

**Send-day open and click rates** (`L07`, 2026-03-01, buckets 0-9): email open 12.1% in 2 days, 17.7% in 7 days; email click 1.2% / 2.6%; push open 5.9% / 12.8%; push click 0.

**Walmart+ proxy** (`L04`, anchors March 2026): 1,566,500 not eligible; 304,400 eligible with no sign-up; 4,000 signed up within 30 days; 10,700 within 91 days.

**Next purchase** (`L01`, sessions 2026-03-01..2026-03-07): 1,001,700 sessions, 556,600 customers. Next basket: 12 distinct items on average. Hours to the next session: lower quartile 25, median 73, upper quartile 170.

---

## 3. Generic label queries

All queries are in `.../label_dates_batches/out_claude/queries/`. Each one:

- takes `@anchor_from`, `@anchor_to`, `@data_end` (plus a few fixed settings listed in its header);
- builds **every anchor in the range in one pass** (one read of each fact table, then conditional sums per window);
- returns NULL for open windows, so the same SQL works for one day or two years;
- has the bucket range written as `customer_bucket BETWEEN 0 AND 9`. The run tool replaces it with the run's range (bq_build needs the literal).

| File | Labels | Reads |
| --- | --- | --- |
| `L01_next_purchase_session.sql` | next basket, items / subcategories / categories / units / spend in 14 and 30 days | `campaign_raw.purchase_lines_with_health_v1` (`visit_timestamp`, `item_number`, `quantity`, `amount`, `merchandise_hierarchy_*_id`, `fulfillment_method`, `is_return`) |
| `L02_stage_move.sql` | stage move 30 / 91 with stay_inactive; start levels | `customer_day_rows_v2`, `daily_customer_trips_v1.trip_count_including_health`, `daily_customer_category_activity_v1` ('all' `spend`), `customer_level_cutoffs_v2` |
| `L03_spend_window.sql` | gross and net spend 30 / 91, overall and per department | `customer_day_rows_v2`, `daily_customer_category_activity_v1` ('all', 'dept'; `spend`, `return_amount`) |
| `L04_walmart_plus_signup_proxy.sql` | Walmart+ paid sign-up proxy 30 / 91 | `customer_day_rows_v2`, `online_fulfilment_lines_with_health_v1.walmart_plus_status` |
| `L05_campaign_order_per_send.sql` | any order, spend, net spend 14 / 30 for every send | `campaign_send_history_v3` (`@send_cut`), `daily_customer_category_activity_v1` |
| `L06_open_click_unsub_per_send.sql` | open, click, unsubscribe 2 / 7 per send | `crm_sends_v1`, `crm_activity_daily_v1` (bridge: `channel + message_id + campaign_send_log_id`) |
| `L07_open_click_per_send_day.sql` | open, click 2 / 7 per customer, channel and send day | `crm_engagement_daily_v1` |
| `L08_add_to_cart_site.sql` | site add-to-cart count 7 days (optional head) | `daily_customer_browsing_v4` (`cut_id = 'c0831'`, `hierarchy_level = 'site'`) |

The level-change query `L02` in short (the rest follow the same shape):

```sql
-- one read of daily facts from @anchor_from - 365 to LEAST(@anchor_to + 91, @data_end)
-- per anchor: SUM(IF(DATE_DIFF(...) BETWEEN 1 AND 30, trips, 0)) ... for start, end and prior-year windows
CASE WHEN DATE_ADD(anchor_date, INTERVAL 30 DAY) > @data_end
       OR DATE_SUB(anchor_date, INTERVAL 365 DAY) < @history_floor OR prior_trips = 0 THEN NULL
     WHEN e_trips_30 = 0 THEN IF(start_30 = 0, 'stay_inactive', 'go_inactive')
     WHEN end_30 > start_30 THEN 'grow' WHEN end_30 = start_30 THEN 'stay' ELSE 'decline' END
```

### 3.1 Incremental form (fill only what closed since the last fill)

Each label table is partitioned by `anchor_date`. A partition is written when its **shortest** window closes, and rewritten when each **longer** window closes. So a partition is written once per window length, plus revision refills.

For a fill on day `T` with new `data_end = E` and last fill `E_prev`:

```
for each window N of the label family (ascending):
    anchor_from = E_prev - N + 1        -- anchors whose N-day window closed since the last fill
    anchor_to   = E - N
    run Lxx with (@anchor_from, @anchor_to, @data_end = E)
    replace partitions anchor_from..anchor_to          -- date-repair transaction (owner ruling 40)
revision: also rerun anchors (E - N - 7) .. (E_prev - N) once, for the 7-day revision period
```

- Daily, with `E_prev = E - 1`, this is one anchor day per window: `E-14` and `E-30` for next purchase, `E-30` and `E-91` for stage move.
- Rows of the newest anchors (no window closed yet) are not written at all. Their mask is 0 because the row is absent.
- Rerunning the same day must give **zero changed rows** (compare a row hash before and after).

---

## 4. Batch plan for the sequence (streaming) data

### 4.1 Order of jobs

```mermaid
flowchart LR
  A[raw copies<br/>campaign_raw.*] --> B[daily base<br/>category activity, trips, order days]
  B --> C[daily snapshots<br/>as-of features, Saturday weekly price state]
  A --> D[events and sessions<br/>purchase sessions, send events, responses]
  B --> E[labels L01-L08]
  D --> E
  E --> F[masks per task per position]
  C --> G[sequence shards<br/>Parquet by bucket and month]
  D --> G
  F --> G
```

| Step | Job | Inputs | Outputs | Cadence | Depends on | Backfill chunk (from dry runs) | Parallel |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | Raw copies | Hive / csol / Braze | `campaign_raw.*` | daily | source loads | as now | per table |
| 2 | Daily base | purchase lines | `daily_customer_category_activity_v1`, `daily_customer_trips_v1`, `daily_customer_order_days_v3` | daily | 1 | 1 month (lines are month-partitioned) | per month, 4 at once |
| 3a | **Send table by day (new, once)** | `campaign_send_history_v3` | a send table partitioned by `send_date`, clustered by bucket, customer | daily | 1 | whole range once (one read of about 750 GB per cut) | 1 |
| 3b | **CRM response table (new, once)** | `crm_activity_daily_v1` | per `campaign_send_log_id`: lag days, human open, click, unsubscribe | daily | 1 | 1 week (about 18 GB per day read) | 4 weeks at once |
| 4 | Snapshots / as-of features | 2, 3a | feature tables (see the feature recipes job) | daily; price state weekly on Saturday | 2 | 1 month | per month |
| 5 | Events and sessions | purchase lines, 3a, 3b, browsing | session table (6-hour rule), event tokens | daily | 1, 3 | 1 month | per month |
| 6 | Labels `L01`-`L08` | 2, 3, 5 | label tables partitioned by `anchor_date` | daily (see 4.3) | 2, 3, 5 | see 4.2 | per label family |
| 7 | Masks | 6 + task YAML (`label_start`, `label_end`) | one bit per task per position | daily | 6 | same as labels | with 6 |
| 8 | Shards | 4, 5, 6, 7 | Parquet by bucket and month | daily append, monthly compact | 4-7 | 1 month per bucket | per bucket, 10-20 at once |

### 4.2 Bytes per day and chunk sizes (dry runs, upper bounds)

Dry runs ignore clustering, so these are full-table numbers for all buckets. Real bills for a few buckets are lower.

| Query | Dry run, 1 anchor day | Dry run, 31 anchor days | Fixed part | Per extra day | Chunk to use | Full backfill estimate |
| --- | --- | --- | --- | --- | --- | --- |
| L01 next purchase | 8.2 GB | 12.4 GB | about 8 GB | 0.14 GB | 1 month | about 30 months × 12 GB = 370 GB |
| L02 stage move | 30.5 GB | 35.2 GB | about 30 GB (365-day look-back) | 0.16 GB | 3 months | 6 quarters × 45 GB = 270 GB |
| L03 spend | 18.5 GB | 24.9 GB | about 18 GB | 0.21 GB | 3 months | 10 quarters × 38 GB = 380 GB |
| L04 Walmart+ proxy | 1.0 GB | 1.3 GB | 1 GB | 0.01 GB | whole range | about 5 GB |
| L05 campaign order | 46.9 GB | 52.5 GB | 47 GB (whole send cut) | 0.19 GB | whole range, or 1 month after step 3a | about 180 GB; daily after 3a: under 5 GB |
| L06 per-send open/click/unsub | 81.6 GB | 627 GB | about 64 GB | 18 GB | 1 week; after step 3b: whole range | about 3.1 TB direct; much less after 3b |
| L07 send-day open/click | 16.5 GB | 79.7 GB | about 14 GB | 2.1 GB | 1 month | about 1 TB |
| L08 add-to-cart site | 0.2 GB | 1.2 GB | small | 0.04 GB | whole range | about 15 GB |

Rule used for the chunk size: make the per-day part at least as large as the fixed part, but keep one job under about 200 GB.

### 4.3 Daily incremental schedule (times are the day after the source day lands)

| Order | Job | What it fills on day T (source data end E = T − 1) |
| --- | --- | --- |
| 1 | raw copies | day E |
| 2 | daily base | day E, plus refill E−7..E−1 (revisions) |
| 3 | send table, CRM response table | day E |
| 4 | snapshots, sessions, events | day E |
| 5 | L01 next purchase | anchors E−14 and E−30 (+ 7-day refill) |
| 5 | L02 stage move, L03 spend, L04 Walmart+ | anchors E−30 and E−91 (+ refill) |
| 5 | L05 campaign order | sends E−14 and E−30 (after step 3a; before it, run weekly on Saturday because each run pays 47 GB) |
| 5 | L06 / L07 open, click, unsubscribe | sends E−2 and E−7 |
| 5 | L08 add-to-cart | anchors E−7 |
| 6 | masks | the same anchor days |
| 7 | shards | append day E positions; rewrite label files only for the anchor months touched in step 5 |
| monthly (day 8) | compact | merge the month's daily Parquet parts into one file per bucket; refill labels of the closed month |

All step-5 jobs are independent and can run at the same time.

### 4.4 Shard format and how new days append

- **Two kinds of files**, joined at load time by `position_id` (= customer + position type + time):
  1. **Position files** (inputs; never change once written): `positions/bucket=BB/month=YYYY-MM/part-*.parquet`. Rows sorted by `customer_id`, then `position_time`. One row per position: type, time, token features, availability flags.
  2. **Label files** (fill as windows close): `labels/family=FF/bucket=BB/anchor_month=YYYY-MM/part.parquet`. One row per labelled position, with `fill_data_end` and the mask bits.
- **Why split:** inputs never change, so history is never rewritten. Labels change only when a window closes, and only in the label file of that anchor month (small).
- **Appending a new day:** write `positions/bucket=BB/month=2026-12/part-day-16.parquet` (sorted). On day 8 of the next month, merge the month's day parts into one sorted file. Older months are untouched.
- **Row group size** about 128 MB; a small index file per shard with `customer_id` min/max and row offsets, so a loader can jump to a customer.
- **How a training run streams:** pick buckets by role (never 10-19 or 160-179). For each bucket, open its month files in time order and do a k-way merge by `customer_id` (every file is sorted by customer). That yields each customer's full sequence, oldest first. Join the label rows of the same `position_id`. Shuffle across customers with a buffer, never within a customer. Cut each customer's sequence at the train cutoff (section 2.4) before batching.
- **Masks:** stored per position as one bit per task. A missing label row = mask 0. The loader also sets mask 0 outside the task's YAML `label_start`..`label_end`.

---

## 5. Checks for every step

| Step | Checks |
| --- | --- |
| Raw copies | rows per day within 20% of the 28-day median; no missing days in the stated range; zero rows changed on a rerun of the same day |
| Daily base | one row per key (customer, day, level, node, health flag); 'all' spend = sum of 'dept' spend per customer day; built-day count = calendar days |
| Send table / CRM responses | one row per send key; send count per day equals the source; channel names mapped once (`email` ↔ `eml`) |
| Sessions | no two sessions of a customer less than 6 hours apart; every non-return line belongs to exactly one session |
| Labels | one row per position key; a label is NULL exactly when `d + N > data_end` or the eligibility rule fails; rerun of the same range gives zero changed rows; on day T the newly closed anchors are exactly `E−N`; no row for anchors outside the source range |
| Stage move | no `go_inactive` with start level 0 (they must be `stay_inactive`); class shares by start level within 2 points of section 2.5 |
| Masks | mask 1 ⇔ label not NULL and date inside YAML window; count of mask-1 rows per task per month reported |
| Shards | rows per bucket-month equal the BigQuery count; sorted by customer then time; a reread after the append gives the same older files (same checksums) |

---

## 6. Open questions for the owner

1. **Open, click, unsubscribe and the send day.** 70 in 100 email opens happen on the send day. Include the send day for these labels (our default) or follow the "send day excluded" rule?
2. **Per-send open/click covers only 2025-12-01 to 2026-05-15.** For Aug 2025 to Oct 2026 we only have customer-channel-day counts (`L07`). Is the send-day label good enough for the open/click heads?
3. **Push click does not exist** in the data (always 0). Drop the push click head?
4. **Add-to-cart per category is not possible**: browsing v4 has only site rows. Keep the optional head as a site-level count, or drop it?
5. **Walmart+ proxy** covers only customers with a recent online order (17% of anchors). Accept this narrow eligibility, or wait for a real sign-up source?
6. **All sends vs the sample.** `L05` labels every send (about 130 per customer per year). The old v6 used the capped sample in `campaign_sends_v5`. Which population should training use?
7. **Stage cutoffs** come from one fit on data to 2026-05-30. Anchors before 2026-06-01 use cutoffs from the future. A dated refit is still needed.
8. **New tables 3a and 3b** (send table by day, CRM response table) would cut daily costs a lot. They need a spec and a build sign-off.

---

DONE. GB billed: 368.6 (worker lbd02, step labeldates).
