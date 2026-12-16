## Build plan

Get a thin version working end to end first, then improve it in experiment rounds; you may reorder steps if you record why in `DECISIONS.md`.

**Step 1: Foundation**

- [ ] Repo skeleton, `CLAUDE.md`, `PLAN.md`, `DECISIONS.md`, `CHANGELOG.md`, plugin registries, YAML config loader; library choices, naming and README rules, and make check (lint, tests, leak tests)
- [ ] Research sub-agents and reviewer sub-agents in `.claude/agents/`, each repeating the key rules
- [ ] First research round on the open questions; write `docs/research/*.md` with citations

**Step 2: Simulated data**

- [ ] Simulator for every table in the data contract, with exact names and types and realistic journeys
- [ ] Local SQL engine (DuckDB or an emulator) that runs the same SQL as BigQuery

**Step 3: Feature pipeline**

- [ ] Spec format and backfill driver in the same style as the reference pipeline (`name@N`, cadence, lookback, as-of, known-from)
- [ ] Item, brand, subcategory, category features; text embeddings of names and descriptions
- [ ] Customer repeat-buy and windowed features (15, 30, 90, 120, 365 days)
- [ ] Geo features by ZIP, dated
- [ ] Labels and targets with their windows and availability masks: one all-dates SQL query per label, each checked against a slow Python reference; item deal and campaign-target signals per customer and item; PSPC as an input feature
- [ ] Leak and backfill tests

**Step 4: Sequence builder**

- [ ] Sessions (about 6 hours), browse and basket sets, event tokens, time features, availability flags
- [ ] Prior tokens (geo, window aggregates, history blocks) built as of each window start
- [ ] Packed, sharded training files

**Step 5: First model, end to end**

- [ ] First model, owner\_prior.yaml: item encoder, attention pooling, causal transformer, one-pass training at every position, next-basket and 14-day heads, subcategory head, transition head
- [ ] Baselines: TIFU-KNN, personal top-frequency, a tree model on the same windowed features
- [ ] Evaluation split by repeat vs new items and by history length; CPU end-to-end test passes

**Step 6: All heads and cold start**

- [ ] Price point, attributes, private brand, 1P/3P, channel, delivery, quantity, spend per category, transitions, campaign response, unsubscribe, Walmart+ sign-up; uplift head with eligible-but-not-sent events
- [ ] Geo encoder pre-training; history hiding; cold-start evaluation
- [ ] Residual over frequency and surprise-weighted loss

**Step 7: Experiment rounds**

- [ ] Make every open question a ready-to-run experiment YAML and run each at small scale on CPU with the simulator; agent\_proposed.yaml runs end to end and the repo default is chosen and explained
- [ ] Starting YAMLs per GPU type (H200, A100, L4) and a speed-measuring script for us to run

**Step 8: Production**

- [ ] Batch scoring and dated embedding export; model registry; model card
- [ ] Final report: what works, what did not, and what to try next


**Before training: re-run the sampling comparison with the casual tier** (`docs/experiments/scripts/py/05_simple_rule.py`) and update the measured rates in `configs/experiments/owner_prior_defaults.yaml`. See `docs/experiments/DECISION_LOG.md` section 1.


## Added 2026-12-16: browsing is real now

Before building any browse feature, read `docs/data_reference/BROWSING_SOLVED.md` and
`docs/features/BROWSE_FEATURES_AND_LABELS.md`. In short: the session view is readable from
2023-03-15, add-to-cart is a label as well as an input, there are still no item ids and no
search terms, and identification is uneven (app about 93-96 in 100 sessions, website about
22-28 in 100), so every browse result needs the app-share feature and the browse-off
ablation beside it.
