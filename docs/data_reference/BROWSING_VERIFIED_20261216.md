# Browsing: what is really there, measured on 2026-12-16

Everything on this page was measured against live BigQuery on 2026-12-16, with the job
ids given. Where an earlier page in this package says something different, **this page
wins**. Three earlier claims were wrong and are corrected here.

The one-line version:

> Session-level browsing is real, cheap and usable, and it includes add-to-cart, item
> clicks, out-of-stock views and page types. Per-customer **search terms** and
> per-customer **item-level** browsing are NOT available to us today. Two sources hold
> them, and both need an access request.

---

## 1. The source to use

`wmt-ecommerce-operations.annie.genai_ecomm_session_daily_summary_v_vw`

- A **view** over the external table `wmt-ecomm-analytics.ecomm_traffic.ecomm_session_daily_summary`.
- The underlying table is denied to us directly (403). The view works. Do not try the table.
- 128 columns. One row = **one session**, not one customer-day.
- BigQuery reports **no partitioning columns**, because it is a view. The filters are
  still required by the table underneath:
  **always filter `session_start_dt`, and filter `tenant_ste_cd` as well.**
- Because it reads an external table, a dry run reports 0 bytes and tells you nothing
  about cost. Always pass a byte cap (`--max-gb`). Measured: about 1.1 GB for one tenant
  for one day with 15 columns; 19.4 GB for all tenants for one day with 9 columns.
  Cost is driven by how many columns you name, so name few.

Join to our customers: `cust_id` → `wmt-rev-cdi-prod.persona_labeling_scratch.idmap_pcid_all_v1.pg_cust_id`.

Coverage: rows exist from 2023-03-15 (2023-01-15 returned none) to at least 2026-12-10.

---

## 2. One day in full, by surface (2026-12-01, job 743cb2e3-cdf8-4711-89b1-7c142b601686)

| Surface (`tenant_ste_cd`) | Sessions | With a customer id | Dropped by the exclusion flags | With add-to-cart | With an item click | With a search | With out-of-stock | With an order |
|---|---|---|---|---|---|---|---|---|
| `US_GLASS_CORESITE` (website) | 49,354,858 | 13,644,023 (27.6%) | **14,956,364 (30.3%)** | 2,469,717 | 4,172,644 | 5,993,802 | 5,745,587 | 1,020,628 |
| `US_GLASS_IOS` | 35,563,652 | 34,326,986 (96.5%) | 0 | 7,627,937 | 11,679,662 | 12,758,234 | 7,850,316 | 2,395,074 |
| `US_GLASS_ANDROID` | 17,070,759 | 15,980,811 (93.6%) | 0 | 3,237,899 | 4,808,807 | 4,955,180 | 3,182,316 | 1,063,835 |
| `US_GLASS_B2B_CORESITE` | 768,597 | 85,852 | 252,746 | 23,683 | 30,227 | 37,964 | 69,447 | 12,831 |
| `US_GLASS_B2B_APP` | 209,171 | 192,698 | 0 | 7,081 | 9,236 | 10,057 | 6,911 | 3,945 |
| `US_GLASS_PHOTOS_CORESITE` | 105,993 | 100,387 | 6,631 | 863 | 2,363 | 2,198 | 1,194 | 63,842 |

Read the three things that matter off this table:

1. **The app knows who you are; the website mostly does not.** 96.5% and 93.6% of app
   sessions carry a customer id, against 27.6% on the website. Any feature built from
   browsing is therefore much better filled for app users. That is a real difference
   between customers, not a data error, and it must be carried as a feature and tested
   (see section 5).
2. **The exclusion flags only fire on the website.** They drop 30.3% of website sessions
   and **exactly zero** app sessions. An earlier note in this package, written from an
   Android-only check, said the flags never fire and the filter was a formality. That was
   wrong. Leave the filter in: on the website it is removing about 15 million sessions a
   day.
3. **Use the three main surfaces only.** `PHOTOS` has more orders (63,842) than
   add-to-cart events (863), because photo orders do not go through a cart; its counts do
   not mean what they mean elsewhere. B2B is a different kind of customer. Keep
   `US_GLASS_CORESITE`, `US_GLASS_IOS`, `US_GLASS_ANDROID`.

---

## 3. Column traps (job fe69fe5a-5903-4dd3-9a64-a475e653a67e)

These were measured on 17,070,759 Android sessions. Each one would have produced wrong
numbers silently.

### 🔴 `bstc_dup_ind` is a date, not an indicator

Despite the `_ind` ending, its values are dates: `2026-11-01`, `2026-11-02`, and 29
distinct values on a single day. It is a STRING.

An earlier page in this package listed it among the rows to drop, as if it were a 0/1
flag. **Do not use it in a filter.** Comparing it to 0 or 1 will either drop everything
or nothing, and nothing will warn you.

### 🔴 `checkout_ind` is a STRING holding `'0'` and `'1'`

Write `checkout_ind = '1'`, with the quotes. `checkout_ind = 1` is a type error. The
look-alike columns `a2c_ind` and `purchase_ind` are INT64, so they take `= 1` with no
quotes. The two styles sit next to each other in the same table.

### Pairs that are the same column twice

Measured identical on every row, so either name works. Pick one and stay with it.

| Pair | Checked how |
|---|---|
| `a2c_cnt` and `atc_cnt` | 0 rows differ; both total 23,616,127 |
| `bot_excl_ind` and `bot_session` | 0 rows differ |
| `sps_bot_ind` and `sps_bot_session` | 0 rows differ |
| `sessn_plcd_order_cnt` and `placed_order_cnt` | 0 rows differ |

Note that `a2c_cnt` and `atc_cnt` are FLOAT64, while the other counts are INT64.

### The correct exclusion filter

```sql
WHERE session_start_dt = @day
  AND tenant_ste_cd IN ('US_GLASS_CORESITE', 'US_GLASS_IOS', 'US_GLASS_ANDROID')
  AND bot_excl_ind      = 0
  AND sps_bot_ind       = 0
  AND internal_sess_ind = 0
  AND exclude_session   = 0
```

All four are INT64 and never NULL (checked: 0 nulls in 17,070,759 rows). Do not add
`bstc_dup_ind`.

---

## 4. What search really looks like

The owner asked whether search data is usable. The honest answer is: **counts yes, terms
no, not today.**

| Source | What it holds | Status on 2026-12-16 |
|---|---|---|
| The session view, `search_pv_cnt` | How many search pages a session viewed. No terms. | ✅ usable now |
| `ecomm_ops_tables.search_engagement_ty` | Search page views, clicks and add-to-carts per customer. Counts only, no terms. One row per customer, 79.0M rows, one snapshot from about 2026-03-06. | ✅ readable, but a single snapshot, so it cannot be used as an as-of feature |
| `annie.genai_ecomm_annie_search_query_item_level` | The real thing: `cid`, `query` (the typed term), `catlg_item_id`, impressions, item clicks, add-to-cart, result position, sponsored flag, badges. | 🔴 **schema only.** The data is denied: no `storage.objects.list` on the GCS bucket `ecomm-annie-search-query-item-level`. |
| `annie.genai_ecomm_annie_search_query_level` | The same without the item. | 🔴 schema only, same bucket problem |
| `annie.SEARCH_GLASS_EVENTS` | A very rich schema: `cid`, `search_term`, `item_clicked`, `search_atc_items`, `item_purchased`, `search_rank`, `scroll_depth`, filters used, type-ahead text. | 🔴 **the table is empty.** Grouping by its date column returned no rows at all. |

So two tables hold exactly what we want and neither gives us data. Getting search terms
means asking for one of:

- read access to the GCS bucket `ecomm-annie-search-query-item-level` (and the sibling
  bucket for the query-level table), or
- whoever fills `SEARCH_GLASS_EVENTS` to start filling it, or point us at the table that
  is filled.

Until then: no search terms, and no model feature may assume them.

---

## 5. What item-level browsing really looks like

Also partly bad news, and also worth asking for.

| Source | What it holds | Status |
|---|---|---|
| The session view | Item counts per session: `item_click_cnt`, `a2c_cnt`, `item_pv_cnt`, `item_imp_*`, `oos_cnt`. **No item ids.** | ✅ usable now |
| `annie.GENAI_CSD_ITEM_WITH_ORDERS` | Per item per day per surface: visits, `item_clicks`, `a2c_clicks`, `a2c_qty`, page views, out-of-stock page views, bounces, orders, units, split 1P and 3P. 8,051,827,797 rows, 2.77 TB, partitioned by `event_dt`, **last written 2026-12-16**, about 0.7 GB for one day. | ✅ usable now, but it has **no customer key**. It is market-level item data. |
| `cdi_anallytics_ms.acc_page_clickstream` | Exactly what we would want per customer: `PG_CUST_ID`, `CATLG_ITEM_ID`, `ITEM_CLICK_IND`, `A2C_ADDTN_IND`, `ITEM_POSTN_NBR`, `CART_ID`, `CART_TOT_QTY`, `CART_ADD_LOC`, page and previous-page names. 329 columns. | 🟠 **a sample, not a feed.** 42,286 rows, written once on 2025-08-07 and never updated. The sibling `cpc_clickstream` has 306 rows. |

Two different things follow:

- **`GENAI_CSD_ITEM_WITH_ORDERS` is genuinely useful and should be used.** It gives every
  item a daily demand and attention profile: how often it was seen, clicked, added,
  bought, and how often it was out of stock. That is strong input for the shared item
  encoder, and it needs no customer data at all. It is current to today.
- **Per-customer item browsing is not available.** `acc_page_clickstream` proves the
  upstream feed exists and shows its exact schema, but what landed in our project is a
  42-thousand-row sample from August 2025. Ask for the production table behind it.

### What this means for the model

A browse event on a customer's timeline can carry: how many items were seen, how many
were clicked, how many were added to the cart, how many were out of stock, which page
types were used, the marketing channel that brought them, the device, and whether the
session ended in an order. It **cannot** carry which items, and it cannot carry what was
searched for. So a browse token is a shape-of-session token, not an item token. The
shared item encoder applies to purchase events now and to browse events only if we get
one of the sources above.

---

## 6. The identification trap, restated with numbers

App sessions are 95% identified and website sessions 28%. Anything built from browsing is
therefore mostly built from app users.

Two guards are required on any model that uses browse features:

1. Carry the customer's app share as a feature, so the model can tell "no browsing" from
   "browses on the website where we cannot see it".
2. Run the model once without any browse feature. If the browse version only wins on
   customers with high app share, it learned "is an app user", not "browses before
   buying". That is a different and much less useful thing.

Count unidentified sessions when measuring totals. Never put them on a customer's
timeline.

---

## 7. Every claim here, and how to re-check it

| Claim | Job id |
|---|---|
| 128 columns in the view | metadata read, 2026-12-16 |
| Per-surface counts for 2026-12-01 | `743cb2e3-cdf8-4711-89b1-7c142b601686` (19.42 GB) |
| Duplicate columns, `bstc_dup_ind` dates, `checkout_ind` strings | `fe69fe5a-5903-4dd3-9a64-a475e653a67e` (1.10 GB) |
| Exclusion flags never NULL, Android drops nothing | `2fd45aea-6031-4ede-bd1f-6ae13fd3b440` (1.15 GB) |
| `SEARCH_GLASS_EVENTS` is empty | `85f75712-f614-4d79-9486-cb6f9116f766` (0.00 GB) |
| Search query tables denied at the bucket | 403 on `storage.objects.list`, bucket `ecomm-annie-search-query-item-level` |
| Clickstream sample sizes and dates | `__TABLES__` read, 2026-12-16 |

To re-check the column names in any query written from this page, run:

```
python3 tools/verify_pack.py --pack . --out /tmp/verify
python3 tools/check_columns.py --columns /tmp/verify/columns_live.tsv --paths docs
```
