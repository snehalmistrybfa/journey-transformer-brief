#!/usr/bin/env python3
"""Expand configs/experiments/experiments.yaml into runs and start them, in parallel.

    python3 experiments/run.py --tier smoke                 # one arm, quickest check
    python3 experiments/run.py --tier fast --arms base,no_browse
    python3 experiments/run.py --mega browse_value          # a whole matrix
    python3 experiments/run.py --mega browse_value --plan   # show the runs, start nothing

A "run" is one arm on one hold-out at one tier. A mega experiment is every arm against
every hold-out, which is why it is worth starting them together rather than one at a time.

Each run gets its own folder under runs/, holding the exact config it was given. That
folder is the record: if a number cannot be traced to a config in a run folder, it is not
a result.

The training entry point is whatever --train points at. When it is missing this still
expands the matrix and writes the configs, and says plainly that nothing was trained,
rather than printing an empty success.
"""

from __future__ import annotations

import argparse
import concurrent.futures as cf
import datetime as dt
import itertools
import json
import pathlib
import subprocess
import sys

import yaml

HERE = pathlib.Path(__file__).resolve().parent.parent
SPEC = HERE / "configs/experiments/experiments.yaml"


def as_list(x) -> list:
    if x is None:
        return []
    return x if isinstance(x, list) else [x]


def build_runs(spec: dict, tier_name: str, arm_names: list[str],
               holdout_names: list[str], stamp: str) -> list[dict]:
    tier = spec["tiers"][tier_name]
    runs = []
    for arm, hold in itertools.product(arm_names, holdout_names):
        if arm not in spec["arms"]:
            raise SystemExit(f"no arm called {arm}. Known: {sorted(spec['arms'])}")
        if hold not in spec["holdouts"]:
            raise SystemExit(f"no hold-out called {hold}. Known: {sorted(spec['holdouts'])}")
        runs.append({
            "run_id": f"{stamp}_{tier_name}_{arm}_{hold}",
            "tier": tier_name,
            "arm": arm,
            "holdout": hold,
            "table": spec["defaults"]["table"],
            "seed": spec["defaults"]["seed"],
            "anchors": tier["anchors"],
            "buckets": tier["buckets"],
            "epochs": tier["epochs"],
            "heads": tier["heads"],
            "max_customers": tier.get("max_customers"),
            "max_events_per_customer": tier.get("max_events_per_customer"),
            "baselines": tier["baselines"],
            "changes": spec["arms"][arm].get("changes") or {},
            "holdout_rows": spec["holdouts"][hold]["rows"],
            "metrics": spec["report"]["metrics"],
            "must_hold": spec["defaults"]["must_hold"],
        })
    return runs


def check_buckets(runs: list[dict]) -> None:
    """Refuse to start anything that would read a forbidden bucket."""
    forbidden = set(range(10, 20)) | set(range(160, 180))
    for r in runs:
        for split, spec_text in r["buckets"].items():
            for part in str(spec_text).split(","):
                lo, _, hi = part.partition("-")
                lo_i = int(lo)
                hi_i = int(hi) if hi else lo_i
                if set(range(lo_i, hi_i + 1)) & forbidden:
                    raise SystemExit(
                        f"run {r['run_id']} would read buckets {part} for '{split}', "
                        f"which overlaps the forbidden ranges 10-19 and 160-179. "
                        f"Nothing was started.")


def start(run: dict, out_root: pathlib.Path, train: str | None) -> tuple[str, str]:
    folder = out_root / run["run_id"]
    folder.mkdir(parents=True, exist_ok=True)
    (folder / "config.json").write_text(json.dumps(run, indent=2, default=str))
    if not train:
        return run["run_id"], "config written, nothing trained (no --train given)"
    if not pathlib.Path(train).exists():
        return run["run_id"], f"config written, nothing trained ({train} does not exist)"
    p = subprocess.run([sys.executable, train, "--config", str(folder / "config.json"),
                        "--out", str(folder)],
                       capture_output=True, text=True, timeout=60 * 60 * 24)
    (folder / "stdout.txt").write_text(p.stdout + p.stderr)
    return run["run_id"], ("done" if p.returncode == 0
                           else f"FAILED, see {folder / 'stdout.txt'}")


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--tier", help="smoke, fast, medium or long")
    ap.add_argument("--mega", help="a mega experiment by name")
    ap.add_argument("--arms", help="comma separated, overrides the mega's list")
    ap.add_argument("--holdouts", help="comma separated")
    ap.add_argument("--plan", action="store_true", help="list the runs, start nothing")
    ap.add_argument("--train", help="the training entry point to call per run")
    ap.add_argument("--jobs", type=int, default=4, help="how many runs at once")
    a = ap.parse_args()

    spec = yaml.safe_load(SPEC.read_text())
    stamp = dt.datetime.now(dt.timezone.utc).strftime("%Y%m%d_%H%M")

    if a.mega:
        if a.mega not in spec["mega"]:
            raise SystemExit(f"no mega experiment called {a.mega}. "
                             f"Known: {sorted(spec['mega'])}")
        m = spec["mega"][a.mega]
        tier = a.tier or m["tier"]
        arms = (a.arms.split(",") if a.arms else m["arms"])
        holds = (a.holdouts.split(",") if a.holdouts else m["holdouts"])
        print(f"\nmega experiment: {a.mega}")
        print(f"  why: {' '.join(m['why'].split())}")
        if m.get("decide"):
            print(f"  how it is decided: {' '.join(m['decide'].split())}")
    elif a.tier:
        tier = a.tier
        arms = (a.arms.split(",") if a.arms else ["base"])
        holds = (a.holdouts.split(",")
                 if a.holdouts else as_list(spec["tiers"][tier]["holdout"]))
    else:
        raise SystemExit("give --tier or --mega")

    if tier not in spec["tiers"]:
        raise SystemExit(f"no tier called {tier}. Known: {sorted(spec['tiers'])}")

    runs = build_runs(spec, tier, arms, holds, stamp)
    check_buckets(runs)

    t = spec["tiers"][tier]
    print(f"\ntier {tier}: {' '.join(t['why'].split())}")
    print(f"  about {t['expect_minutes']} minutes per run, {len(runs)} run(s), "
          f"{a.jobs} at a time\n")
    for r in runs:
        print(f"  {r['run_id']}")
        print(f"      arm {r['arm']}, judged on {r['holdout']}: "
              f"{' '.join(spec['holdouts'][r['holdout']]['answers'].split())}")

    if a.plan:
        print("\n--plan given, so nothing was started.")
        return 0

    out_root = HERE / spec["defaults"]["out_root"]
    print()
    with cf.ThreadPoolExecutor(max_workers=a.jobs) as ex:
        for run_id, outcome in ex.map(lambda r: start(r, out_root, a.train), runs):
            print(f"  {run_id}: {outcome}")

    if not a.train:
        print("\nNo --train was given, so every run has a config and no result.\n"
              "That is not a finished experiment. Point --train at the training entry\n"
              "point to actually run them.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
