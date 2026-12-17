# What this folder is, and what it is not

**It is not the pipeline you are being asked to build.** Do not treat it as done work and
do not build on top of it.

This folder is a **verified data contract**. Someone with BigQuery access wrote these
queries, ran them against the real tables, and recorded what came back. Its only job is to
prove, with job ids, that:

- these tables exist and these column names and types are real,
- the as-of join and the bucket rule behave as the documents claim,
- each step costs roughly what is written next to it.

Read it the way you would read a worked example in a textbook: to see what is true about
the data, not to copy the answer.

## Why it cannot be your pipeline

The brief asks for something this folder is not:

| The brief asks for | This folder |
|---|---|
| Runs end to end on **simulated data**, on CPU | Runs only against real BigQuery |
| The same SQL files run locally through a **thin translation layer** | No local path at all |
| Project and dataset names **from config** | Project names written into the SQL |
| Table **specs** in the shape the existing platform uses | A single YAML of steps |
| Every step **reviewed by a sub-agent** before it is called done | Written in one pass |

So: build the real thing. Use this to check yourself against.

## Running it over all dates

There are two drivers. `run.py` checks or builds one date range. `backfill.py` walks the
whole window in chunks, which is what you want for a real build:

    # measure, plan and check everything over all dates. Costs nothing, writes nothing.
    ./pipeline/backfill_all_dates.sh check

    # build for real, four chunks at a time
    ./pipeline/backfill_all_dates.sh build 4

Over the window in `pipeline.yaml` that is 46 chunks of 30 days per step. Every finished
chunk is written to `backfill_state.tsv`, so a second run skips what already worked: it is
safe to stop it and start it again. A chunk is written once; `--redo` replaces a range in
one transaction instead of inserting it twice.

`--measure` is worth running before any build. It dry-runs one chunk of each step and
prints what a chunk really costs. That is how the byte caps in `pipeline.yaml` were set,
and it immediately found one that was wrong: `item_day_demand` was capped at 60 GB from a
one-day sample, but a 30-day chunk reads 310 GB, so the build would have stopped on its
first chunk. Measured on 2026-12-17:

| Step | A 30-day chunk reads | Cap now |
|---|---|---|
| `browse_sessions` | external, a dry run cannot see it | 700 GB |
| `item_day_demand` | 310 GB | 450 GB |
| `t52_snapshot_slim` | 439-457 GB per snapshot, 12 snapshots | 600 GB |
| `label_next_purchase` | 8-12 GB | 40 GB |
| `label_spend` | 6-24 GB | 40 GB |
| `label_walmart_plus` | 0.9 GB | 20 GB |

## The parts worth taking

Take the **facts**, not the files:

- The column names and types. Every one here was compared against live BigQuery.
- The traps in `CLAUDE.md`, each one measured. They are the reason this folder exists.
- The as-of rule as written in `sql/30b_t52_asof.sql`: each anchor joins to the newest
  snapshot **strictly before** it. That logic is right; its packaging is not.
- The cost lesson in `sql/30a_t52_snapshot_slim.sql`: read each T52 snapshot once
  (457 GB each, 5.5 TB for twelve) instead of once per anchor chunk (about 235 TB). If
  your design re-reads a big source per chunk, you have the same bug.
- The coverage flags in `sql/40_event_stream.sql`: `ok`, `no_data`, `short_history`,
  `not_applicable`. Missing is never zero, and the four kinds of missing are different.

## How to check your own work with it

`tools/verify_pack.py` and `tools/check_columns.py` take any folder of SQL and compare
every column name against live BigQuery. They are fault-tested: plant a wrong column name
or a wrong type and they report it. Point them at the SQL **you** write:

    python3 tools/check_columns.py --columns /tmp/verify/columns_live.tsv --paths your_sql_folder

You cannot run these yourself without BigQuery access. Ask for the output.
