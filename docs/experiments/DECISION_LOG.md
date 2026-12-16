# Decision log: how every default was chosen

Written 2026-12-16. Owner decisions are marked **owner**. Everything else was decided by Claude
(the coordinator session) from measured numbers, and the reasoning is written out in full so it
can be checked or overturned.

---

## 1. Customer sampling: four tiers, casual customers boosted

**The question.** Which customers do we train on, and in what proportion, so the model learns
how customers move between stages in all directions, including the people who did not move?

**What we measured** (buckets 0-9, scaled x100; `HOLISTIC_TRAINING_DESIGN.md`):
- The training pool (buckets 0-4 and 20-99) holds about **27M ids**, not 263M. The first study got
  this wrong and the error was passed on before it was caught. 5M customers is about 1 in 5 of the pool.
- 16 tasks were counted across **2,247 customer groups** (previous-year level x movement x send band
  x Walmart+ code x channel x tenure).
- Where the labels sit, per 100 customers in each previous-year level, for level-up moves in 30 days:
  inactive 47, casual 145, level 2 288, level 3 324, top 234.
- Inactive customers are 38% of the pool but hold only 2-10% of most positives.
- Casual customers are 25% of the pool; about 18% of them move up in the following year.

**Designs compared** (5M customers each; effective size = Kish share of 5M):

| Design | Weights | Effective size | Worst task | Average over 16 tasks |
|---|---|---|---|---|
| Plain random | 5.4 | 100% | 1.00x | 1.00x |
| Movement boost (movers 3x) | 3.0-8.9 | 77% | 0.89x (repeat items) | 1.05x |
| Optimiser, raise the weakest task | 3.1-9.3 | 77% | 1.18x | 1.22x |
| 60% random + 40% rare-targeted | 1.0-9.0 | 88% | 0.98x | 1.33x |
| Three tiers | 3.3-9.9 | 83% | 1.10x | 1.33x |

**What we chose.** The three tiers, **plus a fourth tier for casual customers at 3x**:

- inactive in the previous year: 1x
- **casual (previous-year level 1): 3x**
- active level 2-4, no sends: 2x
- active level 2-4, with sends: 3x
- scoring buckets 5-9: every customer, weight 1

**Why.**
1. The movement boost was rejected because it is not a joint design: it lifts transitions a little
   and *lowers* repeat items to 0.89x. A design that makes any task worse is not acceptable.
2. The optimiser was rejected as the written default because its answer is unstable: it assigns
   "low rate or 3x" per group, and which groups get 3x shifts between near-equal solutions. The
   three-tier rule writes down its main pattern in a form a person can read and check.
3. The casual tier was added by Claude, for the owner's own reason: the casual-to-active journey
   is the point of the project. Casual customers have the second-highest rate of moving up (145 per
   100 per year) and are a quarter of the pool, yet the three-tier rule put them in the same 2x
   bucket as level 4 customers who almost never grow. Raising them to 3x adds roughly 0.5M casual
   customers to the sample.
4. It keeps the weight spread at 3x, the same as the tested designs, so stability is unchanged.
   The effective size falls slightly from 83%, because more customers now sit in the top tier.

**The honest limits of this choice.**
- The fourth tier was **not** run through the comparison script. Its effect on the 16 tasks and on
  the effective size is an estimate, not a measurement. It must be re-run with `py/05_simple_rule.py`
  before training. If it drops any task below 1.0x, drop it and keep three tiers.
- The counts behind all designs use stand-in labels (monthly trip levels, membership codes), not the
  final label tables. Re-run once those are built.

**Why movers and their look-alikes both appear.** Tiers are set from the previous year only. Nothing
in the rule looks at what the customer did during the window. So a casual customer who grew and a
casual customer who stayed flat are picked at the same rate: the comparison group comes for free, and
no base-rate correction is needed. A matched design that picks on the outcome was tested and rejected:
it doubled movers but reported "became active" at 33% against a true 19%.

---

## 2. The sampling weight stays out of the loss

**Chosen by Claude.** Each customer stores weight = 1 / their tier's rate (3.3 to 9.9), but the weight
is **not** multiplied into the training loss. It is used for population averages, scoring and calibration.
A YAML switch turns it on, clipped to 0.5-2.

**Why.** Tiers are decided by previous-year level and send band, and the model sees both in the history
tokens. Sampling on inputs does not change the probability of the label given those inputs, so the
weight is not needed for correctness. Putting it in multiplies with class, task and position weights and
spreads the per-example weight over more than 100x, which makes the gradient noisy.

**This overrides an earlier line in the brief** that multiplied the row weight into the transition loss.
The owner was told; the switch keeps the old behaviour available.

**Safety measure.** The tier is also given to the model as one input token (3 or 4 values), so a model that
cannot fully infer its own tier from history is not penalised.

---

## 3. Weight caps and how weights combine

Per example: label mask x class or positive weight (capped) x rare-move bonus or item surprise
x 1/sqrt(labelled positions for that customer).

- **Within one task the spread is at most 10x.** With the cap, a Walmart+ batch keeps 64% of its
  statistical worth; uncapped weights (49x) keep 8%.
- **Each task's loss is a weighted mean inside the batch**, so masked rows cost nothing.
- **Each task loss is divided by its own early value** (steps 200-1,000, then frozen) before the
  owner's task weights are applied, so no task dominates because its loss happens to be large.
- **1/sqrt(positions)** stops the heaviest shoppers from owning the item gradients: a top shopper has
  about 150 trips a year, a casual one about 5.
- Fixed task weights were kept over learned balancing, because two careful studies found tuned fixed
  weights match the newer automatic methods.

---

## 4. Level-change label: the "stay inactive" fix

**Measured** (`TRANSITION_SHARES_MEASURED.md`, about 53M sampled customer days): under the old rule,
"go inactive" was about 40% of labelled 30-day rows, because a customer with no trips before *and* no
trips after was counted as going inactive. That is not a move.

**Chosen by Claude:** start level 0 with no trips in the end window becomes `stay_inactive` and counts
as staying. "Go inactive" then falls to about 11%, and the 30-day split becomes roughly
stay_inactive 30, stay 27, grow 21, go_inactive 11, decline 10.

**Effect on weights.** The classes are now only about 3 to 1 apart, so the class weights come out
between 0.95 and 1.64 and the cap never binds. The 1.5x grow bonus matters more than the formula.

---

## 5. Class weighting: not plain inverse frequency

| Kind of label | Default | Why |
|---|---|---|
| Level change (5 classes) | weighted softmax, weights = 1/sqrt(share) within start level, cap 4, plus grow 1.5 and 2+ level 1.25 | shares are mild; heavier weighting would distort probabilities for no gain |
| Rare yes/no (Walmart+, campaign response) | weighted yes/no loss, positive weight min(10, sqrt(neg/pos)), start bias at the base rate, then calibrated | keeps probabilities usable |
| Opens and clicks | plain yes/no loss | not rare enough to need weighting |
| Spend | Huber on log(1+spend) | spend is skewed with many zeros |

Focal loss and the asymmetric loss were **rejected for rare yes/no heads**: both distort probabilities,
and we need calibrated numbers for campaign targeting. They stay as comparison options in YAML.

**Calibration.** Class weights and the inference shift leave probabilities biased, so every probability
head is recalibrated on bucket 9 (isotonic, per class for transitions).

---

## 6. Items: repeat and explore split, with the owner's asymmetric penalty

**Owner's ask:** the model must not earn credit for predicting obvious repeats, but must not miss them;
a missed repeat should cost about 4-5x a correct one.

**Chosen design.**
- **Explore head:** exact softmax over all ~100K items, using the memory-saving cross-entropy. A basket
  with several items shares its target across them, weighted by surprise x a 7-day decay.
- **Repeat head:** scores only the customer's own past items, with an **asymmetric loss**: missed repeat
  weight 4, easy negatives discounted, small margin. An already-correct easy repeat adds almost nothing.
- **Category heads** give partial credit through the tree.
- **A learned gate** mixes repeat and explore scores; **a basket-size head** sets how many items to return.
- Fallback without the memory-saving kernel: sampled softmax with the 2025 correction applied to
  negatives only.

**Why this shape.** The asymmetric loss is exactly the "4x for a miss, almost nothing for an easy hit"
behaviour the owner described. Splitting repeat from explore is what recent next-basket work found
necessary: a single head is dominated by repeats, because 34% of item-days are repeats while 82% of
distinct items bought in a year are new.

**Tuning:** miss weight 2, 4 or 6 on buckets 7-8. Keep the one with the best new-item ranking, as long as
repeat recall stays within 1 point of the frequency baseline. Scores are always reported split into
repeat, new and all, beside that baseline.

---

## 7. Training stability and efficiency

- Batches are stratified by tier, with a minimum number of rare positives in each batch.
- 512 customers per step, accumulated to 4,096; sequences packed with block-diagonal attention.
- AdamW, 2% warmup, gradient clipping at 1.0, bf16 with the losses and logits in fp32.
- Heads with no labels in a batch are skipped entirely.
- A stability test on the simulator runs 5 seeds across three settings (plain random, the default, and
  the default with the sampling weight in the loss) and checks seed spread, loss spikes and calibration.

---

## 8. Other defaults recorded elsewhere

- **Walmart+ codes** (1 paid annual, 2 paid monthly, 3 trial, 4 lapsed, 5 never): `WALMART_PLUS_CODES.md`.
- **Level cut-offs refit monthly** on the prior 365 days, both windows using the same fit. Owner approved.
  The old single fit (data to 2026-05-30) stays only as a comparison option.
- **Opens and clicks per send day**, window from the day after the send. **owner**
- **No push-click head** (push clicks are always 0). **owner**
- **Add-to-cart kept as a site-level count**, head off by default. **owner**
- **Narrow Walmart+ proxy accepted. owner**
- **Two new tables approved** (sends by day, CRM response). **owner**
- **Item attributes fixed for all dates. owner**
- **Pluggable inputs with placeholders** for missing sources, so adding data later changes no code. **owner**

---

## 9. Still open

1. **Walmart+ trial start** has only about 9,000 positives a year in 5M customers, and no sampling design
   fixes that. Either add a label-only top-up of non-members, or accept a weak trial head.
2. **Frozen id maps.** Sends, opens, clicks, browsing and visits all link to customers through maps frozen
   on 2026-08-31. Read strictly, none can serve an anchor before that date, which removes most campaign
   history. Default for now: use them with a flag.
3. **Session-level browsing access.** The better browsing source returns 403 since 2026-12-08. Getting it
   back would give about 3 years of browsing with app-versus-web, with no design change.
4. **Re-run the tier comparison** with the casual tier before training (see section 1).
