#!/usr/bin/env python3
"""Suggest what to run next, from the experiment spec and whatever has already run.

    python3 experiments/suggest.py                  # what to run next
    python3 experiments/suggest.py --yaml           # also print pasteable YAML for new arms
    python3 experiments/suggest.py --runs runs/     # read results from somewhere else

With no results yet it prints the ladder: the cheapest order to find out whether any of
this works. With results it reads every run folder and suggests the next step from what
those runs actually say.

It suggests. It never starts a run and never edits experiments.yaml: a new arm is printed
as YAML for a person to paste, so nothing appears in the spec that nobody chose.

What it will not do:

- call a difference inside the noise band a win,
- promote an arm that won on one hold-out and was never tried on the others,
- suggest combining two changes that touch the same thing.

Each suggestion says which runs it came from, so a suggestion can be checked rather than
trusted.
"""

from __future__ import annotations

import argparse
import itertools
import json
import pathlib
import sys

import yaml

HERE = pathlib.Path(__file__).resolve().parent.parent
SPEC = HERE / "configs/experiments/experiments.yaml"
NEXT_TIER = {"smoke": "fast", "fast": "medium", "medium": "long"}


def load_runs(root: pathlib.Path) -> list[dict]:
    """Every run folder that has both the config it was given and a result."""
    out = []
    for cfg_path in sorted(root.glob("*/config.json")):
        folder = cfg_path.parent
        met_path = folder / "metrics.json"
        try:
            cfg = json.loads(cfg_path.read_text())
        except json.JSONDecodeError as e:
            print(f"! {cfg_path} is not readable JSON: {e}")
            continue
        if not met_path.exists():
            out.append({"folder": folder.name, "cfg": cfg, "metrics": None})
            continue
        try:
            out.append({"folder": folder.name, "cfg": cfg,
                        "metrics": json.loads(met_path.read_text())})
        except json.JSONDecodeError as e:
            print(f"! {met_path} is not readable JSON: {e}")
    return out


def score(run: dict, metric: str) -> float | None:
    """The headline metric of a run, if it is there. Tolerant about the shape."""
    m = run.get("metrics")
    if not isinstance(m, dict):
        return None
    for place in (m, m.get("overall"), m.get("model")):
        if isinstance(place, dict) and isinstance(place.get(metric), (int, float)):
            return float(place[metric])
    return None


def baseline_score(run: dict, metric: str) -> float | None:
    m = run.get("metrics")
    if not isinstance(m, dict):
        return None
    b = m.get("baselines")
    if not isinstance(b, dict):
        return None
    vals = [v.get(metric) for v in b.values()
            if isinstance(v, dict) and isinstance(v.get(metric), (int, float))]
    return max(vals) if vals else None          # the best baseline is the one to beat


def ladder(spec: dict) -> None:
    """What to run first, when nothing has run yet."""
    arms = [a for a in spec["arms"] if a != "base"]
    print("Nothing has finished yet, so there is nothing to learn from. Run this order:\n")
    print("  1. Is the code alive? Minutes. Not a result, do not quote a number from it.")
    print("     python3 experiments/run.py --tier smoke --train <your trainer>\n")
    print("  2. Does the model beat the simple rule at all? About an hour.")
    print("     If it does not, no arm matters yet and the design is the problem.")
    print("     python3 experiments/run.py --tier fast --arms base --train <your trainer>\n")
    print(f"  3. Screen all {len(arms)} arms cheaply, against base, in parallel.")
    print("     A fast win is permission to run medium, not a finding.")
    print(f"     python3 experiments/run.py --tier fast --arms base,{','.join(arms)} "
          f"--jobs 4 --train <your trainer>\n")
    print("  4. The control that decides whether the browse pipeline was worth building:")
    print("     python3 experiments/run.py --mega browse_value --train <your trainer>\n")
    print("  5. Only what survived step 4 earns a long run:")
    print("     python3 experiments/run.py --mega everything --train <your trainer>\n")
    print("Run suggest.py again once results exist and it will read them instead of")
    print("printing this.")


def conflicts(spec: dict, a: str, b: str) -> bool:
    """True if two arms change the same thing, so combining them proves nothing."""
    ca = spec["arms"][a].get("changes") or {}
    cb = spec["arms"][b].get("changes") or {}
    if set(ca) & set(cb):
        return True
    # one switches a feature group off and the other switches something on in it
    off_a = set(ca.get("feature_groups_off", [])) | set(ca.get("heads_off", []))
    off_b = set(cb.get("feature_groups_off", [])) | set(cb.get("heads_off", []))
    on_a = set(ca.get("feature_groups_on", []))
    on_b = set(cb.get("feature_groups_on", []))
    return bool((off_a & on_b) or (off_b & on_a))


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--runs", default="runs", help="where the run folders are")
    ap.add_argument("--metric", default="pr_auc", help="the metric to judge on")
    ap.add_argument("--noise", type=float, default=0.005,
                    help="a difference smaller than this is not a difference. The spec "
                         "says to measure it from three seeds of base; until that is "
                         "done this is a placeholder, not a measurement.")
    ap.add_argument("--yaml", action="store_true", help="print pasteable YAML for new arms")
    a = ap.parse_args()

    spec = yaml.safe_load(SPEC.read_text())
    runs = load_runs(HERE / a.runs)
    finished = [r for r in runs if r["metrics"] is not None]

    print(f"\nspec: {SPEC.relative_to(HERE)}")
    print(f"runs: {len(runs)} folder(s), {len(finished)} with a result, "
          f"judged on {a.metric}\n")

    if not finished:
        if runs:
            print(f"{len(runs)} run(s) have a config but no metrics.json, so they either "
                  f"have not finished or wrote their result somewhere else.\n")
        ladder(spec)
        return 0

    if a.noise == 0.005:
        print("! The noise band is a placeholder of 0.005. Until base has been run with "
              "three seeds\n  and the spread measured, every 'wins' below could be noise. "
              "Measure it first:\n  python3 experiments/run.py --tier fast --arms base "
              "--train <trainer>   (three times, three seeds)\n")

    # ---- what each arm scored, per hold-out
    by_arm: dict[str, dict[str, float]] = {}
    beat_baseline: dict[str, list[str]] = {}
    for r in finished:
        arm = r["cfg"].get("arm", "?")
        hold = r["cfg"].get("holdout", "?")
        s = score(r, a.metric)
        if s is None:
            continue
        by_arm.setdefault(arm, {})[hold] = s
        b = baseline_score(r, a.metric)
        if b is not None and s > b + a.noise:
            beat_baseline.setdefault(arm, []).append(hold)

    if not by_arm:
        print(f"No run reported '{a.metric}'. Either the trainer writes a different "
              f"metric name, or\nmetrics.json has a shape this does not read. Pass "
              f"--metric, or look at one file:\n  {HERE / a.runs}/*/metrics.json")
        return 0

    holds = sorted({h for v in by_arm.values() for h in v})
    width = max(len(x) for x in by_arm)
    print(f"  {'arm':{width}}  " + "  ".join(f"{h:>18}" for h in holds))
    for arm in sorted(by_arm):
        cells = "  ".join(f"{by_arm[arm].get(h, float('nan')):>18.4f}"
                          if h in by_arm[arm] else f"{'-':>18}" for h in holds)
        print(f"  {arm:{width}}  {cells}")
    print()

    base = by_arm.get("base", {})
    if not base:
        print("! No base arm has finished, so nothing can be compared. Run base on the "
              "same tier and\n  hold-outs before reading any of the above as a win.\n")
        return 0

    # ---- the three things worth saying
    wins: dict[str, list[str]] = {}
    losses: dict[str, list[str]] = {}
    for arm, per_hold in by_arm.items():
        if arm == "base":
            continue
        for h, s in per_hold.items():
            if h not in base:
                continue
            if s > base[h] + a.noise:
                wins.setdefault(arm, []).append(h)
            elif s < base[h] - a.noise:
                losses.setdefault(arm, []).append(h)

    print("== What to do next\n")
    n = 0

    # drop what lost everywhere it was tried
    for arm in sorted(losses):
        if arm not in wins and len(losses[arm]) == len(by_arm[arm]):
            n += 1
            where = ", ".join(losses[arm])
            print(f"{n}. Stop running '{arm}'. It lost to base on every hold-out it was "
                  f"tried on ({where}),\n   so it is answered. Record it in DECISIONS.md "
                  f"rather than running it again.")
            if arm == "no_browse":
                print("   This one is good news: base beating no_browse is what makes "
                      "the browse pipeline\n   worth its cost.")
            print()

    # an arm that won, but only where it was tried: finish the job before believing it
    for arm in sorted(wins):
        untried = [h for h in spec["holdouts"] if h not in by_arm[arm]]
        if untried:
            n += 1
            print(f"{n}. '{arm}' beats base on {', '.join(wins[arm])}, but has never been "
                  f"run on\n   {', '.join(untried)}. Run those before calling it a win:")
            print(f"     python3 experiments/run.py --tier "
                  f"{sorted({r['cfg'].get('tier') for r in finished if r['cfg'].get('arm') == arm}).pop()} "
                  f"--arms base,{arm} --holdouts {','.join(untried)} --train <trainer>")
            print(f"   A change that wins on one group and loses on another has usually "
                  f"learned the group,\n   not the behaviour.")
            print()

    # promote a clean winner to the next tier
    for arm in sorted(wins):
        if arm in losses:
            continue
        tiers_run = {r["cfg"].get("tier") for r in finished if r["cfg"].get("arm") == arm}
        for t in sorted(tiers_run):
            nxt = NEXT_TIER.get(t)
            if nxt and nxt not in tiers_run and len(wins[arm]) >= 2:
                n += 1
                print(f"{n}. Promote '{arm}' from {t} to {nxt}. It beat base on "
                      f"{len(wins[arm])} hold-outs\n   ({', '.join(wins[arm])}) and lost "
                      f"on none.")
                print(f"     python3 experiments/run.py --tier {nxt} --arms base,{arm} "
                      f"--jobs 2 --train <trainer>")
                print()
                break

    # combine the two best independent winners into a new arm
    clean = [arm for arm in wins if arm not in losses]
    pairs = [(x, y) for x, y in itertools.combinations(sorted(clean), 2)
             if not conflicts(spec, x, y)]
    if pairs:
        best = max(pairs, key=lambda p: sum(by_arm[q].get(h, 0)
                                            for q in p for h in by_arm[q]))
        x, y = best
        n += 1
        print(f"{n}. Try '{x}' and '{y}' together. They won separately and they change "
              f"different\n   things, so the combination is a real question: do the two "
              f"gains add up, or were they\n   the same gain twice?")
        if a.yaml:
            new = {}
            for q in (x, y):
                new.update(spec["arms"][q].get("changes") or {})
            block = {f"{x}_and_{y}": {
                "what": f"The changes from {x} and {y} at the same time.",
                "why": "Both beat base on their own. This asks whether the gains add up.",
                "changes": new}}
            print("\n   Paste into the arms: block of configs/experiments/"
                  "experiments.yaml:\n")
            for line in yaml.safe_dump(block, sort_keys=False,
                                       default_flow_style=False).splitlines():
                print(f"     {line}")
            print(f"\n     python3 experiments/run.py --tier fast "
                  f"--arms base,{x}_and_{y} --train <trainer>")
        else:
            print(f"   Re-run with --yaml to get the arm as pasteable YAML.")
        print()

    # a mega experiment whose arms have all been screened but which has not run
    for name, m in spec.get("mega", {}).items():
        screened = [arm for arm in m["arms"] if arm in by_arm]
        ran = any(r["cfg"].get("tier") == m["tier"] and r["cfg"].get("arm") in m["arms"]
                  and r["cfg"].get("holdout") in m["holdouts"] for r in finished)
        if len(screened) == len(m["arms"]) and not ran:
            n += 1
            print(f"{n}. Every arm of the '{name}' mega experiment has now been screened, "
                  f"and the mega\n   itself has not run. It is the thing that answers: "
                  f"{' '.join(m['why'].split())}")
            print(f"     python3 experiments/run.py --mega {name} --jobs 4 --train <trainer>")
            print()

    if n == 0:
        print("Nothing stands out. Every arm that has run is inside the noise band of "
              "base, which\nusually means the tier is too small to tell them apart. "
              "Either run the same arms at\nthe next tier up, or measure the noise band "
              "properly before reading these numbers.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
