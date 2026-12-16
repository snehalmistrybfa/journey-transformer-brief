"""Per-task label yield, overall and by each stratum dimension. Population numbers = sample x 100, rounded.
run: python 01_profile.py RAW"""
import sys
from load import load, KEYS

df = load(sys.argv[1])
N = df.n.sum()
print(f"customers in buckets 0-9: {N:,} (population about {N*100/1e6:.0f}M)")
tot = df.drop(columns=KEYS).sum()
per_cust = (tot / N).round(4)
print("\nper customer-year, all customers:\n" + per_cust.to_string())
print("\nrates:")
print(f"  response send-days / send-days        {tot.resp_days/tot.send_days:.3f}")
print(f"  email open days / email send days     {tot.eml_open_days/tot.eml_send_days:.3f}")
print(f"  email click days / email send days    {tot.eml_click_days/tot.eml_send_days:.4f}")
print(f"  W+ paid start / eligible              {tot.wp_paid_start/tot.wp_eligible:.4f}")
print(f"  W+ trial start / eligible             {tot.wp_trial_start/tot.wp_eligible:.4f}")
m = ["m_stay_inactive", "m_stay", "m_grow", "m_go_inactive", "m_decline"]
q = [c.replace("m_", "q_") for c in m]
print("  30-day class shares (all customer-months):", (tot[m] / tot[m].sum()).round(3).to_dict())
known = tot[m].drop("m_stay_inactive")
print("  30-day shares excluding stay_inactive:", (known / known.sum()).round(3).to_dict())
print("  91-day class shares:", (tot[q] / tot[q].sum()).round(3).to_dict())
print(f"  new items / distinct items bought      {tot.new_items_win/tot.items_win:.3f}")
print(f"  repeat item-days / item-days           {tot.repeat_item_days_win/tot.item_days_win:.3f}")
for k in KEYS:
    g = df.groupby(k).sum(numeric_only=True)
    out = g[["n"]].copy()
    out["share"] = (g.n / N).round(3)
    out["wp_paid_per_100"] = (100 * g.wp_paid_start / g.n).round(2)
    out["wp_trial_per_100"] = (100 * g.wp_trial_start / g.n).round(2)
    out["wp_leave_per_100"] = (100 * g.wp_leave / g.n).round(2)
    out["click_days_pc"] = (g.eml_click_days / g.n).round(3)
    out["resp_days_pc"] = (g.resp_days / g.n).round(1)
    out["grow30_pc"] = (g.m_grow / g.n).round(2)
    out["goinact30_pc"] = (g.m_go_inactive / g.n).round(2)
    out["new_subcat_pc"] = (g.new_subcats_win / g.n).round(1)
    out["new_items_pc"] = (g.new_items_win / g.n).round(0)
    out["repeat_days_pc"] = (g.repeat_item_days_win / g.n).round(0)
    out["trips_pc"] = (g.trips_win / g.n).round(1)
    out["n"] = (out.n * 100 / 1e6).round(1).astype(str) + "M"
    print(f"\n== by {k} ==\n" + out.to_string())
