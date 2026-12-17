#!/usr/bin/env python3
"""Run the feature and label pipeline described in pipeline.yaml.

    # check everything without writing anything (do this first, always)
    python3 pipeline/run.py --dry

    # check one step
    python3 pipeline/run.py --dry --step browse_sessions

    # build, in dependency order
    python3 pipeline/run.py --run --from 2026-06-01 --to 2026-06-30

Every query goes through the guard at tools/bq_build.py. The guard is what keeps the
bucket rule and the write targets honest, so nothing here talks to BigQuery directly.

Three things this does that matter:

1. **Dependency order.** Steps are sorted by what they read and write, so a step never
   runs before the table it needs.
2. **Honest skipping.** A step whose input table does not exist yet is reported as
   "waiting for upstream", not as a failure. On a fresh project most steps start that
   way, and calling that a failure would hide the real ones.
3. **A manifest.** Every run appends to manifest.tsv: step, date range, dry or real,
   gigabytes, job id, outcome. That file is the answer to "where did this table come
   from".

It never drops a table and never sets an expiry.
"""

from __future__ import annotations

import argparse
import datetime as dt
import os
import pathlib
import re
import subprocess
import sys
import tempfile

import yaml

HERE = pathlib.Path(__file__).resolve().parent
PY = os.path.expanduser("~/vm_envs/unified_model/bin/python")
TOOL = "/home/s0m0ohl/wt/docrec/review_kit/tools/bq_build.py"
PROJECT = "wmt-rev-cdi-prod"


def qualify(name: str) -> str:
    return name if name.startswith("wmt-") else f"{PROJECT}.{name}"


def live_tables(cache: pathlib.Path) -> set[str]:
    """Tables that exist now, from tools/verify_pack.py's column dump."""
    if not cache.exists():
        return set()
    return {line.split("\t")[0] for line in cache.read_text().splitlines() if line}


def order_steps(steps: list[dict]) -> list[dict]:
    """Sort so a step comes after whatever writes the tables it reads."""
    by_output = {qualify(s["writes"]): s["name"] for s in steps}
    done: set[str] = set()
    out: list[dict] = []
    left = list(steps)
    while left:
        progressed = False
        for s in list(left):
            needs = {by_output[qualify(r)] for r in s.get("reads", [])
                     if qualify(r) in by_output and by_output[qualify(r)] != s["name"]}
            if needs <= done:
                out.append(s)
                done.add(s["name"])
                left.remove(s)
                progressed = True
        if not progressed:
            # a cycle: keep going in file order rather than hanging
            names = ", ".join(s["name"] for s in left)
            print(f"  ! these steps depend on each other, running in file order: {names}")
            out.extend(left)
            break
    return out


def fill(sql: str, params: dict[str, str]) -> str:
    for k, v in params.items():
        sql = sql.replace(k, v)
    left = set(re.findall(r"@[a-z_]+", sql))
    if left:
        raise SystemExit(f"these parameters were never filled in: {sorted(left)}")
    return sql


def call_guard(sql: str, step: str, mode: str, max_gb: int,
               extra: list[str] | None = None) -> tuple[bool, str, str]:
    fd, path = tempfile.mkstemp(suffix=".sql")
    with os.fdopen(fd, "w") as fh:
        fh.write(sql)
    try:
        cmd = [PY, TOOL, mode, path, "--step", step, "--worker", "claude-opus",
               "--max-gb", str(max_gb)] + list(extra or [])
        p = subprocess.run(cmd, capture_output=True, text=True, timeout=7200)
        out = (p.stdout + p.stderr)
        gb = ""
        m = re.search(r"dry run:\s*([\d,.]+)\s*GB", out)
        if m:
            gb = m.group(1)
            m2 = re.search(r"billed\s*([\d,.]+)\s*GB", out)
            if m2:
                gb = m2.group(1)
        job = ""
        mj = re.search(r"job ([0-9a-f-]{36})", out)
        if mj:
            job = mj.group(1)
        ok = p.returncode == 0 and "REFUSED" not in out
        # Say why it failed, not whatever happened to be printed last. The guard's
        # reason is a REFUSED or Error line, and a Google auth UserWarning is usually
        # the last thing on stderr, so the plain tail hides the actual cause.
        said = [l.strip() for l in out.strip().splitlines()
                if re.search(r"REFUSED|Error|Traceback|denied|not found", l)]
        tail = " | ".join(said or out.strip().splitlines()[-3:])
        return ok, f"{gb}|{job}", tail[:400]
    finally:
        try:
            os.unlink(path)
        except OSError:
            pass


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--dry", action="store_true", help="check only, write nothing")
    ap.add_argument("--run", action="store_true", help="actually build")
    ap.add_argument("--step", help="one step by name")
    ap.add_argument("--from", dest="date_from")
    ap.add_argument("--to", dest="date_to")
    ap.add_argument("--columns-cache",
                    default="/tmp/verify/columns_live.tsv",
                    help="output of tools/verify_pack.py, used to see which tables exist")
    a = ap.parse_args()
    if a.run == a.dry:
        raise SystemExit("pick exactly one of --dry and --run")

    spec = yaml.safe_load((HERE / "pipeline.yaml").read_text())
    steps = [s for s in spec["steps"] if s.get("enabled", True)]
    if a.step:
        steps = [s for s in steps if s["name"] == a.step]
        if not steps:
            raise SystemExit(f"no step called {a.step}")
    steps = order_steps(steps)

    window = spec["window"]
    d_from = a.date_from or str(window["start"])
    d_to = a.date_to or str(window["end"])
    live = live_tables(pathlib.Path(a.columns_cache))
    if not live:
        print("! no column cache, so I cannot tell which tables exist yet.\n"
              "  Run: python3 tools/verify_pack.py --pack . --out /tmp/verify --only schema")

    manifest = HERE / "manifest.tsv"
    mode = "dry" if a.dry else "run"
    print(f"\n{mode} over {d_from} .. {d_to}, {len(steps)} step(s)\n")

    built: set[str] = set()
    results = []
    for s in steps:
        name, out_tbl = s["name"], qualify(s["writes"])
        # Anything this step reads that does not exist in BigQuery yet. A table an
        # earlier step in this same run will build is still absent right now, so the
        # query cannot be checked: that is "waiting", not a failure. Calling it a
        # failure would bury the real failures in noise on a fresh project.
        missing = [r for r in s.get("reads", []) if qualify(r) not in live]
        if missing:
            who = "an earlier step builds" if all(qualify(r) in built for r in missing) \
                  else "does not exist"
            print(f"  WAITING  {name:22} {who}: {', '.join(missing)}")
            results.append((name, "waiting", "", ""))
            built.add(out_tbl)
            continue

        sql_path = (HERE / s["sql"]).resolve()
        if not sql_path.exists():
            print(f"  NO SQL   {name:22} {sql_path}")
            results.append((name, "no_sql", "", ""))
            continue

        # Parameters every step gets, then whatever the step adds in its `params:`
        # block. A label query asks for more than a date range: the anchor window, the
        # last day of usable data, and sometimes a floor on history.
        common = {
            "@from": f'DATE "{d_from}"',
            "@to": f'DATE "{d_to}"',
            "@anchor_from": f'DATE "{d_from}"',
            "@anchor_to": f'DATE "{d_to}"',
            "@data_end": f'DATE "{spec["window"]["end"]}"',
            "@source_start": f'DATE "{spec["window"]["start"]}"',
        }
        common.update({k if k.startswith("@") else "@" + k: str(v)
                       for k, v in (s.get("params") or {}).items()})
        runs = ([dict(common, **{"@snapshot": f'DATE "{d}"'}) for d in s["snapshots"]]
                if s.get("per_snapshot") else [common])

        for params in runs:
            label = params.get("@snapshot", f'{d_from}..{d_to}').replace('DATE "', '').strip('"')
            try:
                sql = fill(sql_path.read_text(), params)
            except SystemExit as e:
                print(f"  BAD SQL  {name:22} {e}")
                results.append((name, "bad_params", label, str(e)))
                continue
            ok, gbjob, tail = call_guard(sql, f"{name}_{label}", mode,
                                         int(s.get("max_gb_per_chunk", 500)))
            gb, job = (gbjob.split("|") + ["", ""])[:2]
            status = "ok" if ok else "FAILED"
            print(f"  {status:8} {name:22} {label:22} {gb or '-':>10} GB  {job[:8]}")
            if not ok:
                print(f"           {tail}")
            results.append((name, status, label, gb))
        built.add(out_tbl)

    with manifest.open("a") as fh:
        stamp = dt.datetime.now(dt.timezone.utc).isoformat(timespec="seconds")
        for name, status, label, gb in results:
            fh.write(f"{stamp}\t{mode}\t{name}\t{label}\t{status}\t{gb}\n")

    n_fail = sum(1 for r in results if r[1] == "FAILED")
    n_wait = sum(1 for r in results if r[1] == "waiting")
    n_ok = sum(1 for r in results if r[1] == "ok")
    print(f"\n{n_ok} ok, {n_wait} waiting for upstream, {n_fail} failed. "
          f"Appended to {manifest}")
    return 1 if n_fail else 0


if __name__ == "__main__":
    sys.exit(main())
