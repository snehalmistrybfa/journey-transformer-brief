#!/usr/bin/env python3
"""Check the column names used in SQL against the live column list.

A dry run only works on a complete query. Many recipes are written as partial
snippets, and a snippet still names tables and columns that must be right. This
script reads each file, finds the tables it reads, and checks every identifier
that looks like a column against the real columns of those tables.

It errs toward silence: a name is only reported when it is not a live column of
any table in the file, not a name the file defines itself (a CTE, an alias, a
column it creates), and not a SQL keyword or function.

    python3 tools/check_columns.py --columns /tmp/verify/columns_live.tsv \
        --paths docs configs
"""

from __future__ import annotations

import argparse
import pathlib
import re
import sys

TABLE_REF = re.compile(r"`((?:[a-z0-9-]+\.)?[A-Za-z0-9_]+\.[A-Za-z0-9_]+)`")
# an unqualified or alias-qualified identifier
IDENT = re.compile(r"\b(?:[A-Za-z_][A-Za-z0-9_]*\.)?([a-z_][a-z0-9_]{2,})\b")
DEFINED = re.compile(r"\bAS\s+([A-Za-z_][A-Za-z0-9_]*)", re.I)
CTE = re.compile(r"(?:WITH|,)\s*([A-Za-z_][A-Za-z0-9_]*)\s+AS\s*\(", re.I)

KEYWORDS = set("""select from where group by order having limit offset as on and or not in is null
true false case when then else end with union all distinct inner left right full outer join cross
over partition range rows between unbounded preceding following current row and interval day month
year week date datetime timestamp string int64 float64 bool bytes numeric array struct any value
cast safe_cast extract if ifnull coalesce nullif least greatest abs round floor ceil div mod
sum avg min max count countif array_agg string_agg approx_quantiles percentile_cont stddev variance
lag lead first_value last_value nth_value row_number rank dense_rank ntile
date_add date_sub date_diff date_trunc unix_date parse_date format_date last_day
timestamp_add timestamp_sub timestamp_diff timestamp_trunc current_date current_timestamp
concat substr length lower upper trim ltrim rtrim replace split regexp_contains regexp_extract
regexp_replace starts_with ends_with lpad rpad repeat reverse
farm_fingerprint md5 sha256 to_hex generate_uuid rand
unnest exists create table view model options temp temporary replace insert into values
exp ln log log10 pow power sqrt sign greatest ieee_divide
asc desc nulls ignore respect window qualify using natural recursive
desc enum tablesample percent repeatable
partitionby orderby""".split())


def load_columns(path: str) -> dict[str, set[str]]:
    live: dict[str, set[str]] = {}
    for line in open(path):
        f = line.rstrip("\n").split("\t")
        if len(f) >= 2:
            live.setdefault(f[0], set()).add(f[1])
            # also key by dataset.table, so a reference without the project works
            live.setdefault(".".join(f[0].split(".")[1:]), set()).add(f[1])
            live.setdefault(f[0].split(".")[-1], set()).add(f[1])
    return live


def strip_noise(text: str) -> tuple[str, list[str]]:
    """Remove comments, string literals and backticked names.

    Without this the scan reads prose out of comments and values out of string
    literals and reports them as unknown columns. The backticked table names are
    returned separately, because the words inside them are not columns.
    """
    tables = TABLE_REF.findall(text)
    text = re.sub(r"/\*.*?\*/", " ", text, flags=re.S)
    text = re.sub(r"--[^\n]*", " ", text)
    text = re.sub(r"'(?:[^'\\]|\\.)*'", " 'LIT' ", text)
    text = re.sub(r'"(?:[^"\\]|\\.)*"', ' "LIT" ', text)
    text = re.sub(r"`[^`]*`", " BQNAME ", text)
    text = re.sub(r"@[A-Za-z_][A-Za-z0-9_]*", " PARAM ", text)  # @from, @snapshot
    return text, tables


def check(text: str, live: dict[str, set[str]]) -> tuple[list[str], set[str], set[str]]:
    text, tables = strip_noise(text)
    known: set[str] = set()
    unknown_tables: set[str] = set()
    for t in tables:
        if t in live:
            known |= live[t]
        else:
            short = ".".join(t.split(".")[1:]) if t.count(".") == 2 else t
            if short in live:
                known |= live[short]
            else:
                unknown_tables.add(t)
    if not tables:
        return [], set(), set()
    # names the file makes itself
    self_made = {m.lower() for m in DEFINED.findall(text)}
    self_made |= {m.lower() for m in CTE.findall(text)}
    # a bare word straight after FROM or JOIN is a CTE or alias
    self_made |= {m.lower() for m in
                  re.findall(r"\b(?:FROM|JOIN)\s+([A-Za-z_][A-Za-z0-9_]*)\b", text, re.I)}
    bad = []
    for name in sorted({m.lower() for m in IDENT.findall(text)}):
        if name in KEYWORDS or name in self_made or name in known:
            continue
        if name.startswith(("syn_", "tmp_", "my_")):
            continue
        bad.append(name)
    return bad, unknown_tables, known


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--columns", required=True)
    ap.add_argument("--paths", nargs="+", default=["docs"])
    ap.add_argument("--root", default=".")
    a = ap.parse_args()
    live = load_columns(a.columns)
    root = pathlib.Path(a.root)
    files: list[pathlib.Path] = []
    for p in a.paths:
        files += sorted((root / p).rglob("*.sql"))
    total_bad = 0
    total_unknown = 0
    waiting = 0
    for f in files:
        text = f.read_text(errors="replace")
        bad, unk, known = check(text, live)
        # If none of the tables a file reads exists yet, the columns cannot be checked
        # at all. Say that once, rather than listing every column as unknown: on a
        # pipeline whose own outputs are its inputs, that noise hides the real problems.
        # Any missing table makes the column check unreliable: a name we cannot find
        # might be a real column of the table we cannot read. Report the missing tables
        # and stop there, rather than guessing.
        if unk:
            print(f"\n{f.relative_to(root)}")
            print(f"   columns not checked: {len(unk)} of its table(s) do not exist yet")
            for tn in sorted(unk):
                print(f"      waiting for: {tn}")
            waiting += 1
            total_unknown += len(unk)
            continue
        if bad:
            if not unk:
                print(f"\n{f.relative_to(root)}")
            print(f"   columns not found in the {len(known)} live columns of its tables:")
            for n in bad:
                print(f"      {n}")
            total_bad += len(bad)
    print(f"\n==== files: {len(files)}; checked: {len(files) - waiting}; "
          f"waiting for tables that do not exist yet: {waiting}; "
          f"tables not live: {total_unknown}; unmatched column names: {total_bad}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
