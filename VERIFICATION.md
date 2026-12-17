# What was checked against live BigQuery, and what it found

Checked on 2026-12-16 and 2026-12-17 from the VM, with my own BigQuery sign-in. Everything
below is repeatable with the two tools in `tools/`.

## The short version

| What | Result |
|---|---|
| Table cards whose column names and types were compared against live BigQuery | **419 cards, 14,769 columns, 0 wrong** |
| Cards claiming a table is live when it is not | **0** |
| Cards saying a table is absent when it is live | **0** |
| SQL files dry-run against BigQuery | **78 files, 77 pass, 1 real bug found and fixed** |
| SQL embedded in the recipe markdown | 13 blocks; 4 run, 9 are deliberately partial. Their table and column names all check out. |
| External sources probed for real data access | **17 of 19 readable, 2 denied** |
| Bugs found in our own documents | **5**, listed below |
| Pipeline steps that dry-run clean | **17 ok, 7 waiting on upstream, 0 failed** |

> The data reference is trustworthy. The recipes were not, in five specific places, and
> those are now fixed.

---

## 1. Are the table cards right?

`tools/verify_pack.py` pulls every column of every table in the eight datasets we use
(9,057 tables, 342,472 columns), then compares each card against it.

Result: of 402 checkable cards, 319 describe live tables and 83 say "not built in BigQuery
yet". **Not one card was wrong in either direction**, and not one of the 14,769 column
names or types disagreed with live BigQuery.

The 83 unbuilt tables are not an error. Each card says so in its own text with the job id
that proved it. They are the work still to do.

**The checker was tested before its result was believed.** Its first version reported "0
problems" because a missing regex flag meant it compared nothing. Two faults were then
planted in a card — a column that does not exist and a wrong type — and both were caught.
Only then was the real run trusted.

## 2. Does the SQL actually run?

Every `.sql` file was sent to BigQuery as a dry run, which checks every table and column
name without reading any data or costing anything.

77 of 78 passed. The one failure was real:

- `docs/features/sql/m6_cut.sql` selected a column named `window` without backticks.
  `window` is a reserved word in BigQuery, so the query could never run. It is a genuine
  column name in six of our tables. Fixed.

## 3. Bugs found in our own documents

These are the ones that matter, because each would have produced wrong numbers with no
error message:

| Bug | Where | What would have happened |
|---|---|---|
| `bstc_dup_ind` treated as a 0/1 flag | the browse recipe, the brief, the config, `BROWSING_SOLVED.md` | It is a STRING of dates. The filter would drop every row or none. |
| `agg_lvl = 'TOTAL'` | a draft of `11_item_day_demand.sql` | `agg_lvl` is always `'ITEM'`. The build would have produced an **empty table and no error**. |
| "the bot filter never fires" | `BROWSING_SOLVED.md` | Written from an Android-only check. On the website the filter removes 30.3% of sessions, about 15 million a day. |
| "search terms are not available anywhere" | `BROWSING_SOLVED.md` | Two tables hold them. Neither gives us data, but the right answer is "ask for access", not "it does not exist". |
| `window` without backticks | `m6_cut.sql` | Query fails to parse. |

All five are fixed, and `docs/data_reference/BROWSING_VERIFIED_20261216.md` now carries the
measured facts and says which earlier claims it overrides.

## 4. What we can and cannot read

| Source | Status |
|---|---|
| `annie.genai_ecomm_session_daily_summary_v_vw` (browsing) | ✅ data readable, 128 columns |
| `annie.GENAI_CSD_ITEM_WITH_ORDERS` (item demand) | ✅ 8.05bn rows, written today, 0.7-11 GB a day |
| `annie.GENAI_COIM_DISTILLED`, `GENAI_CNSLD_OFFR_DLY` | ✅ readable |
| `cds_core.t52_snapshots_cust_uniq_id` (+ paired) | ✅ readable, 364 and 831 columns |
| `ecomm_ops_tables.store_dim`, `search_engagement_ty` | ✅ readable |
| `cai_core_tables.csol_v4_store` / `_online` | ✅ readable |
| `RPT_CRM_TARGET.crm_campaign_performance_overall` | ✅ readable |
| `cds_core.crm_activity`, `message_meta_data1` | ✅ readable |
| `cdi_anallytics_ms.acc_page_clickstream` | 🟠 readable but only a 42,286-row sample from 2025-08-07 |
| `annie.genai_ecomm_annie_search_query_item_level` / `_level` | 🔴 schema only; the GCS bucket is denied |
| `annie.SEARCH_GLASS_EVENTS` | 🔴 perfect schema, **no rows** |
| `ecomm_traffic.ecomm_session_daily_summary` | 🔴 denied (use the view instead) |
| `WW_CUSTOMER_FACET_DL_RPT_HIGHSECURE.CUST_MBRSHP_UNIFIED_ATTR_SUMM` | 🔴 denied from this VM |

## 5. Two rules proved rather than assumed

**The bucket formula.** `MOD(ABS(FARM_FINGERPRINT(CAST(customer_id AS STRING))), 1000)`
reproduces the stored `customer_bucket` exactly: 135,328,828 rows compared, **0
mismatches** (job 899d5d24-a196-41a9-93f2-42ee9193554f). The whole split design rests on
this, and it is now measured rather than believed.

**The Walmart+ states.** Settled from the T52 snapshot of 2026-07-31, buckets 0-9
(job 8141cdfb-f59d-4977-aef8-5d1a73c11ddc, 2.42M customers):

| State | How to read it | Customers in 10 buckets |
|---|---|---|
| paying | `membership_wplus_paid_status = '1. ACTIVE'` | 181,572 |
| trial | status ACTIVE, paid status INACTIVE | 5,727 |
| lapsed | status INACTIVE, `prior_ind = 1` | 344,564 |
| never | the rest | about 1.89M |

This closes the open "Walmart+ codes are unconfirmed" question: no code list is needed,
because T52 carries paid days, trial days, prior and end indicators and plan type (spark,
biweekly, monthly, annual) outright. It also answers the trial-head question: the trial
group is real but small, about 0.24% of customers, which argues for a weak head rather
than a top-up.

And it exposed a trap: `membership_wplus_end_ind` was **1 for every active member**, so it
does not mean the membership ended.

## 5b. A sixth bug, found on 2026-12-17 by measuring the backfill

The byte cap on `item_day_demand` was 60 GB, set from a one-day sample. A 30-day chunk of
that table reads **310 GB**. The guard would have refused the very first chunk, so the
whole-window build could never have started.

It was found by adding `backfill.py --measure`, which dry-runs one chunk of every step and
prints what it really costs. Dry runs are free, so there was no reason to guess. The same
pass showed four other caps were far too generous (600 GB on label steps that read 6-24 GB),
which is its own risk: a cap that high stops nothing. All six are now set from the
measurement and carry the measured number as a comment.

> A cap copied from a one-day sample is not a cap. Measure the chunk you are actually
> going to run.

## 6. How to repeat all of it

```bash
# live schema for every dataset we use, then the card and column checks
python3 tools/verify_pack.py --pack . --out /tmp/verify --jobs 14

# column names in every SQL file, against that schema
python3 tools/check_columns.py --columns /tmp/verify/columns_live.tsv --paths docs pipeline

# every pipeline step, writing nothing
python3 pipeline/run.py --dry --columns-cache /tmp/verify/columns_live.tsv
```

Both checkers have been fault-tested: plant a wrong column name or a wrong type and they
report it. A checker whose result you have not tried to break is not evidence.

## 7. What is still not checked

Honest list, so nobody reads more into the above than it says:

- `pipeline/sql/40_event_stream.sql` and `41_training_rows.sql` cannot be dry-run yet,
  because they read tables this pipeline has not built. Their column names come from the
  steps that build those tables, but BigQuery has not confirmed them.
- 58 names in the older probe queries under `docs/labels/sql/` are reported as unmatched.
  Spot checks show they are output aliases, not wrong columns, but they have not all been
  gone through one by one. These are scratch queries from earlier work, not recipes.
- The per-surface browsing counts come from one day, 2026-12-01. The identification rates
  and the 30.3% website bot share should be re-measured on a second day before anyone
  quotes them as stable.
- `label_spend` dry-runs at 0.00 GB, which may mean its date range selects nothing. Worth
  a look before that step is run for real.

```bash
# what a 30-day chunk of each step really costs, before building anything
python3 pipeline/backfill.py --measure --from 2026-11-01 --to 2026-11-30

# every step over the whole window, writing nothing
./pipeline/backfill_all_dates.sh check

# what the finished experiments say to run next
python3 experiments/suggest.py --yaml
```
