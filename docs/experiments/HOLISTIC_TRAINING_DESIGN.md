# One training plan for all tasks: which customers, what weights, what losses

Written 2026-12-16 by Claude (worker hol01). Builds on sampling v1/v2, LOSS_WEIGHTING.md, LABEL_DATES_AND_BATCHES.md,
WALMART_PLUS_CODES.md and BRIEF_latest.md. Nothing in those files is changed. BigQuery billed: **343 GB** (one 282 GB main
query, one 61 GB check, one schema read).

> **Recommended default, in one breath.**
> Pick 5M customers with a **three-tier rule** on pre-year facts: inactive in the pre-year 1x, active with no sends 2x,
> active with any sends 3x. Every one of 16 tasks gets **10% to 59% more positives** than a flat sample, and the sample
> keeps **83%** of its statistical worth (Kish). **Do not put the sampling weight into the loss**: the tier is decided
> by facts the model sees, so the model's probabilities stay correct without it. Rare classes get **capped** positive
> or class weights (at most 10x), each task loss is a **weighted mean** inside the batch, and task losses are **scaled
> by their early value** then by the owner's task weights. Items use **one exact softmax over all ~100K items with Cut
> Cross-Entropy** (many positives share the target), a **repeat head with asymmetric loss**, and a **learned gate** to mix them.

---

## 0. What changed my mind, in four short facts

| Fact (measured, buckets 0-9) | Why it matters |
|---|---|
| Sampling on pre-year facts can lift positives only **1.1x to 1.6x** at a weight spread of 3 | Rare outcomes are spread over all kinds of customers. You cannot sample your way to 10x more Walmart+ trials. The loss and the batches must do the rest. |
| The v2 movement boost gives **0.89x** repeat items and **0.97x** Walmart+ trials | Boosting "movers" alone helps transitions a little and hurts item tasks. It is not a joint design. |
| Inactive pre-year customers are **38%** of the pool but hold **2% to 10%** of most positives | Spending fewer draws on them pays every task, except "go inactive" and "trial start", which they still feed. |
| Rates depend on facts the model sees (pre-year level, sends) | Sampling on inputs does not change P(label given inputs). The sampling weight is not needed in the loss. |

---

## 1. Measured label yield (one joint table)

Query: `sql/01_joint_label_yield.sql` (buckets 0-9 = 1 in 100 customers, 3.18M ids, about 318M population).
Strata use the pre-year (2024-06-01 to 2025-05-31). Labels are counted in the window 2025-06-01 to 2026-05-31.
Stratum = pre-year level (0-4) x pre-year movement (6) x send band (4) x Walmart+ code (0-5) x channel (5) x tenure (3) = 2,247 non-empty cells.
Printed rows stay outside the repo (scratch); only rolled-up numbers appear here.

**Label definitions used for counting** (proxies; they rank strata, they are not the training labels):

| Task | Count per customer-year |
|---|---|
| Stage move 30 days | 12 month-to-month level moves (trip level, monthly p40/p70/p90) |
| Stage move 91 days | 4 quarter-to-quarter moves |
| Campaign response | send days followed by any trip in days 1-14 |
| Email open / click | days with an email opened / clicked, 2026-03-01 to 05-15 only (the engagement table has no bucket column; a full year reads 512 GB), scaled x4.8 to a year |
| Walmart+ trial start / paid start / leave / rejoin | snapshot code 2025-05-02 vs 2026-05-01 (codes: 1 paid annual, 2 paid monthly, 3 trial, 4 lapsed, 5 never) |
| New item / new subcategory | distinct items (subcategories) first bought in the window |
| Repeat item-day | item x day in the window for items bought in the pre-year |
| Next basket | trips in the window |

**Overall yield** (per customer-year, all 318M ids incl. inactive):

| Task | Rate |
|---|---|
| 30-day moves, share of customer-months | stay_inactive 59%, stay 14%, grow 13%, go_inactive 7.5%, decline 6% |
| 30-day moves, without stay_inactive | stay 34%, grow 33%, go_inactive 18%, decline 15% |
| 91-day moves | stay_inactive 47%, stay 24%, grow 15%, go_inactive 8%, decline 7% |
| Campaign response | 50 of every 100 send days are followed by a trip in 14 days |
| Email open / click per email send day | 7.5% / **0.54%** |
| Walmart+ paid start among non-members | **2.0%** a year |
| Walmart+ trial start among non-members | **0.17%** a year (rarest label) |
| Walmart+ leave / rejoin | 0.8 / 0.7 per 100 customers |
| New items | 82% of distinct items bought in a year were not bought in the pre-year |
| Repeat items | 34% of item-days are items bought in the pre-year |

**Where positives sit** (per 100 customers in the group; all from `py/01_profile.py`):

| Pre-year level | Pool share | W+ paid starts | Email click days | Grow (30d) | Go inactive (30d) | New subcats | Trips |
|---|---|---|---|---|---|---|---|
| 0 inactive | 38% | 0.6 | 0.7 | 47 | 31 | 620 | 170 |
| 1 casual | 25% | 1.1 | 1.6 | 145 | 128 | 1,680 | 480 |
| 2 | 19% | 2.6 | 3.9 | 288 | 190 | 5,160 | 1,790 |
| 3 | 12% | 4.7 | 7.2 | 324 | 81 | 9,630 | 4,900 |
| 4 top | 6% | 6.0 | 14.2 | 234 | 21 | 15,170 | 14,940 |

| Send band (pre-year) | Pool share | W+ paid starts | Email click days | Response days |
|---|---|---|---|---|
| none | 70% | 1.0 | 0.8 | 170 |
| 1-25 | 8% | 2.5 | 1.7 | 1,070 |
| 26-100 | 7% | 3.5 | 2.9 | 3,860 |
| over 100 | 15% | 5.5 | 14.6 | 13,340 |

- Walmart+ code 4 (lapsed) customers rejoin as paid at **8.2 per 100**; code 3 (trial) convert at **17 per 100**.
- New-in-window ids (12% of ids) are mostly empty: 3.3 trips a year, no repeat history.

---

## 2. Customer sampling across all tasks

### 2.1 The candidates

Pool = training buckets 0-4 and 20-99, about 27M ids. Budget 5M (natural rate 18.5%, weight 5.4).
"Ratio" = sampled positives vs a flat sample. "Kish" = how many equal-weight customers the sample is worth, as a share of 5M.
Scripts: `py/02_compare_designs.py` (all designs, the optimiser), `py/03_robustness.py`, `py/05_simple_rule.py`.

| Design | Weights | Kish | Worst task | Mean over 16 tasks | Comment |
|---|---|---|---|---|---|
| Natural (flat) | 5.4 | 100% | 1.00 | 1.00 | the baseline |
| v2 movement boost (movers 3x) | 3.0-8.9 | 77% | **0.89** (repeat items) | 1.05 | helps transitions only |
| Max-min, rare tasks only, cap 3 | 3.2-9.6 | 76% | 1.07 | 1.24 | LP |
| **Max-min over all 16 tasks, cap 3** | 3.1-9.3 | 77% | **1.18** | 1.22 | LP on 2,247 cells |
| Max-min all tasks, cap 4 | 2.8-11.1 | 67% | 1.22 | 1.27 | more spread, little gain |
| Max-min all tasks, cap 3, 84 coarse cells | 2.8-8.5 | 79% | 1.16 | 1.28 | same result, far fewer cells |
| Mixture 60% natural + 40% rare-targeted | 1.0-9.0 | 88% | 0.98 (91d go_inactive) | 1.33 | ignores churn |
| Mixture 60/40, cap 4 | 2.2-8.9 | 90% | 0.99 | 1.32 | same |
| Three-tier A: active+sends 3x, else 1x | 2.6-7.8 | 81% | 1.00 | 1.44 | churn not helped |
| Three-tier B: active+sends 3x, active no sends 1.5x, inactive 1x | 2.9-8.8 | 85% | 1.06 | 1.38 | |
| **Three-tier C: active+sends 3x, active no sends 2x, inactive 1x** | **3.3-9.9** | **83%** | **1.10** | **1.33** | **chosen** |

How the optimiser works (`maxmin()` in `py/02_compare_designs.py`): one rate per stratum; maximise t such that every
task's sampled positives are at least t times natural; all rates within a ratio of 3 of each other; total = 5M. It is a
linear program (scipy HiGHS). A split-half check (fit on half of each cell, score on the other) gives the same 1.18 worst
task, so the result is not noise.

### 2.2 Why three-tier C and not the optimiser

- The optimiser's answer is "on/off": each cell gets the low rate or 3x it, and which cells get 3x jumps around (ties).
  Hard to explain and hard to rebuild each month.
- Its pattern is mostly "active with sends = 3x, inactive = 1x". Three-tier C writes that down as a rule.
- C gives up a little at the bottom (1.10 vs 1.18) and gains on the mean (1.33 vs 1.22) and on Kish (83% vs 77%).
- Same weight spread as v2 (3x). So training stability is no worse than the design the team already accepted.

**Per-task numbers for three-tier C** (5M customers, one year of labels):

| Task | Natural | Three-tier C | Ratio | Weighted worth (ESS share) |
|---|---|---|---|---|
| stage 30d grow | 8.0M | 9.8M | 1.22x | 90% |
| stage 30d decline | 3.6M | 4.8M | 1.33x | 94% |
| stage 30d go_inactive | 4.5M | 5.2M | 1.16x | 90% |
| stage 91d grow | 2.95M | 3.32M | 1.12x | 86% |
| stage 91d decline | 1.40M | 1.83M | 1.31x | 94% |
| stage 91d go_inactive | 1.57M | 1.73M | 1.10x | 88% |
| campaign response (send days) | 125M | 200M | 1.59x | 97% |
| email click (send days) | 0.75M | 1.11M | 1.48x | 90% |
| W+ paid start | 97K | 132K | 1.36x | 88% |
| W+ trial start | 8K | 9K | 1.12x | 80% |
| W+ leave | 38K | 55K | 1.42x | 86% |
| W+ rejoin | 33K | 49K | 1.49x | 94% |
| new subcategory | 185M | 243M | 1.31x | 92% |
| new item | 493M | 679M | 1.38x | 93% |
| repeat item-day | 325M | 472M | 1.45x | 96% |
| next basket (trips) | 101M | 140M | 1.38x | 93% |

- Sample make-up: inactive 21% (pool 38%), active with no sends 43%, active with sends 36%.
- Rates: 0.101 / 0.202 / 0.302. Weights 9.9 / 4.95 / 3.3.
- New-in-window ids are level 0, so they fall in the 1x tier. They are the cold-start set and still get 0.4M+ draws.
- Eval buckets 5-9: keep every customer, weight 1 (unchanged from v2).

> W+ trial start has only about **9,000 positives a year** in 5M customers. Sampling cannot fix that (best design: 10K).
> If the trial head matters, the honest fix is more customers for that head only: add a **label-only top-up** of all
> pool customers who are non-members in the 1x/2x tiers (rates there do not need to change), with their own
> stratum weight. That is an open question for the owner (section 9).

### 2.3 Why the sampling weight stays out of the loss

- We choose customers by pre-year level and send band. The model sees both (they are in the history tokens).
- When the choice depends only on inputs, P(label | inputs) is the same in the sample and in the population.
  Unweighted training is then unbiased for the model's probabilities, and has lower variance than weighted training.
  (Exogenous stratified sampling; Manski and Lerman 1977; the classic "weight only if you sample on the outcome".)
- Weighted training would multiply gradient variance by 1/0.83 = 1.2x for nothing.
- We still **store** the weight on every row. It is used for: population averages on training data (Hájek: sum(w*y)/sum(w)),
  and as a YAML switch `sampling_weight_in_loss` (off by default; if turned on, normalise to mean 1 and clip 0.5-2).
- To be safe against a model that cannot fully use the tier, add the tier as one input token (3 values). Cheap.
- Anchor-day inverse-probability weights (sampled days inside a customer) are the same story: they depend on dates and
  seasonal design, not outcomes. Keep them for evaluation only; the brief already makes them optional in the loss.

---

## 3. Weights: how they combine

```
per labelled position i, task t:

  w_i,t = mask_i,t                                  0 or 1: eligible and label window closed
        x c_t(y_i)                                  class / positive weight, capped (below)
        x r_i,t                                     rare-transition extras (grow bonus, jump bonus) or item surprise
        x 1 / sqrt(n_c,t)                           per-customer share: n_c,t = labelled positions of that customer for task t
  clip: c x r <= 10

  L_t  = sum_i w_i,t * loss_i,t  /  sum_i w_i,t     weighted mean inside the batch (masked rows cost nothing)
  L    = sum_t  lambda_t * L_t / L0_t               L0_t = mean task loss over steps 200-1,000 (then frozen)
  lambda_t = owner task weights (3.0 transitions, 2.0 campaign and W+, 1.5 new items, 1.0 base, 0.3 repeat)
```

| Factor | Default | Cap | Why |
|---|---|---|---|
| Sampling weight | **not in the loss** (stored) | 0.5-2 if switched on | section 2.3 |
| Transition class weight | (share_stay / share_c)^0.5 within start level, rescaled to mean 1 | 4 | owner default; the measured shares are mild (stay 34%, grow 33%, decline 15%) so weights are 1.0-1.6 |
| Grow bonus, jump bonus | 1.5, 1.25 | inside the 10 cap | owner default |
| Rare binary positive weight | min(10, sqrt((1-p)/p)) | 10 | W+ paid 2% gives 7; trial 0.17% gives 10 (24 uncapped); email click 0.54% gives 10; response 50% gives 1 |
| Item surprise | min(-log p_freq, 5), then divided by its batch mean | 5 | owner default; dividing by the mean keeps the item loss scale fixed |
| Per-customer share | 1/sqrt(positions) | - | a top shopper has 150 trips, a casual one 5; without this the top 6% own most item gradients |
| Task normaliser L0_t | frozen after step 1,000 | lambda ratio max 10 | tasks start on equal footing; frozen values do not chase noise |

**Largest spread allowed:** inside one task, w_max / w_min <= 10 (before the per-customer factor). Across tasks, lambda ratio <= 10.

**Why this is stable.** The noise in a weighted mini-batch gradient grows with sum(w^2)/(sum w)^2 = 1/ESS_batch.
- For a binary head with positive share p and positive weight c, the batch ESS share is
  (1 - p + p*c)^2 / (1 - p + p*c^2).
  W+ paid (p = 2%, c = 7) keeps **64%** of its batch; email click (p = 0.54%, c = 10) keeps **72%**.
  Uncapped inverse-frequency weights (c = 49 for W+ paid) would keep only **8%**. That is the variance blow-up the 2026 reweighting paper warns about.
- The weighted mean (divide by sum of weights) makes each task's loss scale independent of how many labels a batch has.
- Log the batch ESS share per task every 100 steps. If it drops under 30%, lower the cap.

---

## 4. Losses per task type

### 4.1 Rare binary heads (W+ trial / paid / leave / rejoin, email click, unsubscribe)

| Option | Rare-class signal | Probability calibration | Stability | Pick? |
|---|---|---|---|---|
| Plain BCE | weak | exact | best | no, rare class learns slowly |
| **Weighted BCE (pos weight <= 10) + prior bias init** | good | off by a known shift, fixed exactly | good | **yes** |
| Logit-adjusted BCE | for one binary head, same as setting the bias to the prior log-odds; adds no rebalancing | exact | good | used as the bias init |
| Focal (gamma 2) | good | distorted, no closed-form fix | ok | no for calibrated heads |
| ASL (gamma- 4, clip 0.05) | good on many-label sets | distorted | ok | items only |

- Start the output bias at log(p/(1-p)) (measured p). The first steps then do not spend effort learning the base rate. This is the main early-stability trick.
- Weighted BCE with positive weight c shifts the log-odds by +log(c). At inference subtract log(c) per head; then isotonic
  calibration on bucket 9. The fix is exact in theory; isotonic cleans what is left.
- Eligibility masks are per label (brief). Non-eligible rows have w = 0.

### 4.2 Transitions (30d and 91d, five classes incl. stay_inactive)

- Default: weighted softmax cross-entropy with the owner's class weights (cap 4) + grow and jump bonuses; output bias
  initialised at log class shares. Then subtract log(class weight) from each logit at inference and recalibrate on bucket 9.
- Logit adjustment (Menon 2021, tau = 1) stays a YAML option to compare. With the measured mild shares the two will be close.
- Focal is not the default: it hides the calibration fix the scoring needs.

### 4.3 Asymmetric positive vs negative handling, when and why

| Situation | Do | Do not |
|---|---|---|
| Few positives, many easy negatives, **one label per row** (W+, click) | up-weight positives (cap 10) | down-weight negatives with gamma- (it fights calibration and the gain is small with one label) |
| **Many labels per row**, most negatives easy (items, ~100K negatives, ~10-40 positives) | ASL: gamma- = 4 on negatives, probability shift m = 0.05 (drops very easy and likely-mislabelled negatives), gamma+ = 0 | heavy positive weights on top of ASL |
| Missed positives cost more than false alarms (repeat items the customer always buys) | miss weight 4 on positives in the repeat head | apply the same to the explore head |
| Labels may be wrong negatives (bought elsewhere, missing source) | ASL shift m drops them | treat masked/NULL as negative |

### 4.4 Spend and counts

- Spend per category/department: log1p target, Huber loss (delta 1). The measured spend is heavy-tailed (mean $1,390 a year, very large second moment).
- Counts (items, units, trips): Poisson or negative binomial NLL with log link.
- Hours to next session: masked when no next session within 30 days (brief rule), log target, Huber.

---

## 5. Next-item and multi-item prediction

### 5.1 Options compared (~100K items, ~26 labelled sessions per customer-year, 10-40 items per basket)

| Option | Exact? | Memory per 4,096 positions | Many positives per position | Pick |
|---|---|---|---|---|
| Full softmax, normal | yes | 4,096 x 100K logits = 1.6 GB fp32 + same for grads | multi-hot target 1/K | too much memory at larger batches |
| **Full softmax with Cut Cross-Entropy (CCE)** | yes | logits never stored; a few MB | multi-hot target 1/K | **default** |
| Sampled softmax + logQ | biased if logQ wrong | small | yes | fallback for CPU/small GPU |
| Multi-label BCE over all items (Cut BCE) | yes | small with Cut BCE kernels | natural | compare; harder to calibrate a ranking |
| ASL multi-label | yes | as BCE | natural | for the repeat head (small candidate set) |
| Set losses (Hungarian, set transformers) | - | large | yes | no; slow and unstable |

### 5.2 The default (exact formulas)

```
h      = transformer state at the end of session s (d = 256)
E      = item embedding table (100K x 256), tied with the input item embeddings
P      = target items of the window (next basket; or items in days 1-14 / 1-30), K = |P|
H      = items in the customer's own history before the anchor

Explore head (new and all items), exact softmax via CCE:
  z_j    = h . E_j / tau + b_j                          tau learned, init 0.07 -> clamp [0.03, 1]
  L_exp  = - sum_{j in P} a_j * log softmax(z)_j        a_j = u_j / sum_{k in P} u_k
           u_j = surprise_j x decay_j                   decay_j = 2^(-days_j / 7) for the 14/30-day windows, 1 for next basket
  For the "new item" task: same loss with H masked to -inf and P = P \ H.

Repeat head (own history only, |H| usually 50-600):
  q_j    = sigmoid(g(h, E_j, history features of j: count, days since last, interval))     j in H
  L_rep  = mean_{j in H} ASL(q_j, y_j)   with gamma+ = 0, gamma- = 4, m = 0.05, positive (miss) weight 4

Hierarchy partial credit (same softmax form, own small tables):
  L_sub  = multi-hot softmax over subcategories, weight 0.3;   L_cat over categories, weight 0.1

Gate (how much of the next basket is repeat):
  g      = sigmoid(MLP(h));  target = |P cap H| / |P|  (measured mean 0.34 of item-days); BCE loss, weight 0.2

Basket size: Poisson head on K, weight 0.2.
```

- Many positives per position: the target is spread as 1/K (times surprise and decay) over the K items. Each position
  then adds one unit of loss, so big baskets do not swamp small ones.
- Negatives: none to sample — the softmax sees every item. Popularity bias is handled by the surprise weight on the target, not by negatives.
- Fallback without CCE (CPU, simulator): sampled softmax with 8,192 shared negatives per batch drawn by popularity^0.75,
  logits corrected by -log Q_j for sampled negatives only; the positive is not corrected (Khrylchenko et al. 2025);
  reject a negative equal to a positive.

### 5.3 How predictions are put together

```
            h
   +--------+---------+
   |                  |
 explore softmax    repeat scores q_j (own items)      gate g, size K_hat
   |                  |
   +---- score_j = g * q_j * [j in H]  +  (1 - g) * softmax(z)_j * [j not in H]
                       |
          top-K per head -> union -> de-duplicate -> keep top K_hat (or fixed K for metrics)
                       |
          expected counts: sum of scores rescaled to K_hat; isotonic per head on bucket 9
```

- One matmul h . E^T scores all items for a batch of customers (100K x 256: about 25M multiply-adds per customer).
- Subcategory and category lists come from their own heads, not from summing item scores (sums favour big subcategories).

---

## 6. Stability and speed

| Setting | Default | Why |
|---|---|---|
| Batch build | **stratified by tier** (21/43/36%) and **rare-label quotas**: each batch holds at least 1 customer with a W+ positive, 2 with an email click, 8 with a grow move | ordering only, every customer still once per epoch, so no bias; at 512 customers a batch would otherwise have 0.9 trial positives on average |
| Batch size | 512 customers per GPU step, accumulate to 4,096 | rare heads need ~10+ positives per update |
| Sequence packing | pack customers to 4,096 tokens, block-diagonal attention | 2-3x fewer padding tokens |
| Optimiser | AdamW, beta2 0.95, weight decay 0.05 (none on biases/norms/embeddings) | beta2 0.95 is the usual fix for loss spikes in large sequence models |
| Learning rate | linear warmup 2% of steps (at least 2,000), then cosine to 10% | |
| Gradient clip | global norm 1.0 | |
| Mixed precision | bf16 weights/activations, fp32 for logits inside CCE, loss sums, softmax and the task normaliser | |
| Task normaliser | L0_t frozen after step 1,000 | |
| Masking | task heads with no label in the batch are skipped (no forward); masked rows have w = 0 and do not enter sum(w) | disabled tasks cost nothing |
| Output biases | prior log-odds / log class shares | removes the first-epoch spike |
| Learned task balancing (uncertainty, GradNorm) | YAML option, off by default | compare later; fixed weights are easier to reason about |
| Watch list | per-task batch ESS share, grad norm per head, loss/EMA ratio | |

**Stability test on the simulator** (run every candidate YAML):
1. Five seeds each for: natural sample + no class weights; three-tier C + defaults; three-tier C + sampling weight in loss.
2. Record per task: loss curve, final metric (PR-AUC, macro-F1, recall@20), grad-norm 99th percentile, count of spikes (loss > 3x its 200-step mean).
3. Pass if: seed spread (max-min) of each task metric under 1.5 points; zero spikes after warmup; no task more than 10% worse than its single-task run.
4. Also check calibration: predicted vs real positive share per tier on bucket 9 within 10% (relative).

---

## 7. Research (2025-2026 first)

Opened and read by me in this job:
- Khrylchenko et al., "Correcting the LogQ Correction", RecSys 2025: the positive is always in the softmax denominator and should not get the -log Q correction. https://arxiv.org/abs/2507.09331
- Netflix, "Towards Generalizable and Efficient Large-Scale Generative Recommenders", 2026: multi-item loss = weighted cross-entropy over the future label set, weights = reward x time decay (1-hour half-life); 1% sampled negatives; CCE named as the exact alternative. https://arxiv.org/html/2605.23312v1

Seen in search results only (titles and abstracts, not opened):
- Cut Binary Cross Entropy for multi-label sequential recommendation, 2026. https://arxiv.org/pdf/2610.05559
- Batch size or negatives? A selection rule for memory-limited recommender training, 2026. https://arxiv.org/html/2608.11061v1
- LDC-MTL, loss balancing for multi-task learning, 2025. https://arxiv.org/html/2502.08585
- Controlled data rebalancing in multi-task learning, 2025 (naive loss weighting can over-weight outliers). https://arxiv.org/html/2506.05607
- Adaptive loss balancing comparison (fixed vs uncertainty vs DWA vs GradNorm), 2026. https://arxiv.org/html/2607.03304

Cited from the earlier design files (not re-opened here): Menon et al. 2021 logit adjustment (https://arxiv.org/abs/2007.07314);
Ridnik et al. 2021 ASL (https://arxiv.org/abs/2009.14119); Wijmans et al. 2025 Cut Cross-Entropy (https://arxiv.org/abs/2411.09009);
Cui et al. 2019 class-balanced loss (https://arxiv.org/abs/1901.05555); Kang et al. 2020 decoupling (https://arxiv.org/abs/1910.09217);
reweighting as an inverse problem 2026 (https://arxiv.org/pdf/2605.10047); hidden cost of resampling 2026 (https://arxiv.org/abs/2606.29720);
Kish 1965 design effect; Manski and Lerman 1977 on choice-based vs exogenous sampling.

---

## 8. Files

- `sql/00_schema.sql` — column check (INFORMATION_SCHEMA).
- `sql/01_joint_label_yield.sql` — the joint per-stratum yield table (282 GB).
- `py/load.py` — reads the printed rows.
- `py/01_profile.py` — overall yields and by each stratum dimension.
- `py/02_compare_designs.py` — all designs and the max-min linear program.
- `py/03_robustness.py` — coarse strata and split-half check.
- `py/04_coarse_rates.py` — optimiser rates on 84 cells.
- `py/05_simple_rule.py` — the three-tier rules.
Run any script as `~/vm_envs/unified_model/bin/python py/NN_x.py RAW`, RAW = printed output of `sql/01` (kept outside the repo).

---

## 9. Open questions

1. W+ trial start has about 9K positives a year even in the best design. Add a label-only top-up for that head, or accept a weak trial head?
2. The counting proxies (monthly trip levels, snapshot codes) are not the final labels. Re-run `py/05` on the real label tables once built; the tier choice should not change, the per-task ratios will.
3. Email open/click counts use 76 days only (cost). Fine for ranking strata; not for label rates.
4. Should the owner's "IPW row weight in the loss" (brief, transitions) stay? This design says no (section 2.3) and keeps it as a switch.

---

## 10. Recommended default (paste into the brief)

```yaml
sampling:
  pool: train_buckets_0_4_and_20_99          # about 27M ids
  budget_customers: 5000000
  unit: whole_customer
  strata_from: pre_year_only                  # 2024-06-01..2025-05-31 for the 2025-06 window; roll forward each refit
  tiers:                                      # rate relative to the lowest tier
    inactive_pre_year: 1.0                    # pre-year level 0, incl. new-in-window ids
    active_no_sends: 2.0                      # pre-year level 1-4 and 0 sends in the pre-year
    active_with_sends: 3.0                    # pre-year level 1-4 and 1+ sends
  measured_rates: {inactive_pre_year: 0.101, active_no_sends: 0.202, active_with_sends: 0.302}
  weight_range: [3.3, 9.9]
  kish_share: 0.83
  tier_as_input_token: true
  eval_buckets_5_9: {keep_all: true, weight: 1.0}
  label_only_topup: {w_plus_trial: false}     # open question 1
weights:
  sampling_weight_in_loss: false              # stored on rows; Hajek estimates only
  sampling_weight_if_on: {normalise: mean_1, clip: [0.5, 2.0]}
  anchor_ipw_in_loss: false
  transition:
    class_weight: inverse_sqrt_share_within_start_level
    class_weight_cap: 4.0
    grow_bonus: 1.5
    jump_bonus: 1.25
  rare_binary_pos_weight: {rule: "min(10, sqrt((1-p)/p))", p_from: measured_train_share}
  item_surprise: {rule: "min(-log p_freq, 5)", normalise: batch_mean}
  per_customer_factor: inverse_sqrt_positions
  max_within_task_ratio: 10.0
  task_reduction: weighted_mean_in_batch      # sum(w*l)/sum(w), masked rows excluded
  task_normaliser: {kind: early_loss, steps: [200, 1000], freeze_after: 1000}
  task_weights: {transitions: 3.0, campaign_response: 2.0, w_plus: 2.0, new_items_subcats: 1.5,
                 how_they_buy: 1.0, spend: 1.0, next_basket_all_items: 1.0, repeat_items: 0.3}
  max_task_weight_ratio: 10.0
  learned_task_balancing: off                 # uncertainty | gradnorm as options
losses:
  rare_binary: {kind: weighted_bce, bias_init: prior_log_odds, inference_shift: minus_log_pos_weight,
                calibrate: isotonic_bucket_9}
  transitions: {kind: weighted_softmax_ce, bias_init: log_class_share, inference_shift: minus_log_class_weight,
                calibrate: per_class_isotonic_bucket_9, compare: [logit_adjusted_tau_1, focal_gamma_2, class_balanced_0_999]}
  spend: {kind: huber, target: log1p, delta: 1.0}
  counts: {kind: poisson_nll}
  hours_to_next_session: {kind: huber, target: log1p, mask_if_none_30d: true}
items:
  vocab: about_100k
  explore_head: {kind: full_softmax, kernel: cut_cross_entropy, target: multi_hot_normalised,
                 target_weight: surprise_x_decay, decay_half_life_days: 7, temperature: {init: 0.07, clamp: [0.03, 1.0]},
                 tie_embeddings: true}
  new_item_head: {same_as: explore_head, mask_own_history: true}
  repeat_head: {kind: asl, candidates: own_history, gamma_pos: 0, gamma_neg: 4, clip_m: 0.05, miss_weight: 4.0}
  hierarchy: {subcategory: {kind: multi_hot_softmax, weight: 0.3}, category: {kind: multi_hot_softmax, weight: 0.1}}
  gate: {kind: bce_on_repeat_share, weight: 0.2}
  basket_size: {kind: poisson_nll, weight: 0.2}
  fallback_no_cce: {kind: sampled_softmax, negatives: 8192, sampler: popularity_pow_0.75,
                    logq: negatives_only, reject_positive_collisions: true}
  inference: {score: one_matmul_all_items, mix: "g*q_repeat + (1-g)*p_explore", topk_per_head: 200,
              dedupe: true, final_k: predicted_basket_size, calibrate: isotonic_bucket_9}
batching:
  stratify_by: tier
  rare_quota_per_batch: {w_plus_any_positive: 1, email_click_positive: 2, transition_grow: 8}
  customers_per_step: 512
  grad_accum_to: 4096
  pack_sequences: {max_tokens: 4096, attention: block_diagonal}
  skip_heads_without_labels: true
stability:
  optimizer: {name: adamw, beta1: 0.9, beta2: 0.95, weight_decay: 0.05, no_decay: [bias, norm, embedding]}
  lr_schedule: {warmup: linear, warmup_frac: 0.02, warmup_min_steps: 2000, decay: cosine, final_frac: 0.1}
  grad_clip_norm: 1.0
  precision: {compute: bf16, fp32: [logits_in_cce, loss_sums, softmax, task_normaliser]}
  monitor: {every_steps: 100, batch_ess_share_min: 0.30, spike_rule: "loss > 3x 200-step mean"}
  sim_test: {seeds: 5, configs: [natural_plain, three_tier_default, three_tier_weighted_loss],
             pass: {metric_seed_spread_max_points: 1.5, spikes_after_warmup: 0, vs_single_task_max_drop: 0.10,
                    calibration_rel_error_per_tier: 0.10}}
```
