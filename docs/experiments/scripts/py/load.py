"""Load the printed rows of sql/01_joint_label_yield.sql (kept outside the repo) into a DataFrame.
Each row is one stratum in buckets 0-9 (1 in 100 customers)."""
import ast
import pandas as pd

KEYS = ["pre_level", "pre_move", "tenure", "send_pre", "wp_pre", "channel_pre"]


def load(path):
    rows = [ast.literal_eval(l) for l in open(path) if l.startswith("{")]
    df = pd.DataFrame(rows)
    df["wp_pre"] = df["wp_pre"].astype(str)
    return df
