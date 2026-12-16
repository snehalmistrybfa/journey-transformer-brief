# Basket + browse + event tokens for a customer transformer (research, 2026-12-16)
Web search worked. Main point: start with one token per session, made by attention pooling over the basket items. Put browsing in its own ordered token before the basket. Give every model input the customer's own repeat-frequency signal, because frequency baselines are hard to beat.

## 1) Basket -> vector
- Repeat baselines are strong. In the Reality Check paper, repeat items drive over 97% of performance on Instacart and Dunnhumby. TIFU-KNN, a personal frequency method, beats DREAM, Beacon and CLEA. Deep methods win mainly for customers who rarely repeat (31% of Dunnhumby). https://arxiv.org/html/2109.14233v2 ; Ming Li thesis 2024: https://staff.fnwi.uva.nl/m.derijke/wp-content/papercite-data/pdf/ming-li-phd-thesis-2024.pdf
- What to do about it: give the model each item's personal buy frequency, decayed over time, like SAFERec (Dec 2024). SAFERec beats TIFU-KNN by up to 56% on Recall@100. Always report results against TIFU-KNN, personal top-frequency, and a repeat-vs-new split. https://arxiv.org/pdf/2412.14302
- Options, from cheapest to richest:
  - Weighted mean or sum. Weight by log(1+quantity) and spend share, and add a log(count) feature. Fastest option, but it loses which items mattered.
  - Attention pooling with learned queries (PMA). This is 1 to 4 queries over the item set. Cost is linear, and it is the best quality-for-speed choice. Set Transformer / ISAB only adds much when baskets are large.
  - A small 1-2 layer transformer per basket, then pool. Better at items that go together. It costs about 2x.
  - Several tokens per basket: k=2-4 pooled vectors, for example by department group. A good middle ground.
  - Flatten to item-level tokens with basket-position and segment embeddings, as in HSTU and PinRec. Highest quality ceiling, but the sequence gets 10-30x longer. Only use it on an H200 with jagged/flash attention. https://arxiv.org/pdf/2402.17152v3 ; https://arxiv.org/pdf/2504.10507
- Each item's input is: ID embedding for the top 100K, otherwise brand+subcategory+category+department sums plus a projected text embedding, plus side features (price bucket, deal, private brand, 1P/3P, channel, delivery). Add these as embeddings before pooling.

## 2) Browsing + basket
- (a) Two ordered tokens, [browse_t][basket_t], each with a type embedding, are cleaner than one fused token. They let a causal mask block the leak and handle browse-only sessions naturally. The cost is about 1.3-2x tokens, because browsing is sparse. A fused token with a gate (concat [basket; browse; has_browse] -> MLP) is cheaper, but it leaks unless the browse half is masked out.
- (b) Leak: browse_t includes add-to-cart, which nearly reveals basket_t. The main next-basket task predicts basket_t from tokens up to session t-1 only. A separate browse-then-buy task (a separate head, or a training mode) may attend to browse_t. Check this with a test that shuffles or removes browse_t: the main task's score must not move.
- (c) A browse-only session is a browse token with no basket token. Missing browsing means no browse token, or a learned [NO_BROWSE] vector plus a has_browse flag. Never use zeros that look like real data.
- Pool browsing by action type (view, search, add-to-cart) separately with attention, then concatenate. UniPinRec (2026) attaches action types along the feature dimension instead of adding tokens. It beats HSTU at the same sequence length. https://arxiv.org/pdf/2606.00422

## 3) Events and time
- Discrete events (campaign sent/opened/clicked, Walmart+ sign-up, app install) become their own tokens. Each gets a type embedding, its attributes (channel, offer, content text embedding) and its own time. This keeps the order of exposure versus purchase, which matters for campaign effect. A cheaper option: attach the events to the next session token as a pooled event sub-vector (UniPinRec style). The cost is losing the timing inside the gap.
- Time:
  - Bucketed log of the gap since the previous token, plus a continuous Time2Vec-style encoding of absolute time.
  - TiSASRec-style relative time-interval bias in attention, a bias added to attention scores based on the time between tokens. This is cheap with bucketed bias tables.
  - Day of week, hour, and holiday or payday flags as embeddings.
- TiSASRec: https://cseweb.ucsd.edu/~jmcauley/pdfs/wsdm20b.pdf

## 4) Default and what to A/B test
- Default: per session [event tokens][browse token][basket token]. The basket token is PMA with 2 queries plus personal-frequency features. Use type and time embeddings, and the causal leak mask from (b). This is fast on L4/A100 with sequences of a few hundred tokens and bf16 + FlashAttention.
- Alternative 1: one fused gated session token with events attached. Cheapest, with about 2x shorter sequences. Tests whether separate tokens are worth the cost.
- Alternative 2: multi-vector baskets (k=4). Tests the quality gain at moderate cost.
- Alternative 3: flattened item tokens (HSTU-style), H200 only. The quality ceiling, at 10x+ compute.
- Acceptance rule for every option: beat TIFU-KNN and personal top-frequency on both repeat and new items.
