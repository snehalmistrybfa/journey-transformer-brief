# How to write data pipeline code here

Read this before writing any pipeline SQL or any driver code. Every data pipeline in this
repo follows it. If you are about to do something this file forbids, the file is wrong or
your design is wrong, and either way say so before writing the code.

`CLAUDE.md` says what the data is and where the traps are. This file says how the code is
built. They do not overlap.

---

## 1. The pool comes first. Never build features for everyone.

The training buckets hold about 27 million customers. Building three and a half years of
features for all of them so you can train on five million is paying for twenty-two million
customers nobody reads.

So the first three steps of any pipeline are, in order:

| Step | What it makes | Grain |
|---|---|---|
| `customer_strata` | which stratum each customer is in | one row per customer |
| `customer_pool` | who is in the pool, and what they are worth | one row per customer |
| `anchor_spine` | the time axis | one row per customer per anchor day |

Everything after that joins the spine. Nothing after that decides for itself which
customers or which days it covers.

**The pools are nested.** 5M is inside 10M is inside 20M. Not by a promise, by
construction:

```sql
u       = MOD(ABS(FARM_FINGERPRINT(CONCAT('customer_pool_v1:', CAST(customer_id AS STRING)))),
              1000000) / 1000000.0
in_pool = u < rate(stratum, pool_size)
```

Because `rate(stratum, 5m) <= rate(stratum, 10m) <= rate(stratum, 20m)`, widening a pool
can only let more customers in. Nobody is ever dropped, so features already built for the
5M pool stay valid when you grow to 10M: **growing the pool adds rows, it never
rebuilds.** The driver checks this and refuses to run if any wider pool has a lower rate.

**Never `RAND()`.** A random pool is a different pool on every run, so no table can ever
be rebuilt to match an older one. The hash makes the pool a function of the customer id
alone: same script, same pool, on any machine, forever.

**The hold-out is never sampled.** A hold-out that is itself a sample cannot tell you the
true rate of anything. Eval roles are kept in full at weight 1.

**Carry the weight.** A customer picked at 1 in 5 stands for 5 customers. Any total not
weighted by this is five times too small. Store the weight next to the customer so no
downstream step has to work it out.

**Strata use facts from before the as-of date only.** If the stratum depended on what
happened afterwards, the sample would be picked on the answer, and every rate measured on
it would be wrong. Picking on facts from before means a customer who later became active
is sampled at the same rate as a look-alike who did not, and those look-alikes are the
comparison group, free of charge.

---

## 2. One time axis, and the as-of rule lives in it

Every feature table and every label table is keyed on `customer_id` and `anchor_date`, and
nothing else. That is what makes any feature joinable to any label without anyone first
working out what a row means.

The spine carries, computed once:

- `feature_cutoff_date` — the last day a feature for this anchor may read. **The day
  before the anchor.** Downstream steps take the cutoff from here instead of each writing
  `DATE_SUB(anchor, INTERVAL 1 DAY)` and one of them getting it wrong.
- `label_end_30d` and friends — where each label window ends.
- `label_30d_is_knowable` — false when the window runs past the last day of data.

> A feature that reads the anchor day is reading the answer. The leak does not show up as
> an error; the model just gets suspiciously good.

---

## 3. Window functions, not a join per anchor date

This is the one that costs the most when it is got wrong.

**Do not** join each anchor day to every day in its lookback:

```sql
-- WRONG: copies every customer-day once per anchor that can see it. With 26 anchors per
-- customer, each daily row is read and shuffled about 26 times before being added up.
FROM anchors a JOIN daily d
  ON d.event_date BETWEEN DATE_SUB(a.anchor_date, INTERVAL 365 DAY)
                      AND DATE_SUB(a.anchor_date, INTERVAL 1 DAY)
GROUP BY a.anchor_date, d.customer_id
```

**Do** put the anchor days into the same stream as the data and use a window frame:

```sql
-- RIGHT: each daily row is read once, the sort happens once, and every window length
-- reuses it because they share a PARTITION BY and ORDER BY.
stream AS (
  SELECT customer_id, event_date AS d, FALSE AS is_anchor, sessions FROM daily
  UNION ALL
  SELECT customer_id, anchor_date AS d, TRUE  AS is_anchor, 0        FROM spine
)
SELECT ... FROM (
  SELECT *,
    SUM(sessions) OVER w365 AS sessions_365d,
    SUM(sessions) OVER w28  AS sessions_28d
  FROM stream
  WINDOW
    w365 AS (PARTITION BY customer_id ORDER BY UNIX_DATE(d)
             RANGE BETWEEN 364 PRECEDING AND 1 PRECEDING),
    w28  AS (PARTITION BY customer_id ORDER BY UNIX_DATE(d)
             RANGE BETWEEN  27 PRECEDING AND 1 PRECEDING)
) WHERE is_anchor
```

**`1 PRECEDING` is the as-of rule, enforced by the engine.** A `RANGE` frame ending at
`1 PRECEDING` excludes every row sharing the current date, so the anchor day's own data
cannot enter the total even when a data row and an anchor row fall on the same day. That
is safer than a join condition somebody has to get right, and it backfills every anchor
date in the chunk in one pass.

Two tricks worth knowing:

- `COUNT(DISTINCT x)` is not allowed in a window. Count days with
  `SUM(IF(is_anchor, 0, 1)) OVER w365` instead, which works because the source is one row
  per day.
- For "how long since the last one", use
  `MAX(IF(is_anchor, NULL, UNIX_DATE(d))) OVER w365`. `MAX` skips NULLs, so anchor rows do
  not count as data.

---

## 4. Read a big source once

If a design re-reads a large table per chunk, it has a bug, whatever the results look
like. Reading each T52 snapshot once and keeping the columns we use turned a build from
about **235 TB into about 5.5 TB**. The bucket is a hash, so BigQuery cannot prune on it
and the whole snapshot is scanned either way: that is exactly why it must be scanned once.

Shape: a `*_slim` step that reads the big source once per snapshot, then a cheap join step
that uses it.

---

## 5. Measure the byte cap. Never guess it.

Before any whole-window build, dry-run one chunk of every step at the real chunk size and
set each cap from what comes back. Dry runs are free, so there is no reason to guess.

    python3 pipeline/backfill.py --measure --from 2026-11-01 --to 2026-11-30

This is not theoretical. A cap of 60 GB was set from a one-day sample of a table whose
30-day chunk reads 310 GB: the guard would have refused the very first chunk of forty-six.
The same pass found four caps set at 600 GB on steps that read 6 to 24 GB, which is the
opposite risk, because a cap that high stops nothing.

An external source reports 0 bytes in a dry run and the same figure for every date range.
For those the cap in the YAML **is** the limit, so never lower it to a measurement that
measured nothing. Mark them `external_input: true`.

---

## 6. Chunks, resume, write once

- Walk the window in `chunk_days` pieces. One query per chunk per step.
- Record every finished chunk. Re-running skips it. Killed halfway, the next run picks up
  where it stopped, and only failures are retried.
- A chunk is written once: `CREATE TABLE` for the first, `INSERT INTO` for the rest.
- To rebuild dates that already exist, replace them in **one transaction** — delete that
  range and insert the rebuilt rows together — never a second insert. Doubling rows is
  silent and it is found weeks later.
- Independent steps run side by side; dependent ones wait. A step whose input does not
  exist yet reports **waiting**, not failed. On a fresh project most steps start that way
  and calling it a failure buries the real ones.

---

## 7. Missing is not zero

Four kinds of missing, and they are different:

| Flag | Means |
|---|---|
| `ok` | we looked and there was something |
| `no_data` | the source does not cover this date at all |
| `short_history` | the customer existed for only part of the window |
| `not_applicable` | the question does not apply to this customer |

A count can be 0. A rate with no denominator is NULL, never 0. A customer we never saw
gets a row with a flag, not no row: a missing row silently drops the customer, and then
the model is trained on a different population than you think.

**A NULL label is dropped from that head's loss. It is never read as a no.** A window that
reaches past the end of the data has no answer, and "no answer" and "no" are not the same
thing.

---

## 8. Configuration in YAML, never in the SQL

- Pool size, rates, date window, chunk size, byte caps, partitioning, clustering: all
  settings. Changing the pool from 5M to 10M is a one-line config change and touches no
  SQL.
- Project and dataset names come from config. Never written into a query.
- A new step is a new block in the YAML plus its SQL file. The driver works out the order
  from what each step reads and writes; nobody maintains a list of steps by hand.
- Parameters are passed in (`@as_of`, `@from`, `@to`, `@pool_size`). The driver refuses to
  run a query with a parameter it never filled in, rather than sending it and finding out.

---

## 9. Never read these buckets, and never choose a split in code

Buckets **10-19** and **160-179** are never read. Not for a count, not for a test, not
once. Every query declares the buckets it reads on its first line and the guard checks the
filter is really there.

The split is read from the bucket, never chosen:

| Role | Buckets |
|---|---|
| train | 0-4, 20-99 |
| early_stop | 5-6 |
| tune | 7-8 |
| calibrate | 9 |
| item pool | 100-119 |
| journey pool | 120-159 |
| **never read** | **10-19, 160-179** |

---

## 10. Test the check before you believe the result

A checker whose result you have not tried to break is not evidence.

Plant the fault you are checking for, confirm it is caught, then run it for real. Our first
column checker reported "0 problems" because a missing regex flag meant it compared
nothing; only a planted fault exposed it. The pool nesting check, the forbidden-bucket
guard and the column checker have each been fault-tested, and each has a note saying so.

Do the same for data: put a leak in, a doubled row, a label filled with 0 instead of NULL.
If your checks pass on data you broke on purpose, your checks are worth nothing.

---

## 11. Nothing is run by hand

Every build runs from a script, so it can be run again and get the same answer. If a result
cannot be reproduced by a command in this repo, it is not a result.

    ./pipeline/backfill_all_dates.sh check      # free, writes nothing. Always first.
    ./pipeline/backfill_all_dates.sh build 4    # for real, resumable

No manual `bq` commands, no one-off queries that write a table, no steps that live only in
somebody's terminal history. A light monitor watches long runs and reports; it does not
start or change anything.

---

## 12. Never

- Never drop, delete, truncate or replace a table, and never set a table expiry.
- Never loosen the guard.
- Never put a customer id, row, email or address in a file, log, message or page.
  Aggregates over 50 or more customers only, counts rounded to 100.
- Never use ethnicity, religion or language as an input. Health and pharmacy purchases are
  allowed.
- Never `SELECT *`. Name the columns.
- Never take `MAX` of a status text: it sorts alphabetically, so `TRIAL` beats `PAID`.
