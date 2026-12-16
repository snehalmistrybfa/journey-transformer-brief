# Loss weighting for the customer-journey transformer

Written 2026-12-16 by Claude (Opus), no helper models. Answers owner questions 1 and 2.
Brief read: `/home/s0m0ohl/smart_seg_latest/session_guard/workers/jobs/20261213_v5_migration/coord_pipeline/jobs/feature_recipes/BRIEF_latest.md` (task weights lines 337-354, rare transitions 374-386, Walmart+ 398-410, item loss 596-621, masks 230-242).

> **Short answer:** do not weight every label by inverse frequency. Use **logit adjustment** (shift scores by the log of the class share) for single-choice and yes/no labels, keep **mild** class weights (inverse square root, cap 5) only where we want to push recall, and handle repeat items with **separate repeat and new-item heads** plus a positive weight of 4 on missed repeats. Recalibrate every probability head on bucket 9.

---

## 1. Recommended defaults per task type

| Task type | Example | Default loss | Class / item weight | Cap | Recalibrate |
| --- | --- | --- | --- | --- | --- |
| Single-choice, few classes | stage move (5 classes) | cross-entropy + **logit adjustment** (tau 1.0) | inverse sqrt share, rescaled to mean 1 | 5 | temperature on bucket 9 |
| Many items (100K) | next basket, 14/30-day items | full softmax (Cut Cross-Entropy) | surprise weight `min(-log p_freq, 5)` on new items only | 5 | separate unweighted copy or temperature |
| Rare yes/no | Walmart+ sign-up/leave, campaign response | binary cross-entropy + **logit adjustment** (prior log-odds) | positive weight `min(sqrt(neg/pos), 5)` | 5 | Platt or isotonic on bucket 9 |
| Common yes/no | open, click | plain binary cross-entropy | none | - | check only |
| Spend | spend per department | Tweedie or log1p + Huber | none | - | not needed (check bias) |

- **Task weights** stay as in the brief (transitions 3.0, campaign 2.0, Walmart+ 2.0, new items 1.5, base 1.0, repeat 0.3).
- Normalize each task's loss to about 1 at the start (divide by its loss after the first 200 steps). Then the YAML task weights mean what they say.
- Try **uncertainty weighting** as the only automatic method on the first run. Keep fixed weights unless it wins on bucket 7-8.

---

## 2. Question 1: should all labels get inverse-frequency weights?

**No.** Research since 2020 says reweighting is the weakest of the options for rare classes, and it hurts calibration.

### 2.1 Our transition shares are not very skewed

Measured 30-day shares: grow 21, stay 27, decline 10, go_inactive 11, stay_inactive 30 (out of 100).

| Class | Share | Inverse share (vs stay) | Inverse sqrt (vs stay) | Effective number, beta 0.999 |
| --- | --- | --- | --- | --- |
| grow | 21% | 1.29 | 1.13 | about 1 (see note) |
| stay | 27% | 1.00 | 1.00 | about 1 |
| decline | 10% | 2.70 | 1.64 | about 1 |
| go_inactive | 11% | 2.45 | 1.57 | about 1 |
| stay_inactive | 30% | 0.90 | 0.95 | about 1 |

- The rarest class is only 3 times rarer than the commonest. No cap is ever reached at 30 days.
- Note: the effective-number weight `(1-beta)/(1-beta^n)` becomes flat once each class has many thousands of rows. We have millions, so with beta 0.999 it gives equal weights. It only helps with small counts.
- At 91 days and for heavy customers, shares will be more skewed. Weights should be computed per window and per start level, as the brief says.
- **Takeaway:** the class weights matter little here. The grow bonus (1.5) matters more than the weighting formula.

### 2.2 What each method does

| Method | What it changes | Good at | Weak at | Source |
| --- | --- | --- | --- | --- |
| Inverse frequency weight | loss weight per class = 1/share | recall of rare classes | noisy gradients, bad probabilities, overfits rare class | classic; Cui 2019 |
| Inverse sqrt weight | 1/sqrt(share) | milder version, steadier | still skews probabilities | Mikolov 2013 style; Mahajan 2018 |
| Effective number (class-balanced) | weight = (1-beta)/(1-beta^n) | small counts | flat for big data like ours | Cui et al. 2019 |
| Focal loss | down-weights easy rows by (1-p)^gamma | many easy negatives | probabilities overconfident-low; gamma needs tuning | Lin et al. 2017; Mukhoti 2020 |
| **Logit adjustment** | adds tau x log(share) to scores in training (or subtracts at prediction) | balanced error, sound theory, no extra weights | needs class shares | Menon et al. 2021 |
| Balanced softmax | same idea, from a likelihood view | same | same | Ren et al. 2020 |
| LDAM | bigger margin for rare classes | very small classes | extra settings; used with deferred reweighting | Cao et al. 2019 |

- Logit adjustment and balanced softmax are the same fix seen two ways. They keep a correct probability model: remove the shift (tau x log share) and you get calibrated priors back.
- Reweighting changes the optimum. It makes the model think rare classes are more common. That is why probabilities need a fix afterwards.
- Recent long-tail work (2023-2025) keeps logit adjustment as the strong, simple baseline. Most newer methods add small gains on top of it.

### 2.3 How to pick the cap

- The cap stops one rare class (or rare item) from making a batch's gradient noisy.
- Rule of thumb: pick the cap so no class carries more than about 30% of the total weighted loss in a batch.
- Simple version: cap 5 for inverse sqrt (it is reached only at share below about 1 in 25 of the common class). Cap 10 is fine but rarely binding.
- Tune on bucket 7-8: try caps 3, 5, 10. Pick the smallest cap that gets within 1 point of the best macro-F1.

### 2.4 Mixing with the sampling weights (14 to 170)

- The stratified sample oversamples rare customers. The inverse-probability weights (14-170) undo that, so totals are unbiased.
- Problem: multiplying row weight x class weight x task weight gives a spread over 100x. A few rows then drive each batch. Gradients get noisy.
- Also, oversampling and then weighting back cancels the reason we oversampled.

**Recommendation:**

- In **training**, use **stabilized row weights**: `w_row = clip(ipw / mean(ipw), 0.2, 5)`. Or skip row weights in training and use them only in evaluation (the brief allows this: YAML option).
- Keep the full inverse-probability weights in **evaluation and recalibration**, so reported rates match the population.
- If the training sample's class shares differ from the population, logit adjustment should use the **training-sample shares**. The calibration step then maps back to population shares.

### 2.5 Calibration and how to fix it

- Class weights, focal loss and oversampling all push probabilities off.
- After training, fit on bucket 9 with full row weights:
  - **Single-choice (transitions):** temperature scaling, plus a per-class bias (vector scaling). Then check predicted shares equal real shares per start level.
  - **Yes/no rare:** Platt scaling (2 numbers). Use isotonic only if there are 1,000+ positives in bucket 9.
  - **Items:** temperature on the softmax. Also keep an unweighted head for honest probabilities (brief line 620).
- Report expected calibration error before and after, and the predicted vs real share per class.
- Known shortcut: with weights, the correct prior shift is `log(p_true) - log(p_train_effective)`. Subtracting it fixes most of the bias before any fitting.

### 2.6 Balancing many tasks

| Method | Idea | Cost | Verdict for us | Source |
| --- | --- | --- | --- | --- |
| Fixed weights + loss normalization | divide each loss by its early value | free | **default** | Kurin 2022; Xin 2022 |
| Uncertainty weighting | learn a noise level per task | free | try once | Kendall 2018 |
| GradNorm | match gradient sizes | 1 extra backward per task | skip at first | Chen 2018 |
| PCGrad | remove conflicting gradient parts | T backward passes | too slow with 30+ heads | Yu 2020 |
| Nash-MTL, CAGrad, FAMO | balance gradients as a game or by loss rate | FAMO is cheap | FAMO is the one to test if needed | Navon 2022; Liu 2021; Liu 2023 |
| Recommender update balancing | balance parameter updates | moderate | read if heads fight | 2410.05806 (2024) |

- Two careful studies found that well-tuned fixed weights match the fancy methods (Kurin et al. 2022; Xin et al. 2022).
- The dense-prediction survey found fixed and uncertainty weighting the most robust to settings (Vandenhende 2021).
- A 2026 study found the best method changes with the backbone (arXiv 2607.03304). So test, do not assume.
- With masks, a task with few labels in a batch has a noisy loss. Keep `min_labels_per_task: 32` (brief line 238).

---

## 3. Question 2: repeat items

**Goal:** no credit for easy repeats, but a big cost for missing them.

### 3.1 What research says

- Repeat items give most of the accuracy in next-basket prediction. New ("explore") items add little to the scores (Li et al., SIGIR 2024).
- **TREx** (2024) splits the job: a simple repeat module plus a separate explore module. It does as well as complex models.
- **ReCANet** (2022) models repeat purchases alone and beats complex models on repeat accuracy.
- **Repeat-bias-aware optimization** (Liu et al., ECIR 2025) shows that pushing diversity without watching repeats makes models recommend even more repeats.
- **TIFU-KNN** (2020) and personal top-frequency are hard baselines for repeats (Li et al. 2023, "A next basket recommendation reality check").
- **ASL** (Ridnik et al. 2021): asymmetric loss for multi-label. It uses different focusing for positives (gamma+) and negatives (gamma-), plus a probability margin that drops very easy negatives.
- Cost-sensitive learning (Elkan 2001): a false negative cost of C is the same as a positive weight of C in the loss, or a threshold at 1/(1+C).

### 3.2 What the owner's rule means in loss terms

- "Missing a repeat costs 4-5x" = positive weight 4 to 5 on the repeat-item positive term.
- "Getting it right earns only 1x" = when the model already gives the item a high score, its loss is near 0 anyway. We add ASL's gamma+ so easy, already-correct repeats add almost no gradient.
- So the rule is natural for a **yes/no loss per item** (binary cross-entropy), not for the softmax over 100K items. In a softmax, one item's gain is another item's loss, and false-negative costs are not defined per item.

### 3.3 Recommended design: two heads and a learned mix

```
                customer state h_t
                 /              \
   repeat head (yes/no per         explore head (softmax over
   item in own history, ~50-500)   100K items, history items masked out)
   logit = logit_freq(i) + delta(i) logit = model score, surprise-weighted
                 \              /
          gate pi_t = sigmoid(w . h_t)   ("share of next basket that is repeats")
                        |
         score(i) = pi_t * p_rep(i)        if i in history
                  = (1 - pi_t) * p_exp(i)  otherwise
```

- **Repeat head:** candidates are only the customer's own past items (small set, cheap). The score is a **residual over the frequency baseline**: `logit_rep(i) = logit(p_freq(i)) + delta_theta(h_t, i)`. The model only learns the correction. Delta starts at 0, so the model starts as good as the baseline.
- **Repeat loss (asymmetric):**

```
L_rep = - sum_i [ w_fn * y_i * (1 - p_i)^g_pos * log(p_i)
                + w_neg * (1 - y_i) * p_m^g_neg * log(1 - p_m) ]
p_m = max(p_i - m, 0)        # ASL margin: ignore very low negatives
```

- **Explore head:** softmax over items not in the customer's history, weighted by surprise `min(-log p_freq(i), 5)`. This is the existing `full_ce_cce` with history items masked.
- **Gate:** trained with binary cross-entropy on "share of next basket that is repeats" (soft target). This is like RepeatNet's repeat/explore switch (Ren et al. 2019).
- A simpler fallback (one softmax head): keep `full_ce_cce` and give history items weight `w_rep = 0.3 * (1 + 3 * (1 - p_model_i))`. Weak when the item is easy, up to 1.2 when the model misses it. This mimics the asymmetry but is less clean.

### 3.4 YAML defaults

```yaml
items:
  heads: repeat_explore          # options: single_softmax | repeat_explore
  repeat:
    candidates: own_history      # items bought in last 365 days
    baseline: tifu_knn           # or personal_top_freq; residual is added to its logit
    residual_init_zero: true
    loss: asymmetric_bce
    w_fn: 4.0                    # positive weight: cost of missing a repeat (tune 2, 4, 6)
    w_neg: 1.0
    gamma_pos: 1.0               # ASL focusing: easy repeats add little (tune 0, 1, 2)
    gamma_neg: 2.0               # tune 1, 2, 4
    margin: 0.05                 # ASL probability margin for negatives (tune 0, 0.05, 0.1)
    task_weight: 0.3
  explore:
    loss: full_ce_cce
    mask_history_items: true
    surprise_weight: {type: neg_log_freq, cap: 5.0}
    task_weight: 1.5
  gate:
    loss: bce_soft_share
    task_weight: 0.5
  keep_unweighted_copy_for_probs: true

transition:
  loss: ce_logit_adjusted        # options: weighted_ce | focal | class_balanced | ldam | balanced_softmax
  logit_adjust_tau: 1.0          # tune 0.5, 1.0, 1.5
  class_weight: inverse_sqrt_share
  class_weight_cap: 5.0
  rescale_mean_one: true
  grow_bonus: 1.5
  jump_bonus: 1.25
  per_start_level: true
  task_weight: 3.0

binary_rare:                     # Walmart+ trial/sign-up/leave, campaign response
  loss: bce_logit_adjusted       # bias starts at log(p/(1-p))
  pos_weight: {type: sqrt_neg_pos, cap: 5.0}
binary_common:                   # open, click
  loss: bce
spend:
  loss: tweedie
  tweedie_power: 1.5

row_weights:
  train: stabilized              # ipw / mean, clipped [0.2, 5]; options: none | full | stabilized
  eval: full

task_balancing:
  method: fixed_normalized       # options: fixed | fixed_normalized | uncertainty | famo | gradnorm
  normalize_after_steps: 200

calibration:
  split: bucket_9
  transition: vector_scaling
  binary: platt                  # isotonic if >= 1000 positives
  items: temperature
```

### 3.5 Tuning on buckets 7-8

1. Train with defaults. Score buckets 7-8. Check: repeat recall@20 is at least the TIFU-KNN baseline.
2. Grid `w_fn` in {2, 4, 6} x `gamma_pos` in {0, 1, 2}: 9 short runs. Pick by **explore NDCG@20, subject to repeat recall@20 within 1 point of baseline** (the "no miss" rule).
3. Then `margin` {0, 0.05, 0.1} and `gamma_neg` {1, 2, 4} with the best pair fixed.
4. Then explore `task_weight` {1.0, 1.5, 2.0} and surprise cap {3, 5, 8}.
5. Freeze. Confirm once on bucket 9 after calibration. Never tune on bucket 9.

### 3.6 Metrics to report (always split)

| Metric | Repeat items | New items | All |
| --- | --- | --- | --- |
| Recall@10/20/100 | yes | yes | yes |
| NDCG@10/20/100 | yes | yes | yes |
| Share of top-20 that are repeats vs real share | - | - | yes |
| Gate error: predicted vs real repeat share | - | - | yes |
| Calibration error | yes | yes | - |

- Split also by history length (0, 1-2, 3+ baskets), as the brief asks.
- Always show TIFU-KNN and personal top-frequency beside the model.
- Use the "repeat-to-explore ratio" check from Li et al. 2024: a model that gains NDCG only from repeats has learned nothing new.

---

## 4. Sources

**2024-2026**

- Liu, Li, Aliannejadi, de Rijke (2025). Repeat-bias-aware optimization of beyond-accuracy metrics for next basket recommendation. ECIR 2025. https://arxiv.org/abs/2501.06362
- Li, Liu, Jullien, Ariannezhad, Yates, Aliannejadi, de Rijke (2024). Are we really achieving better beyond-accuracy performance in next basket recommendation? (TREx). SIGIR 2024. https://arxiv.org/abs/2405.01143
- Adaptive loss balancing for multi-task (2026). https://arxiv.org/pdf/2607.03304
- A parameter update balancing algorithm for multi-task ranking models in recommendation systems (2024). https://arxiv.org/abs/2410.05806
- Cut Cross-Entropy (2024). https://arxiv.org/abs/2411.09009

**Classics**

- Menon et al. (2021). Long-tail learning via logit adjustment. ICLR. https://arxiv.org/abs/2007.07314
- Ren et al. (2020). Balanced meta-softmax (balanced softmax). NeurIPS. https://arxiv.org/abs/2007.10740
- Cui et al. (2019). Class-balanced loss based on effective number of samples. CVPR. https://arxiv.org/abs/1901.05555
- Cao et al. (2019). LDAM loss with deferred reweighting. NeurIPS. https://arxiv.org/abs/1906.07413
- Lin et al. (2017). Focal loss. ICCV. https://arxiv.org/abs/1708.02002
- Mukhoti et al. (2020). Calibrating deep networks using focal loss. NeurIPS. https://arxiv.org/abs/2002.09437
- Guo et al. (2017). On calibration of modern neural networks (temperature scaling). ICML. https://arxiv.org/abs/1706.04599
- Ridnik et al. (2021). Asymmetric loss for multi-label classification. ICCV. https://arxiv.org/abs/2009.14119
- Elkan (2001). The foundations of cost-sensitive learning. IJCAI. https://cseweb.ucsd.edu/~elkan/rescale.pdf
- Ariannezhad et al. (2022). ReCANet: a repeat consumption-aware neural network for next basket recommendation. SIGIR. https://dl.acm.org/doi/10.1145/3477495.3531708
- Li et al. (2023). A next basket recommendation reality check. TOIS. https://arxiv.org/abs/2109.04584
- Hu et al. (2020). TIFU-KNN: modeling personalized item frequency information for next-basket recommendation. SIGIR. https://arxiv.org/abs/2005.09898
- Ren et al. (2019). RepeatNet: a repeat aware neural recommendation machine. AAAI. https://arxiv.org/abs/1812.02646
- Kendall, Gal, Cipolla (2018). Multi-task learning using uncertainty to weigh losses. CVPR. https://arxiv.org/abs/1705.07115
- Chen et al. (2018). GradNorm. ICML. https://arxiv.org/abs/1711.02257
- Yu et al. (2020). Gradient surgery for multi-task learning (PCGrad). NeurIPS. https://arxiv.org/abs/2001.06782
- Navon et al. (2022). Multi-task learning as a bargaining game (Nash-MTL). ICML. https://arxiv.org/abs/2202.01017
- Liu et al. (2023). FAMO: fast adaptive multitask optimization. NeurIPS. https://arxiv.org/abs/2306.03792
- Kurin et al. (2022). In defense of the unitary scalarization. NeurIPS. https://arxiv.org/abs/2201.04122
- Xin et al. (2022). Do current multi-task optimization methods in deep learning even help? NeurIPS. https://arxiv.org/abs/2209.11379
- Vandenhende et al. (2021). Multi-task learning for dense prediction tasks: a survey. TPAMI. https://arxiv.org/abs/2004.13379

Note: only the two 2025/2024 next-basket papers and the two multi-task papers above were checked by web search today. The classic links are from memory and are well known; check a link if one fails.
