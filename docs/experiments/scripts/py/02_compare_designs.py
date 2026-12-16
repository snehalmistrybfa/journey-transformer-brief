"""Compare customer sampling designs across ALL tasks at once.
Pool = training buckets 0-4 and 20-99 (85 buckets); the buckets 0-9 table is scaled by 8.5. Budget 5M customers.
For each design: rate r_s per stratum, weight 1/r_s. Per task: sampled positives (what the model learns from),
weighted effective positives (ESS = (sum Y)^2 / sum(Y/r)), and overall Kish share.
run: python 02_compare_designs.py RAW"""
import sys
import numpy as np
from scipy.optimize import linprog
from load import load, KEYS

df = load(sys.argv[1])
SCALE, B = 8.5, 5_000_000
N = df.n.values * SCALE
POOL = N.sum()
TASKS = {  # task -> positives per customer-year column (click/open cover 76 days, so x 4.8 to a year)
    "stage30 grow": "m_grow", "stage30 decline": "m_decline", "stage30 go_inactive": "m_go_inactive",
    "stage91 grow": "q_grow", "stage91 decline": "q_decline", "stage91 go_inactive": "q_go_inactive",
    "campaign response (send-day)": "resp_days", "email click (send-day)": "eml_click_days",
    "W+ paid start": "wp_paid_start", "W+ trial start": "wp_trial_start", "W+ leave": "wp_leave",
    "W+ rejoin": "wp_rejoin", "new subcategory": "new_subcats_win", "new item": "new_items_win",
    "repeat item-day": "repeat_item_days_win", "next basket (trips)": "trips_win",
}
ANNUAL = {"eml_click_days": 365 / 76}
Y = np.stack([df[c].values * SCALE * ANNUAL.get(c, 1) for c in TASKS.values()], axis=1)  # pool positives
RARE = ["stage30 decline", "stage30 go_inactive", "stage91 decline", "stage91 go_inactive", "email click (send-day)",
        "W+ paid start", "W+ trial start", "W+ leave", "W+ rejoin", "stage30 grow"]
names = list(TASKS)


def summarize(r, label):
    r = np.minimum(r, 1.0)
    used = N > 0
    n_s = (r * N).sum()
    pos = (r[:, None] * Y).sum(0)
    ess_pos = Y.sum(0) ** 2 / (Y / r[:, None]).sum(0)
    kish = POOL ** 2 / (N / r).sum() / n_s
    w = 1 / r[used]
    return dict(label=label, n=n_s, pos=pos, ess_pos=ess_pos, kish=kish, wmin=w.min(), wmax=w.max(),
                wratio=w.max() / w.min())


nat = np.full(len(df), B / POOL)
designs = [summarize(nat, "natural")]

# v2 default: moving pre-year groups 3x, others 1x, scaled to 5M
boost = df.pre_move.isin(["1_started", "2_stopped", "3_up", "4_down"]).map({True: 3.0, False: 1.0}).values
designs.append(summarize(boost * B / (boost * N).sum(), "v2 movement boost"))


def maxmin(rho, tasks, floor_tasks=()):
    """LP: maximize t such that sampled positives of each task >= t x natural; rates within a ratio rho; sum r N = B."""
    S = len(df)
    nat_pos = (nat[:, None] * Y).sum(0)
    idx = [names.index(t) for t in tasks]
    # vars: r_1..r_S, m (lowest rate), t
    c = np.zeros(S + 2); c[-1] = -1
    A, b = [], []
    for j in idx:  # -sum r Y_j + t nat_j <= 0
        row = np.zeros(S + 2); row[:S] = -Y[:, j]; row[-1] = nat_pos[j]; A.append(row); b.append(0)
    for j in [names.index(t) for t in floor_tasks]:  # common tasks keep at least 90% of natural
        row = np.zeros(S + 2); row[:S] = -Y[:, j]; A.append(row); b.append(-0.9 * nat_pos[j])
    I = np.eye(S)
    A_lo = np.hstack([-I, np.ones((S, 1)), np.zeros((S, 1))])        # m - r_s <= 0
    A_hi = np.hstack([I, -rho * np.ones((S, 1)), np.zeros((S, 1))])   # r_s - rho m <= 0
    A_ub = np.vstack([np.array(A), A_lo, A_hi]); b_ub = np.concatenate([b, np.zeros(2 * S)])
    A_eq = np.zeros((1, S + 2)); A_eq[0, :S] = N
    bounds = [(0, 1)] * S + [(0, 1), (0, None)]
    res = linprog(c, A_ub=A_ub, b_ub=b_ub, A_eq=A_eq, b_eq=[B], bounds=bounds, method="highs")
    assert res.status == 0, res.message
    return res.x[:S]


COMMON = ["next basket (trips)", "new item", "repeat item-day", "campaign response (send-day)", "new subcategory"]
for rho in (2, 3, 4, 6):
    designs.append(summarize(maxmin(rho, RARE, COMMON), f"max-min rare, ratio cap {rho}"))


def mixture(share_nat, rho=None):
    """share_nat of the budget natural; the rest split evenly over rare tasks, each allocated in proportion
    to that task's positives per stratum. Optional ratio cap by clipping and rescaling."""
    r = np.full(len(df), share_nat * B / POOL)
    for t in RARE:
        y = Y[:, names.index(t)]
        r = r + (1 - share_nat) * B / len(RARE) * y / y.sum() / np.maximum(N, 1e-9)
    if rho:
        for _ in range(50):
            lo = r.min(); r = np.clip(r, lo, rho * lo); r = r * B / (r * N).sum()
    return r


for rho in (3, 4):
    designs.append(summarize(maxmin(rho, names), f"max-min ALL tasks, ratio cap {rho}"))
designs.append(summarize(mixture(0.6), "mixture 60% natural + 40% rare-targeted"))
designs.append(summarize(mixture(0.6, 4), "mixture 60/40, ratio cap 4"))

natp = designs[0]["pos"]
print(f"pool {POOL/1e6:.1f}M customers, budget {B/1e6:.0f}M, natural rate {B/POOL:.3f}\n")
print("| design | weight range | max/min | Kish share | min rare ratio | rare ratios geo-mean | common ratio min |")
print("|---|---|---|---|---|---|---|")
for d in designs:
    ratio = d["pos"] / natp
    rr = np.array([ratio[names.index(t)] for t in RARE]); cr = np.array([ratio[names.index(t)] for t in COMMON])
    print(f"| {d['label']} | {d['wmin']:.1f}-{d['wmax']:.1f} | {d['wratio']:.1f} | {d['kish']:.0%} | {rr.min():.2f} | "
          f"{np.exp(np.log(rr).mean()):.2f} | {cr.min():.2f} |")
print("\nSampled positives per task in the 5M sample (thousands; one year of labels), ratio to natural, and weighted ESS share")
hdr = "| task | natural | " + " | ".join(d["label"] for d in designs[1:]) + " |"
print(hdr); print("|" + "---|" * (len(designs) + 1))
for j, t in enumerate(names):
    cells = [f"{natp[j]/1e3:,.0f}"]
    for d in designs[1:]:
        cells.append(f"{d['pos'][j]/1e3:,.0f} ({d['pos'][j]/natp[j]:.2f}x, ESS {d['ess_pos'][j]/d['pos'][j]:.0%})")
    print(f"| {t} | " + " | ".join(cells) + " |")

# where the chosen design spends its budget
pick = maxmin(3, names)
df["r"] = np.minimum(pick, 1); df["w"] = 1 / df.r
print("\nChosen design (max-min all tasks, cap 3): mean rate and sample share by dimension")
for k in KEYS:
    g = df.assign(N=N, k=df.r * N).groupby(k)[["N", "k"]].sum()
    g["rate"] = (g.k / g.N).round(3); g["pool_share"] = (g.N / POOL).round(3); g["sample_share"] = (g.k / g.k.sum()).round(3)
    print(f"\n{k}\n" + g[["pool_share", "sample_share", "rate"]].to_string())
