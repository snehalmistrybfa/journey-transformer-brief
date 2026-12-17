# Browse features and labels, from the session source (2026-12-16)

Read `docs/data_reference/BROWSING_SOLVED.md` first for the table, the join and the limits.
This file says exactly what to build from it.

Source: `wmt-ecommerce-operations.annie.genai_ecomm_session_daily_summary_v_vw`.
One row is one session. Join `cust_id` to
`wmt-rev-cdi-prod.persona_labeling_scratch.idmap_pcid_all_v1.pg_cust_id`, which carries
`cust_uniq_id`, so the bucket rules apply unchanged.

## Step 1: copy each day once into our own table

The base is an external table. A dry run shows 0 bytes and a bucket filter does not shrink
the scan, so never read the view twice for two features. Name the columns (naming a few
columns cost about 15-21 GB a day in our checks; reading many cost about 85 GB), set a byte
cap, and write one partitioned copy.

    campaign_raw.browse_sessions_v1
      partition  session_start_dt
      cluster    cust_uniq_id
      key        cust_uniq_id, session_id (brwsr_sessn_cooke_val), session_start_dt

Always drop bot and internal rows first and record how many that removed:

    WHERE NOT COALESCE(bot_excl_ind, FALSE)
      AND NOT COALESCE(sps_bot_ind, FALSE)
      AND NOT COALESCE(internal_sess_ind, FALSE)
      AND NOT COALESCE(exclude_session, FALSE)
      -- NOTE: bstc_dup_ind is NOT a flag. Measured 2026-12-16: it is a STRING holding
      -- dates ('2026-11-01', 29 distinct values in one day). Never filter on it.

Keep sessions with no `cust_id` out of the customer tables, but **count them**: they are
most of the website traffic and the count is the honest denominator for coverage.

## Step 2: the browse-session token (input)

One token per session, all values from that session only.

| Group | Columns |
|---|---|
| Intent to buy | `a2c_cnt`, `a2c_1p_cnt`, `a2c_3p_cnt`, `a2c_ind`, `a2c_rmovl_cnt`, `cart_remove_cnt`, `oos_cnt` |
| Attention | `item_imp_tot_cnt`, `item_imp_uniq_cnt`, `item_imp_uniq_1p_cnt`, `item_imp_uniq_3p_cnt`, `item_click_cnt`, plus a derived click rate |
| Kind of trip | `search_pv_cnt`, `browse_pv_cnt`, `category_pv_cnt`, `item_pv_cnt`, `deals_pv_cnt`, `homepage_pv_cnt`, `myitems_pv_cnt`, `stockup_pv_cnt`, `account_pv_cnt`, `order_history_pv_cnt` |
| Funnel depth | `cart_pv_cnt`, `checkout_attempt_cnt`, `chkout_review_pv_cnt`, `place_order_buttontap_cnt`, `thankyou_pv_cnt`, the `buynow_*` twins, `bookslot_pv_cnt`, `bookslot_confirm_pv_cnt`, `check_in_cnt` |
| Outcome in session | `sessn_plcd_order_cnt`, `sessn_plcd_order_tot_amt`, 1P and 3P amounts and quantities |
| Where it came from | `first_mrkt_chnl_vhcl`, `last_mrkt_chnl_vhcl`, the normalised twins, `list_of_mrkt_chnl_vhcl`, `traffic_source_lvl1-3`, `ref_domain` |
| Device | `device_type`, `experience_device_type`, `experience_lvl1`, `experience_lvl2`, `tenant_ste_cd` |
| Time | `sessn_start_ts`, `sessn_end_ts`, `sessn_tot_time`, `pageview_cnt`, `event_cnt` |

Two notes that matter more than the column list:

- **`oos_cnt` is the only unmet-demand signal we have.** The customer saw an out-of-stock
  item. Nothing else in our data says that.
- **The marketing channel is the campaign-click input.** An email or push click that
  started a session is visible here without the CRM click table, and it is per session, so
  it lines up with the basket that followed.

## Step 3: per-customer rolled-up features, as of each anchor

Over 7, 28, 91 and 365 days before the anchor, never including the anchor day:

- sessions, identified sessions, app sessions, app share of sessions
- add-to-cart sessions, add-to-cart lines, removals, out-of-stock encounters
- unique item impressions, item clicks, click rate
- searches, deals views, category views, my-items views
- funnel mix: share of sessions reaching cart, checkout, order
- channel mix: share of sessions from email, push, paid, organic, direct
- **add-to-cart to order conversion**: of sessions with an add-to-cart, the share that
  ended in an order within 1 day and within 7 days
- **browse-to-buy lag**: days from the first add-to-cart to the next order
- days since the last session, and since the last app session

Every one carries a coverage status: `ok`, `short_history`, `no_data`, `not_applicable`.
Missing is never 0.

## Step 4: labels

| Label | Definition | Window | Default |
|---|---|---|---|
| `label_add_to_cart_next_session` | at least one line added to cart in session t | session t | on, weight 0.5 |
| `label_add_to_cart_lines_next_session` | how many lines added | session t | on with the above |
| `label_cart_abandoned_7d` | added to cart in session t, no order within 7 days | 7 days | off, weight 0.3 |
| `label_session_to_order_1d` | session t ends in an order within 1 day | 1 day | off |
| `label_oos_then_switch_14d` | saw an out-of-stock item, then bought a different item in the same subcategory | 14 days | off |
| `label_first_app_use` | first identified app session | event | on, `left_censored` before 2023-03-15 |

Rules:
- Each reads only sessions up to t-1. The shortcut test applies: remove or shuffle session
  t's own browse token and the score must not move.
- A session with no `cust_id` produces **no label row**. It must never be counted as
  "no add-to-cart".
- Anchors are every session, so these have far more rows than any purchase task. That is
  why they work as auxiliary heads at a small weight.

## The trap to design around

Because almost all app browsing is identified (93-96 in 100) and most website browsing is
not (22-28 in 100), **any browse feature is partly a measure of how identifiable someone
is**. A model can learn "this customer browses a lot" when the truth is "this customer uses
the app, so we see them". Two guards, both required:

1. Carry the app share of sessions as its own feature, so the model can separate the two.
2. Run the cold-start and casual-customer slices with browse features switched off, and
   report how much of any gain disappears. That difference is the identification effect.

## Generic SQL shape (any date range, one pass)

    DECLARE anchor_from DATE DEFAULT @anchor_from;
    DECLARE anchor_to   DATE DEFAULT @anchor_to;
    DECLARE data_end    DATE DEFAULT @data_end;   -- last closed day

    -- 1. sessions for the window plus the longest lookback (365 days)
    -- 2. join to the id map, keep declared buckets
    -- 3. aggregate per customer per anchor with window functions over the
    --    4 lookbacks in one pass (RANGE BETWEEN ... PRECEDING AND 1 PRECEDING)
    -- 4. write features and labels keyed (cust_uniq_id, anchor_date, session_id)

Follow `docs/labels/LABEL_DATES_AND_BATCHES.md` for the batch plan; the browse labels use
the same anchor and closed-window machinery as the rest.
