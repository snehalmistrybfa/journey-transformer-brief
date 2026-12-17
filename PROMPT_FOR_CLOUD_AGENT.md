# The prompt to give the cloud agent

Copy everything between the lines into the cloud session. It assumes the agent can clone
the repo and has no BigQuery access of its own.

---

You are building a sequence model over customer journeys at Walmart. Start by cloning and
reading the repo:

    git clone https://github.com/snehalmistrybfa/journey-transformer-brief
    cd journey-transformer-brief

Read these four files first, in this order, before writing any code:

1. `CLAUDE.md` — the rules. Every one of them is there because breaking it cost someone a
   week.
2. `docs/brief/BRIEF.md` — what we are building and why.
3. `docs/data_reference/BROWSING_VERIFIED_20261216.md` — what the browsing data really
   contains, measured, including three claims elsewhere in the repo that are wrong.
4. `pipeline/pipeline.yaml` — the feature and label pipeline as data.

## The single most important thing to understand

**You cannot check your own SQL.** You have no BigQuery access. Every table name, column
name and type in this repo has already been checked against live BigQuery, and the checks
are repeatable:

- `docs/data_reference/tables/` holds 419 table cards. 319 describe tables that exist; 83
  say plainly "not built in BigQuery yet" and mean it. All 14,769 column names and types
  in them were compared against live BigQuery on 2026-12-16 and **every one matched**.
- `pipeline/sql/` holds the build SQL. Every column name in it was generated from or
  checked against the live schema. The queries that can be checked pass a BigQuery dry
  run.
- `tools/verify_pack.py` and `tools/check_columns.py` are the checkers. Someone with
  BigQuery access runs them; you read their output.

So: **take column names from the cards and the pipeline SQL. Do not invent them, and do
not assume a name that "should" exist does.** Of 270 plausible T52 column names, 94 do not
exist — for example `store_purchase_gmv_EBT` looks exactly as real as
`store_purchase_gmv_FOOD`, and only the second one is there.

When you need a column the repo does not already use, say so and ask. Do not guess.

## Traps that have already bitten us

Each of these was measured, and each would have failed silently:

- `bstc_dup_ind` ends in `_ind` but is a **STRING holding dates**. It is not a flag. An
  earlier version of our own recipe filtered on it.
- `checkout_ind` is a **STRING** holding `'0'` and `'1'`, while `a2c_ind` and
  `purchase_ind` next to it are INT64. `checkout_ind = 1` is a type error.
- `agg_lvl` in the item table is always `'ITEM'`. An earlier draft filtered
  `agg_lvl = 'TOTAL'`, which matches nothing and would have built an empty table with no
  error at all.
- `window` is a real column name in six of our tables and a reserved word in BigQuery. It
  must be written `` `window` ``.
- `membership_wplus_end_ind` is **not** churn. It was 1 for every active member.
- The browsing bot filter drops 30.3% of website sessions and **0%** of app sessions. A
  check on app data alone says the filter does nothing, which is wrong.

## The rules you must not break

- **Never read customer buckets 10-19 or 160-179.** Not for a count, not for a test.
- **A feature on anchor day S may use only data known strictly before S.** The window ends
  the day before the anchor, never on it. A leak here does not show up as an error; the
  model just gets suspiciously good.
- **Missing is not zero.** A missing feature is NULL with a coverage flag saying which
  kind of missing it is: `ok`, `no_data`, `short_history` or `not_applicable`.
- **A NULL label is dropped from that head's loss, never read as a no.** A window that
  reaches past the last day of usable data is unknown, not negative.
- **Never create, drop, delete or update a table, and never set a table expiry.**
- **No customer ids, rows, emails or addresses in any file, log, message or page.** Only
  aggregates over 50 or more customers, counts rounded to 100.
- Ethnicity, religion and language are banned as inputs. Health and pharmacy purchases are
  allowed.
- Every BigQuery run goes through `tools/bq_build.py` and needs a named approval first.

## How to run the pipeline

    # what exists right now (someone with access runs this and gives you the output)
    python3 tools/verify_pack.py --pack . --out /tmp/verify

    # check every step against live BigQuery, writing nothing
    python3 pipeline/run.py --dry

    # build, in dependency order
    python3 pipeline/run.py --run --from 2026-06-01 --to 2026-06-30

As of 2026-12-16 the dry run is **17 steps ok, 7 waiting on an upstream table, 0 failed**.
"Waiting" is normal and correct on a fresh project: a step cannot be checked until the
table it reads has been built. Do not treat it as a failure, and do not try to make it go
away.

Build order matters for cost. `t52_snapshot_slim` reads each T52 snapshot once, 457 GB a
snapshot, about 5.5 TB for all twelve. Joining anchors straight to the source instead
costs about 235 TB for the same result. If you change that step, check the dry-run size
before running it.

## How to run experiments

Experiments are data too, in `configs/experiments/experiments.yaml`. There are four tiers,
and the point of them is to decide cheaply most of the time:

| Tier | Time | What it tells you |
|---|---|---|
| `smoke` | 5 min | the wiring is alive. **Never quote a number from it.** |
| `fast` | 1 h | whether an idea earns a medium run |
| `medium` | 5 h | which design wins |
| `long` | 20 h | the answer we would act on |

    python3 experiments/run.py --tier smoke
    python3 experiments/run.py --mega browse_value --plan     # show the runs
    python3 experiments/run.py --mega browse_value --jobs 4   # run them together

A mega experiment is a matrix: every arm against every hold-out, run together and
reported as one table. `browse_value`, `history_value`, `cold_start` and `everything` are
defined.

There are four hold-outs and you must use more than one, because a model can win on one
and be useless on another:

- `random_customers` — customers it never saw. Does it generalise?
- `future_weeks` — weeks after training ended. Will it work next month?
- `cold_start` — customers with almost no history. This is the group the geo encoder
  exists for, and a strong overall score hides it.
- `website_only` — customers we rarely identify. **If the browse model wins on app users
  and loses here, it learned "is an app user", not "browses before buying".**

Every result must carry its baseline, scored on exactly the same rows, and a difference
inside the noise band is not a difference. The noise band comes from re-running the base
arm with three seeds.

## What is genuinely missing, so you do not plan around it

- **No search terms.** Two tables hold them (`genai_ecomm_annie_search_query_item_level`
  and `SEARCH_GLASS_EVENTS`); the first denies us its storage bucket and the second is
  empty. Counts of search page views are available; the words people typed are not.
- **No per-customer item-level browsing.** We know which items exist, how many were
  clicked and added in a session, and daily demand per item across the market, but not
  which items a given customer looked at. The feed exists upstream
  (`acc_page_clickstream` shows its schema) but what landed in our project is a
  42,286-row sample from August 2025.
- So a browse event is a **shape-of-session** token, not an item token. The shared item
  encoder applies to purchase events now, and to browse events only if we get one of the
  sources above.

## What to do first

1. Read the four files above.
2. Say back, in your own words, what the bucket rule is, what the as-of rule is, and what
   a browse event can and cannot carry. If you cannot, read again.
3. Ask for the output of `tools/verify_pack.py`, so you are working against what exists
   today rather than what existed on 2026-12-16.
4. Then start on the part of the work you have been asked for, and name the file and
   column you are relying on for each step so it can be checked.

Write in plain everyday English: short sentences, common words, main point first. No
jargon, no report-speak, and use they/them for people whose pronouns you do not know.

---
