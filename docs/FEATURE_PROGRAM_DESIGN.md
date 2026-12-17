# Feature engineering: the design and the plan

Written 2026-12-17. This is the design for the feature half of the programme and the plan
to get it working end to end. It assumes `AGENTS.md` (how pipeline code is written) and
`CLAUDE.md` (what the data is).

The target: every feature and every label keyed on `customer_id` + `anchor_date`, built by
scripts, proven on a few thousand customers, then backfilled to 10-20M by changing one
line of configuration.

---

## 1. The three kinds of feature, and why the difference matters

Everything we build is one of three kinds. Mixing them up is what makes feature code messy,
so the folder a table lives in is decided by its kind.

| Kind | Grain | Joined how | Examples |
|---|---|---|---|
| **A. Prefix context** | one row per customer per vintage | once, at the start of the sequence | home area, demographics, tenure, state before our data begins |
| **B. Entity attributes** | one row per item/brand/category per as-of date | at each event, by the thing bought or seen | item price tier, brand price tier in its subcategory, deal share, popularity, repeat-buy rate, 1P vs 3P, review quality |
| **C. Customer history** | one row per customer per anchor date | on the spine | window counts, repeat rates, gaps between purchases, channel mix, returns, browsing |

Kind B is the one usually got wrong. An item's popularity is **not** a customer feature; it
is a property of the item on a date, looked up when that item appears in a customer's
history. Building it per customer would multiply the work by millions for no extra
information.

---

## 2. Token design: what goes in the prefix, and in what order

The sequence is events in time. The prefix is what is true before the sequence starts.

**Recommended prefix, in this order:**

```
[GEO] [DEMOG] [PRIOR] <event 1> <event 2> ... <event n>
```

1. **`[GEO]`** — the area vector for the customer's home ZIP area: about 120 observed facts
   (census, income, rural-urban, business counts, food access, store and competitor access,
   climate, disaster risk), plus the monthly market facts for their county.
2. **`[DEMOG]`** — modelled demographics: age band, generation, household size, income band,
   and the rest.
3. **`[PRIOR]`** — everything we knew about this customer before the first event we can see:
   their journey state, tenure band, prior activity level, and a flag for "no history".

### Why three tokens and not one

You asked whether the profile should join GEO in the first token or follow it. **Follow it,
as its own token.** Three reasons, and they are practical rather than tidy:

- **They are not equally trustworthy.** GEO is observed public data. Demographics is
  *modelled*, from a snapshot 19 months older than the as-of date, with age carried forward
  by arithmetic. Merging an observed vector with a modelled one hides which is which.
- **You cannot measure what you cannot drop.** Separate tokens let you mask one and keep the
  rest. The whole reason for a geo encoder is cold start — customers with no history. If
  GEO and DEMOG are one token you can never answer "did geo help the cold-start group, or
  was it the demographics?"
- **Coverage differs.** Demographics has a real "we do not have this" group that is never
  filled in. A missing demographics token is a masked token with a flag. A missing field
  inside a merged token is an invisible zero, which is the failure mode `AGENTS.md`
  exists to prevent.

Same argument puts `[PRIOR]` third and separate: it is the only one of the three that is
about this customer's own behaviour, and it is the one most likely to be absent.

**Masking rule:** every prefix token carries a coverage flag and can be masked. Train with
each one dropped sometimes, so the model cannot become dependent on a token that is missing
for the customers we care most about.

---

## 3. Feature families, and what each is for

Grouped by kind. "Have" means a table folder already exists in the platform; "build" means
it does not.

### Kind A — prefix context

| Family | State | Note |
|---|---|---|
| Home area and area vector | have | use `customer_geo_keys@4`; versions 1-3 are blocked, they hold locked buckets |
| Area facts (income, rural-urban, competition, climate, risk) | have | 19 source tables |
| Demographics | have | modelled, stale, two fields marked sensitive — see section 7 |
| Prior state / tenure | have | from the journey snapshots |

### Kind B — entity attributes, as-of dated

| Family | State | Note |
|---|---|---|
| Item price tier within subcategory | have | |
| **Brand price tier within subcategory** | have | exactly as asked, per channel |
| Deal share (bought in reduced-price weeks) | have | |
| Item popularity (buyers, units, trailing 90 days) | have | needs the sketch rewrite, section 5 |
| Item repeat-buy rate | have | |
| Item attributes: brand, brand kind, hierarchy | have | |
| Private label vs national brand | have | |
| **1P vs 3P (marketplace seller)** | **build** | the columns exist in the order source; no feature table |
| **Brand and item quality from reviews** | **build** | 3.79bn reviews; see section 6 |

### Kind C — customer history on the spine

| Family | State | Note |
|---|---|---|
| Spend and orders by window | have | |
| Trips and frequency | have | |
| Category and subcategory activity per day | have | four levels of the product tree |
| Return and cancel rates | have | 30/90/180/365, by channel |
| Browsing | have | plus the window rewrite |
| Channel mix (store vs online) | have | |
| Same period last year | have | |
| Campaign exposure by day | have | |
| **Campaign exposure rolled to the anchor** | **build** | the missing bridge: what kinds of campaign in the last 28/90/365 days |
| **Customer item repeat buy** | **build** | partially there; not a rate on the spine |
| **Customer subcategory repeat buy** | **build** | |
| **Gap between purchases, per category and subcategory** | **build** | the real gap in time signals |
| **Pickup vs delivery history, shipping preference, OPD** | **build** | source columns exist; no feature table |
| Calendar signals (payday, SNAP day, holiday, Q4) | have | on the anchor calendar |

**On recency:** you are right that the transformer learns recency from event positions. But
a *gap per category* is not learnable from a truncated window — if the window starts after
the previous purchase of that category, the gap is invisible in the sequence. So gaps stay
as features. Overall recency does not.

---

## 4. The label set

Multi-head, every weight a YAML setting. Grouped so heads that share a target shape share
code.

| Group | Heads | State |
|---|---|---|
| **Stage and transition** | growth, decline, churn, go-inactive, become-active, stage move | partly have |
| **Spend** | total spend 30/91d; **spend per category** | total have, per category build |
| **Campaign** | open, click, order, engagement | have |
| **Membership** | Walmart+ sign-up | have |
| **Next item** | next item, **multiple items for a basket**, subcategory, category, brand, price point, with and without a deal | **build** |

The next-item group is the biggest piece of new label work and the one with real design
content: it needs negative sampling, a multi-label basket target rather than a single next
item, and heads at several levels of the product tree at once. It is deliberately last in
the plan — it depends on every entity attribute above being in place.

---

## 5. The two rewrites the existing features need

Both are from `AGENTS.md`, and both are measured problems rather than preferences.

**Fan-out.** Several as-of builds join every as-of date to every day in a 90 or 365 day
lookback, which copies each row up to 90 times before adding it up. Sums become window
frames over a single pass. Distinct counts cannot be window frames, so they become daily or
weekly sketches merged over a cheap join of sketches rather than of rows.

**The cutoff written by hand.** `DATE_SUB(as_of_date, INTERVAL 1 DAY)` appears three times in
one build. It moves to the spine as `feature_cutoff_date`, computed once, and builds read it.

---

## 6. What else is applicable, that was not on the list

Each of these is cheap because its source is already in the platform, and each answers a
question the named features do not.

1. **Contact permissions and reachability.** Email and push opt-in, bounces, send caps. Four
   tables exist. Without it, a campaign-response model learns *who can be reached* rather
   than *who responds*, and the difference is invisible in the score.
2. **Competitor openings near home.** A competitor site opening within five miles is a
   concrete, dated cause of a customer going quiet. Already a table.
3. **Weather and disaster shocks.** Climate normals and federal disaster declarations by
   area and month. The honest explanation for a sudden stop that is not churn.
4. **Substitutions and out-of-stock.** Seen in browsing and in the order experience table.
   A strong, specific reason to leave that is not price.
5. **Service and fee sensitivity.** Delivery fees, express fees, slot fees, and whether the
   customer keeps choosing the slow free option.
6. **Basket mission and size.** Fill-in versus stock-up, items per basket. In the journey
   snapshot already.
7. **Deal sensitivity per customer.** The deal share of items a customer buys — the customer
   side of a measure we only have on the item side. Directly useful for "deals versus not".
8. **Review behaviour.** Whether a customer reviews, and their rating pattern. A reviewer is
   an engaged customer, and it costs nothing once the review table is joined.
9. **Tender type mix.** Already summarised per customer. Needs a ruling before use: some
   tender types are close to protected information.
10. **Time to first repeat after acquisition.** The single best early signal of whether a new
    customer stays, and not derivable once the window moves past it.

---

## 7. Things that need a ruling before they go in

Not blockers for the plan, but they must be settled before these features reach a model.

- **Gender and marital status** are marked sensitive in the demographics column manifest.
  The existing rule allows them only as a share with a count, never as a segment name.
  Using them as model inputs is a different question and has not been answered.
- **Ethnicity, race, language and religion** stay blocked. No change proposed.
- **Income** is modelled, and `999` is a top code rather than a value. It needs its own band,
  not a number.
- **Tender type**, especially benefit payment types, needs an explicit decision.
- **Demographics staleness.** The snapshot is 19 months older than the as-of date and ages
  are carried forward arithmetically. It should carry a staleness flag, and the model should
  be trained with it masked some of the time.

---

## 8. The plan

### Stage 0 — prove it small, before anything is backfilled

A `dev` pool of about 2,000 customers, with the same stratification as the real pool and a
short date window. This is not a separate code path: it is `pool.size: dev` in the YAML,
with rates small enough to land near 2,000, **nested inside the 5M pool like every other
size.** Same strata, same hash, same weights, same spine, same builds, same checks.

Why nesting matters here: every customer in `dev` is in `5m`, so a feature built and checked
on `dev` is literally a subset of the real thing. Growing from 2,000 to 20M adds rows and
never rebuilds.

Stage 0 is done when, on the dev pool:

- every feature table builds, in dependency order, from one command,
- every label builds and a window past the data end is NULL rather than 0,
- the training rows come out joined, with a coverage flag per feature group,
- planted faults are caught: a leak, a doubled row, a label filled with 0, a forbidden
  bucket.

### Stage 1 — one real month

The same commands, the full pool, one month of anchors. This is where cost per chunk gets
measured for real and the caps get set from measurement.

### Stage 2 — the backfill

All dates, all steps, resumable, from the script. Haiku watches and reports.

### Stage 3 — the new features

In this order, because each depends on the one before:

1. the campaign exposure bridge (unlocks the whole existing label library),
2. gaps between purchases per category, and customer repeat rates,
3. pickup/delivery/shipping preference, 1P vs 3P,
4. brand and item quality from reviews,
5. the next-item and basket label group.

### Who does what

| Role | Model | Job |
|---|---|---|
| Plan and organise the code paths | Opus | this document, the table layout, review of each stage |
| Write and fix code | Sonnet | builds, specs, tests; fixes what the checks report |
| Run and watch | scripts + Haiku | the backfill driver runs; Haiku summarises and wakes a person |
| Decide | the owner | the rulings in section 7 |

No step is run by hand. Nothing is an ad hoc query. If a number cannot be reproduced by a
command in the repo, it is not a number.

---

## 9. Next steps, in order, and what each one unblocks

The order is set by dependencies, not by importance. Two things make it shorter than it
looks: the entity attributes do not depend on the pool at all, and the dev pool is the same
code as the real one.

```
  start here, all three at once
  ───────────────────────────────────────────────────────────────────
  A. POOL (dev, ~2,000)  ──►  SPINE + cutoff  ──►  customer history
     blocks everything        blocks all Kind C      (turn on existing)
                                      │
                                      └──►  campaign bridge (new)

  B. ENTITY ATTRIBUTES  ─────────────────────────►  joined at event time
     needs no customers, no pool, no spine.
     Item and brand tables are dated by item, not by customer.

  C. UNBLOCKERS (cheap, no dependencies)
     guard MERGE fix  ──►  sketches  ──►  item_popularity@2
     reviews join check  ──►  decides item-level vs brand-level quality
     owner rulings  ──►  demographics in the prefix
```

### The order

| # | Step | Why here | Unblocks |
|---|---|---|---|
| 1 | **Guard `MERGE` fix request** + **reviews-to-item join check** | Hours, no dependencies, and both change what gets built | sketches; the whole review-quality family |
| 2 | **`customer_pool`, dev size (~2,000)** | Nothing can be scoped or tested until there is a defined set of customers | every Kind C feature, every label, every test |
| 3 | **`anchor_spine` + `feature_cutoff_date`** | Small. Every later build reads the cutoff from here instead of writing its own | all customer-history features and labels |
| 4 | **Turn on the entity attributes** (item + brand price tier, deal share, repeat rate, attributes) | **Runs in parallel with 2 and 3** — these are item-dated and need no customer at all | the event-time lookups; the next-item labels later |
| 5 | **Turn on the customer-history features on the spine** (spend, trips, category activity, returns, browsing, channel mix, same period last year) | They are written; they need the spine | the training rows |
| 6 | **Assemble training rows + plant the faults** | The end of stage 0. A leak, a doubled row, a 0-for-NULL label and a forbidden bucket must each be caught | the right to trust anything after this |
| 7 | **One real month, full pool** | Measure what a chunk really costs and set the caps from it | the backfill |
| 8 | **Backfill all dates** | Scripts, resumable, Haiku watching | models |
| 9 | **Campaign exposure bridge** | Needs the spine; biggest payoff per line, because it turns the existing label library into features | campaign heads |
| 10 | **Gaps per category, customer repeat rates** | Needs category activity from step 5 | the time signals that the transformer cannot learn |
| 11 | **Pickup / delivery / shipping preference, 1P vs 3P** | New builds from existing source columns | fulfilment and seller heads |
| 12 | **Review-based brand and item quality** | Needs step 1's join answer | the sentence-transformer profiles |
| 13 | **Next-item and basket label group** | Needs every entity attribute in place | the largest new modelling surface |

### What I would start on today

Steps 1 and 2 together: send the guard fix request and run the reviews join check (both
cheap), and write `customer_pool` at dev size. Step 4 can be handed to a Sonnet worker in
parallel, because it shares no files with the pool work.

Stage 0 — steps 1 to 6 — is the thing to judge. Until the planted faults are caught on the
dev pool, nothing after it is worth running.

---

## 10. The one fact that matters most

The platform holds **231 table folders and 9 are switched on.** The library is not missing;
it is unbuilt. Most of this plan is turning existing specs on, in the right order, with the
two rewrites and the pool in front of them — not writing new features.

The genuinely new work is: the pool, the campaign bridge, the gap and repeat features, the
fulfilment preferences, the review-based quality profiles, and the next-item label group.
