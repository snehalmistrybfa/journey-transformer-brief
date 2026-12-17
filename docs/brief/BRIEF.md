# Customer journey transformer: build brief for Claude Code

Dec 16, 2026 · @Snehal

## How to use this brief

This brief tells a cloud Claude Code session how to build, from scratch, a production-ready project: a feature pipeline, a transformer customer model, experiments and model versioning, all on simulated data with Walmart’s real table and column names.

**What is fixed and what is open**

- **Fixed (the owner’s requirements):** the goal, the no-leak rules, every simple signal given to the model as input, a swappable architecture driven by YAML, end-to-end tests on simulated data, and a change log of everything built.
- **Starting defaults (from our research, with citations):** geo and history as prefix tokens, attention pooling for baskets and browsing, a residual over the frequency baseline, a surprise-weighted loss. They are good first choices, not final answers.
- **Open (yours to research and change):** every default can be tested and replaced, including swapping the transformer for a totally different model. Run your own literature search with sub-agents, and change the build order if you find a better one. Record why in `DECISIONS.md`.

**Suggested repo layout**

```
repo/
  CLAUDE.md            # short: goal, rules, "read PLAN.md first"
  PLAN.md              # the build plan below, as checkboxes you tick
  DECISIONS.md         # every choice you make and why
  CHANGELOG.md         # every table, feature, model and experiment you add
  docs/brief/          # this brief, split by section
  reference/           # snapshot of the existing customer-modeling-platform code + journey design docs
  .claude/agents/      # research and reviewer sub-agents, each repeating the key rules
```

**Kickoff prompt (paste into the cloud session)**

```text
Read CLAUDE.md, then docs/brief/ in order, then PLAN.md. Build the project step by step on simulated data.
Use sub-agents for research and for an independent review of each step. Keep PLAN.md, DECISIONS.md and
CHANGELOG.md current. Everything must run end to end on CPU with the simulated data before you call a step done.
```

**Reference code:** `reference/customer-modeling-platform/` holds the existing pipeline: table specs with SQL, the backfill driver, labeling, settings and tests. Reuse its names, spec format and rules. The new project should feel like the same system.

**Access:** the session has full access, including the network, web search and package installs.

**Your code will run on our real data.** We will take this repo, point it at our BigQuery project and run it ourselves. So:

- Write all SQL as BigQuery Standard SQL, with the real table and column names; dataset and project names come from config, never hard-coded.
- The local engine for simulated data must run those same SQL files, through a thin translation layer, not a second copy of the logic.
- Keep every BigQuery-specific piece (partition filters, `_TABLE_SUFFIX`, `QUALIFY`, arrays and structs) working on both sides, and list any gap you could not close in `DECISIONS.md`.
- We expect to fix small things when we move to real data. Make that easy: small modules, clear errors, one place for each setting.

**Quality bar:** write it as a senior team would ship it: cohesive, consistent names, typed, tested, documented, with no dead code or half-built paths. Use reviewer sub-agents on every step before you call it done.

**What is decided and what is open**

| Area | Status |
| --- | --- |
| Labels and targets: definitions, windows, availability, and the weights we give each task and example | **Decided by us, as defaults.** Implement them as written. Every weight and window is a YAML setting, so we can change them and run experiments on them; propose changes in `DECISIONS.md`. |
| No-leak rules, banned inputs, bucket rules | **Decided.** Never relax them |
| Feature representation: items, brands, baskets, browsing, events, time, geo, prior history, pooling, backbone, losses | **Open.** This is where we want your research and experiments; our defaults are starting points |

**Starter package:** journey-transformer-build.zip (repo skeleton: CLAUDE.md, PLAN.md, DECISIONS.md, this brief, the live data reference with 419 table cards, the feature recipe book, the label dates and batch plan, research notes, reference code). Synced with brief revision 57, plus docs/experiments/ (DECISION\_LOG.md: how every default was chosen, with the studies and scripts behind it) and configs/experiments/owner\_prior\_defaults.yaml.

Newest upload (use this one): journey-transformer-build.zip

**Your job is to write the code, end to end.** We run the real experiments. Every part (features, labels, weights, sampling, model, losses, training, evaluation, export) is flexible and set by YAML, and the whole chain runs on the simulator before you hand it over.

**Two designs, one codebase: ours and yours.** The research and design in this brief are what we think. You must build all of it, as plugins, even where your research points elsewhere.

| Config | What it holds | Must |
| --- | --- | --- |
| `configs/experiments/owner_prior.yaml` | Our design exactly as written here: attention-pooled baskets and browsing, repeat and recency signals as inputs, window-aggregate and history-block prior tokens, the geo token, our feature choices, labels and weights | Be fully implemented and run end to end |
| `configs/experiments/agent_proposed.yaml` | Your own best design from your research: any choice of pooling, history, geo, backbone, losses, features | Run end to end on the same pipeline, with each difference from ours explained in `DECISIONS.md` |
| More YAMLs | Any mix of the two, one change at a time | Need no code changes, only YAML |

- Pick which design is the default yourself, and say why. Both stay selectable.
- Every block in either design (basket pooler, recency and repeat features, prior tokens, geo encoder, feature groups, backbone, heads, losses, sampling) is a named plugin with its settings in YAML.
- Whatever model wins, it runs through the same production pipeline: build features, build sequences, train, evaluate, register the model version, score and export the dated embeddings. No experiment-only side path.

## Rules that settle conflicts

If anything later in this brief seems to disagree with this section, this section wins.

### Who does what

- You write all the code and prove it runs end to end on CPU with the simulator: every experiment YAML runs at small scale. GPU YAMLs (H200, A100, L4) and a speed-measuring script are written but run later by us.
- `owner_prior.yaml` is our design exactly as written, with our task weights. `agent_proposed.yaml` and any other YAML may change weights, windows-as-features, pooling, backbone and losses, with the reason in `DECISIONS.md`. Label definitions and label windows change only with our approval. Every design uses the same pipeline, no-leak rules and evaluation.
- “Default” anywhere in the model design means “the starting choice in `owner_prior.yaml`”. You pick which YAML is the repo default and say why.
- Read order: `CLAUDE.md`, then `docs/brief/BRIEF.md` in full, then the other files in `docs/brief/` by number, then `PLAN.md`.

### Targets and labels

- **PSPC is an input only, never a target.** The spend target is spend per category and department in a future window.
- **Credited (attributed) orders are not used**, as label or feature. Campaign response = open, click, any order, spend, net spend, unsubscribe.
- **Windows:** next purchases 14 and 30 days; transitions, spend and Walmart+ sign-up 30 and 91 days (`label_walmart_plus_paid_signup_within_{30,91}d`); campaign outcomes 14 and 30 days; opens, clicks and unsubscribes 2 and 7 days. PinnerFormer used 28 days; we use 14 and 30.
- **Transitions** = `label_stage_move_within_{30,91}d` with four classes: grow, stay, decline, go\_inactive (“growth” = grow, “churn” = go\_inactive). Anchored on sampled anchor days, not calendar months.
- **Labels with no clean data today** (build, simulate, mask on real data): Walmart+ paid sign-up; per-campaign-type outcomes; opens and clicks before 2025-08-03; unsubscribes outside 2025-12-01 to 2026-05-15.
- **Unsubscribe label:** `label_campaign_unsubscribe_within_{2,7}d` from `crm_unsubscribes_daily_v1` and `crm_activity_daily_v1`; weight 1.0.
- **Label names:** new labels follow `label_<scope>_<what>_within_<N>d`. The existing `label_any_order_within_14d` (campaign\_outcomes@4) keeps its name; use campaign\_outcomes@6 for spend and net spend.
- **Anchor days:** read them from `customer_day_rows_v2`; their inverse-probability weight is used in evaluation, and optionally in the loss (YAML).
- **NULL rule for transitions:** NULL when the start window or the 365-day lookback reaches before 2024-06-01.
- **Task weights:** any target not listed in the weight table gets 1.0 (quantity, unsubscribe, journey stage, first basket from geo).
- **Surprise weight (default):** weight = min(-log(frequency-baseline probability of the item), 5), in YAML.
- **Channel classes:** store, online pickup, online delivery, online shipping (from `fulfillment_method` and `fulfillment_type_id`); device (app or web, from `marketing_vehicle` where present) is a separate target.
- **Price point:** the item’s price-tier quartile within its subcategory (by median price). **Attributes:** the columns of `item_attributes_v1` (brand type, private label, pack and size fields where present).
- **Uplift head:** treatment = a campaign send event; control = eligible customers not sent in the same period, from the holdout or split fields in `campaign_sends_v6` (`split_role`) where present. Method in `owner_prior.yaml`: a treatment token plus outcome heads, compared with a two-model baseline. Metric: Qini and uplift at top 10% and 30%.

### Data and splits

- **Customer id:** tables carry `customer_id` and `customer_bucket`. The bucket comes from `cust_uniq_id`; filter on `customer_bucket` and never recompute it differently.
- **Splits:** train buckets 0-4 and 20-99; early stop 5-6; tuning 7-8; calibration 9. Pool 120-159 is not used for training rows. Spare 100-119 and buckets 180-999 are not used unless we approve. **Final test:** a time split, the last 3 months of each simulated or real range on buckets 7-9, plus a cold-start test on customers with 0-2 baskets. Never read 10-19 or 160-179.
- **Sessions:** a session is a run of visits each starting no more than 6 hours after the previous one (`session_gap_hours: 6`).
- **Recent history:** the last N sessions as raw tokens (`recent_session_count`, start 512, test 1024), up to 3 tokens each, plus prior tokens. The “about 2,000 baskets” figure applies only to the two-level alternative.
- **Browsing is an input, and add-to-cart is also a label (changed 2026-12-16):** browsing is always an input. We predict what customers buy, never what they view or search, and there is no browse-then-buy task. **Add-to-cart is now a real head, on by default** (`heads.add_to_cart.enabled: true`, weight 0.5), because the session source gives a clean per-session add-to-cart count: it predicts whether the customer adds to cart in session t, and how many lines, from sessions up to t-1 only. Browsing sits together with buying inside each past session as input. Predictions for session t read only sessions up to t-1 (their browsing, baskets and events), plus calendar facts for session t known in advance. The default browse inputs are the session action counts (add-to-cart, item clicks and impressions, page views by type, funnel steps, orders placed), the device (app or web) and the marketing channel that started the session; other actions are optional input groups, switched on in YAML.
- **Windows as features:** purchase windows 15, 30, 90, 120, 365 days; campaign history 7, 30, 90, 365 days; both in YAML.
- **Next-purchase source:** `purchase_lines_health_free_v1` to 2026-08 plus the with-health order lines from 2025-09; prefer the with-health lines where both exist and record the switch date.
- **Names:** logical `layer.name@N` = BigQuery `<dataset>.<name>_vN`; raw = campaign\_raw, features.level\_1 = campaign\_features\_level\_1, features.level\_2 = campaign\_features\_level\_2, labels = campaign\_labels, training = campaign\_training.
- **Frozen copies:** a table copied once on date K feeds only rows with as-of date after K.
- **Journey SVD:** a fixed matrix factorization of the purchase families, 44 input columns to 32 outputs; reuse it as an input, do not refit.

### Model and outputs

- **Geo:** the geo encoder is first pre-trained to predict each ZIP’s purchase mix; in the main model, the GEO token’s output predicts the customer’s first basket.
- **Item vocabulary:** the top 100,000 items by distinct buyers in the 365 days before the training window starts (count in YAML).
- **Text embeddings:** start with a small sentence-transformers model (for example `all-MiniLM-L6-v2`, 384 numbers); the model name is in YAML.
- **Campaign label trust:** use the trust column and values in `reference/customer-modeling-platform/tables/features/level_2/campaign_labels_v2/label_output.yaml`; “confirmed” means two labelers agreed on the department.
- **Customer embedding at a date:** the output at the last token known before that date, from a forward pass with no labels. The geo-only embedding is the GEO token’s output with all history removed.
- **Metrics:** Recall@K and NDCG@K for items (K = 10, 20, 100, in YAML), split repeat vs new; AUC and log-loss for yes/no heads; macro-F1 and log-loss for transitions; RMSE and MAE for spend; calibration error for every probability head.
- **“Also required” items are required. “More ideas to try” are optional:** build each as a plugin only if time allows, after Step 7.
- **Campaign info and Braze copies:** `segr_campaign_info_v1` and the Braze message copies are not in the data contract; simulate their fields (campaign id, what, message text, why, rule, audience, receivers, send date) and leave the real table name in config.

## Overview and goal

Build one customer embedding, with a cold-start embedding built in, that learns how casual customers became active ones, and use it to predict what every customer does next.

**Why:** most Walmart customers are casual, with little history. Power customers were once casual too. Their journeys show which steps turn a casual customer into an active one. The model should learn those journeys and apply them to today’s casual customers, starting from their ZIP code alone if that is all we have.

**What the embedding must predict (multitask heads)**

| Group | Targets |
| --- | --- |
| Next purchases | next basket; everything bought in the next 14 and 30 days; subcategory and category (multi-label); exact item; quantity |
| How they buy | price point within each subcategory; item attributes within a subcategory; private brand vs national brand; 1P vs 3P; channel (app, web, store, online) overall and per subcategory; delivery method (same day, next day, pickup, shipping) and which subcategories go with which method |
| Spend | spend per category and department in a future window (PSPC, an outside score, is an input only) |
| Journey | stage move within 30 and 91 days of an anchor day: grow, stay, decline, go inactive (the most important target) |
| Campaigns | response to a campaign (open, click, any order, spend, unsubscribe) by campaign type, and campaign effect (uplift); Walmart+ sign-up. Credited orders are not used |

**The bar the model must clear**

- Simple “buy again” methods are very strong at next-basket prediction. So every simple signal (repeat frequency, recency, usual gaps, windowed spend) goes into the model as an input.
- The transformer earns its place on what frequency cannot do: new subcategories, price point, attributes, channel and delivery choices, and casual customers with little history.
- Every result is reported against TIFU-KNN and personal top-frequency, split into repeat items vs new items, and by history length (0, 1-2, 3+ baskets).

**Deliverable:** a pluggable, production-ready repo with a feature pipeline, simulated data, model code, experiment tracking, model versioning and end-to-end tests that run on CPU. GPU runs (L4, A100, H200) happen later on our own machines.

## Data contract

The simulator and the pipeline use the same 247 table specs as our real system, with their real names, columns, keys and date ranges; the full list with columns is in `docs/brief/02_data_contract_tables.md` and the specs themselves are in `reference/`.

### How a table is described

- Every table has a `spec.yaml`: name, version, layer, status, time type, partition column, cluster columns, grain (key columns), `known_lag_days` and inputs. Each input has a table, `lookback_days`, `known_from` and an optional read window.
- Its `README.md` names the BigQuery table; `tables/CATALOGUE.md` lists every table with what one row means.
- Datasets: `campaign_raw`, `campaign_features_level_1`, `campaign_features_level_2`, `campaign_labels`, `campaign_training`, `campaign_models`, `campaign_ops`.

### Source groups

| Group | Main tables |
| --- | --- |
| Purchases and orders | purchase\_lines\_health\_free, purchase\_lines\_older\_with\_health, store and online order lines (with and without health), online fulfilment lines, order-line price and delivery |
| Items and catalog | item attributes, item price state weekly, item deal share, brand and category hierarchy, campaign category map |
| Browsing | annie.genai\_ecomm\_session\_daily\_summary\_v\_vw (one row per session, the real source), idmap\_pcid\_all\_v1 to join it, daily\_customer\_browsing (site totals, fallback) |
| Campaigns and CRM | campaign send history, crm\_activity\_daily and slim, crm\_engagement\_daily, crm\_campaign\_daily, crm\_order\_campaign\_map, unsubscribes, push opt-in, program windows |
| Membership and payment | customer\_track\_snapshot (Walmart+ status), daily customer activity, tender and household fields |
| Geo (ZIP, ZCTA, county) | g1\_zcta (about 120 columns, 33,791 rows), irs\_soi\_zip, usda\_ruca\_zip, zbp\_zip, food\_access, fema\_nri, fema\_declarations, bls\_laus\_county, noaa\_normals, store\_comp, store\_points, census\_zcta\_county, cdc\_places |
| Features | level 1 daily and monthly customer features (category activity, order days, spend by business unit, browsing); level 2 customer journey families (purchase history, category affinity, deals, past response, send fatigue, campaign context, calendar season, membership, payment and household, last year, journey behavior) |

### Date coverage (observed partition ranges)

| Table | Dates |
| --- | --- |
| purchase\_lines\_health\_free@1 | 2024-06 to 2026-08 |
| purchase\_lines\_older\_with\_health@1 | 2024-06 to 2025-08 |
| store and online order lines with health@1, online fulfilment@1 | 2025-09 to 2026-11 |
| legacy csol\_v4 sources | 2023-08-01 to 2026-12-14 |
| daily\_customer\_browsing@4 (fallback only) | 2025-08-01 to 2026-08-31 |
| annie.genai\_ecomm\_session\_daily\_summary\_v\_vw (the real browsing source, per session) | 2023-03-15 to at least 2026-12-10 (2023-01-15 returns nothing) |
| crm\_activity\_slim@1 | 2024-12-01 to 2026-11-17 |
| crm\_engagement\_daily@1 | 2025-08-03 to 2026-10-31 |
| crm\_campaign\_daily@1 | 2025-01-01 to 2026-11-15 |
| crm\_order\_campaign\_map@1 | 2024-02-01 to 2026-12-10 |
| crm\_activity\_daily@1, crm\_unsubscribes\_daily@1 | 2025-12-01 to 2026-05-15 |
| daily\_customer\_push\_optin@1 | 2026-07-30 to 2026-08-31 |
| customer\_track\_snapshot@1 (membership) | 2024-05-03 to 2026-07-31, ten snapshots only |
| daily\_customer\_activity\_with\_health@1 | 2025-03 to 2026-11 |
| monthly\_customer\_spend\_by\_business\_unit@1 | 2025-08 to 2026-10 |
| geo\_bls\_laus\_county | 2024-11 to 2026-10 |
| geo\_fema\_declarations | 2024-09 to 2026-08 |
| other geo tables | one snapshot each, unpartitioned (store map from late 2021) |

The simulator must reproduce these start and end dates, so the model learns from real gaps. A missing source is not zero.

### How long each kind of data exists, and what that means for the design

The sources start and stop at different dates. The design must follow these limits: each task trains only on dates where its label really exists, and each input is flagged when it is absent. Exact first and last dates per table are in `docs/data_reference/` (measured live); the summary:

| Data | Available | Used as | Limitation |
| --- | --- | --- | --- |
| Purchases, health-free lines | 2024-06 to 2026-08 | input and next-purchase labels | longest history; with-health lines split by date (older 2024-06 to 2025-08, store/online 2025-09 to 2026-11) |
| Purchases, legacy csol sources | 2023-08 to 2026-12 | upstream only | need the id map rules; not read directly by the model |
| Browsing, **session level** (add-to-cart, item clicks and impressions, page types, funnel, device, channel) | 2023-03-15 to now (checked; 2023-01-15 returns nothing, so it starts between those two dates) | inputs, **plus the add-to-cart head, now on by default** | about 3 years 9 months. **Coverage is uneven and that matters more than the length:** app sessions are about 93-96 in 100 linked to a customer, website sessions only about 22-28 in 100, so most web browsing is anonymous. Carry the flag per session, never zero-fill, and never read “no browse rows” as “did not browse” |
| Campaign sends | 2024-12-01 to 2026-10 | input and campaign-response labels | no sends before Dec 2024 |
| Email/push opens and clicks | 2025-08-03 to 2026-10-31 | input and open/click labels | about 15 months |
| Unsubscribes | 2025-12-01 to 2026-05-15 | input and unsubscribe label | under 6 months |
| Push opt-in | 2026-07-30 to 2026-08-31 | input only | one month: no head |
| Walmart+ membership snapshots | ten snapshots 2024-05 to 2026-07 | input (status) | sign-up from the proxy (status change in snapshots and member orders); head on, scored as proxy |
| Spend by business unit | 2025-08 to 2026-10 | input |  |
| Geo tables | one snapshot each | input | static |

### Our recommendation: heads only where labels exist, tasks start when their data starts

This is our recommended design; the agent may improve it, but must show why.

- **No head without a label.** A task with no real label source has no head in the real-data YAML (`enabled: false`). Today that is only push opt-in as a target; Walmart+ sign-up trains on its proxy label (see “Use the proxies we have”). The code and the simulator test still exist, so the head turns on the day a source arrives.
- **Each task has its own label window in YAML:** `label_start`, `label_end`, computed from the data (first date with full input lookback and the label source present; last date whose window has fully closed). Recommended starts on real data:

| Task | Labels from | Labels to | Why |
| --- | --- | --- | --- |
| Next basket, next 14/30 days items, spend, new items, price point, channel | about 2024-07 | data end minus 30 days | purchases start 2024-06; needs a little history |
| Transitions (30/91 days) | about 2025-06 | data end minus 91 days | needs 365 days of prior history from 2024-06 |
| Campaign order and spend within 14/30 days, uplift | 2024-12 | send data end minus 30 days | sends start Dec 2024 |
| Open, click within 2/7 days | 2025-08 | 2026-10 | engagement data window |
| Unsubscribe | 2025-12 | 2026-05 | short source |
| Add-to-cart (on by default) | 2023-04 | latest closed day | session browsing window; starts one month after the browse data starts, so the first anchor has history |

- So next-basket training starts earliest and runs longest; campaign tasks join in Dec 2024, transitions mid-2025, open/click in Aug 2025. The backbone learns first from purchases, and later tasks reuse it.

### Training many tasks together efficiently with masks

On most positions most tasks have no label (no send that day, transition window not closed, before a source starts). The model must not waste compute or learn from missing labels.

- **One label mask per task per position** (1 = real label, 0 = none). Built in the data pipeline from `label_start`, `label_end`, coverage status and window closure; stored next to the labels.
- **Masked loss:** for each task, loss = sum of (weight x mask x loss) / max(1, sum of weight x mask). A task with no labels in a batch contributes exactly 0 and no gradient.
- **Skip work:** gather only the positions with mask 1 before running a head (index-select, then the head), so a head with three labelled positions runs on three rows, not the whole batch. Heads with no labelled position in the batch are not run at all.
- **Next basket every position:** next basket has a label at almost every purchase session, so it runs every step; it keeps the backbone trained when other tasks are quiet.
- **Task-aware sampling:** draw batches so every enabled task has a minimum number of labelled positions per batch (YAML `min_labels_per_task`, default 32); oversample customers and dates with rare labels (campaign sends, transitions) using recorded sampling weights, so estimates stay unbiased.
- **Balancing the losses:** task weights from YAML (our defaults above) as the base; optional automatic balancing (uncertainty weighting or GradNorm) switchable in YAML; compare with the fixed weights.
- **Input masks too:** every input group (browsing, campaigns, membership, geo) carries an availability flag per position, so the model learns that “no browsing data” before Aug 2025 is not “no browsing”.
- **Evaluate per task on its own window only:** each task’s test metrics use only dates inside its label window; report the count of labelled rows beside every metric.
- **Tests:** a unit test proves a masked position changes no gradient; a test proves a disabled head adds no parameters to the optimizer; a simulator test turns tasks on at different dates and checks each loss is 0 before its start.

### What our data can and cannot support (read before designing features)

Checked against the live tables (details per table in `docs/data_reference/`). Design only with what is in the “possible” column; items under “not possible” are removed from the defaults, and this table wins over any other line in the brief.

| Area | Possible | Not possible (removed) |
| --- | --- | --- |
| Purchases | line level: item, quantity, price paid, visit time, store, channel, fulfilment, department and category tree; health and non-health; returns | none |
| Browsing | **per session, per day** (`annie.genai_ecomm_session_daily_summary_v_vw`): add-to-cart (1P, 3P, removals, out-of-stock seen), item impressions and clicks, page views by type (search, deals, category, item, home, my-items), the whole checkout funnel including book-slot, orders and amounts placed in the session, app vs web, the marketing channel that started the session, bot and internal-session flags; **at least 2023-03-15 onward** (checked). The old daily site-total table `daily_customer_browsing_v4` (2025-08-01 to 2026-08-31) stays only as a fallback | **item ids**: clicks and impressions are counts per session, so we still cannot say which items were viewed; and **search terms**: `search_pv_cnt` is a count, not the words typed. So the browse token is a **session-level action vector**, not a set of items. Item-level browse would need `wmt-edw-prod.WW_CSD_DL_VM.CSD_EVENT_ITEM_SESSN_DTL` and search terms `CSD_EVENT_SRCH_SESSN_DTL` or `ecomm_ops_tables.search_engagement_ty`, none of them checked yet |
| Campaign-driven visits | `sessions_email`, `sessions_push` per day and category; click-credited orders in `crm_order_campaign_map_v1` (about 3% of online orders) | store visits driven by a campaign |
| Deals | price-state proxy from prices paid across all customers (regular vs reduced price, discount depth), built weekly | actual store deal and promo-code feeds (not bound); never put the proxy in actual-deal fields |
| Campaigns | sends from Dec 2024, opens and clicks from Aug 2025, unsubscribes Dec 2025 to May 2026, LLM labels per campaign | opens and clicks before Aug 2025 |
| Walmart+ | membership code in 10 snapshots and member status on online orders: proxies for trial, sign-up, leave, rejoin | exact sign-up or cancel day |
| App | app vs web per session from the browse sessions (device, tenant), 2023-03 on; app share of orders from order-line channel fields, 2025-09 on | app installs (no install event in any source we can read). App browsing itself is no longer missing |
| Geo | ZIP-level tables (income, store density, rural/urban, weather normals, disasters, county unemployment) via the home ZIP in `customer_geo_keys@4` | home ZIP by month (only the current ZIP exists: treat as static and flag it); daily actual weather |
| Calendar | day of week, month, US holidays, season | household data; SNAP and payday dates are not in our tables (optional: a small public SNAP schedule by state) |
| Scores | PSPC and CDS propensity scores (Walmart+, online, app, pickup, delivery) as inputs, from their dated snapshots | using them as targets |

### Checked against live BigQuery (2026-12-16): these facts win over any other line in this brief

Three reference books were built from live metadata and aggregate checks (buckets 0-9 only). Read them before writing any SQL: `docs/data_reference/` (419 table cards with real columns, types and dates; start with `DATA_REFERENCE.md`), `docs/features/FEATURE_RECIPES.md` (132 features: source columns, formula, dates, as-of rule, pitfalls, generic one-pass SQL, feature selection rules), `docs/labels/LABEL_DATES_AND_BATCHES.md` (every label: anchors, closed date ranges, generic queries `L01..L08` with `@anchor_from`, `@anchor_to`, `@data_end`, the incremental form, and the batch plan for building the streaming data).

- **Real table names:** newest are `campaign_sends_v5`, `campaign_send_history_v3`, `campaign_outcomes_v3`. Names like `campaign_sends_v6`, `campaign_send_history_v4`, `campaign_outcomes_v4-v6`, `item_attributes_v1`, `item_price_state_weekly_v1`, `item_deal_share_v1`, `customer_geo_keys_v4`, `category_hierarchy_v2`, `campaign_labels_v2`, `online_order_lines_with_health_v2` are specs or plans, not live tables. Spec SQL column names also differ from live ones (e.g. `daily_customer_trips_v1` has `event_date` and `trip_count_including_health`, not `activity_date` and `trip_count`); the list is in `DATA_REFERENCE.md` section 6. Always use the live names.
- **Browsing (changed 2026-12-16, read this one carefully):** browsing is **session level**, not daily site totals, and goes back much further than we thought. The view `wmt-ecommerce-operations.annie.genai_ecomm_session_daily_summary_v_vw` is readable from our account; the 403 we hit was only on the base table, and the view has a different grant path. Verified by real reads: 2026-08-15 gave 431,460 sessions and 205,153 customers in buckets 0-9 (23% with an add-to-cart), and probes at 2023-03-15, 2023-09-15, 2024-06-15, 2025-03-15 and 2026-11-15 all return full rows, so **history runs from at least 2023-03-15**. Join `cust_id` to `persona_labeling_scratch.idmap_pcid_all_v1.pg_cust_id`, which carries `cust_uniq_id`, so the bucket rules apply as normal. Two limits stay: **no item ids** (clicks and impressions are per-session counts) and **no search terms** (a count only). Full column list and build notes: `docs/data_reference/BROWSING_SOLVED.md`
- **Campaign visits:** `crm_visit_cmpgn_map_session_slim_copy_v1` (dt, mv, pg\_cust\_acct\_id, campaign\_name, campaign\_start\_dt, visit\_id), joined through the pre-cut id map.
- **App:** two sources now. Browse sessions give **app vs web per session from 2023-03** (`device_type`, `experience_device_type`, tenant), and this is the main one. Online order lines give `platform_type = 'APP'` (about 85 in 100 online lines; `CORESITE` = website) and `platform_type_bucketed` on fulfilment lines, from 2025-09; store lines have no app flag. Note the identification gap runs the other way here: app sessions are about 93-96 in 100 linked to a customer, website only 22-28 in 100, so app browsing is the better-measured surface
- **Fulfilment:** `fulfillment_method` (delivery, pickup, ship, in\_store) from `fulfillment_type_id` (6 scheduled pickup, 7 scheduled delivery, 8 express pickup, 9 express delivery, 11 in-home, 14 unscheduled pickup, 15 shipping). Brand, fulfilment detail and Walmart+ order status exist from 2025-09-01.
- **Walmart+ membership code** (inferred from member status on orders; no official list): 1 and 2 paid, 3 trial, 4 former member, 5 never. The existing sign-up label view `customer_day_walmart_plus_signup_outcomes_v2` is empty and uses 90 days: rebuild from the proxy with 91 days. Proxy eligibility covers about 17 in 100 anchors; 1.3% sign up within 30 days, 3.4% within 91.
- **Deals:** `deal_spend` in daily category activity is always 0; build the deal proxy from prices paid against `item_weekly_price_v1`.
- **Purchases:** `purchase_lines_with_health_v1` covers 2024-06-01 to 2026-11-30; returns are negative amounts.
- **Push clicks are always 0:** no push-click label. Opens and clicks are labelled **per customer per send day**, window from the day after the send to a fixed cut-off (2 and 7 days); per-send detail exists only 2025-12-01 to 2026-05-15.
- **Level change after the stay\_inactive fix (30 days):** stay\_inactive about 30%, stay 27%, grow 21%, go\_inactive 11%, decline 10%. Recompute class weights from these.
- **Level cut-offs:** refit monthly on the prior 365 days (dated table, fit\_date on each row); a label uses the latest fit on or before its anchor for both windows. The old single fit (data to 2026-05-30) stays only as a YAML option for comparison.
- **Rows per customer per year:** about 26 purchase sessions, 10 sampled days, 130 sends, 70 send days.
- **Open:** sends, opens, clicks, browsing and visits link to customers through id maps frozen on 2026-08-31 (`known_from: 2026-08-31`); the owner decides whether earlier dates use them with a flag. Until then, keep a YAML switch `frozen_id_maps: flag | off`, default `flag`.

### Pluggable inputs: use what exists now, placeholders for the rest (owner rule)

Build with every source we have today. For every source that is missing, short or blocked, build a **placeholder plugin** with the final schema. Adding the real data later must change only data and YAML, never the model code or the pipeline code; the design may only get better, not change shape.

- **One plugin per input group** (purchases, browsing sessions, item-level browse, campaigns, campaign visits, credited orders, Walmart+, app, geo, scores, calendar, item side features). Each plugin declares: its output schema (token fields, feature columns), its source adapter (live table, placeholder, or simulator), its availability dates, and its availability flag.
- **Placeholder adapter:** returns the final schema with every value NULL and `available = 0` for dates without data. The model already has the embedding slots, masks and flags for it, so turning on real data is an adapter swap plus a YAML line.
- **Same for heads:** a head whose label has no real source yet exists in code, trains on the simulator, and is masked on real data until its adapter delivers labels.
- **Versioned schemas:** a plugin schema can gain optional fields (new columns default to NULL with a flag) but never lose or rename one, so saved models keep loading.
- **Test:** a test swaps each placeholder for a simulator adapter with real values and checks the model and pipeline run unchanged.

**Item attributes are fixed:** item attributes and item text (`item_dimension_with_health_v2`, `cce_item_attr_v1`, `cce_vtext_item_names_v1`) have no history; use them as fixed attributes for all dates (owner decision). Item prices and deal state stay dated.

**Browsing is important, and as of 2026-12-16 we have it.** Read it from the view `wmt-ecommerce-operations.annie.genai_ecomm_session_daily_summary_v_vw`, which sits over the external table `wmt-ecomm-analytics.ecomm_traffic.ecomm_session_daily_summary`. The direct table returns 403; the view does not. **One row is one session**, not one customer-day. Filter on `session_start_dt`, and on `tenant_ste_cd` as well when you want one surface (`US_GLASS_CORESITE` is the website, `US_GLASS_IOS` and `US_GLASS_ANDROID` are the apps; B2B and PHOTOS tenants also exist). Join `cust_id` to `persona_labeling_scratch.idmap_pcid_all_v1.pg_cust_id`, which carries `cust_uniq_id`, so the bucket rules apply unchanged. Columns we use: `a2c_cnt`, `a2c_1p_cnt`, `a2c_3p_cnt`, `a2c_rmovl_cnt`, `oos_cnt`, `item_click_cnt`, `item_imp_tot_cnt`, `item_imp_uniq_cnt`, `search_pv_cnt`, `deals_pv_cnt`, `category_pv_cnt`, `item_pv_cnt`, `cart_pv_cnt`, `checkout_attempt_cnt`, `bookslot_pv_cnt`, `place_order_buttontap_cnt`, `sessn_plcd_order_cnt`, `sessn_plcd_order_tot_amt`, `device_type`, `experience_device_type`, `first_mrkt_chnl_vhcl`, `last_mrkt_chnl_vhcl`, `traffic_source_lvl1`, and the hygiene flags `bot_excl_ind`, `sps_bot_ind`, `internal_sess_ind`, `exclude_session`, which we always filter out. (`bstc_dup_ind` is **not** a flag: measured 2026-12-16 it is a STRING of dates. Never filter on it.) **Three limits to design around:** no item ids, no search terms, and identification that is uneven by surface (app about 93-96 in 100 sessions linked to a customer, website about 22-28 in 100). **Cost:** the base is external, so a dry run shows 0 and a bucket filter does not shrink the scan. Naming only the columns we need cost about 15-21 GB a day in our checks, against about 85 GB when more columns are read, so always name columns and always set a byte cap. Read each day once into our own partitioned table and build features from that copy. The design is unchanged in shape: a **browse-session token** per session, built by the browsing plugin, which now has a real source instead of a placeholder; the old site-total table `daily_customer_browsing_v4` (2025-08 to 2026-08) stays as a fallback for days the view cannot serve.

#### Browse features and labels, in detail (written 2026-12-16)

**Input features on the browse-session token.** All of them are counts or flags for that one session, as of that session’s day, and every one is safe to read for sessions up to t-1.

- **Intent to buy:** `a2c_cnt`, `a2c_1p_cnt`, `a2c_3p_cnt`, `a2c_ind`, and `a2c_rmovl_cnt` and `cart_remove_cnt` for second thoughts. `oos_cnt` says the customer met an out-of-stock item, which is the clearest unmet-demand signal we have.
- **Attention:** `item_imp_tot_cnt`, `item_imp_uniq_cnt`, `item_imp_uniq_1p_cnt`, `item_imp_uniq_3p_cnt` and `item_click_cnt`. A click rate (clicks over unique impressions) is a better feature than either count alone.
- **What kind of trip it was:** `search_pv_cnt`, `browse_pv_cnt`, `category_pv_cnt`, `item_pv_cnt`, `deals_pv_cnt`, `homepage_pv_cnt`, `myitems_pv_cnt`, `stockup_pv_cnt`, `account_pv_cnt`, `order_history_pv_cnt`. Deals page views are the deal-sensitivity signal we could not build before; my-items and stock-up views are the replenishment signal.
- **How far down the funnel:** `cart_pv_cnt`, `checkout_attempt_cnt`, `chkout_review_pv_cnt`, `place_order_buttontap_cnt`, `thankyou_pv_cnt`, the `buynow_*` twins, `bookslot_pv_cnt` and `bookslot_confirm_pv_cnt` (slot booking is a strong pickup and delivery intent), `check_in_cnt`.
- **What came of it:** `sessn_plcd_order_cnt`, `sessn_plcd_order_tot_amt`, 1P and 3P amounts and quantities. These let us link a browse session to its own basket without a join.
- **Where it came from:** `first_mrkt_chnl_vhcl`, `last_mrkt_chnl_vhcl`, their normalised twins, `list_of_mrkt_chnl_vhcl`, `traffic_source_lvl1-3`, `ref_domain`. **This is the campaign-click input**: an email or push click that started a session, without the CRM click table.
- **Device:** `device_type`, `experience_device_type`, `experience_lvl1`, `experience_lvl2`, and the tenant. App vs web is now a real feature, not a proxy.
- **Always filter out** `bot_excl_ind`, `sps_bot_ind`, `internal_sess_ind` and `exclude_session` before anything else, and record how many rows that removed. Measured 2026-12-16: on the website this removes 30.3% of sessions (about 15 million a day); on the apps it removes none. `bstc_dup_ind` is not a flag and must not be filtered.

**Derived features to build per customer, as of each anchor.** Over 7, 28, 91 and 365 days before the anchor: sessions, identified sessions, add-to-cart sessions, add-to-cart lines, out-of-stock encounters, unique item impressions, click rate, searches, deals views, funnel-depth mix (what share of sessions reached cart, checkout, order), app share of sessions, channel mix, and the two ratios that carry the most signal — **add-to-cart to order conversion** (sessions with an add-to-cart that ended in an order) and **browse-to-buy lag** (days from the first add-to-cart to the next order).

**New labels we can now build.**

- **Add-to-cart in the next session (on by default, weight 0.5).** Binary, plus a count head for lines added. Anchors at every session. This is the head that was optional before.
- **Abandoned cart (new, off by default, weight 0.3).** Added to cart in session t and no order within 7 days. This is a clean, common and actionable label, and it exists only because we now have per-session add-to-cart.
- **Out-of-stock then switch (new, off by default).** Met an out-of-stock item, then bought a different item in the same subcategory within 14 days. Needs the purchase side to confirm the switch.
- **Session-to-order conversion (new, off by default).** Will this browse session end in an order within 1 day. Useful as an auxiliary task because it has far more rows than next-basket.
- **First app use (now a real event, not a proxy).** The first identified app session, with `left_censored` for anyone whose first app use could predate 2023-03-15.

**Rules that do not change.** Views, clicks, searches and page types are never targets. Every browse head reads only sessions up to t-1, and the shortcut test (remove or shuffle session t’s own browse token, the score must not move) applies to the add-to-cart head as well. Missing browsing is a flag and a learned “no browse” vector, never zeros — and with 22-28 in 100 website sessions identified, missing is the normal case, not the exception.

**The one thing to be careful about.** Because most web browsing is anonymous and almost all app browsing is identified, any browse feature is **partly a measure of how identifiable the customer is**. A model can learn “this customer browses a lot” when the truth is “this customer uses the app, so we see them”. Two guards: carry the app share of sessions as its own feature so the model can separate the two, and run the cold-start and casual-customer slices with browse features switched off, to check how much of any gain is really identification.

### Fix needed in the level-change label

Measured on buckets 0-9 (`campaign_labels.customer_day_outcomes_v3`, about 53 million sampled customer days): about half of anchor days have no label (window open or too little history). Among labelled 30-day rows, go\_inactive is the largest class (about 40%), because a customer with **no trips in the start window and none in the end window** (start level 0) is counted as go\_inactive. That is not a move.

- **Fix (our default):** start level 0 and no trips in the end window = `stay_inactive`, counted as stay; go\_inactive only for customers at level 1 or higher who stop.
- **Measured 30-day shares by start level:** level 1: grow 22%, stay 43%, go\_inactive 35%. Level 2: grow 20%, stay 39%, decline 31%, go\_inactive 10%. Level 3: grow 12%, stay 49%, decline 37%, go\_inactive 2%. Level 4: stay 65%, decline 35%. At 91 days stay is larger (50-75%).
- So moves are common at 30 days for light customers, and rarer at 91 days and for heavy customers. Class weights are computed per start level, as designed above; recompute them after the fix (before the fix, 30 days: grow 1.50, stay 0.87, decline 1.37, go\_inactive 0.73).

### Incremental rollout: labels for every date, filled as they mature

Data arrives day by day, and each source and task starts on a different date. Features are a simple time series (day S uses data before S). Labels are different: the label for day S is only known after its window closes (S+2, S+14, S+30 or S+91), and event labels (campaign sends) are tied to send dates, not calendar days. So labels need their own incremental process.

**Many labels per customer, one set per date.** A customer is not one snapshot with one future label. Every anchor in the customer’s history has its own labels: every purchase session and every sampled day (next basket, next 14/30 days items, spend, transitions, Walmart+), and every send received (campaign response). So one customer has hundreds of label rows across dates, and in the transformer each position in the sequence carries the labels for its own date (one pass, every position).

- **Label tables are keyed by customer + anchor** (`customer_id, anchor_date` or `customer_id, session_id`, and `customer_send_id` for sends), never by customer alone.
- **Each position’s labels look forward from that position only** and use the same window rules; the next position’s labels overlap in time, which is fine for training but means scores must be reported per anchor date and test periods must be separated by at least the longest window (91 days) from training anchors.
- **Maturity is per position:** in one sequence, early positions have closed labels and the last positions are still open; the mask is set per position and per task.
- **Loss weighting across positions:** customers with long histories have more positions; weight each customer’s positions so a few heavy customers do not dominate (YAML `position_weight: per_customer_mean`, default; alternative `uniform`).

* **One label row per anchor (customer-day or send) as soon as the anchor exists**, with every label NULL and `closed_<N>d = false`. The row is never deleted.
* **Daily label fill:** each day the driver fills the labels whose window has just closed: for day D it completes anchors S = D-2, D-14, D-30, D-91 (minus the known lag of each source). Every fill is one query over all newly closed anchors, not one per anchor.
* **Late or corrected data:** if a source day arrives late or is revised (for example the Hive copies), the affected windows are re-filled into a **new label version** (`label_version`, `filled_at`); old versions are kept, never overwritten. A label is final only after the source’s revision period has passed (YAML `label_final_after_days`, default 7).
* **Per task start and end:** each task’s labels exist only between its `label_start` and the latest closed window; before a task’s source starts, the row says `coverage = no_data`, not 0.
* **Training snapshot rule:** a training run reads labels as of a fixed `labels_as_of` date and records it; it uses only rows with `closed = true` and `filled_at <= labels_as_of`. Re-running with the same date gives the same data.
* **Incremental training:** the model is fine-tuned on new closed labels at a fixed cadence (YAML, default weekly), and fully retrained monthly; each run keeps the last 4 weeks of closed labels as a time-based check before release.
* **Scoring new days:** predictions for day S are made with features up to S-1, stored with model version; when the labels for S close, a monitor joins them and tracks each task’s metric over time (drift and decay alarms).
* **Backfill = the same code:** filling two years of labels is the incremental fill run over a date range; month chunks only for cost.
* **Tests:** a simulator test advances the clock day by day and checks that each label appears exactly when its window closes, that a late source day creates a new version, and that a training snapshot never contains a label filled after its `labels_as_of`.

### Campaign response events as inputs (do not miss these)

We have tables that link a campaign touch to what the customer did next: an order credited to a campaign, a visit from an email or push, an item bought on a deal that a campaign promoted, a Walmart+ sign-up after a Walmart+ campaign. Past responses like these are strong signals of how a customer reacts to campaigns, so they enter the sequence as input events (never as same-day targets).

| Event token | Source tables (real names; details in `docs/data_reference/`) | Attributes |
| --- | --- | --- |
| Send received | `campaign_raw.campaign_send_history_v4`, `campaign_features_level_1.campaign_sends_v6` | channel (email, push, other), campaign id, LLM campaign labels (type, departments, deal flag), send time |
| Opened / clicked | `campaign_raw.crm_engagement_daily_v1`, `crm_activity_slim_v1`, `crm_activity_daily_v1` | channel, lag from send, machine-open excluded |
| Visit from a campaign | `crm_visit_cmpgn_map_session` (Hive copy) | session link, lag from send |
| Order credited to a campaign | `campaign_raw.crm_order_campaign_map_v1` (2024-02 to 2026-12) | order value, items, lag from send, channel |
| Deal item bought after a campaign | purchase lines joined to `item_price_state_weekly_v1` / `item_deal_share_v1` and the campaign’s promoted items or departments (LLM labels) | item, department, reduced-price flag, discount depth, lag from send |
| Walmart+ sign-up after a Walmart+ campaign | membership status change (`customer_track_snapshot_v1`, fulfilment lines walmart\_plus\_status) after a send of type walmart\_plus | lag from send; NULL where no clean source |
| Unsubscribe after a send | `crm_unsubscribes_daily_v1` | channel, lag |

- **Shape in the sequence:** one event token per response, placed at the response time, carrying a pointer to its send (campaign id and lag in days), the campaign’s LLM labels, and the response type. Same embedding scheme as other events (type + time + attributes); the send token and the response token share the campaign embedding.
- **Customer summaries too:** the daily features include response counts and rates by campaign type, department and channel over 30, 90, 180 and 365 days (credited orders, deal buys after a campaign, sign-ups after a Walmart+ campaign), with decay.
- **Reuse the LLM campaign labels** (`campaign_labels_v2`: type, up to three departments, deal flag) for every campaign attribute; no new labeling.
- **As-of rules:** a response event is visible only after it happened plus its known lag, and attribution-based events only once their attribution window has closed. Never use a response to the send being predicted.
- **Known trap:** credited-order tables may be built with a later id map. Check the as-of safety of `crm_order_campaign_map_v1` (the data reference records it); if it is not safe for a date, flag the input as missing for that date and say so. Credited orders stay out of the labels (see Labels).
- **Simulator:** generate these response events with realistic rates and lags from the measured profiles.

#### Where campaign-driven purchases go: inside the basket, not a separate token (default)

A purchase that a campaign drove is still a purchase. So the default does not add a second token for it: the basket session token carries the campaign link, at item level and at session level, and the shared attention pool sees it.

- **Columns we have (`crm_order_campaign_map_v1`, 24 columns):** `dt` (session day), `sales_order_number`, `campaign_name`, `campaign_type`, `campaign_sub_type`, `campaign_marketing_vehicle` (eml or push), `campaign_start_date` (text), `mailing_type`, `order_sales_amount`, `placed_order_sales_amount`, `plcd_units`, `clearance_flag`, `og_flag`, `actvt_bu`, `division`, `customer_account_map_id` (send log id), `hit_timestamp_gmt`, `event_date` and others. One row per order x campaign x business unit. Click-through credit only: about 3% of online orders, no store orders, about 3.7% of rows have no send log id, Hive amounts not corrected for refunds.
- **Join:** `sales_order_number` to the online order lines gives the items of a credited order; `campaign_name` + start date to the campaign table gives the campaign id and its LLM labels.
- **Per item, before the shared attention pool** (added to the item input with the other per-item features): `campaign_credited` (0/1), `on_deal` and discount depth, `matches_campaign_department` (the item’s department is one the crediting or a recent campaign promoted, from the LLM labels), `days_since_related_send` (bucketed, capped at 30; NULL with no send), and the channel of that send. So the pool can learn to weigh campaign-driven items differently.
- **Per session (added to the session token after pooling):** `session_campaign_credited` (0/1), share of basket spend credited, the crediting campaign’s embedding (type + departments from the LLM labels; mean if several), and days since its send.
- **Uncredited but campaign-near purchases** (store orders, no click): we cannot say the campaign drove them, so only the neutral facts go in (`days_since_related_send`, department match); the model learns the rest.
- **Separate tokens only for responses that are not purchases:** these stay discrete event tokens in the default design, each at its own time: campaign send (as an event in the sequence), open, click, visit, unsubscribe, Walmart+ trial start, Walmart+ paid sign-up or conversion from trial, Walmart+ cancel, app install or first app use, first online order, first pickup or delivery order, push opt-in or opt-out. Each carries its type, time, channel, linked campaign and LLM labels where there is one, and lag from the send. Where a source does not exist yet for a date, the event is simply absent and the availability flag says so.
- **Alternative to compare (YAML `campaign_link: separate_token`):** a separate “credited order” token next to the basket token. Keep the default unless the separate token wins on campaign response metrics.
- **As-of:** the Hive copy can change past days and its load day is not recorded, so treat `crm_order_campaign_map_v1` as known only from its copy date (pinned in the data reference) and mask the credited flags for dates before that, with the availability flag on. Never a label.

#### Use the proxies we have (owner rule)

Where no clean source exists, derive the event from the best proxy and mark it as a proxy (`event_source: proxy`), rather than leaving it out.

| Event | Proxy (derive it) | Caveat to carry |
| --- | --- | --- |
| App first use, app active day | browse sessions carry the device: `device_type` and `experience_device_type`, and the tenant (`US_GLASS_IOS`, `US_GLASS_ANDROID`, `US_GLASS_CORESITE`). First app use = the first identified app session, from 2023-03. Order-line `platform_type` (2025-09 on) stays as a cross-check, not the main source | first app session seen since 2023-03-15; flag `left_censored` for anyone whose first app use could be earlier. Install itself is still unavailable |
| Walmart+ paid member, sign-up, cancel | `customer_track_snapshot_v1.customer_walmart_plus_membership_code` (status change between snapshots) and `online_fulfilment_lines_with_health_v1.walmart_plus_status` per order (first order with member status after orders without it = sign-up; last member order followed by non-member orders = cancel) | date is the first order that shows the change, not the true sign-up day; between-snapshot changes dated to the snapshot |
| Walmart+ trial vs paid | the membership code values (trial vs paid, if present) and the earliest member order; trial ending without paid orders = trial not converted | check the code values in the data reference |
| First online, pickup, delivery order | first order per channel and fulfilment method in the order lines | left-censored at each source’s start date |
| Push opt-in, opt-out | `daily_customer_push_optin_v1`; before 2026-07-30, first push open as a weak proxy for opted-in | proxy before July 2026 |

- **Walmart+ sign-up label:** build it from the same proxy (`label_walmart_plus_paid_signup_within_{30,90}d`, `label_source: proxy`), so the head can train instead of being masked; report its scores separately and as proxy-based. Keep a switch to turn it off if the proxy proves poor.
- **Every proxy** gets its own availability window and a `left_censored` flag, so “first seen” is never read as “first ever”.

### Rules (never relax)

- **Customer buckets:** bucket = `MOD(ABS(FARM_FINGERPRINT(CAST(cust_uniq_id AS STRING))), 1000)`. Allowed: 0-4 train, 5-6 early stop, 7-8 tune, 9 calibrate, 20-99, 100-119 spare, 120-159 pool. **Never read 10-19 or 160-179.** Put this guard in code.
- **Banned inputs:** ethnicity, race, language, religion and the sensitive demographic tables; the preferred-store proxy fields; customer\_geo\_keys v1-v3. Health and pharmacy purchases are allowed.
- **As-of:** use only facts known before the cutoff; reject any row whose newest input was known after the as-of date. A frozen copy is unusable before its `known_from` date (many are pinned to 2026-08-31). Never fill an earlier gap from a later snapshot.
- **Coverage status** on every feature: ok, short\_history, no\_data, not\_applicable.

## Labels and targets

Implement these labels as defined below; three of them are defined but have no clean data yet, so build their code, simulate them, and mask them on real data until a source exists.

### Rules for every label

- An open window is NULL (“not known yet”), never 0.
- Names follow `label_<scope>_<what>_within_<N>d`.
- The send day is excluded: the window is send\_date+1 to send\_date+N. Order data has a 1-day known lag.
- A label is usable only once its full window has closed before the data end.
- Every task weight, window and threshold is a YAML setting with these values as defaults.

### Starting task weights (tunable in YAML)

Transitions are the most important target, because the goal is to learn how casual customers become active; they get the largest weight, and easy repeat buys get the smallest.

| Task | Starting weight | Why |
| --- | --- | --- |
| Customer transitions (stage move within 30 and 91 days: grow, stay, decline, go inactive) | **3.0, highest** | the main goal: the casual-to-active journey |
| Campaign response and campaign effect (order, spend, open, click, uplift) | 2.0 | the main business use |
| Walmart+ sign-up | 2.0 | a key transition in itself |
| New subcategories and new items (not bought before) | 1.5 | what frequency methods cannot do |
| Price point, attributes, private brand, 1P/3P, channel, delivery | 1.0 | how they buy |
| Spend per category and department | 1.0 |  |
| Next basket and 2-week items, all items | 1.0 | base learning signal |
| Repeat items (bought before) | 0.3, lowest | easy; frequency already predicts them |
| Add-to-cart in the next session (new 2026-12-16, on by default) | 0.5 | intent before purchase; many more rows than next-basket, so it keeps the backbone busy |
| Abandoned cart, session-to-order conversion, out-of-stock switch (new, off by default) | 0.3 when on | possible only now that browsing is per session; turn on one at a time and report per task |

- These are starting values, set in YAML (`owner_prior.yaml`). Tune them, and compare with learned task weights.
- Within each task, the surprise weighting in the model design still applies.
- Report results per task, so a change in weights is visible in each task’s score.

### Campaign response

| Label | Definition | Window | Status |
| --- | --- | --- | --- |
| `label_any_order_within_14d` (labels.campaign\_outcomes@4) | an order day after the send: total order\_count > 0 and spend > 0 | 14 days | built |
| any order, gross spend, net spend (labels.campaign\_outcomes@6) | net = spend + returns, can be below 0 | 14 and 30 days | defined; NULL unless the window is closed and fully covered |
| per campaign type | department: target department or category order and spend; deals\_only: discounted order and spend; walmart\_plus: Walmart+ sign-up and any order; service: service use; other: any order | 14 and 30 days | only overall order and spend are built |
| open, click | email or push opened or clicked after the send | 2 days | **not built as labels**; build them |
| credited order | last-touch credited order (labels.campaign\_credit\_labels@2) | 7 and 28 days | do not use: it depends on a later ID map |

### Customer transitions (stage moves)

- Level = LEAST(trip level, spend level). Each level = 0 with no trips, else 1 + the number of cut-offs passed (p40, p70, p90 from customer\_level\_cutoffs@2).
- Start window \[d-w, d-1\], end window \[d+1, d+w\], w = 30 or 91 days.
- `label_stage_move_within_{30,91}d` = go\_inactive (0 trips in the end window), else grow, stay or decline by end level vs start level.
- NULL when not mature, no trips in the prior 365 days, or history starts before 2024-06-01.
- Rows: 8-12 sampled anchor days per customer per year, each with an inverse-probability weight (customer\_day\_rows).
- Known issue: cut-offs were fitted once on data to 2026-05-30, so earlier levels are retrospective. Make the cut-offs a dated, refittable input.
- #### Rewarding rare transitions (our default design)

  Most customers stay at the same level in any 30-day window; only a minority move (expect roughly 15-30% across grow, decline and go\_inactive, with grow the rarest). A model that always says “stay” would look accurate and be useless. So moves get much more reward than stays.
  - **Measure first:** compute the real class shares per window (30, 91 days), per start level and per month from `customer_day_rows_v2` and the stage-move labels; the data reference (`docs/data_reference/label_sources.md`) gives the measured shares. Never hard-code them.
  - **Default class weight (YAML `transition.class_weight: inverse_sqrt_share`):** weight\_c = (share\_stay / share\_c)^0.5, capped at 10, then rescaled so the average weight over all rows is 1. Example: stay 75%, decline 12%, go\_inactive 8%, grow 5% gives stay 1.0, decline 2.5, go\_inactive 3.1, grow 3.9 before rescaling.
  - **Grow bonus:** grow is the business goal (casual to active), so it gets an extra factor `transition.grow_bonus: 1.5`.
  - **Size of the move:** a move of two or more levels counts `transition.jump_bonus: 1.25` times a one-level move.
  - **Per start level:** shares are computed within each start level, so a level-1 customer who grows is rewarded by how rare that is for level-1 customers.
  - **Loss options, switchable in YAML:** weighted cross-entropy (default), focal loss (gamma 2), class-balanced loss (effective number of samples, beta 0.999), and logit adjustment by the log of the class prior. Compare them; keep the default unless another wins on the metrics below.
  - **Combine with row weights:** final weight = inverse-probability row weight x class weight x task weight (3.0). The surprise weight is for items only, not for transition rows.
  - **Metrics that respect rarity:** macro-F1 (main), per-class recall and precision, PR-AUC for grow and for go\_inactive, and the lift of grow in the top 10% of scores. Always report the always-stay baseline and the frequency baseline beside the model.
  - **Calibration:** class weights distort probabilities; after training, recalibrate on bucket 9 (temperature or per-class isotonic) so predicted shares match real shares.
  - **Other rewards plug in:** the weight function is a named, registered function (`transition_weights.py`) chosen in YAML; ours is the default, and others can add theirs later.

### Walmart+ sign-up

- `label_walmart_plus_paid_signup_within_{30,90}d`, with an eligibility flag.
- **No clean source today**: use the proxy: first change to paid member in the membership snapshots, or the first member order after non-member orders (label\_source: proxy). Train on it and report it separately.

#### The whole Walmart+ life cycle (labels and events, from proxies)

Not only sign-up: every Walmart+ move is both an input event and a label, built from the same proxies (membership snapshots and member status on orders), marked `label_source: proxy`.

| Label | Who is eligible at the anchor | Window |
| --- | --- | --- |
| `label_walmart_plus_trial_start_within_{30,90}d` | not a member, not in trial | 30, 90 days |
| `label_walmart_plus_paid_signup_within_{30,90}d` | not a paid member (includes trial) | 30, 90 days |
| `label_walmart_plus_trial_to_paid_within_{30,90}d` | in trial | 30, 90 days |
| `label_walmart_plus_leave_within_{30,90}d` (cancel or lapse: member status stops and non-member orders follow, or the snapshot shows non-member) | paid member | 30, 90 days |
| `label_walmart_plus_return_within_{30,90}d` (rejoin after leaving) | former member | 30, 90 days |

- **Events in the sequence:** trial start, paid sign-up, trial conversion, leave, rejoin, each with the linked Walmart+ campaign if one was sent in the prior 30 days.
- **Daily features:** member status, days as member, trial or paid, number of past leaves and rejoins, member order share, days since last member order.
- **Task weight:** 2.0 for each, same as sign-up; leave is the rarest and gets the rare-class reward like transitions.
- **Masks:** each label has its own eligibility mask; customers not eligible at the anchor give no loss for that label.
- **Proxy caveats:** dates come from the first order or snapshot that shows the change, so they can be late by days to months between snapshots; report scores separately as proxy-based.

### Spend

- Net, gross and health spend within 30 and 91 days (customer\_day\_outcomes).
- Spend per category and department in a future window: build as a regression head.
- PSPC (predicted spend per category) is an outside score from another team. Use it as an input feature, never as a target.

### Browse labels (new 2026-12-16, from the session source)

These exist only because browsing is now per session. Anchors are **every session**, which gives far more label rows than any purchase-based task, so they are useful as auxiliary heads even at a small weight.

| Label | Definition | Window | Default |
| --- | --- | --- | --- |
| `label_add_to_cart_next_session` | the customer adds at least one line to cart in session t | session t | **on**, weight 0.5 |
| `label_add_to_cart_lines_next_session` | how many lines they add (count head) | session t | on with the above |
| `label_cart_abandoned_7d` | added to cart in session t and placed no order within 7 days | 7 days after session t | off, weight 0.3 |
| `label_session_to_order_1d` | session t ends in an order within 1 day | 1 day | off |
| `label_oos_then_switch_14d` | met an out-of-stock item, then bought a different item in the same subcategory | 14 days | off, needs the purchase side |
| `label_first_app_use` | first identified app session | event, once per customer | on, `left_censored` before 2023-03-15 |

Rules: each one reads only sessions up to t-1, each carries the usual availability flag, and a session with no customer id produces no label row at all (it cannot be attributed, and must not be counted as “no add-to-cart”). Because website sessions are only about 22-28 in 100 identified, these labels are measured mostly on app sessions: say so in every result table that uses them.

### Next purchases (new, built from purchase lines)

Next basket; all items, subcategories and categories bought in the next 14 and 30 days; quantity; price point per subcategory; item attributes; private brand; 1P/3P; channel; delivery method. These come straight from the purchase and order lines, so build them in the pipeline with the same window rules.

### Campaign text labels (used as event attributes)

- Each campaign gets a type (department, deals\_only, walmart\_plus, service, other), up to three departments, and a catch-all flag.
- Process: a summary model writes a reading aid; two labelers label independently with exact-quote evidence; an agreement check (at least 30 pairs, 90% on type and department, 75% on deeper levels, at most 15% catch-all, two passes in a row); a judge for category and brand levels; merge with trust marks.
- Use only confirmed department labels for targeting. Code and prompts: `reference/customer-modeling-platform/labeling/campaigns/`.
- In the simulator, generate campaigns with these label fields; do not call LLMs.

## Label queries: every label, its upstream tables, all dates at once

Write a SQL query for every label, including the ones with no clean data today, against the upstream tables below; each query computes all dates in a range in one pass, never one date at a time.

### Upstream tables per label

| Label | Upstream tables (real names) | Key columns used |
| --- | --- | --- |
| Campaign any order, spend, net spend within 14/30 days | `campaign_features_level_1.campaign_sends_v6` (send\_date, customer\_send\_id, campaign\_id, campaign\_type, message\_id); `campaign_features_level_1.daily_customer_category_activity_v1` (customer\_id, activity\_date, hierarchy\_level, purchase\_line\_count, return\_amount); `campaign_features_level_1.daily_customer_order_days_v3` | order day = order\_count > 0 and spend > 0; net = spend + returns |
| Campaign department, category, deal outcomes by campaign type | the above plus `campaign_features_level_1.campaign_department_category_v3`, `item_attributes_v1`, `item_price_state_weekly_v1` | target node of the campaign; reduced-price flag |
| Open, click (email, push) | `campaign_raw.crm_engagement_daily_v1` (customer\_id, d, channel, send\_messages, open\_messages, click\_messages); `campaign_raw.crm_activity_daily_v1` and `crm_activity_slim_v1` (event-level, campaign\_send\_log\_id, message\_id, timestamp); `campaign_raw.campaign_send_history_v4` | 2-day window after the send; machine opens excluded (machine\_open\_row\_count) |
| Unsubscribe after a send | `campaign_raw.crm_unsubscribes_daily_v1`, `crm_activity_daily_v1` | within 2 and 7 days |
| Walmart+ paid sign-up within 30/90 days | `campaign_raw.customer_track_snapshot_v1` (customer\_walmart\_plus\_membership\_code, snapshot\_end\_dt); `campaign_raw.online_fulfilment_lines_with_health_v1` (walmart\_plus\_status per order); `customer_day_rows_v2` (walmart\_plus\_is\_eligible) | first change from non-member to paid member after the anchor; eligible = not a paid member at the anchor |
| Stage move within 30/91 days | `campaign_features_level_1.daily_customer_trips_v1`, `daily_customer_activity_with_health_v1`, `customer_level_cutoffs_v2` (percentile\_40/70/90\_cutoff by window and measure), `customer_day_rows_v2` (anchor\_date, inverse\_probability\_weight) | level = LEAST(trip level, spend level); go\_inactive, grow, stay, decline |
| Spend within 30/91 days, by category and department | `daily_customer_category_activity_v1`, `daily_customer_activity_with_health_v1` | net, gross, health |
| Next basket, next 14/30 days items, subcategories, quantity, price point, attributes, private brand, 1P/3P, channel, delivery | `campaign_raw.purchase_lines_health_free_v1` (visit\_timestamp, item\_number, quantity, fulfillment\_method, merchandise\_hierarchy\_\*\_id); `online_order_lines_with_health_v2` (brand\_name, fulfillment\_type\_id, marketing\_vehicle, store\_number); `online_fulfilment_lines_with_health_v1`; `item_attributes_v1` | session = visits within 6 hours |

If the real source for a label is empty or late (Walmart+ sign-up, opens and clicks before 2025-08, push opt-in before 2026-07-30), the query still runs and returns NULL with a coverage status, never 0. The simulator fills these tables so every query is tested.

### Writing them efficiently: all dates in one pass

- **Event-window labels (campaign sends):** join each send to the daily activity table once, with a range condition (`activity_date BETWEEN send_date + 1 AND send_date + 30`), and compute the 14- and 30-day results together with conditional sums. One query covers every send in the range. Prune partitions with the overall range (min send\_date to max send\_date + 30).
- **Anchor-day labels (transitions, spend, sign-up):** build daily customer totals once, then use window functions over a date-ordered frame (`SUM(...) OVER (PARTITION BY customer_id ORDER BY UNIX_DATE(activity_date) RANGE BETWEEN 1 FOLLOWING AND 30 FOLLOWING)`) to get the forward and backward windows for every day at the same time. Keep only the anchor days at the end.
- **Sparse daily data:** use cumulative sums per customer and subtract at the window edges, instead of a dense customer-by-day grid.
- **First-event labels (sign-up):** compute each customer’s first change date once, then compare with every anchor (`first_change_date BETWEEN anchor + 1 AND anchor + 30`).
- **Several windows in one scan:** 1, 3, 7, 14, 30, 91 days as conditional sums in the same query.
- **Maturity:** each row gets `closed_<N>d` = (anchor + N <= data\_end) and `built_days_<N>d`; labels are NULL unless closed and fully covered.
- **Backfill:** the driver splits long ranges into month chunks only to stay under per-query cost limits; each chunk still computes all its dates in one query. Same SQL for one day or two years.
- Test each label query on the simulator against a slow, obviously-correct Python reference for a few customers.

## Feature pipeline

Build the features the same way our pipeline does: one versioned spec per table, dated partitions, explicit as-of rules, and a driver that backfills any date range; every table the model uses, final or intermediate, must be backfillable this way.

### Layers and specs

- Layers: raw → features.level\_1 → features.level\_2 → labels → training (sequences).
- One folder per table: `spec.yaml` + `build.sql` (or `build.py`) + generated `README.md`.
- Spec fields to keep: name, version, layer, status, enabled, time\_type, partition\_column, cluster\_columns, grain, inputs (table@N, lookback\_days, lookahead\_days, known\_from, read window), known\_lag\_days, cadence (daily, weekly Saturday, monthly on the 1st, month\_end, once), checks (unique grain, no rows outside range, no input after as-of, label NULL while the window is open, row-count jump), expected GB per day.
- Naming: logical `layer.name@N`, physical `name_vN`. A change in logic, schema or inputs makes a new version; history is never replaced. Columns: `<scope>_<what>_<measure>_last_<N>d`.

### As-of rules

- A trailing N-day window for day S covers \[S-N, S-1\].
- A fact is usable on S only if dated on or before S minus its known lag.
- An input cannot be read before its known\_from date.
- Past campaign response counts only once its window has closed.
- Every input day in the lookback must be present (coverage check), or the feature is masked.

### Commands to reproduce

```
python -m pipeline create|fill <layer.name@N> --from D1 --to D2 [--test] [--run-tag T]
python -m pipeline backfill a@1 b@1 --from D1 --to D2 [--with-inputs] [--test --run-tag T] [--budget-gb N] [--plan]
python -m tools.generate_table_docs     # READMEs and CATALOGUE.md
make check                              # lint, tests, docs, leak checks
```

- `--plan` prints the schedule without running anything. `--with-inputs` adds every input table over the dates it needs. `--test` writes `test_` tables only.
- A publish is one insert per date, never twice; a run log records every fill.
- The leak guard (banned tables and columns, date register, run-time gate) and the bucket guard run on every query. Copy their design from `reference/customer-modeling-platform/infra/leak_guard/`.

### Features that already exist (reuse their logic and names)

| Group | Tables |
| --- | --- |
| Daily customer activity | daily\_customer\_order\_days, daily\_customer\_trips, daily\_customer\_category\_activity (4 tree levels), daily\_customer\_activity\_with\_health, daily\_customer\_browsing (views, searches, add-to-cart, sessions, checkouts), daily\_customer\_push\_optin |
| Windowed customer history | customer\_spend\_history (30/90 days), customer\_returns\_cancels (30/90/180/365 days, decayed), customer\_line\_summary (365-day tender, brand, consumables, 3P, app shares), monthly spend by business unit, spend\_same\_period\_last\_year |
| Repeat and price behavior | customer\_own\_item\_history (repeat and overdue ratios, price index, trade-up, private label, deal share), item\_repeat\_buy\_rate, customer\_item\_profile\_receiver |
| Items and prices | item\_attributes, item\_popularity (90-day buyers and units), item\_deal\_share, item\_weekly\_price, item\_price\_state\_weekly, item and brand price position, item profiles by brand, category, price tier |
| Campaign history | campaign\_sends, campaign\_exposure\_daily and monthly, response history (sends, opens, clicks over 7-365 days with decay), campaign\_text\_customer\_features |
| Customer levels and scores | customer\_level\_cutoffs, customer\_spend\_levels, customer data store propensity scores (Walmart+, online, app, pickup, delivery) |
| Geo | customer\_geo\_keys@4 (home ZIP, county, state) and the geo\_\* ZIP tables |
| Journey vector | 11 monthly families (purchase history, category affinity, deals, past response, send fatigue, campaign context, calendar season, membership, payment and household, last year, journey behavior) and a frozen SVD of the purchase families (44 slots, 32 axes) |

Design docs for the journey vector and a general all-customer vector (with and without geo) are in `reference/latest_journey_docs/`.

### What to add for the transformer

- Item, brand, subcategory, category and department tables with side features and text embeddings, versioned.
- Per-customer per-item repeat signals as of each session: times bought, days since last buy, usual gap, how overdue, decayed frequency, usual quantity; the same at brand and subcategory level.
- Window aggregates at 15, 30, 90, 120 and 365 days for prior tokens.
- Session, browse-set, basket-set and event tables keyed by customer and session time; the sequence builder reads only these.
- Every addition logged in `CHANGELOG.md`, with a spec and a two-month backfill test.

  ### Daily features and full feature engineering

  Every feature is computed per customer per day, so any day can be an anchor and the model sees a year of history at daily resolution. Nothing is computed by hand or once.
  - **Daily base tables (one row per customer per active day, sparse):** trips, orders, units, gross and net spend, returns, health spend, online vs store, pickup vs delivery vs ship, items, new items, new subcategories, deal and private-brand spend, browse views, searches, add-to-cart, sessions, email and push sends, opens, clicks, unsubscribes.
  - **Daily snapshot features for every anchor day (from the base tables with cumulative sums, not a dense grid):** counts and sums over 1, 3, 7, 14, 30, 60, 90, 120, 180 and 365 days; decayed versions (half-lives 7, 30, 90 days); days since last trip, order, channel, category and campaign open; average and median gap between trips and how overdue the next trip is; trend (last 30 vs prior 30, last 90 vs prior 90); variability (spread of weekly spend, share of active weeks); share of spend by department, channel, fulfilment, deal, private brand and price tier; breadth (distinct categories, subcategories, brands, items new to the customer); same period last year; level history (current level, days at this level, moves in the past year).
  - **Context per day:** day of week, month, holidays, paydays, SNAP days, season, weather normals, store and ZIP features, Walmart+ status and tenure, tender mix.
  - **Coverage on every feature:** ok, short\_history, no\_data, not\_applicable. Missing is never 0.
  - **Scalable scripts:** one driver builds any feature for any date range (`python -m pipeline backfill <table> --from D1 --to D2 --with-inputs`). Each query computes all days in its range in one pass with window functions over sparse rows; the driver splits only by month for cost. The same code runs on the simulator and on BigQuery at hundreds of millions of rows. Partition by date, cluster by customer.
  - **Tests for every feature:** a slow, obviously-correct Python reference on a few simulated customers must match the SQL exactly; a leak test proves no feature on day S uses data from S or later; a rerun inserts zero rows.
  - **Feature list as data:** every feature has a row in `features/registry.yaml` (name, table, window, unit, NULL meaning, coverage rule, leak class); the docs are generated from it.

## Model design (starting defaults, all swappable)

The model reads each customer’s whole history as one time-ordered sequence of tokens and produces an output vector at every step; prediction heads read those vectors only where a label exists. Every block below is a plugin chosen in YAML.

### Sequence layout

```
[GEO] [WINDOW-AGG x k] [HISTORY-BLOCK x m] | [event] [browse] [basket] [event] [browse-only] [browse] [basket] ...
  prior tokens (built before the window start)  |  recent sessions, oldest first
```

- **GEO token:** ZIP-level features through a small encoder. Its output position is trained to predict the first basket, so a customer with no history still gets a real prediction.
- **Window-aggregate tokens:** the same features we give tree models: spend, trips, items and share per department, category and subcategory over 15, 30, 90, 120 and 365 days; repeat rate; recency; usual gap between trips; channel and delivery mix; private-brand and 1P/3P share. One token per window, or per feature group.
- **History-block tokens:** older history compressed with the same set-pooling module used for baskets (next section), one token per month or quarter.
- **Recent sessions:** the last 512-1024 session tokens as raw tokens.
- **When the customer moves ZIP:** a “geo change” event token at the move date; earlier steps never see the new ZIP. Updated geo tables enter as dated update events.
- **All prior tokens use only data from before the window start.** Training examples start at random points, and the prior tokens are rebuilt for each start.

### One shared way to turn sets into vectors

Baskets, browsing and old history are all sets of things, so they share one encoder and one pooling module.

- **Item encoder:** for the top \~100K items, an ID embedding. For tail items, brand + subcategory + category + department embeddings. Plus side features for both: median price, price spread, deal share, popularity, private-brand flag, 1P/3P, and a precomputed text embedding of name, attributes and description.
- **Brand vocabulary:** the session picks which brands get their own embedding by a rule such as minimum buyers, and tests a few cut-offs. The rest share a “tail brand” embedding, or a few split by category or price level. Brand side features: overall price level, item count, category mix, text embedding of the brand name plus its top items.
- **Subcategory, category, department:** an embedding plus a text embedding of the name.
- **Per-item inputs inside a set:** item vector + action type + quantity or count + price paid + deal flag + time within the session + the repeat-buy signals for that item (times bought, days since last buy, usual gap, how overdue, decayed frequency). **Only purchase actions carry an item id.** The browse source gives counts per session, not item ids, so view, search, add-to-cart and remove are **not** per-item actions today: they enter as the session-level action vector on the browse token. Keep the per-item action type in the encoder so item-level browse can be plugged in later if `CSD_EVENT_ITEM_SESSN_DTL` becomes available, but do not expect rows for it now.
- **Pooling (default):** attention with learned queries. Each query scores every item, a softmax turns the scores into weights, and the weighted sum is that query’s summary. Start with 2 queries, test 1, 2 and 4, plus weighted mean and a small set transformer. Learned-query pooling comes from Set Transformer (PMA); it has not been proven best for baskets.
- **Searches have no item and no text.** We get `search_pv_cnt`, a count of search page views per session, so a search enters the browse token as a count, not as a text embedding. Keep a text-embedding slot in the encoder for the day a search-term source is confirmed (`CSD_EVENT_SRCH_SESSN_DTL` is the candidate, unchecked), but build nothing on it now. `ecomm_ops_tables.search_engagement_ty` has search counts per customer and no terms either, from one snapshot.
- **History blocks:** the same pooling applied one level up (baskets to month blocks). Same code, its own query weights. Alternative to test: a two-level encoder (basket encoder, then a customer encoder over about 2,000 baskets).

### Session tokens and the shortcut rule

- A session (about 6 hours) becomes up to three ordered tokens: \[event tokens\] \[browse token\] \[basket token\]. A browse-only session has no basket token.
- **Main next-basket task:** predicts session t from tokens up to session t-1. It never sees session t’s browsing, which would give away the answer.
- **No browse prediction, with one exception:** views, clicks, searches and page types are never targets; they are inputs only. The one browse-type target is the **add-to-cart head, on by default since 2026-12-16**, which like every head sees only sessions up to t-1. The shortcut test below applies to it too: it must not read session t’s own browse token.
- **Check:** removing or shuffling the same-session browse token must not change the main task’s score.
- **Missing browsing:** no browse token, or a learned “no browse” vector plus a has-browse flag. Never zeros.

### Events

- Their own tokens: campaign sent, opened, clicked; push or email; Walmart+ sign-up or cancel; app install; first online order; store-to-online switch; ZIP change.
- Attributes: type, channel, campaign type, offer, a text embedding of the message content, timestamp.
- Alternative to test: attach events to the next session token (cheaper, loses exact order).

### Time, with no leaks

- Every token carries: time gap since the previous token (log buckets), an absolute-time encoding (Time2Vec style), hour, day of week, and calendar flags known in advance (holidays, paydays, SNAP dates, season, weeks to the next holiday).
- Attention can be biased by the time between tokens (TiSASRec style, bucketed).
- Only calendar facts known ahead are used for a future step, never what happened at it.

### Availability flags

Every input carries “available from”, “not yet available” and “no data” flags, using our documented source start dates, so the model never reads missing as zero.

### Backbone

- Default: causal transformer (decoder-only), pre-norm, FlashAttention.
- Pluggable: LSTM or GRU, Mamba or another linear-time model, HSTU-style, or anything better the research finds.
- Geo conditioning alternative: adaptive LayerNorm (FiLM), where geo scales and shifts every layer.

### One pass, every position (the main efficiency trick)

One forward pass over a customer’s whole sequence gives an output vector at every position, and every labeled position is trained in that same pass; never recompute the model once per snapshot date.

- Example: a history with 10 labeled positions gives 10 next-basket predictions, 10 transition predictions and so on, from one pass.
- The causal mask keeps each position from seeing the future, so all positions are valid training examples at once.
- Implementation: keep only labeled positions (`hidden[label_mask]` gives an \[N, d\] matrix), store each position’s targets as ragged tensors (flat item ids, the position each belongs to, and offsets), and compute every head and loss on that flat matrix.
- Scoring and embedding export work the same way: one pass gives the embedding at every date of the history.
- Choose an attention implementation that supports this well: causal masks, packed sequences of different lengths in one batch (block-diagonal masks), and FlashAttention through `scaled_dot_product_attention` or FlexAttention.

### Next-basket loss (multi-item targets; swappable by `loss.type`)

A basket has many items, so each labeled position has a set of target items with quantities.

| `loss.type` | How it works | When |
| --- | --- | --- |
| **`full_ce_cce` (default)** | Full softmax over the \~100K head items plus one “tail” class, computed with Cut Cross-Entropy so the \[positions x 100K\] logits are never stored. One row per (position, item) pair, weighted by quantity divided by basket total (the same as soft-target cross-entropy). Auxiliary cross-entropy heads for brand and subcategory cover tail items. | Default: exact, no sampling bias, fast |
| `sampled_softmax_logq` | In-batch negatives plus about 8,000 uniform random negatives, shared by all positions in one matmul, with logQ correction so popular items are not unfairly favored; other items of the same basket are masked out as negatives (HSTU and PinnerFormer style) | If the item list grows far beyond 100K |
| `gbce` | Binary cross-entropy with about 256 shared negatives and the gSASRec correction against overconfidence | When calibrated per-item probabilities matter |

- Speed: bf16 matrix multiplies with fp32 sums; one shared negative pool; without Cut Cross-Entropy, compute logits in chunks of 4,000-8,000 rows.
- Libraries: `cut-cross-entropy` (Apple, `linear_cross_entropy`), `torch.nn.functional`; optionally `torch.nested` jagged tensors.
- The 2-week window target uses the same loss, with all items in the window as the target set (PinnerFormer’s dense all-action loss).
- Skip BPR; it is weaker than softmax-style losses.
- Sources: [Cut Cross-Entropy](https://arxiv.org/abs/2411.09009) ([code](https://github.com/apple/ml-cross-entropy)), [HSTU](https://arxiv.org/abs/2402.17152), [PinnerFormer](https://arxiv.org/abs/2205.04507), [gSASRec](https://arxiv.org/abs/2308.07192), [scalable cross-entropy for recommendation](https://arxiv.org/abs/2409.18721).

### Heads and losses

- Heads read the output vector at each step; steps without a label are masked out.
- **Classification as a dot product** between the output vector and a vector per class or item, so it scales to 100K items.
- **Next items:** use the next-basket loss section above (default \`full\_ce\_cce\`; alternatives \`sampled\_softmax\_logq\` and \`gbce\`). Allow several right answers per basket. Negative sampling options: uniform, by popularity, hard negatives, mixed.
- **Future window:** predict everything bought in the next 2 weeks (PinnerFormer-style dense all-action loss), not just the next basket.
- **Subcategory and category:** multi-label cross-entropy.
- **Quantity:** a count loss such as Poisson.
- **Partial credit:** a right subcategory with a wrong item still earns some reward, through a hierarchy-aware loss or labels smoothed over related items.
- **Reward the hard predictions:**
  - Residual over the frequency baseline: final score = frequency score + the model’s adjustment.
  - Loss weighted by surprise, so weekly milk counts little and a first-time grill counts a lot.
  - Rarity weights, focal loss, or separate repeat and new-item heads.
  - Keep an unweighted or recalibrated head so probabilities stay honest.
- **Multitask order:** compare staged training (base targets first, then geo cold start, then campaigns and transitions) against everything at once with learned task weights.

### Customer embedding outputs

- The output vector at any date is the customer embedding as of that date.
- Export a versioned embedding table per month-end, with the geo-only cold-start embedding beside it.

### Deal and campaign signals on every item

The deal and campaign features we already built for items are inputs too, next to the repeat-buy signals, all as of the session date.

- **Deal signals per item and week:** on reduced price or not, discount versus the item’s 12-week reference price, deal share over 90 days, price drop flag, price rank within its subcategory (`item_price_state_weekly`, `item_weekly_price`, `item_deal_share`, `item_price_position`, `brand_price_position`). After August 2026 only the price-based proxy exists; flag it as a proxy, never mix it silently with real deal data.
- **Campaign signals per item:** whether the item’s department, category or brand was the target of a campaign this customer received in the last 7, 30 and 90 days, and of what campaign type (`campaign_department_category`, `campaign_category_map`, `campaign_exposure_daily`, `campaign_sends`).
- **Campaign labels:** the LLM campaign labels (type: department, deals\_only, walmart\_plus, service, other; up to three departments; catch-all; trust level) go on campaign event tokens, and are joined to items through the department and category they name (`campaign_labels@2`, `campaign_text_labels`, `message_types`). Use only confirmed labels where the trust level says so.
- **Customer-level campaign history:** sends, opens and clicks over 7 to 365 days with decay, days since last send, and send fatigue, as window-aggregate prior tokens, but only from sources allowed for the date (several response-history tables are marked do-not-read; rebuild them from allowed sources).

### Also required

- **Campaign effect, not just response.** The model must learn what happens when a campaign is sent and when it is not. Add “eligible but not sent” event tokens where the send logs allow it, and a head that compares outcomes with and without a send (an uplift head). Use holdout and control groups where they exist, and say how you avoid confusing targeting with effect.
- **Campaign details as event attributes.** Use the campaign info table `segr_campaign_info_v1` (about 880 Segment R campaigns: what, message text, why, rule, audience, receivers), the Braze message copies (May and November) and the campaign text labels (type, departments). The simulator generates realistic sample campaigns with these fields.
- **ZIP features in full.** Income (IRS SOI), age and household mix (census), store density and competition, weather cycle (NOAA normals), rural-urban code (RUCA), ZIP type (military base, college town, PO box, and so on), unemployment (BLS), disaster risk (FEMA), food access, business patterns (ZBP). Each table is dated and used only after it was known.
- **Training like a language model (teacher forcing).** Every position predicts what comes next, using only the true past, so one pass over a customer’s history trains on all positions at once.
- **Owner’s articles.** Read Snehal Mistry’s articles on transformers for recommendation (Towards Data Science, Medium) for the original ideas behind this design.

### More ideas to try (ours; add your own)

- **Journey pairs.** Contrast a power customer’s early casual months with today’s casual customers, so similar early journeys sit close together in the embedding.
- **Journey-stage head.** Predict the customer’s stage (casual, growing, active, declining) as an auxiliary task.
- **Embedding drift checks.** Compare each month’s embeddings with the last; alert when they shift too much.
- **Calibration report** per head and segment, and a fairness check by region and ZIP type.

## Sampling, training settings and speed

Which customers and which years go into training matters as much as the architecture; choose them by test runs, write them down, and always evaluate on the real customer mix.

### Sampling (a research task with these starting rules)

- **Keep journeys that convert:** customers who started casual and later became active, from the start of their history.
- **Keep a healthy share of casual customers who never converted,** but not as the majority.
- **Cover every transition type:** growth, churn, flat and the rest, each with enough customers.
- **History span for the base model:** compare 1 year, 2 years and longer.
- **Labels shape the sample:** a label that cannot be trusted for a period is masked, never guessed.
- **Rebalancing:** weights or sampling rules live in YAML. Evaluation uses the real, unbalanced mix, and reports by customer type and history length.
- **Random start points:** many training sequences start mid-history, so the model practises predicting from little history.

### Training settings (chosen by short test runs, not guessed)

- Learning-rate range test, then warm-up and cosine (or similar) decay.
- Batch size in customers and in tokens; optimizer (AdamW to start) with weight decay and gradient clipping; dropout; sequence length.
- Prior-token dropout and random history hiding (DropoutNet-style) so the model learns to rely on geo when history is thin.
- One recommended setup per GPU type (H200, A100, L4), each in its own YAML.

### Speed is a hard requirement

- bf16 mixed precision, FlashAttention, `torch.compile`.
- Packing customer histories of different lengths into one batch (no padding waste), with block-diagonal attention masks.
- Memory-saving loss (Cut Cross-Entropy, chunked softmax) for the 100K-item heads.
- Streaming, sharded data loaders (Parquet or WebDataset), with token sequences prebuilt offline.
- Gradient checkpointing on L4; capped recent-session length plus prior tokens for old history.
- Report throughput (customers per second), peak memory and time to a fixed validation score on each GPU type. Give a small L4 setup that still trains well.

## Engineering: pluggable, tracked, ready for production

Everything is code, configured by YAML, versioned and tested end to end on simulated data; nothing is a one-off script.

### Names, libraries and testing

- **Intuitive names everywhere:** files, modules, classes, functions, YAML keys, tables, columns, metrics and docs say what they are in plain words (`basket_attention_pooler`, `geo_cold_start_encoder`, `label_stage_move_within_91d`). No single letters, no unexplained short forms, no internal code names. A newcomer should understand the repo from its names and README alone.
- **Plain docs:** every module and config has a short README in plain English: what it does, its inputs and outputs, and an example.
- **Use standard, well-proven libraries first:** for example PyTorch (with `torch.compile`, FlashAttention through `scaled_dot_product_attention`), PyTorch Lightning or a similar trainer, Hugging Face (tokenizers, `sentence-transformers` for text embeddings), pandas or Polars, PyArrow and Parquet, DuckDB, `google-cloud-bigquery`, SQLGlot for SQL dialect translation, Pydantic for typed configs, Hydra or OmegaConf for YAML, MLflow for tracking and the model registry, pytest and Hypothesis for tests. Check for a maintained library before writing anything yourself, and record the choice in `DECISIONS.md`.
- **Code you write yourself is tested thoroughly:** unit tests for every function and plugin, functional tests for every pipeline stage on realistic simulated data, property-based tests for the as-of and window logic, and leak tests. Check numbers against small hand-worked examples. A step is not done until its tests pass in `make check`.

### Pluggable by YAML

- A registry for each kind of part: item encoder, set pooler, session builder, event encoder, time encoder, geo encoder, prior builder, backbone, heads, losses, samplers, task weighting.
- One experiment = one YAML that names the parts and their settings. Switching an option is a one-line change.
- Feature selection in YAML: turn any feature group, token type or head on or off.

### Simulated data and simulated BigQuery

- A simulator that writes data with exactly the real table and column names and types (see the data contract), with realistic patterns: casual and power customers, journeys that convert, weekly staples, seasonality, campaigns with a real effect, browse-before-buy, missing browsing, ZIP features, and the real source start dates.
- Run the feature SQL locally on the simulated tables, through DuckDB (or a BigQuery emulator) with a small SQL translation layer, so the same SQL files work on real BigQuery later.
- A fake data set small enough for CPU tests, and a generator that scales up for GPU tests.

### Tracking and versioning

- `CHANGELOG.md`: every table, feature, token type, head and experiment added, with date and reason.
- Experiment tracking (MLflow or similar, local first): config, code version, data version, metrics, artifacts.
- Model registry with versions; embedding tables versioned and dated.
- Feature specs versioned `name@N`, as in the reference pipeline.

### Tests

- Unit tests for every plugin.
- Leak tests: no token sees data after its time; prior tokens built only before the window start; the browse shortcut test; future-data injection changes nothing.
- End-to-end test on CPU: simulate, build features, build sequences, train a tiny model, evaluate against TIFU-KNN and top-frequency, export embeddings.
- Backfill test: every feature table plans and fills a two-month range by date.

### Production

- Batch scoring job that writes the dated embedding table and head predictions.
- Clean package layout, typed config, logging, a Makefile or CLI with commands for each stage.
- Model card per version: data window, sample rules, metrics by segment, known limits.

## Research done, and questions left open

Our short research supports the defaults above; the owner likes them as a start. Most links below were given from memory, not opened live, so check each one before relying on it, then go further with your own sub-agent research.

### What we found

| Topic | Finding | Sources |
| --- | --- | --- |
| Buy-again strength | Repeat items drive over 97% of correct next-basket predictions on Instacart and Dunnhumby; a frequency method (TIFU-KNN) beats several deep models | [Next Basket Recommendation Reality Check](https://arxiv.org/abs/2109.14233) |
| Fix for that | Give the transformer personal repeat frequency; beats TIFU-KNN by up to 56% Recall@100 | [SAFERec](https://arxiv.org/abs/2412.14302) |
| Set pooling | Learned-query attention pooling (PMA); not tested on baskets in these papers | [Set Transformer](https://arxiv.org/abs/1810.00825) |
| One token per action | Meta and Pinterest put each action in its own token; best quality, 10-30x longer sequences | [HSTU](https://arxiv.org/abs/2402.17152), [PinRec](https://arxiv.org/abs/2504.10507), [UniPinRec](https://arxiv.org/abs/2606.00422) |
| Future-window loss | Predict all actions in a future window (28 days) for a steadier user embedding | [PinnerFormer](https://arxiv.org/abs/2205.04507) |
| Recent vs long-term | A fast recent-actions model beside a slow long-term embedding | [TransAct](https://arxiv.org/abs/2306.00248), [TransAct V2](https://arxiv.org/abs/2506.02267) |
| Long history | Retrieve relevant past events, or compress; ByteDance handles about 10,000 events | [SIM](https://arxiv.org/abs/2006.05639), [TWIN](https://arxiv.org/abs/2302.02352), [TWIN-V2](https://arxiv.org/abs/2407.16357), [LONGER](https://arxiv.org/abs/2505.04421), [HLLM](https://arxiv.org/abs/2409.12740) |
| Memory and linear models | Memory tokens and linear-time models for very long sequences | [Recurrent Memory Transformer](https://arxiv.org/abs/2207.06881), [Transformer-XL](https://arxiv.org/abs/1901.02860), [Mamba4Rec](https://arxiv.org/abs/2403.03900) |
| Time | Relative time intervals inside attention | [TiSASRec](https://cseweb.ucsd.edu/~jmcauley/pdfs/wsdm20b.pdf) |
| Numeric features | Piecewise-linear and periodic embeddings for numbers | [On Embeddings for Numerical Features in Tabular DL](https://arxiv.org/abs/2203.05556) |
| Place embeddings | Ready vectors for every US ZIP and county (330 numbers, on request) | [Google Population Dynamics Foundation Model](https://arxiv.org/abs/2411.07207) |
| Cold start | Hide history in training so the model uses side features | DropoutNet, Meta-Embedding, CVAR, MeLU |
| Next-item loss | Better negatives and loss calibration | gSASRec (gBCE), Cut Cross-Entropy |

Also read the owner’s articles on transformers for recommendation (Snehal Mistry, Towards Data Science / Medium).

### Defaults from this research

- Geo and old history as prefix tokens; first-basket prediction from geo alone.
- Geo encoder: per-feature numeric embeddings, a small network pre-trained to predict each ZIP’s purchase mix from training-window data only.
- Learned-query attention pooling shared by baskets, browsing and history blocks.
- Repeat-buy and windowed features as inputs; residual over frequency; surprise-weighted loss.

### Open questions (research and test these)

1. Geo encoding and initialization: per-feature embeddings vs PCA start vs pre-training vs Google’s place vectors; prefix token vs adaptive LayerNorm.
2. How to represent pre-window history: summary and window tokens vs pooled history blocks vs a two-level encoder vs retrieval of relevant events.
3. Basket pooling: number of queries, mean, set transformer, several vectors per basket, one token per item.
4. Session layout: separate event, browse and basket tokens vs one gated token.
5. Next-item loss and negative sampling; partial credit through the hierarchy; surprise weighting.
6. Staged vs joint multitask training; task weighting.
7. Sampling mix and history span.
8. Training efficiency on H200, A100 and L4.
9. What existing libraries already do this well (for example Transformers4Rec, RecBole, newer 2025-2026 options), and whether to build on one.
10. Anything we missed: say what else would make this better.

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
