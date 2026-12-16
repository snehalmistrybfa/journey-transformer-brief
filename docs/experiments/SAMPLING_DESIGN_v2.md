# Customer sampling v2: movement boost and counterparts

Written 2026-12-16 by Claude (worker samp02). Follows `SAMPLING_DESIGN.md` (v1). v1 is not changed.

> **Default:** pick 5M whole customers from training buckets 0-4 and 20-99.
> The rate depends on how the customer moved in the year **before** the window.
> Boost = inverse of the group's share, capped at 3x, and the "same level" group gets 1x.
> Inside a group nothing depends on the outcome. So every inactive or casual customer who later
> became active is sampled at exactly the same rate as look-alikes who did not. They are the counterparts.
> Eval buckets 5-9 keep every customer, weight 1.

---

## 0. A correction to v1 you need first

- One bucket = 1 in 1,000 customers, about 318k ids (measured again: buckets 0-9 hold 3.18M ids).
- Training buckets 0-4 and 20-99 = 85 buckets = **about 27M ids**, not 263M as v1 says.
- So 5M is **about 1 in 5** of the training pool, not 1 in 50. Weights are small (3 to 10), not 14 to 170.
- v1's rates (base 0.0059) would give about 0.5M customers, not 5M. Use the v2 rates.

---

## 1. Summary table: the five candidates (5M customers each)

| Design | Weight range | Kish effective size (whole sample) | Effective size, levels 0-1 | Moving groups get | Inactive/casual movers in sample |
|---|---|---|---|---|---|
| Natural (flat 18.5%) | 5.4 | 5.00M (100%) | 2.58M | 0.38-0.43M each | 0.48M |
| **Inverse share, cap 3 (default)** | 3.3-10 | 3.91M (78%) | 1.85M | 0.61-0.69M each | 0.39M |
| Inverse square root | 3.8-7.4 | 4.60M (92%) | 2.25M | 0.54-0.58M each | 0.43M |
| Equal per group (= inverse share, no cap) | 2.9-11 | 3.64M (73%) | 1.71M | 0.71M each | 0.38M |
| Matched counterparts, 1 mover : 2 look-alikes | 1-20 | 3.52M (70%) | 1.55M | mixed | **0.76M** |

- Kish effective size = (sum of weights)^2 / sum of squared weights. It says how many equal-weight customers the sample is "worth" for population numbers.
- "Inactive/casual movers" = customers at level 0-1 in the pre-year who became active or moved up in the window.

---

## 2. What the research says

**How to spread the sample across groups**

| Option | What it does | Effect | Sources |
|---|---|---|---|
| Natural | same rate for all | best calibration, rare moves under-seen | King and Zeng 2001 |
| Inverse frequency (= equal per group) | every group the same size | best recall on rare groups, hurts common ones, unstable if a group is tiny | Cui et al. 2019; Oksuz-style detection study 2020 |
| Inverse square root | halfway between | most of the recall gain, small loss in common groups | Mahajan et al. 2018; Kang et al. 2020 |
| Neyman | size x spread of the outcome | best for one known estimate, not for many tasks at once | Neyman 1934 |
| Effective-number weights | smooth inverse frequency | better balance than plain inverse | Cui et al. 2019 |

- Class-balanced loss (Cui et al., CVPR 2019): https://arxiv.org/abs/1901.05555
- Detection study, inverse frequency lifted rare-class recall a lot but hurt common classes (2020): https://arxiv.org/pdf/2006.01413
- Decoupling representation and classifier (Kang et al., ICLR 2020): square-root and balanced sampling help the last layer; the body learns well with natural sampling. https://arxiv.org/abs/1910.09217
- Square-root sampling in large weakly supervised training (Mahajan et al., 2018): https://arxiv.org/abs/1805.00932
- Balanced classification with grounded losses (2025): additive and multiplicative logit fixes match different calibration assumptions. https://arxiv.org/pdf/2512.23947
- Reweighting as an inverse problem (2026): very large weights make training unstable. https://arxiv.org/pdf/2605.10047
- The Hidden Cost of Resampling (2026, cited in v1): oversampling harms calibration; isotonic recalibration on clean data fixed it. https://arxiv.org/abs/2606.29720

**Fixing probabilities after oversampling (prior shift)**
- Logit adjustment (Menon et al., ICLR 2021): add log(true share / sample share) to each class score. https://arxiv.org/abs/2007.07314
- Survey of logit adjustment (TechRxiv, 2026): the fix assumes the only bias is the class mix. https://www.techrxiv.org/doi/pdf/10.36227/techrxiv.177127395.56824258/v1
- AdaPCLA (2026): strong prior fix early in training, then fade it. https://arxiv.org/html/2607.12645v1
- Residual reranking beyond logit adjustment (2026): learn the per-class fix on held-out data. https://arxiv.org/html/2604.01506v2
- Online Bayesian imbalanced learning (2026): the log-prior shift is the Bayes fix when priors are known. https://arxiv.org/pdf/2602.08128
- Hajek estimator: weighted mean = sum(w x value) / sum(w). See v1 section 2.
- Our case is simpler than the papers: we sample on **pre-year group**, not on the label. Inside a group, label shares stay true. So a group-level weight fixes everything exactly. No per-class logit fix is needed for the default.

**Counterparts (matched look-alikes)**
- Coarsened exact matching (Iacus, King, Porro 2012): put people into cells by rounded pre-period facts, compare inside cells. https://gking.harvard.edu/files/political_analysis-2011-iacus-pan_mpr013.pdf
- Generalized coarsened confounding (J. Causal Inference 2025): CEM is a data-driven strata estimator, with variance formulas. https://doi.org/10.1515/jci-2025-0002 , https://arxiv.org/pdf/2501.03129
- Why propensity scores should not be used for matching (King and Nielsen 2019): cell matching is more stable. https://gking.harvard.edu/publications/why-propensity-scores-should-not-be-used-formatching
- Propensity scores for case-control studies (2026): https://arxiv.org/pdf/2608.20080
- MatchIt 4.8.1 (2026) and cem (2025) R packages: https://cran.r-project.org/web/packages/MatchIt/MatchIt.pdf , https://cran.r-project.org/web/packages/cem/cem.pdf
- Local case-control sampling (Fithian and Hastie 2014): case-control helps most when the outcome is **rare** (well under 10%). https://arxiv.org/abs/1306.3706
- Rosenbaum and Rubin 1983, propensity score: https://academic.oup.com/biomet/article/70/1/41/240879

**Weight caps and effective size**
- Kish 1965, design effect from unequal weights = 1 + CV(w)^2. Effective size = n / design effect.
- Post-stratified importance sampling (2026, cited in v1): uneven weights blow up variance; keep the ratio small.

**What I take from this**
- Our "moving" groups are 8% each, not rare. Full inverse frequency is not needed; a cap of 3 keeps most of the gain.
- Movers among inactive/casual customers are 18-30%, also not rare. Outcome-based matching gives about 2x more movers, but costs calibration and weight spread. Pre-year-only cells give counterparts for free.

---

## 3. Measured numbers (BigQuery, buckets 0-9, population = x100)

Query: `sql2/02_pre_year_movement.sql`. Tables: `sql2/10_movement_tables.py`, designs: `sql2/11_compare_designs.py`.

**Set-up**
- Pre-year = 2024-06-01 to 2025-05-31 (trip data starts 2024-06, so this is the whole year we have).
- First half = Jun-Nov 2024. Second half = Dec 2024-May 2025.
- Window = 2025-06-01 to 2026-05-31. Window facts are only counted as outcomes.
- Level = trips only. 0 = no trip; 1-4 by 40th/70th/90th percentile among active customers in that period. Level 1 = "casual".
- Pre-year movement = second-half level vs first-half level.
- Channel = 2025-05-02 snapshot (store order count, online 52-week order count). "Started store" = store count 0 in 2025-05 snapshot and above 0 in 2026-05-01 snapshot.
- Walmart+ start = not paid in 2025-05-02 snapshot, paid (code 1 or 2) in 2026-05-01 snapshot.

**Pre-year movement groups (population)**

```
no trip in pre-year       121.6M  ########################  38%
same level both halves     92.6M  ###################       29%
stopped in 2nd half        27.2M  #####                      9%
started in 2nd half        26.6M  #####                      8%
went down                  25.7M  #####                      8%
went up                    24.0M  #####                      8%
```

- Only 0.48M casual customers moved up or down between halves; most level-1 movement is start/stop.

**Big finding: about half of the "no trip" group is not inactive. They are new ids.**

| Level-0 group (no trip in pre-year) | Population | Became active next year |
|---|---|---|
| known before 2024-06 (in 2024-05 snapshot) | 62.1M | **19%** |
| no history, but known at window start (snapshot or send) | 22.8M | 19% |
| no history, first seen in the window | 36.6M | 55% (they enter the list because they shopped or got a send) |

- If the universe includes ids first seen in the window, the sample is picked on future facts. That inflates "became active".
- v2 puts these ids in their own group `new_in_window` (11.5% of the pool). They are the cold-start set. Their history starts at their first event.

**Share that moved, for inactive (level 0) and casual (level 1) customers**

| Cut | Level 0: became active | Level 1: moved up |
|---|---|---|
| All | 30.0% | 18.1% |
| Store-only buyers before | 51% | 19% |
| Online-only before | 27% | 9% |
| Both channels before | 70% | 29% |
| No orders before | 15% | 19% |
| Known before 2024-06 | 19% | 20% |
| First seen in pre-year | - | 14% |
| No sends before | 33% | 17% |
| Low sends (1-25) | 20% | 17% |
| Medium sends (26-100) | 18% | 23% |
| High sends (100+) | 21% | 26% |
| Casual, same level both halves | - | 26% |
| Casual, stopped in 2nd half | - | 8% |

- Started shopping in store next year: 15% of level 0 and 5% of level 1.
- Started online: 12% of level 0 and 9% of level 1.
- Became paid Walmart+: 0.6% of level 0, 1.1% of level 1. This is the truly rare outcome.

**Mover vs counterpart cells** (cell = level x pre-year movement x tenure x send band x channel; levels 0-1 only)
- 207 cells. Movers: 50.8M. Non-movers: 149.9M. About 1 mover per 3 look-alikes.
- 129 cells have at least 50 sampled movers and 50 non-movers; they hold 99.8% of movers.
- 56 cells have at least 500 of each; they hold 96.6% of movers.
- So every mover has many counterparts in the same cell. No cell needs special help.

| Level | Pre-year | Tenure | Sends | Channel | Movers | Look-alikes | Mover share |
|---|---|---|---|---|---|---|---|
| 0 | no trip | no history | none | not in snapshot | 20.2M | 16.5M | 55% (mostly new ids) |
| 0 | no trip | known | none | no orders | 6.4M | 38.8M | 14% |
| 1 | same | known | none | store only | 3.5M | 10.9M | 24% |
| 0 | no trip | known | none | store only | 2.9M | 2.7M | 52% |
| 0 | no trip | no history | low | no orders | 1.1M | 4.9M | 19% |
| 1 | started 2nd half | first seen | none | store only | 1.1M | 4.1M | 21% |
| 0 | no trip | known | high | no orders | 1.0M | 3.3M | 24% |
| 1 | stopped 2nd half | known | none | store only | 0.8M | 8.9M | 8% |

---

## 4. The five designs in detail (training pool 27.0M, sample 5M)

**Customers per group**

| Group | Pool | Natural | Inverse share cap 3 | Inverse sqrt | Equal per group | Matched 1:2 |
|---|---|---|---|---|---|---|
| no trip, known | 7.22M | 1.34M (w 5.4) | 0.79M (w 9.2) | 1.02M (w 7.1) | 0.71M (w 10.1) | 1.22M (w 1-20) |
| started 2nd half | 2.26M | 0.42M | 0.68M (w 3.3) | 0.57M (w 4.0) | 0.71M (w 3.2) | 0.40M (w 2.8-20) |
| stopped 2nd half | 2.31M | 0.43M | 0.69M (w 3.3) | 0.58M (w 4.0) | 0.71M (w 3.2) | 0.23M (w 3.3-20) |
| went up | 2.04M | 0.38M | 0.61M (w 3.3) | 0.54M (w 3.8) | 0.71M (w 2.9) | 0.62M (w 1-20) |
| went down | 2.18M | 0.40M | 0.65M (w 3.3) | 0.56M (w 3.9) | 0.71M (w 3.1) | 0.65M (w 1-20) |
| same level | 7.87M | 1.46M | 0.79M (w 10.0) | 1.06M (w 7.4) | 0.71M (w 11.0) | 1.10M (w 2.2-20) |
| new in window | 3.11M | 0.58M | 0.79M (w 4.0) | 0.67M (w 4.7) | 0.71M (w 4.4) | 0.79M (w 4.0) |

- With 7 groups, plain inverse share and equal-per-group are **the same thing**. The cap is what makes the owner's rule different.
- Cap 3 binds on the four moving groups (each 3.3 vs 3.0 boost needed is close to the cap).

**Expected labels in the sample**

| Label | Pool | Natural | Inv. share cap 3 | Inv. sqrt | Equal | Matched 1:2 |
|---|---|---|---|---|---|---|
| Customer: stay inactive | 7.23M | 1.34M | 0.99M | 1.12M | 0.90M | 1.16M |
| Customer: became active | 3.10M | 0.57M | 0.59M | 0.56M | 0.53M | 0.84M |
| Customer: moved up | 2.39M | 0.44M | 0.46M | 0.45M | 0.47M | 0.57M |
| Customer: same | 9.07M | 1.68M | 1.70M | 1.71M | 1.77M | 1.54M |
| Customer: moved down | 2.38M | 0.44M | 0.53M | 0.50M | 0.57M | 0.53M |
| Customer: went inactive | 2.82M | 0.52M | 0.74M | 0.65M | 0.76M | 0.36M |
| Monthly label: grow | 43.5M | 8.05M | 8.33M | 8.28M | 8.60M | 8.91M |
| Monthly label: stay | 45.5M | 8.42M | 8.02M | 8.29M | 8.32M | 8.42M |
| Monthly label: decline | 19.5M | 3.61M | 3.52M | 3.61M | 3.69M | 3.65M |
| Monthly label: go inactive | 24.4M | 4.51M | 4.88M | 4.75M | 5.02M | 5.22M |
| Monthly label: stay inactive | 191.2M | 35.4M | 35.3M | 35.1M | 34.4M | 33.8M |
| Customers with any send (campaign response base) | 9.01M | 1.67M | 1.67M | 1.68M | 1.69M | 1.79M |
| Became paid Walmart+ | 0.53M | 0.10M | 0.10M | 0.10M | 0.10M | 0.11M |
| Started store | 2.01M | 0.37M | 0.44M | 0.40M | 0.41M | 0.49M |

- Monthly labels = 12 month-to-month changes per customer (a stand-in for the 30-day labels).
- Campaign response counts: I did not measure responses. Response labels scale with the exposed-customer row above.
- Walmart+ and campaign counts barely move under any movement design. Movement boosts do not help them.

**Trade-offs in plain words**
- **Natural:** perfect calibration, no weights. Moving groups get the fewest customers. Fine if the model only needs ranking.
- **Inverse share cap 3:** ~1.6x more customers in each moving group. Weights 3-10, effective size 78%. Inactive and same-level groups still have ~0.8M each, plenty for cold-start and "stay" patterns.
- **Inverse sqrt:** a gentler version: ~1.4x more movers, effective size 92%. Good if calibration matters more than rare-move recall.
- **Equal per group:** almost the same as cap 3, a bit more uneven. No extra benefit.
- **Matched 1:2:** the most inactive/casual movers (0.76M vs 0.39M). But rates depend on the window outcome. Weights reach 20, and the model sees "became active" at about 33% instead of the true 19%. You must fix the base rate (logit adjustment or recalibration on bucket 9). Gain is small because movers are not rare.

---

## 5. Recommended default

```yaml
design: movement_boost_v2
unit: customer                         # whole journey, all positions, all labels
pool: buckets 0-4, 20-99 (~27.0M ids)
universe: ids known at window start    # any trip before window, in 2024-05 or 2025-05 snapshot, or any send before window
new_ids: group "new_in_window"          # first event inside window; cold-start group, history starts at first event
seed_hash: MOD(ABS(FARM_FINGERPRINT(CONCAT('samp_v2:', CAST(customer_id AS STRING)))), 1000000) / 1e6
pick_rule: u < rate(group)              # Poisson sampling; nested for larger rates
group_as_of: window_start               # pre-year only, never window outcomes
groups:                                 # pre-year movement (H1 = first 6 months, H2 = last 6 months)
  no_trip_known:      {pool_share: 26.8%, boost: 1.0,  rate: 0.109, weight: 9.2}
  started_2nd_half:   {pool_share:  8.4%, boost: 3.0,  rate: 0.300, weight: 3.3}
  stopped_2nd_half:   {pool_share:  8.6%, boost: 3.0,  rate: 0.300, weight: 3.3}
  went_up:            {pool_share:  7.6%, boost: 3.0,  rate: 0.300, weight: 3.3}
  went_down:          {pool_share:  8.1%, boost: 3.0,  rate: 0.300, weight: 3.3}
  same_level:         {pool_share: 29.2%, boost: 1.0,  rate: 0.100, weight: 10.0}   # owner rule: not oversampled
  new_in_window:      {pool_share: 11.5%, boost: 2.5,  rate: 0.253, weight: 4.0}
boost_rule: min(3, share(same_level) / share(group)); same_level = 1
expected: {customers: 5.0M, weight_range: 3.3-10, weight_ratio: 3.0, kish_ess: 3.91M}
counterparts: automatic                 # rate never depends on window outcome, so movers and look-alikes in the
                                        # same pre-year cell are sampled at the same rate
balance_cells: level x pre_move x tenure x send_band x channel   # 207 cells; check movers and look-alikes per cell
weights_in_loss: yes, as stored          # ratio 3 is small; or train unweighted and recalibrate on bucket 9
calibration: isotonic or temperature on bucket 9 census; report Hajek-weighted metrics
logit_adjustment: not needed            # sampling is on pre-year group, not on the label
eval: census of buckets 5-9, weight 1
optional_addon: matched_1to2 for levels 0-1 only as a separate contrast set (training only, with base-rate fix)
```

**Why this one**
- It is the owner's rule as stated, with the cap doing real work.
- Each moving group gets ~0.65M customers, up from ~0.4M.
- Inactive/casual movers still number ~0.39M with ~1.9M look-alikes beside them, in every cell.
- Weights stay within 3x, so weighted training is stable and calibration is a simple fix.
- Nothing depends on window outcomes, so no leakage and no per-label correction.

---

## 6. Open questions

1. Levels here are trip-only. The build should use LEAST(trip, spend). Group shares will shift a little.
2. Pre-year movement uses only 12 months (trips start 2024-06). A yearly re-base will have 2 years.
3. Campaign response and Walmart+ are not helped by movement boosts. Keep v1's send-band multiplier on top (x2 for any pre-window sends)? It would raise exposed customers from ~1.7M to ~2.5M and lower effective size.
4. Walmart+ sign-up is rare (0.5M in the pool). If it is a main task, add a boost for "former" and "trial" members.
5. The "store order count" in the snapshot may be lifetime, not yearly. "Started store" uses it as 0 -> above 0, so it is a rough number.
6. New-in-window ids: confirm they belong in training (cold-start) and not only in the cold-start test.

## Files
- `/home/s0m0ohl/smart_seg_latest/session_guard/workers/jobs/20261213_v5_migration/coord_pipeline/jobs/sampling_design/out_claude/SAMPLING_DESIGN_v2.md`
- `/home/s0m0ohl/smart_seg_latest/session_guard/workers/jobs/20261213_v5_migration/coord_pipeline/jobs/sampling_design/out_claude/sql2/00_trip_schema.sql`
- `/home/s0m0ohl/smart_seg_latest/session_guard/workers/jobs/20261213_v5_migration/coord_pipeline/jobs/sampling_design/out_claude/sql2/01_snapshot_dates.sql`
- `/home/s0m0ohl/smart_seg_latest/session_guard/workers/jobs/20261213_v5_migration/coord_pipeline/jobs/sampling_design/out_claude/sql2/02_pre_year_movement.sql`
- `/home/s0m0ohl/smart_seg_latest/session_guard/workers/jobs/20261213_v5_migration/coord_pipeline/jobs/sampling_design/out_claude/sql2/10_movement_tables.py`
- `/home/s0m0ohl/smart_seg_latest/session_guard/workers/jobs/20261213_v5_migration/coord_pipeline/jobs/sampling_design/out_claude/sql2/11_compare_designs.py`

BigQuery billed: about 58.6 GB (schema 0.01, snapshot dates 0 (cached), movement 58.58). Buckets 0-9 only.
