# Geo cold-start embedding for a customer sequence transformer

> Default: build a small ZIP-feature tower with numeric embeddings, pretrain it to predict each ZIP's purchase mix, then feed its output as one extra "geo token" at the start of every customer's sequence. Use Google's PDFM vectors as an optional extra input.

## 1) Turning ZIP features into an embedding
- **Numeric embeddings per feature**: piecewise-linear (quantile bins) or periodic ("PLR") embeddings beat raw numbers in tabular deep learning (Gorishniy et al. 2022, https://arxiv.org/abs/2203.05556). Good for skewed counts like income or store density.
- **Quantile bucketing + lookup table**: the classic recommender way (YouTube DNN, Wide&Deep). Simple and robust; loses order within a bin.
- **FT-Transformer tokens**: one token per feature, then a small transformer (https://arxiv.org/abs/2106.11959). Strong, but heavy for ~100 features x 33k ZIPs; better pooled to one vector.
- **Small MLP tower** on standardized/log-scaled features: cheapest; works well when features are already clean.
- Categoricals (RUCA code, ZIP type, climate zone): normal lookup tables.
- Missing values: add a "missing" flag per feature (PO-box and military ZIPs often lack census data).

## 2) How to start (initialize) the geo embedding
- **Random**: fine if the tower trains end to end on many customers; weakest for rare ZIPs.
- **PCA/SVD of the scaled feature matrix**: cheap, stable start; ignores what drives shopping.
- **Autoencoder / masked-feature pretraining** (ZIP features only): learns structure, but still not about shopping.
- **Contrastive over neighboring ZIPs** (Tobler's law, as in Hex2Vec https://arxiv.org/abs/2111.00990, Loc2Vec): smooths noisy small ZIPs.
- **Predict ZIP-level purchase mix** (share of spend by department, trip rate) from ZIP features: the most direct target; leaks nothing if built on training-window data only.
- **Public pretrained place vectors**:
  - **Google PDFM** (Population Dynamics Foundation Model, 2024): 330-dim vectors for every US county and ZIP code, built from search trends, maps, busyness, weather, satellite data. Free on request via GitHub. https://github.com/google-research/population-dynamics , paper https://arxiv.org/abs/2411.07207 . Best fit for US ZIPs.
  - **SatCLIP** (https://github.com/microsoft/satclip) and **GeoCLIP** (https://github.com/VicenteVivan/geo-clip): encode any lat/lon; usable by feeding ZIP centroids. Mostly land cover/climate signal.
  - **Space2Vec** (https://arxiv.org/abs/2003.00824): a coordinate encoding method, not pretrained vectors.
  - **GeoVectors** (OpenStreetMap entities) and **Hex2Vec/Loc2Vec**: need your own training on OSM data; not ready-made US ZIP tables.

## 3) Feeding geo into the transformer
- **Prefix / user token**: one geo token before the first event (like BERT4Rec/BST side info). Attention decides how much to use; works with zero history.
- **Added to every step**: geo vector summed with each item embedding. Strong but can swamp item signal.
- **Initial state / gating**: geo sets a FiLM-style scale and shift or a gate on the pooled output; gate learns to lean on geo when history is short.
- **Cold-start papers**:
  - DropoutNet (https://papers.nips.cc/paper/7081-dropoutnet-addressing-cold-start-in-recommender-systems): randomly hide the history in training so the model learns to use side features.
  - Feature-to-ID mapping, e.g. Meta-Embedding (https://arxiv.org/abs/1904.11547), CVAR (https://arxiv.org/abs/2205.13795): learn to generate a warm-like embedding from side features.
  - MeLU (https://arxiv.org/abs/1908.00413): meta-learning for users with few events.
  - Warm-up: blend geo-based and history-based embeddings by history length.

## 4) What to test
- **Default**: PLR numeric embeddings + MLP tower, pretrained to predict ZIP purchase mix, geo as prefix token, with history dropout (DropoutNet style) in training. Why: direct target, cheap, handles zero-history customers.
- **Alternative one**: same, plus PDFM ZIP vector concatenated. Checks whether outside place signal adds lift.
- **Alternative two**: PCA start, no pretraining, geo added to every step. Simple baseline.
- **Alternative three**: geo gate (FiLM) instead of prefix token. Tests if gating helps casual customers more.
- Judge each on customers with 0, 1-2, and 3+ past baskets separately.
