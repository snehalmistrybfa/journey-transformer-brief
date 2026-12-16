"""Score simple readable boost rules against the same task list. run: python 05_simple_rule.py RAW"""
import sys
import numpy as np
from load import load

d = load(sys.argv[1])
src = open(__file__.replace("05_simple_rule.py", "02_compare_designs.py")).read().split("natp = designs[0]")[0]
g = {"__name__": "cd", "df": d}
exec(src.replace("df = load(sys.argv[1])", ""), g)
N, Y, B = g["N"], g["Y"], g["B"]
natp = (g["nat"][:, None] * Y).sum(0)
act = d.pre_level.values > 0
snd = d.send_pre.values != "0_none"
mov = d.pre_move.isin(["1_started", "2_stopped", "3_up", "4_down"]).values
rules = {
    "A: active and any sends 3x, else 1x": np.where(act & snd, 3.0, 1.0),
    "B: active+sends 3x, active no sends 1.5x, inactive 1x": np.where(act & snd, 3.0, np.where(act, 1.5, 1.0)),
    "C: active+sends 3x, active no sends 2x, inactive 1x": np.where(act & snd, 3.0, np.where(act, 2.0, 1.0)),
    "D: rule B plus movers x1.5 (cap 3)": np.minimum(np.where(act & snd, 3.0, np.where(act, 1.5, 1.0)) * np.where(mov, 1.5, 1), 3),
}
for k, b in rules.items():
    r = b * B / (b * N).sum()
    s = g["summarize"](r, k)
    ratio = s["pos"] / natp
    print(f"{k}: weights {s['wmin']:.1f}-{s['wmax']:.1f}, Kish {s['kish']:.0%}, task ratio min {ratio.min():.2f} "
          f"({g['names'][ratio.argmin()]}), mean {ratio.mean():.2f}")
    if k.startswith("C"):
        for n_, x, e in zip(g["names"], s["pos"], s["ess_pos"]):
            print(f"   {n_}: {x/1e3:,.0f}k ({x/natp[g['names'].index(n_)]:.2f}x, weighted ESS {e/x:.0%})")
        print("   sample share inactive:", round((r * N)[~act].sum() / B, 3), " active+sends:", round((r * N)[act & snd].sum() / B, 3),
              " rates:", sorted(set(np.round(r, 3))))
