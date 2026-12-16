# Default customer sampling for the journey transformer

Written 2026-12-16 by Claude (worker samp01). Plain English, short sentences.

> **Default:** take whole customers. In training buckets, sample about 5M customers with a hash rule.
> The rate depends only on things known before the window: starting level, past campaign sends, tenure.
> Every customer keeps a weight = 1 / their sampling rate. A uniform 1M slice is nested inside.
> Eval buckets 5-9 are **not** sampled at all: every customer is kept, weight 1. That keeps all metrics honest.

---

## 1. Summary table

| Part | Buckets | Who | How picked | Weight |
|---|---|---|---|---|
| Training sample | 0-4, 20-99 | ~5M of ~263M | hash rule, rate by pre-window stratum | 1 / rate |
| Uniform slice (inside training sample) | 0-4, 20-99 | ~1M | same hash, flat rate 0.38% | 1 / 0.0038 |
| Early stop | 5-6 | all ~620k | census | 1 |
| Tune | 7-8 | all ~620k | census | 1 |
| Calibrate | 9 | all ~310k | census | 1 |
| Final test (last 3 months) | 7-9 | all ~930k | census | 1 |
| Cold-start test | 7-9 | customers whose first event is in the test months | census | 1 |
| Spare / separate pool | 100-119 / 120-159 | not used by default | | |
| Never read | 10-19, 160-179 | | | |

Bucket sizes: one bucket = 1 in 1,000 customers, so about 310k customer ids each (measured, see section 3).

---

## 2. What research says (sources)

**Whole-user sampling is the norm in large sequence recommenders.**
- Meta HSTU, 2024: trains on full user histories. It emits one training example per user at the end of a session, so each user counts about once, not once per event. This cuts cost and avoids heavy users dominating. https://arxiv.org/abs/2402.17152
- Efficient Dataset Selection for Continual Adaptation of Generative Recommenders, 2026: picks small subsets of user sequences by score for retraining HSTU; compares against a uniform random set of users. Shows that a chosen subset can match full data, and that a uniform reference set is still needed to judge it. https://arxiv.org/abs/2604.07739
- Generative Recommendation survey, 2025: industrial systems (HSTU, MTGR by Meituan, DFGR, Kuaishou OneRec) build samples per user and aggregate per user to save compute. https://www.techrxiv.org/doi/10.36227/techrxiv.176523089.94266134

**Oversampling hurts calibration unless you correct it.**
- The Hidden Cost of Resampling, 2026: oversampling a rare class makes predicted probabilities wrong; the more you oversample, the worse. Prior correction keeps ranking (AUC) but did not fix calibration error; isotonic recalibration on clean data did. https://arxiv.org/abs/2606.29720
- King and Zeng, Logistic Regression in Rare Events Data, 2001: when you sample on the outcome, fix the intercept (prior correction) or use weights. https://gking.harvard.edu/files/0s.pdf
- Isotonic-calibrated inverse probability weights, 2025 (CLeaR): make weights themselves calibrated. https://arxiv.org/abs/2411.06342

**Weighted estimates and stratified design (classics, still the basis).**
- Horvitz and Thompson, 1952: unbiased total = sum of value / inclusion probability. https://www.jstor.org/stable/2280784
- Hajek ratio estimator: divide the weighted sum by the sum of weights; more stable when sample size varies (as in hash / Poisson sampling). Overview: https://en.wikipedia.org/wiki/Inverse_probability_weighting
- Neyman, 1934: best allocation per stratum is proportional to stratum size times spread of the outcome. https://www.jstor.org/stable/2342192
- Post-stratified importance sampling, 2026: weighted estimates can have huge variance when weights are uneven; smooth by strata. Reason to cap weight ratios. https://arxiv.org/abs/2611.05238
- Case-control sampling with weight calibration, 2026: keep 1/probability weights per subject, then calibrate weights to known totals (raking). https://arxiv.org/abs/2611.08238

**What I take from this**
- Sample customers, not rows. Keep every position of a chosen customer.
- Stratify on pre-window facts. Oversample rare useful groups for training only.
- Store the inclusion probability per customer. Use Hajek-weighted metrics.
- Keep a clean, unsampled set for calibration and testing. Recalibrate there (isotonic), not on the training sample.
- Keep the gap between smallest and largest weight within about 10 to 1 in training to avoid noisy weighted loss.

---

## 3. Strata sizes measured in BigQuery

Full tables: `strata_sizes.md` (same folder). Query: `sql/02_strata_sizes.sql`. Buckets 0-9, times 100 for population.

**Set-up used**
- Reference year = 2025-06-01 to 2026-05-31. Pre-window = before 2025-06-01.
- Universe = anyone in trips (2024-06 to 2026-11), the 2025-05-02 customer snapshot, or the send history. About **310M ids**. Only ~200M were ever active, which matches the owner figure.
- Level per month here is trip-only (0 = no trip, 1-4 by p40/p70/p90 of trips among active customers that month). The program level uses LEAST(trip, spend). Spend was left out to save cost, so these are a close guess, not the exact program level.
- Starting level = trips in the 90 days before the window, same cutoffs.

**Trajectory over the reference year (population, millions)**

```
always inactive        110.6  ##################################  36%
mixed / steady         100.9  ###############################     33%
new or reactivated      48.8  ###############                     16%
churned                 29.4  #########                           9.5%
mostly grow              9.0  ###                                 2.9%
mostly decline           8.8  ###                                 2.8%
stuck at same level      2.6  #                                   0.8%
```
- "Stuck" here is strict: same level in all 12 months. Almost all of it is level 4 (2.3M of 2.6M). Customers stuck loosely (within one level) sit in "mixed / steady".
- "Always inactive" with a starting level 1-4 (9.3M) are people who stopped just before the window.

**Starting level**: 0 = 167M (54%), 1 = 66M, 2 = 34M, 3 = 29M, 4 = 14M.

**Campaign sends in the reference year**: none 204M (66%), 1-50 = 32M, 51-200 = 24M, over 200 = 50M.
- Pre-window sends (Dec 2024 - May 2025) predict window sends well: 405 of 499 thousand (sample) high-window customers were already high before. So **pre-window send band is a safe stand-in** for exposure in eval strata.
- Sends sharply rise with level: level 4 has 8.1M of 14.2M in the high band; level 0 has 14M of 167M.

**Tenure (first trip in data, data starts 2024-06)**: seen 6+ months before window 170M, first trip in the 6 months before 27M, no trip before window 114M.

**Channel (from 2025-05-02 snapshot order counts)**: store only 112M, both 61M, online only 22M, no orders 72M, not in snapshot 43M.

**Walmart+ (snapshot code)**: paid 13.6M, trial 1.2M, former 25.6M, never 211M, unknown 59M.

---

## 4. Recommended default (5M training customers)

```mermaid
flowchart LR
  U[All ids in train buckets ~263M] --> S{pre-window stratum}
  S -->|rate r_h by level x send band| T[Training sample ~5M, weight 1/r_h]
  T --> C[Uniform 1M slice inside: flat rate]
  E[Buckets 5-9 all ids] --> M[Early stop, tune, calibrate, test: weight 1]
```

```yaml
design: default_v1
unit: customer          # a picked customer brings the full journey; all positions, all labels
seed_hash: MOD(ABS(FARM_FINGERPRINT(CONCAT('samp_v1:', CAST(customer_id AS STRING)))), 1000000) / 1e6   # u in [0,1), independent of the bucket hash
pick_rule: u < rate(stratum)           # Poisson sampling; nested for any larger rate
stratum_as_of: window_start            # facts known before the first training position
strata:                                # 5 x 4 x 3 = 60 cells, all pre-window
  start_level: [0, 1, 2, 3, 4]         # LEAST(trip, spend) level over the 90 days before window start
  send_band_pre: [none, low, medium, high]   # sends in the 6 months before window start
  tenure: [seen_6mo_plus, first_trip_last_6mo, no_trip_yet]
rate: base * level_mult[start_level] * send_mult[send_band_pre]
  base: 0.0059                         # tuned to hit ~5M
  level_mult: {0: 1.0, 1: 2.5, 2: 3.5, 3: 4.0, 4: 5.0}
  send_mult:  {none: 1.0, low: 2.0, medium: 2.5, high: 2.5}
  tenure_mult: {all: 1.0}              # stratify for balance checks only, no extra rate
  floor: 0.0038                        # never below the uniform slice rate, so the uniform slice is nested
uniform_slice: {rule: "u < 0.0038", size: ~1.0M, weight: 263}   # honest training-side metrics and margin checks
weight: 1 / rate                       # stored per customer; range about 14 to 170 (ratio ~12x)
target_size: ~5M customers (train buckets 0-4, 20-99)
no_purchase_in_window: keep            # they are the stay_inactive / go_inactive signal; level-0, no-send cell gets the lowest rate
campaign_labels: masked when the customer has no send at that position
eval: census of buckets 5-9, weight 1
cold_start: census of customers in 7-9 whose first event is in the final 3 months
```

**Expected training sample (5M)** - approximate, from the measured tables:

| Starting level | Population (train buckets) | Sampled | Avg weight |
|---|---|---|---|
| 0 | 142M | 1.13M | ~110 |
| 1 | 56M | 1.17M | ~42 |
| 2 | 29M | 0.94M | ~27 |
| 3 | 24M | 1.01M | ~21 |
| 4 | 12M | 0.74M | ~14 |

| Trajectory | In population | In sample | Population share -> sample share |
|---|---|---|---|
| always inactive | 94M | 0.86M | 36% -> 17% |
| new / reactivated | 41M | 0.33M | 16% -> 7% |
| churned | 25M | 0.54M | 9.5% -> 11% |
| stuck same level | 2.2M | 0.13M | 0.8% -> 2.5% |
| mostly grow | 7.7M | 0.22M | 2.9% -> 4.4% |
| mostly decline | 7.5M | 0.29M | 2.8% -> 5.7% |
| mixed / steady | 86M | 2.6M | 33% -> 53% |

- Customers with any campaign send: 34% of population, about **62% of the sample** (3.1M).
- Ranges of rows per year (owner figures: 26 sessions, 10 sampled days, 130 sends per customer-year; most low-level customers have far fewer):
  - purchase sessions: up to ~130M
  - sampled days (level-change labels): ~50M
  - sends (campaign labels): ~3.1M exposed x 130 = up to ~400M
- **GPU guess:** about 300-350 events per customer for 2 years, so ~1.5-2B tokens per epoch. A ~50M-parameter model is ~6e17 operations per epoch. On 8 H100s, about 15-40 minutes per epoch in practice. Treat as order of magnitude only.

**Expected 30-day level-change labels (sampled days, ~50M per year)**

| Class | Population share (measured) | Expected sample share (rough) | Sample labels / year |
|---|---|---|---|
| stay_inactive | 30% | ~15% | ~7.5M |
| stay | 27% | ~30% | ~15M |
| grow | 21% | ~22% | ~11M |
| go_inactive | 11% | ~16% | ~8M |
| decline | 10% | ~17% | ~8.5M |

The sample shares are my estimate from the level mix. Measure them on the first built sample. Every class gets millions of labels, so no class needs outcome-based oversampling by default.

---

## 5. Alternatives

**Alternative 1: plain uniform (simplest, perfectly calibrated)**
```yaml
design: uniform_v1
rate: 0.019 everywhere       # ~5M
weight: 53 for all
pros: no weights in the loss; metrics need no correction
cons: 54% start at level 0 and 66% get no sends; rare moves (stuck, grow, decline) get ~3x fewer customers;
      campaign tasks get ~1.7M exposed customers instead of ~3.1M
```

**Alternative 2: default plus outcome-based boost (training only)**
```yaml
design: default_plus_trajectory_v1
base: as default
extra_mult_by_window_trajectory: {stuck_same_level: 3, mostly_grow: 2, mostly_decline: 2, churned: 1.5, others: 1}
applies_to: training buckets only   # NEVER in buckets 5-9
weight: 1 / final_rate              # must be used in loss or at least in calibration
note: trajectory uses outcomes inside the training window; fine for training with weights,
      it would leak and bias if used to pick eval customers
cost: ~6M customers; stuck rises to ~0.4M, grow ~0.45M, decline ~0.6M
```

**Alternative 3: sizes 1M and 20M of the default (nested)**

| Size | base | Rows/year sends | Epoch on 8 H100 | Use |
|---|---|---|---|---|
| 1M | 0.0012 (floor drops to 0.00076) | ~80M | ~5 min | smoke tests, fast sweeps |
| 5M | 0.0059 | ~400M | ~15-40 min | default |
| 20M | 0.0236 | ~1.6B | ~1-3 h | final model if 5M under-fits; weights fall to ~4-28 |

Because the pick rule is `u < rate`, the 1M sample sits inside the 5M, and the 5M inside the 20M.

**Optional eval cost cut (if census of 5-9 is too big)**
- Keep all customers, except the level-0, no-send, no-trip-before cell. Keep 25% of it with weight 4.
- This uses only pre-window facts, so it stays exactly reweightable.

---

## 6. Rules for leakage and oversampling

| Where | Stratify on | Outcome-based oversampling? |
|---|---|---|
| Training buckets | pre-window facts (default); window trajectory allowed (alternative 2) | Yes, with stored weights |
| Early stop, tune, calibrate (5-9) | none (census) or pre-window facts only | **No** |
| Final test, cold start | none (census) | **No** |

- Strata are frozen as of the window start. A customer never changes stratum mid-window.
- Sends are picked by Walmart, not the customer, but in-window send counts still follow in-window activity. So eval uses pre-window send band only.

---

## 7. New customers and refresh

- The pick rule is a hash, so it is fixed per customer and cheap to recompute.
- New customer (first event after window start): stratum = `new`, starting level 0, send band from sends before first event. Rate = the level-0 rate times 2, so the model sees enough starts.
- Monthly refresh: recompute strata only for new ids. Existing picks stay picked. Store `sample_version`, `stratum`, `rate`, `weight`, `assigned_on` per customer in one table.
- Each yearly re-base: re-stratify everyone at the new window start, new salt (`samp_v2`), keep the old table for reproducibility.
- Cold-start test: buckets 7-9 customers whose first event falls in the final 3 months. Census, weight 1.

---

## 8. How to report metrics

- **Population metrics from the training sample**: use the Hajek estimator, weighted mean = sum(w x value) / sum(w). Do it per customer, then per position if needed (a customer weight applies to all their positions).
- **Eval metrics (5-9)**: no weights needed (census). Multiply counts by 1,000 per bucket for population totals.
- **Weighted AUC / log loss**: pass `sample_weight = w` (scikit-learn supports this). Report both weighted and unweighted; label which is which.
- **Calibration**: fit isotonic or temperature scaling on bucket 9 (census). Never on the oversampled training sample. If training used weights in the loss, also check reliability per starting level.
- **Effective sample size** per stratum: (sum w)^2 / sum(w^2). Report it next to each metric so small strata are not over-read.

**Margin checks on every built sample (weighted sample vs population)**

| Check | Pass rule |
|---|---|
| Customers by starting level | weighted share within 0.5 percentage points of population |
| Customers by pre-window send band | same |
| Tenure, channel, Walmart+ code | same |
| 30-day level-change class mix on uniform slice | within 1 point of measured split (30/27/21/11/10) |
| Sum of weights | within 1% of population id count in train buckets |
| Uniform slice vs weighted full sample | same means within sampling error |

If a margin fails, rake the weights (adjust them to match known totals) and record the change.

---

## 9. Open questions

1. Universe: should the ~110M ids with no trip in the whole year (many never active) be in it? Default keeps them at the lowest rate.
2. Starting level here is trip-only. The build should use LEAST(trip, spend); shares will shift a little.
3. Is a census of buckets 5-9 (~1.55M customers) affordable for GPU eval? If not, use the 25% cut in section 5.
4. Should weights go into the training loss, or only into calibration and metrics? Default: use weights in metrics and calibration; train with weights clipped to 10x ratio.
5. Send history starts 2024-12-01, so pre-window send band uses only 6 months.

## Files
- `/home/s0m0ohl/smart_seg_latest/session_guard/workers/jobs/20261213_v5_migration/coord_pipeline/jobs/sampling_design/out_claude/SAMPLING_DESIGN.md`
- `/home/s0m0ohl/smart_seg_latest/session_guard/workers/jobs/20261213_v5_migration/coord_pipeline/jobs/sampling_design/out_claude/strata_sizes.md`
- `sql/00_schema.sql`, `sql/02_strata_sizes.sql`, `sql/03_send_history_range.sql`, `sql/04_snapshot_dates.sql`, `sql/05_trip_range.sql`

BigQuery billed: about 170 GB in total (schema 0.01, trips range 8.4, snapshot range 40.4, send history range 41.2, snapshot dates 40.4, strata 39.6).
