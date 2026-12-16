"""Robustness of the max-min allocation: (1) coarser strata (fewer cells, less noise);
(2) fit on a random half of the cells' customers (binomial split of each cell's counts) and score on the other half.
run: python 03_robustness.py RAW"""
import sys
import numpy as np
import importlib.util
from load import load, KEYS

spec = importlib.util.spec_from_file_location("cd", __file__.replace("03_robustness.py", "02_compare_designs.py"))
RAW = sys.argv[1]
base = load(RAW)
COLS = [c for c in base.columns if c not in KEYS]


def run(df, label, fit_df=None):
    import types
    sys.argv = ["x", RAW]
    src = open(__file__.replace("03_robustness.py", "02_compare_designs.py")).read().split("natp = designs[0]")[0]
    src = src.replace("df = load(sys.argv[1])", "")
    g = {"__name__": "cd", "df": (fit_df if fit_df is not None else df).reset_index(drop=True)}
    exec(src, g)
    r = np.minimum(g["maxmin"](3, g["names"]), 1)
    # score on df
    d = df.reset_index(drop=True)
    N = d.n.values * 8.5
    Y = np.stack([d[c].values * 8.5 * g["ANNUAL"].get(c, 1) for c in g["TASKS"].values()], 1)
    r = r * 5e6 / (r * N).sum()
    nat = 5e6 / N.sum()
    ratio = (r[:, None] * Y).sum(0) / (nat * Y.sum(0))
    kish = N.sum() ** 2 / (N / r).sum() / 5e6
    print(f"{label}: cells {len(d)}, min task ratio {ratio.min():.2f}, mean {ratio.mean():.2f}, Kish {kish:.0%}")


coarse = ["pre_level", "pre_move", "tenure", "send_pre"]
c1 = base.groupby(coarse, as_index=False)[COLS].sum()
for k in KEYS:
    if k not in coarse:
        c1[k] = "all"
run(base, "full strata (6 dims)")
run(c1, "coarse strata (level x move x tenure x send band)")
c2 = base.groupby(["pre_level", "pre_move", "send_pre"], as_index=False)[COLS].sum()
for k in KEYS:
    if k not in c2.columns:
        c2[k] = "all"
run(c2, "coarser (level x move x send band)")
rng = np.random.default_rng(7)
for rep in range(3):
    p = rng.binomial(base.n.values, 0.5) / np.maximum(base.n.values, 1)
    a = base.copy(); b = base.copy()
    for c in COLS:
        a[c] = base[c] * p; b[c] = base[c] * (1 - p)
    run(b, f"split-half {rep}: fit on half A, score on half B", fit_df=a)
