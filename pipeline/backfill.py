#!/usr/bin/env python3
"""Build every table in pipeline.yaml for every date in the window, in chunks.

    # check the whole plan over all dates, write nothing (do this first, always)
    python3 pipeline/backfill.py --dry

    # build it for real, four chunks at a time
    python3 pipeline/backfill.py --run --jobs 4

    # one step, one range
    python3 pipeline/backfill.py --run --step browse_daily --from 2026-01-01 --to 2026-03-31

`run.py` checks one date range per step. This walks the whole window, so nobody has to
type a date range per month for three and a half years.

What it does that matters:

1. **Chunks.** The window is cut into `chunk_days` pieces. One query per chunk per step,
   so no single query reads years at once and blows past its byte cap.
2. **Resume.** Every finished chunk is written to backfill_state.tsv. Run it again and
   finished chunks are skipped. Killed halfway, it picks up where it stopped.
3. **No doubled rows.** A chunk is written once. Re-running an already finished chunk
   does nothing unless you pass --redo, which replaces those dates in one transaction
   (delete that range, insert the rebuilt rows) instead of inserting them a second time.
4. **Parallel.** Chunks of one step run `--jobs` at a time. Steps stay in order, because
   each one reads what the one before it wrote.

It never drops a table and never sets an expiry. Every query goes through the guard at
tools/bq_build.py, which is what enforces the bucket rule and the write targets.

Two things to know before you raise --jobs:

- BigQuery queues writes to the same table. Chunks write different partitions, so they
  normally run side by side, but a busy table can still return "transaction aborted due
  to concurrent update". That is not data loss: the chunk is recorded as FAILED and the
  next run retries it. If it happens a lot, lower --jobs.
- A dry run cannot check a chunk that inserts into a table that does not exist yet, so
  on a fresh table only the first chunk is checked. The later chunks are the same query
  with different dates.
"""

from __future__ import annotations

import argparse
import concurrent.futures as cf
import datetime as dt
import pathlib
import re
import sys
import threading

import yaml

HERE = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
from run import call_guard, fill, live_tables, order_steps, qualify  # noqa: E402

STATE = HERE / "backfill_state.tsv"
_lock = threading.Lock()


def pool_params(spec: dict) -> dict[str, str]:
    """The pool settings, as query parameters.

    Every rate is passed in from the YAML, so the pool size is a setting and the SQL
    never changes. The nesting check runs here rather than in SQL: if a wider pool had a
    lower rate for any stratum, a customer could fall out of it when it grew, and
    features already built for the smaller pool would quietly stop matching.
    """
    p = spec["pool"]
    out = {
        "@as_of": f'DATE "{p["as_of"]}"',
        "@pre_start": f'DATE "{p["pre_start"]}"',
        "@pool_size": f'"{p["size"]}"',
    }
    sizes = ["5m", "10m", "20m"]
    for smaller, bigger in zip(sizes, sizes[1:]):
        for stratum, rate in p["rates"][smaller].items():
            wider = p["rates"][bigger][stratum]
            if wider < rate:
                raise SystemExit(
                    f"pool rates are not nested: stratum '{stratum}' has rate {rate} in "
                    f"the {smaller} pool but only {wider} in the {bigger} pool. A wider "
                    f"pool must never have a lower rate, or customers drop out of it as "
                    f"it grows and features already built stop matching. Fix "
                    f"pipeline.yaml.")
    for size in sizes:
        for stratum, rate in p["rates"][size].items():
            out[f"@rate_{size}_{stratum}"] = str(float(rate))
    return out


def chunks(start: dt.date, end: dt.date, days: int) -> list[tuple[dt.date, dt.date]]:
    out = []
    cur = start
    while cur <= end:
        stop = min(cur + dt.timedelta(days=days - 1), end)
        out.append((cur, stop))
        cur = stop + dt.timedelta(days=1)
    return out


def load_state() -> set[tuple[str, str]]:
    """The (step, chunk label) pairs already finished."""
    if not STATE.exists():
        return set()
    done = set()
    for line in STATE.read_text().splitlines():
        f = line.split("\t")
        if len(f) >= 4 and f[3] == "ok":
            done.add((f[1], f[2]))
    return done


def record(step: str, label: str, status: str, gb: str, job: str) -> None:
    with _lock:
        with STATE.open("a") as fh:
            stamp = dt.datetime.now(dt.timezone.utc).isoformat(timespec="seconds")
            fh.write(f"{stamp}\t{step}\t{label}\t{status}\t{gb}\t{job}\n")


def write_clause(step: dict) -> str:
    """PARTITION BY and CLUSTER BY, from the step's own layout."""
    bits = []
    if step.get("partition_by"):
        bits.append(f"PARTITION BY {step['partition_by']}")
    if step.get("cluster_by"):
        bits.append(f"CLUSTER BY {', '.join(step['cluster_by'])}")
    return ("\n" + "\n".join(bits)) if bits else ""


def wrap(select_sql: str, step: dict, table: str, how: str,
         date_col: str, d_from: str, d_to: str) -> str:
    """Turn a bare SELECT into the write statement the guard allows.

    The guard reads the bucket declaration from line one, so that comment has to stay
    at the top, above the CREATE or INSERT. Everything else moves down.
    """
    lines = select_sql.splitlines()
    head = [l for l in lines[:1]]            # the -- buckets: line
    body = "\n".join(lines[1:]).strip()
    decl = "\n".join(head)

    if how == "create":
        return f"{decl}\nCREATE TABLE `{table}`{write_clause(step)}\nAS\n{body}\n"
    if how == "insert":
        return f"{decl}\nINSERT INTO `{table}`\n{body}\n"
    # redo: one transaction, the only shape the guard lets carry a DELETE
    return (f"{decl}\nBEGIN TRANSACTION;\n"
            f"DELETE FROM `{table}` WHERE {date_col} BETWEEN DATE \"{d_from}\" "
            f"AND DATE \"{d_to}\";\n"
            f"INSERT INTO `{table}`\n{body};\n"
            f"COMMIT TRANSACTION;\n")


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--dry", action="store_true", help="check only, write nothing")
    ap.add_argument("--run", action="store_true", help="actually build")
    ap.add_argument("--step", help="one step by name")
    ap.add_argument("--from", dest="date_from", help="default: the window start in the yaml")
    ap.add_argument("--to", dest="date_to", help="default: the window end in the yaml")
    ap.add_argument("--chunk-days", type=int, help="default: chunk_days in the yaml")
    ap.add_argument("--jobs", type=int, default=1, help="chunks of one step at a time")
    ap.add_argument("--redo", action="store_true",
                    help="rebuild chunks already marked done, replacing those dates")
    ap.add_argument("--plan", action="store_true", help="list the chunks, start nothing")
    ap.add_argument("--measure", action="store_true",
                    help="dry-run ONE chunk of each step and print what a chunk really "
                         "costs, with a byte cap to put in the yaml")
    ap.add_argument("--columns-cache", default="/tmp/verify/columns_live.tsv")
    a = ap.parse_args()
    if a.plan:
        a.dry = True
    if a.measure:
        a.dry = True
    if a.run == a.dry:
        raise SystemExit("pick exactly one of --dry and --run")
    if a.redo and not a.run:
        raise SystemExit("--redo only makes sense with --run")

    spec = yaml.safe_load((HERE / "pipeline.yaml").read_text())
    # Check the pool settings before anything else. A bad rate is a problem with the
    # plan, not with a step, and it should stop the run before a single query is sent.
    pool = pool_params(spec)
    steps = [s for s in spec["steps"] if s.get("enabled", True)]
    if a.step:
        steps = [s for s in steps if s["name"] == a.step]
        if not steps:
            raise SystemExit(f"no step called {a.step}")
    steps = order_steps(steps)

    window = spec["window"]
    d_from = dt.date.fromisoformat(a.date_from or str(window["start"]))
    d_to = dt.date.fromisoformat(a.date_to or str(window["end"]))
    span = a.chunk_days or int(window.get("chunk_days", 30))
    if d_from > d_to:
        raise SystemExit(f"--from {d_from} is after --to {d_to}")

    live = live_tables(pathlib.Path(a.columns_cache))
    if not live:
        print("! no column cache, so I cannot tell which tables exist yet.\n"
              "  Run: python3 tools/verify_pack.py --pack . --out /tmp/verify --only schema")
    done = load_state()
    mode = "dry" if a.dry else "run"
    pieces = chunks(d_from, d_to, span)

    print(f"\n{mode}: {d_from} .. {d_to}, {len(pieces)} chunk(s) of up to {span} days, "
          f"{len(steps)} step(s), {a.jobs} chunk(s) at a time")
    if a.dry and not a.plan:
        print("Nothing is written. A dry run of an external source reports 0 bytes, so the\n"
              "byte cap in the yaml is what actually limits it.")
    print()

    exit_code = 0
    for s in steps:
        name, table = s["name"], qualify(s["writes"])
        sql_path = (HERE / s["sql"]).resolve()
        if not sql_path.exists():
            print(f"  NO SQL   {name:22} {sql_path}")
            exit_code = 1
            continue

        missing = [r for r in s.get("reads", []) if qualify(r) not in live]
        if missing:
            print(f"  WAITING  {name:22} needs a table that does not exist yet: "
                  f"{', '.join(missing)}")
            continue

        common = {
            "@data_end": f'DATE "{window["end"]}"',
            "@source_start": f'DATE "{window["start"]}"',
        }
        common.update(pool)
        common.update({k if k.startswith("@") else "@" + k: str(v)
                       for k, v in (s.get("params") or {}).items()})

        # A snapshot step is not cut by date: it runs once per snapshot day.
        if s.get("per_snapshot"):
            units = [(d, d, str(d), dict(common, **{"@snapshot": f'DATE "{d}"'}))
                     for d in s["snapshots"]]
        # A `once` step has one row per customer, not per day, so there is nothing to
        # chunk. It still gets the date range, because some of them use it as a bound.
        elif s.get("once"):
            as_of = spec["pool"]["as_of"]
            units = [(as_of, as_of, f"as_of_{as_of}",
                      dict(common, **{"@from": f'DATE "{d_from}"',
                                      "@to": f'DATE "{d_to}"'}))]
        else:
            units = [(f, t, f"{f}..{t}",
                      dict(common, **{"@from": f'DATE "{f}"', "@to": f'DATE "{t}"',
                                      "@anchor_from": f'DATE "{f}"',
                                      "@anchor_to": f'DATE "{t}"'}))
                     for f, t in pieces]

        # Measuring is its own thing: one chunk, no cap, just to learn the real cost.
        # The caps in the yaml were set per step from short samples, and a 30-day chunk
        # of a busy table can cost many times a one-day sample. Better to find that out
        # for nothing with a dry run than to have a backfill stop 40 chunks in.
        if a.measure:
            u = units[len(units) // 2]          # a middle unit, not a thin first month
            body = fill(sql_path.read_text(), u[3])
            sql = wrap(body, s, table, "create", s.get("partition_by") or "anchor_date",
                       str(u[0]), str(u[1]))
            _, gbjob, tail = call_guard(sql, f"measure_{name}", "dry", 10_000)
            gb = (gbjob.split("|") + [""])[0].replace(",", "")
            if gb:
                want = max(10, int(float(gb) * 1.3) + 1)
                # An external source is invisible to a dry run: the number below is only
                # the rest of the query, and the same figure comes back for every date
                # range. For these the cap in the yaml is the real limit, so do not
                # lower it to a measurement that measured nothing.
                if s.get("external_input") or float(gb) == 0:
                    print(f"  {name:22} {u[2]:24} {gb:>10} GB per chunk -> keep the "
                          f"yaml cap ({s.get('max_gb_per_chunk')}): reads an external "
                          f"source a dry run cannot see")
                    continue
                print(f"  {name:22} {u[2]:24} {gb:>10} GB per chunk -> "
                      f"max_gb_per_chunk: {want}")
            else:
                print(f"  {name:22} {u[2]:24} could not measure: {tail[:160]}")
            continue

        todo = [u for u in units if a.redo or (name, u[2]) not in done]
        skipped = len(units) - len(todo)
        exists = table in live
        print(f"  {name}  ->  {table}")
        print(f"      {len(units)} unit(s), {skipped} already done, {len(todo)} to go, "
              f"table {'exists' if exists else 'to be created'}")
        if a.plan:
            for _, _, label, _ in todo:
                print(f"        {label}")
            continue
        if not todo:
            continue

        max_gb = int(s.get("max_gb_per_chunk", 500))
        date_col = s.get("partition_by") or "anchor_date"

        def do(unit, how) -> bool:
            u_from, u_to, label, params = unit
            try:
                body = fill(sql_path.read_text(), params)
            except SystemExit as e:
                print(f"      BAD SQL  {label:24} {e}")
                record(name, label, "bad_params", "", "")
                return False
            sql = wrap(body, s, table, how, date_col, str(u_from), str(u_to))
            extra = ["--replace-reason",
                     f"rebuilding {label} of {name} on request (--redo)"] if how == "redo" else []
            ok, gbjob, tail = call_guard(sql, f"{name}_{label}", mode, max_gb, extra)
            gb, job = (gbjob.split("|") + ["", ""])[:2]
            print(f"      {'ok' if ok else 'FAILED':8} {label:24} {gb or '-':>10} GB  {job[:8]}")
            if not ok:
                print(f"               {tail}")
            if a.run:
                record(name, label, "ok" if ok else "FAILED", gb, job)
            return ok

        # The first unit creates the table, so it cannot share a lane with the inserts.
        first_how = "redo" if (a.redo and exists) else ("insert" if exists else "create")
        if not do(todo[0], first_how):
            print(f"      stopping {name}: its first unit failed, so the rest would "
                  f"write into a table that is not there or not right.")
            exit_code = 1
            continue
        rest_how = "redo" if a.redo else "insert"
        rest = todo[1:]
        # In a dry run nothing is created, so an INSERT INTO a table that does not exist
        # yet cannot be checked: BigQuery rightly says the table is not there. That is
        # not a problem with the query. The CREATE above used the same SELECT, so it has
        # already been checked; say so and stop, rather than printing a failure per chunk.
        if rest and a.dry and not exists:
            print(f"      not checked: {len(rest)} more chunk(s). They are the same query "
                  f"with different dates, inserting into a table a dry run never creates. "
                  f"The chunk above checked the query itself.")
            rest = []
        if rest:
            with cf.ThreadPoolExecutor(max_workers=max(1, a.jobs)) as ex:
                results = list(ex.map(lambda u: do(u, rest_how), rest))
            if not all(results):
                exit_code = 1
        # Only a real run makes the table. In a dry run it stays absent, so a later step
        # that reads it must be reported as waiting, not sent to BigQuery to fail on a
        # table that is not there.
        if a.run:
            live.add(table)
        print()

    if a.plan:
        print("--plan given, so nothing ran.")
        return 0
    print(f"\nstate: {STATE}")
    if exit_code:
        print("Something failed. Fix it and run the same command again: finished chunks\n"
              "are skipped, so only the failures are retried.")
    return exit_code


if __name__ == "__main__":
    sys.exit(main())
