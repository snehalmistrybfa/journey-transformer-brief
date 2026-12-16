# How to represent customer history before the training window (and very long histories)

> **Start with this:** recent events go in as raw tokens (last ~512-1024). Older history goes in as a few **summary tokens** at the start of the sequence. Build those tokens only from data **before** the cutoff date of each example.

Note: these links come from memory. No live web search was run this time, so check them before citing.

## 1. Summary features as starting tokens
- Squash older history into 1-8 tokens: RFM (how recently, how often, how much a customer buys), spend per category, and a slice of a customer-by-item matrix (SVD). Each goes through a small network and is placed before the event tokens.
- Very cheap: it adds only a few tokens. Stable to train. Works well with tree-model features you already have.
- Weak spot: the model can't go back to one specific old purchase.

## 2. Memory tokens and recurrent memory
- Transformer-XL keeps the hidden states from the previous chunk: https://arxiv.org/abs/1901.02860
- Compressive Transformer squashes older memory further: https://arxiv.org/abs/1911.05507
- Recurrent Memory Transformer (RMT) passes memory tokens from chunk to chunk: https://arxiv.org/abs/2207.06881
- Infini-attention (2024) adds a running memory to attention: https://arxiv.org/abs/2404.07143
- You can read 5+ years in yearly chunks. Training is sequential across chunks and harder to debug. Little proof in recommender systems.

## 3. Two-level models and industry long-sequence work
- **Search-then-attend:** look up the past events related to the target, then attend only to those.
  - SIM: https://arxiv.org/abs/2006.05639
  - ETA: https://arxiv.org/abs/2108.04468
  - TWIN: https://arxiv.org/abs/2302.02352
  - TWIN-V2 (Kuaishou, 2024) groups very long histories into clusters first: https://arxiv.org/abs/2407.16357
- **Meta HSTU** ("Actions speak louder than words", 2024): handles thousands of events with fast attention and sampling: https://arxiv.org/abs/2402.17152
- **HLLM** (ByteDance, 2024) uses two levels, one for items and one for the user: https://arxiv.org/abs/2409.12740
- **ByteDance LONGER** (2025): global tokens plus token merging for sequences of about 10k: https://arxiv.org/abs/2505.04421
- **LinkedIn LiGR** (2025): https://arxiv.org/abs/2502.03417
- **Pinterest:** PinnerFormer gives a long-term embedding (https://arxiv.org/abs/2205.04507). TransAct models real-time actions (https://arxiv.org/abs/2306.00248). Their mix: long history goes in as an embedding, recent history as raw tokens.
- **Session-then-user split:** a basket encoder, then a customer encoder. This fits basket data: 1-2k baskets is much shorter than 20k items.

## 4. Cutting and sampling long sequences
- Keep only the last N events: simple, but you lose old repeat buys and seasonal habits.
- Random sampling (HSTU-style) or sampling that favors recent events cuts cost but adds noise.
- A practical mix: last N in full, plus a sample of older events, plus summary tokens.

## 5. Frozen pretrained user embedding as the starting point
- Feed a fixed embedding (PinnerFormer-style, or your own SVD vector) as a starting token. Unfreeze it late, if at all.
- Cheap, and it reuses past work. It leaks if the embedding was fitted on data after the cutoff. Refit it for each cutoff date, or fit it only on data before the window.

## 6. Linear-time models (state space models)
- Mamba4Rec: https://arxiv.org/abs/2403.03900. Also SIGMA and similar 2024-25 papers.
- Cost grows in a straight line with sequence length, which suits 5k+ events. Results are close to SASRec (a standard transformer baseline) on public data. Less tested at large scale.

## Time leakage
- Every summary token, embedding, SVD and normalizing statistic must use only data before the example's cutoff date. Here, "as-of" means computed with data up to that date only.
- Precompute summaries per cutoff date (a library of as-of features).
- Don't fit the SVD or the embedding on all years and then reuse it for earlier cutoffs.

## Recommendation
- **First version:** last 512-1024 basket tokens plus 4-8 summary tokens (RFM, category spend, as-of SVD), all built before the cutoff. Use FlashAttention with bf16 numbers. On an H200 or A100 this runs comfortably at batch 256+. On an L4, use 512 tokens and gradient checkpointing.
- **Test 1:** basket encoder, then customer encoder, over the full 5-year history (about 2k baskets). Better recall of old buys; costs about 2x.
- **Test 2:** search past events (SIM- or TWIN-style) for the target category, plus the recent tokens. Best when the target is known (campaign or category). Fetching events adds data-pipeline work.
- **Test 3:** Mamba or HSTU-style model on the full raw sequence. Choose it only if Test 1 shows clear gains from old history. Needs an H200 or A100.
