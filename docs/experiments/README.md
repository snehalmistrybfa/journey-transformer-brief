# How we chose the default modeling settings

Plain record of every default in the brief: what we measured, what we compared, what we chose, and why.
Nothing here is a guess. Each number names the file and query behind it.

Files in this folder:

| File | What it holds |
|---|---|
| `DECISION_LOG.md` | Every default, the options, the evidence, the choice and the reason. Read this first. |
| `TRANSITION_SHARES_MEASURED.md` | Measured level-change shares, by window, start level and month (buckets 0-9, ~53M customer days). |
| `SAMPLING_DESIGN.md` | First sampling study: strata sizes over ~310M ids. Contains a wrong pool size, kept for the record; see v2. |
| `SAMPLING_DESIGN_v2.md` | Correction (training pool is ~27M ids, not 263M) and the movement-boost design. |
| `HOLISTIC_TRAINING_DESIGN.md` | The joint study: 16 tasks x 2,247 customer groups, five sampling designs compared, final weights, losses, batching, stability settings, and the full default YAML. |
| `LOSS_WEIGHTING.md` | Research on class weighting, calibration, multi-task balancing, and the asymmetric repeat-item loss. |
| `WALMART_PLUS_CODES.md` | How the Walmart+ membership codes were worked out, with evidence. |

Rules we followed in every study:
- Only buckets 0-9 were read. Buckets 10-19 and 160-179 were never read.
- No table was created, changed or dropped.
- Files hold totals only, over 50 or more customers, rounded to 100. No customer rows.
- Strata use only facts from before the training window, so picking customers cannot leak the outcome.
