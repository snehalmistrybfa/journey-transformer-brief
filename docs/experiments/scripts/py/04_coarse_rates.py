"""Recommended rate table: max-min over all tasks, ratio cap 3, on 84 cells (pre-year level x movement x send band).
Prints the boost (rate / lowest rate) per cell. run: python 04_coarse_rates.py RAW"""
import sys
import numpy as np
from load import load, KEYS

RAW = sys.argv[1]
base = load(RAW)
COLS = [c for c in base.columns if c not in KEYS]
d = base.groupby(["pre_level", "pre_move", "send_pre"], as_index=False)[COLS].sum()
for k in KEYS:
    if k not in d.columns:
        d[k] = "all"
src = open(__file__.replace("04_coarse_rates.py", "02_compare_designs.py")).read().split("natp = designs[0]")[0]
g = {"__name__": "cd", "df": d}
exec(src.replace("df = load(sys.argv[1])", ""), g)
r = np.minimum(g["maxmin"](3, g["names"]), 1)
d["boost"] = np.round(r / r[d.n.values > 0].min(), 2)
d["w"] = np.round(1 / r, 1)
tab = d.pivot_table(index=["pre_level", "pre_move"], columns="send_pre", values="boost")
print(tab.to_string())
print("lowest rate", round(r.min(), 4), "weights", d.w.min(), "-", d.w.max())
s = g["summarize"](r, "coarse")
print("Kish", round(s["kish"], 3))
