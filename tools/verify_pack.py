#!/usr/bin/env python3
"""Check every table, column and query in this package against live BigQuery.

Why this exists: whoever writes SQL from these docs may have no BigQuery access,
so they cannot tell a correct column name from a wrong one. This script does that
check for them and writes a report. Run it whenever the docs or the SQL change.

What it does, all in parallel:
  1. pulls the live column list for every dataset the package names
  2. dry-runs every .sql file, which makes BigQuery check every table and column
  3. checks each table card's claim ("live" or "not built") against live metadata
  4. checks every column named in a card against the live column list
  5. writes report.tsv, columns_live.tsv and REPORT.md

A dry run costs nothing and writes nothing. Nothing here creates, changes or drops
a table.

Usage:
    python3 tools/verify_pack.py --pack . --out /tmp/verify --jobs 12
    python3 tools/verify_pack.py --pack . --out /tmp/verify --only dryrun
"""

from __future__ import annotations

import argparse
import concurrent.futures as cf
import os
import pathlib
import re
import subprocess
import sys
import tempfile

PY = os.path.expanduser("~/vm_envs/unified_model/bin/python")
TOOL = "/home/s0m0ohl/wt/docrec/review_kit/tools/bq_build.py"

# Datasets the package reads. project -> datasets.
DATASETS = {
    "wmt-rev-cdi-prod": [
        "persona_labeling_campaign", "campaign_raw", "campaign_features_level_1",
        "campaign_features_level_2", "campaign_labels", "campaign_training",
        "persona_labeling_scratch", "spark_hive_access_scratch",
    ],
    "wmt-mnm-core-intel": ["cds_core"],
    "wmt-ecommerce-operations": ["annie", "ecomm_ops_tables"],
}

# Stand-ins for query parameters, so a dry run can still check the columns.
PARAM_LITERALS = {
    "@anchor_from": 'DATE "2026-06-01"', "@anchor_to": 'DATE "2026-06-30"',
    "@data_end": 'DATE "2026-08-31"', "@cut_date": 'DATE "2026-08-31"',
    "@snapshot_end_dt": 'DATE "2025-08-01"', "@snapshot_date": 'DATE "2025-08-01"',
    "@start_dt": 'DATE "2026-06-01"', "@end_dt": 'DATE "2026-06-30"',
    "@cut_id": '"c0831"', "@bucket_lo": "0", "@bucket_hi": "9",
}

# Cards that describe a rule or a banned source, not a table.
NOT_TABLES = {
    "ethnicity_tables", "religion_tables", "language_tables",
    "preferred_store_proxy", "cust_decode_cbbid",
}


def run_bq(sql_text: str, step: str, mode: str = "run", max_gb: int = 2,
           rows: int = 20000, timeout: int = 900) -> tuple[int, str]:
    """Send one query through the guard. Returns (exit code, output)."""
    fd, path = tempfile.mkstemp(suffix=".sql")
    try:
        with os.fdopen(fd, "w") as fh:
            fh.write(sql_text)
        cmd = [PY, TOOL, mode, path, "--step", step, "--worker", "claude-opus",
               "--max-gb", str(max_gb)]
        if mode == "run":
            cmd += ["--rows", str(rows)]
        p = subprocess.run(cmd, capture_output=True, text=True, timeout=timeout)
        return p.returncode, (p.stdout + p.stderr)
    except subprocess.TimeoutExpired:
        return 124, "TIMEOUT"
    finally:
        try:
            os.unlink(path)
        except OSError:
            pass


# ---------------------------------------------------------------- live schema

def fetch_columns(project: str, datasets: list[str]) -> tuple[str, str]:
    """One query per project: every column of every table in its datasets."""
    parts = [
        f"SELECT '{project}.{ds}' AS ds, table_name, column_name, data_type, "
        f"is_partitioning_column, clustering_ordinal_position "
        f"FROM `{project}.{ds}.INFORMATION_SCHEMA.COLUMNS`"
        for ds in datasets
    ]
    sql = "-- buckets: none\n-- metadata only\n" + "\nUNION ALL ".join(parts)
    code, out = run_bq(sql, f"cols_{project[-12:]}", rows=400000)
    return project, out


COL_RE = re.compile(
    r"'ds': '([^']+)', 'table_name': '([^']+)', 'column_name': '([^']+)', "
    r"'data_type': '(.*?)', 'is_partitioning_column': '([^']+)'"
)


def parse_columns(raw: str) -> dict[str, dict[str, str]]:
    """table fully-qualified name -> {column name: data type}"""
    out: dict[str, dict[str, str]] = {}
    for ds, tbl, col, typ, part in COL_RE.findall(raw):
        out.setdefault(f"{ds}.{tbl}", {})[col] = typ
    return out


# ------------------------------------------------------------------ dry runs

def dry_one(pack: pathlib.Path, rel: str) -> tuple[str, str, str]:
    text = (pack / rel).read_text(errors="replace")
    for k, v in PARAM_LITERALS.items():
        text = text.replace(k, v)
    code, out = run_bq(text, "dry_" + re.sub(r"\W+", "_", rel)[:40],
                       mode="dry", max_gb=10_000_000)
    tail = " | ".join(l.strip() for l in out.strip().splitlines()[-4:])
    ok = code == 0 and not re.search(r"REFUSED|Error|error|not found|Unrecognized", tail)
    return ("PASS" if ok else "FAIL"), rel, tail[:400]


# ---------------------------------------------------------------- card check

CARD_FQ = re.compile(r"^#\s*(\S+)")
# One row of a card's column table. re.M matters: without it `^` only ever
# matches the start of the whole card and nothing is checked.
CARD_COL = re.compile(
    r"^\|\s*`([A-Za-z_][A-Za-z0-9_]*)`\s*\|\s*([A-Z][A-Z0-9_<>, ]*?)\s*\|", re.M)


def read_card(path: pathlib.Path) -> tuple[str, bool, list[tuple[str, str]]]:
    lines = path.read_text(errors="replace").splitlines()
    fq = ""
    if lines:
        m = CARD_FQ.match(lines[0])
        fq = m.group(1) if m else ""
    body = "\n".join(lines)
    absent = ("Not listed in current metadata" in body
              or "not in BigQuery yet" in body[:3000]
              or "metadata denied" in body[:1500])
    # Only the "## Columns" section. A card also carries a synthetic-examples
    # table whose second cell is a value, not a type, and reading that one
    # reports every enum value as a wrong type.
    section = ""
    for part in re.split(r"^##\s+", body, flags=re.M)[1:]:
        if part.lower().startswith("columns"):
            section = part
            break
    cols = CARD_COL.findall(section)
    return fq, absent, cols


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--pack", default=".")
    ap.add_argument("--out", required=True)
    ap.add_argument("--jobs", type=int, default=12)
    ap.add_argument("--only", default="all",
                    choices=["all", "schema", "dryrun", "cards"])
    a = ap.parse_args()

    pack = pathlib.Path(a.pack).resolve()
    out = pathlib.Path(a.out)
    out.mkdir(parents=True, exist_ok=True)
    report: list[str] = []

    # 1. live schema -------------------------------------------------------
    live: dict[str, dict[str, str]] = {}
    if a.only in ("all", "schema", "cards"):
        cache = out / "columns_live.tsv"
        if cache.exists() and cache.stat().st_size > 1000:
            for line in cache.read_text().splitlines():
                f = line.split("\t")
                if len(f) >= 3:
                    live.setdefault(f[0], {})[f[1]] = f[2]
            print(f"[schema] reused {len(live)} tables from {cache}")
        else:
            with cf.ThreadPoolExecutor(max_workers=len(DATASETS)) as ex:
                futs = [ex.submit(fetch_columns, p, d) for p, d in DATASETS.items()]
                for fu in cf.as_completed(futs):
                    proj, raw = fu.result()
                    got = parse_columns(raw)
                    live.update(got)
                    print(f"[schema] {proj}: {len(got)} tables")
            with cache.open("w") as fh:
                for t, cols in sorted(live.items()):
                    for c, ty in cols.items():
                        fh.write(f"{t}\t{c}\t{ty}\n")
        report.append(f"Live tables read: {len(live)}; "
                      f"columns: {sum(len(c) for c in live.values())}")

    # 2. dry runs ----------------------------------------------------------
    if a.only in ("all", "dryrun"):
        sqls = sorted(str(p.relative_to(pack)) for p in pack.rglob("*.sql"))
        print(f"[dry] {len(sqls)} files on {a.jobs} threads")
        rows = []
        with cf.ThreadPoolExecutor(max_workers=a.jobs) as ex:
            futs = {ex.submit(dry_one, pack, s): s for s in sqls}
            for i, fu in enumerate(cf.as_completed(futs), 1):
                rows.append(fu.result())
                if i % 10 == 0:
                    print(f"[dry] {i}/{len(sqls)}")
        rows.sort(key=lambda r: (r[0] == "PASS", r[1]))
        with (out / "dryrun.tsv").open("w") as fh:
            for st, rel, tail in rows:
                fh.write(f"{st}\t{rel}\t{tail}\n")
        nf = sum(1 for r in rows if r[0] == "FAIL")
        report.append(f"Dry runs: {len(rows)} queries, {len(rows)-nf} pass, {nf} fail")
        for st, rel, tail in rows:
            if st == "FAIL":
                report.append(f"  FAIL {rel}: {tail[:200]}")

    # 3. cards -------------------------------------------------------------
    if a.only in ("all", "cards") and live:
        cards = sorted((pack / "docs/data_reference/tables").glob("*.md"))
        wrong_live, wrong_absent, bad_cols, unchecked = [], [], [], []
        for c in cards:
            fq, absent, cols = read_card(c)
            if fq in NOT_TABLES or "." not in fq:
                continue
            ds = ".".join(fq.split(".")[:2])
            if not any(ds == f"{p}.{d}" for p, dl in DATASETS.items() for d in dl):
                unchecked.append(fq)
                continue
            is_live = fq in live
            if is_live and absent:
                wrong_absent.append(fq)
            if not is_live and not absent:
                wrong_live.append(fq)
            if is_live:
                have = live[fq]
                for name, typ in cols:
                    if name not in have:
                        bad_cols.append((fq, name, "no such column"))
                    elif typ.strip() and not have[name].startswith(typ.strip()[:6]):
                        bad_cols.append((fq, name,
                                         f"card says {typ.strip()}, live is {have[name]}"))
        report.append(f"Cards: {len(cards)}; not checkable here: {len(unchecked)}")
        report.append(f"  card claims live but table is absent: {len(wrong_live)}")
        report.append(f"  card says absent but table is live:   {len(wrong_absent)}")
        report.append(f"  column problems:                      {len(bad_cols)}")
        for fq in wrong_live:
            report.append(f"  CLAIMS LIVE, ABSENT: {fq}")
        for fq in wrong_absent:
            report.append(f"  SAYS ABSENT, IS LIVE: {fq}")
        with (out / "card_columns.tsv").open("w") as fh:
            for fq, name, why in bad_cols:
                fh.write(f"{fq}\t{name}\t{why}\n")
        for fq, name, why in bad_cols[:60]:
            report.append(f"  COLUMN {fq}.{name}: {why}")

    text = "# Package check\n\n" + "\n".join(report) + "\n"
    (out / "REPORT.md").write_text(text)
    print("\n" + text)
    return 0


if __name__ == "__main__":
    sys.exit(main())
