# Customer journey transformer

Goal: one customer embedding (with a geo cold-start embedding built in) that learns how casual customers became active, trained as a causal transformer over each customer's full history, with multitask heads. Built on simulated data with Walmart's real table and column names; we run it on real BigQuery later.

## Read first
0. **`AGENTS.md` before writing any pipeline code.** It is how every data pipeline here is
   built: pool first, one time axis, window functions instead of a join per anchor date,
   measured byte caps, resumable chunks, missing is never zero, settings in YAML, nothing
   run by hand. This file says what the data is; `AGENTS.md` says how the code is written.
1. `docs/brief/BRIEF.md` in full (its section "Rules that settle conflicts" wins over anything else), then the other files in `docs/brief/` by number, then `PLAN.md`.
2. `docs/brief/02_data_contract_tables.md` for every table and column.
3. `docs/research/` for the research done so far (starting points, not final answers).
4. `reference/customer-modeling-platform/` is the existing pipeline: reuse its spec format, names, backfill driver and leak guard design.

## Rules (never relax)
- No time leaks: every input, prior token and normalizing statistic uses only data known before its cutoff. Labels are NULL until their window closes.
- Never read customer buckets 10-19 or 160-179. Bucket = MOD(ABS(FARM_FINGERPRINT(CAST(cust_uniq_id AS STRING))), 1000). Enforce in code.
- Banned inputs: ethnicity, race, language, religion and sensitive demographic tables. Health purchases are allowed.
- Browsing is input only: we never predict views, clicks or searches, and there is no browse-then-buy task. Default browse inputs are views, searches and add-to-cart. One optional add-to-cart head exists (off by default, weight 0.5). Predictions for session t read only sessions up to t-1.
- All SQL is BigQuery Standard SQL with real names; project and dataset names come from config.

## How to work
- Build two designs on one codebase: configs/experiments/owner_prior.yaml (our design in the brief, fully implemented) and configs/experiments/agent_proposed.yaml (your own best design). Both run end to end; differences explained in DECISIONS.md. You choose the default and say why.
- Whatever model wins runs through the same production pipeline: features, sequences, train, evaluate, register, score, export dated embeddings.
- Label definitions and windows are fixed (change only with our approval). Task weights in owner_prior.yaml are ours; other YAMLs may change or learn them. Transitions get the highest weight.
- Train every labeled position in one forward pass; never recompute per snapshot date. Feature representation is open: research and test it.
- Everything is pluggable and YAML-driven; the whole chain runs end to end on CPU with the simulator.
- Keep `PLAN.md` ticked, `DECISIONS.md` (every choice and why) and `CHANGELOG.md` (every table, feature, model, experiment added) current.
- Use research sub-agents and an independent reviewer sub-agent (`.claude/agents/`) for each step. Senior-team quality: cohesive, typed, tested, documented.
- Intuitive, plain names for everything (files, modules, YAML keys, tables, metrics); a short plain README per module.
- Use standard, well-proven libraries first (PyTorch, Hugging Face, sentence-transformers, Polars/pandas, PyArrow, DuckDB, SQLGlot, google-cloud-bigquery, Pydantic, Hydra/OmegaConf, MLflow, pytest, Hypothesis).
- Code you write yourself gets thorough unit, functional (realistic simulated data), property-based and leak tests.
- Write in plain, everyday English.

## Real-data reference books (read before writing any SQL)
- docs/data_reference/DATA_REFERENCE.md and tables/*.md: 419 table cards with live columns, types and dates.
- docs/features/FEATURE_RECIPES.md: every feature, its real source columns, formula, dates, as-of rule and generic SQL.
- docs/labels/LABEL_DATES_AND_BATCHES.md: every label's anchors and dates, generic queries L01..L08, batch plan.
- Live table and column names win over spec names in reference/. The brief section "Checked against live BigQuery" wins over other brief lines.

## Where the defaults come from
- `docs/experiments/DECISION_LOG.md`: every default setting, the options compared, the measured numbers, the choice and the reason. Read it before changing a default.
- `docs/experiments/`: the studies behind it (transition shares, sampling v1 and v2, the joint 16-task design, loss weighting, Walmart+ codes) plus the scripts under `scripts/`.
- `configs/experiments/owner_prior_defaults.yaml`: the defaults as YAML, generated from that work.
- If you change a default, add a dated entry to DECISION_LOG.md with your evidence. Do not change one silently.


## Browsing (changed 2026-12-16 — read before writing any browse code)

- The real source is the view `wmt-ecommerce-operations.annie.genai_ecomm_session_daily_summary_v_vw`, one row per session, from 2023-03-15. The 403 was only on the base table.
- Join `cust_id` to `persona_labeling_scratch.idmap_pcid_all_v1.pg_cust_id`, which carries `cust_uniq_id`. Bucket rules apply as normal.
- Copy each day once into `campaign_raw.browse_sessions_v1` and build features from that copy. The base is external: a dry run shows 0, a bucket filter does not shrink the scan, and naming only the columns you need is the difference between about 20 GB and about 85 GB a day.
- Always drop bot, internal and duplicate sessions first, and record how many rows that removed.
- Add-to-cart is a label now, not just an input (`heads.add_to_cart.enabled: true`, weight 0.5). Views, clicks, searches and page types are still never targets.
- No item ids and no search terms. Clicks, impressions and searches are counts per session.
- Identification is uneven: app sessions about 93-96 in 100 carry a customer id, website about 22-28 in 100. Carry the app share of sessions as a feature, and re-run the cold-start slices with browse features off to show how much of any gain is really identification.
- Specs: `docs/data_reference/BROWSING_SOLVED.md` and `docs/features/BROWSE_FEATURES_AND_LABELS.md`.

## T52 customer-level inputs (added 2026-12-16 — read before writing any T52 code)

The raw per-customer T52 SQL now lives in `docs/data_reference/t52_customer_reference/`.
Read its `README.md` first. Five SQL files, all reference only — nothing was run.

- Private label **is** in T52, for store, online and omni (`*_purchase_subseg_PRIVATE_LABEL`
  and its status and active-week columns). Earlier notes said it was not; they were wrong.
- 13 blocks carry a subsegment, a status and an active-week count: store, store FOOD,
  store PRIVATE_LABEL, online, online FOOD, online PRIVATE_LABEL, online OPD,
  online SCHEDULED_DELIVERY, online SCHEDULED_PICKUP, online EXPRESS_DELIVERY, omni,
  omni EBT, browse_app. Walmart+ has status text only, no tier and no active weeks.
- Tier is the first digit of any `*_subseg` text. It counts Saturday-start weeks with at
  least one purchase in the 364 days ending on the snapshot: 0 none, 1 = 1-11 weeks,
  2 = 12-23, 3 = 24-47, 4 = 48 or more.
- **As-of rule.** For an anchor day A use the latest snapshot with `snapshot_end_dt`
  strictly before A. Never join every anchor to one fixed snapshot.
- **The paired table's `post_*` and `*_change` columns look one year AFTER the snapshot.**
  They are future data for any anchor before `snapshot_end_dt + 364`. Use them as labels
  only. For moves a model may see, rebuild from
  `t52_lastyear_transitions_reference.sql`, which only looks backward.
- Never use the paired snapshot 2025-07-25: its post side is empty, so every customer
  reads as churn.
- A customer with no activity in the 364 days is not in the snapshot at all. Missing is
  not zero; last-year transitions read a missing row as tier 0.
- These files read customer buckets 0-9 and 20-119. Keep those ranges.

## Column traps, measured (added 2026-12-17 — read before writing SQL)

You cannot check your own SQL if you have no BigQuery access. These were all measured.
Each one fails silently, with no error message:

- **`bstc_dup_ind` is not a flag.** It is a STRING of dates. Never filter on it.
- **`checkout_ind` is a STRING** holding `'0'` and `'1'`. Write `= '1'`. The neighbouring
  `a2c_ind` and `purchase_ind` are INT64 and take `= 1`.
- **`agg_lvl` in `GENAI_CSD_ITEM_WITH_ORDERS` is always `'ITEM'`.** Filtering for
  `'TOTAL'` matches nothing and builds an empty table without error.
- **`window` is a real column name in six of our tables** and a BigQuery reserved word.
  Write `` `window` ``. So are `group`, `rows` and `exists` elsewhere.
- **`membership_wplus_end_ind` is not churn.** It was 1 for every active member.
- **The browse bot filter removes 30.3% of website sessions and 0% of app sessions.**
  Checking it on app data alone tells you it does nothing. It does not.
- **94 plausible T52 column names do not exist.** `store_purchase_gmv_FOOD` is real;
  `store_purchase_gmv_EBT` is not. Take names from the cards, never from the pattern.

Proved rather than assumed:

- `MOD(ABS(FARM_FINGERPRINT(CAST(customer_id AS STRING))), 1000)` reproduces the stored
  `customer_bucket` exactly, on 135,328,828 rows, 0 mismatches.
- Walmart+ state: paying = `membership_wplus_paid_status = '1. ACTIVE'`; trial = status
  ACTIVE and paid status INACTIVE; lapsed = status INACTIVE and `prior_ind = 1`.

Re-check anything here with `tools/verify_pack.py` and `tools/check_columns.py`.
Full account in `VERIFICATION.md`.
