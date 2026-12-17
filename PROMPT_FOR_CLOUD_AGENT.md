# The prompt to give the cloud agent

Copy everything between the lines into the cloud session.

**Your job is to build the project. Not to read someone else's.** The repo holds a brief,
a verified data reference and a worked example. The pipeline, the model, the experiments
and the tests are yours to write.

---

Build a customer journey sequence model for Walmart, from scratch, as a senior team would
ship it. Start here:

    git clone https://github.com/snehalmistrybfa/journey-transformer-brief
    cd journey-transformer-brief

Read `CLAUDE.md`, then `docs/brief/` in order, then `PLAN.md`. Build the project step by
step **on simulated data**. Use sub-agents for research and for an independent review of
each step. Keep `PLAN.md`, `DECISIONS.md` and `CHANGELOG.md` current. Everything must run
end to end on CPU with the simulated data before you call a step done.

## What you are building

A feature pipeline, a transformer customer model, an experiment system and model
versioning. All of it on simulated data that carries Walmart's real table and column
names, so that we can point the finished repo at our BigQuery project and run it.

Because we will run your code on real data:

- Write all SQL as BigQuery Standard SQL with the real table and column names. Dataset and
  project names come from config and are never written into a query.
- The local engine for simulated data must run **those same SQL files** through a thin
  translation layer. Not a second copy of the logic in Python.
- Keep the BigQuery-specific pieces working on both sides: partition filters,
  `_TABLE_SUFFIX`, `QUALIFY`, arrays and structs. List any gap you could not close in
  `DECISIONS.md`.
- Small modules, clear errors, one place for each setting. We expect to fix small things
  on the move to real data; make that easy.

## What is fixed, and what is yours

**Fixed. Never relax these.** The goal. The no-leak rules. The bucket rules. The banned
inputs. Every simple signal we have said the model must receive as an input. A swappable
architecture driven by YAML. End-to-end tests on simulated data. A change log of
everything you build.

**Decided by us as defaults, so implement them as written, then argue in `DECISIONS.md`
if you disagree.** Label and target definitions, their windows, their availability rules,
and the weight given to each task and each example. Every weight and window is a YAML
setting so we can run experiments on them.

**Open. This is where we want your work.** Feature representation: items, brands, baskets,
browsing, events, time, geo, prior history, pooling, the backbone, the losses. Our
starting defaults are geo and history as prefix tokens, attention pooling for baskets and
browsing, a residual over the frequency baseline, and a surprise-weighted loss. Those are
first choices from our own reading, not answers. **Every one of them can be tested and
replaced, including swapping the transformer for a different model altogether.**

## Research is part of the job, not an optional extra

Run your own literature search with sub-agents, covering **2025 and 2026** work. We care
about what is current, not what was current when a textbook was written. Then:

- Say what you found, what it changes, and what it does not.
- Change the build order if you find a better one.
- Record every choice and its reason in `DECISIONS.md`, with citations.
- Put a `papers read:` line in every experiment plan, naming what informed it.

Where a paper disagrees with our defaults, say so and test it. A default we got wrong is
worth more to us than a default you implemented politely.

## The one thing you cannot do for yourself

**You have no BigQuery access, so you cannot check whether a column name is real.** Every
table and column in this repo has already been checked against live BigQuery, and the
checks are repeatable.

- `docs/data_reference/tables/` holds 419 table cards. 319 describe tables that exist; 83
  say "not built in BigQuery yet" and mean it. All 14,769 column names and types were
  compared against live BigQuery on 2026-12-16 and **every one matched**.
- `VERIFICATION.md` says what was checked, what it found, and what is still unchecked.
- `tools/verify_pack.py` and `tools/check_columns.py` do the checking. Point them at the
  SQL **you** write and ask someone with access to run them. They are fault-tested.

**Take column names from the cards. Do not invent one, and do not assume a name that
should exist.** Of 270 plausible T52 column names, 94 do not exist:
`store_purchase_gmv_FOOD` is real and `store_purchase_gmv_EBT` is not, and nothing about
the names tells you which. When you need a column the cards do not cover, ask.

### Traps that already cost us, each one measured

Every one of these fails silently, with no error:

- `bstc_dup_ind` ends in `_ind` but is a **STRING holding dates**. It is not a flag.
- `checkout_ind` is a **STRING** holding `'0'` and `'1'`; the neighbouring `a2c_ind` and
  `purchase_ind` are INT64. `checkout_ind = 1` is a type error.
- `agg_lvl` in the item table is always `'ITEM'`. Filtering for `'TOTAL'` matches nothing
  and builds an **empty table with no error at all**.
- `window` is a real column name in six of our tables and a BigQuery reserved word.
- `membership_wplus_end_ind` is **not** churn: it was 1 for every active member.
- The browse bot filter removes **30.3% of website sessions and 0% of app sessions**.
  Checking it on app data alone tells you it does nothing.

`pipeline/` is a **worked example, not your pipeline**. Read `pipeline/README.md` before
you look at it. It proves what is true about the data; it does not meet the brief, because
it has no simulated-data path and no config-driven names.

## The rules you must not break

- **Never read customer buckets 10-19 or 160-179.** Not for a count, not for a test.
- **A feature on anchor day S uses only data known strictly before S.** The window ends the
  day before the anchor, never on it. This leak shows up as a suspiciously good model, not
  as an error.
- **Missing is not zero.** NULL plus a coverage flag: `ok`, `no_data`, `short_history`,
  `not_applicable`.
- **A NULL label is dropped from that head's loss, never read as a no.**
- **Never create, drop, delete or update a table, and never set a table expiry.**
- **No customer ids, rows, emails or addresses in any file, log, message or page.**
  Aggregates over 50 or more customers only, counts rounded to 100.
- Ethnicity, religion and language are banned as inputs. Health and pharmacy purchases are
  allowed.

## What the data cannot do, so you do not design around it

- **No search terms.** Two tables hold them; one denies us its storage bucket and the other
  is empty. Counts of search page views are available; the words are not.
- **No per-customer item-level browsing.** We know how many items a session saw, clicked
  and added, and we know daily demand per item across the market, but not which items a
  given customer looked at.
- So a browse event is a **shape-of-session** token, not an item token. The shared item
  encoder applies to purchase events now, and to browse events only if we get access.

If your design needs either of these, say so plainly rather than inventing a column; we
will decide whether to chase the access.

## What to do first

1. Read `CLAUDE.md`, `docs/brief/` in order, then `PLAN.md`.
2. Say back in your own words what the bucket rule is, what the as-of rule is, and what a
   browse event can and cannot carry. If you cannot, read again.
3. Start the research sub-agents on the open questions while you set up the repo.
4. Write `PLAN.md` as checkboxes you will tick, and start on step one.

Write in plain everyday English: common words, one idea per sentence, main point first. No
jargon and no report-speak. Use they/them for anyone whose pronouns you do not know.

---

## Note for the owner, not for the agent

Two things to settle before you send this:

1. **`reference/customer-modeling-platform/` is not in the repo.** The brief tells the
   agent to reuse that code's names, spec format and rules, and it is the one thing it
   cannot get. I left it out because it is a 12 MB copy of an internal Walmart repo and
   pushing it to github.com is your call, not mine. Either add it, or accept that the
   agent will invent its own spec format and the two systems will not match.
2. **`pipeline/`, `tools/` and `configs/experiments/experiments.yaml` are mine, not the
   agent's.** They are useful as a data contract and a checker. If you would rather the
   agent start clean, say so and I will move them to a `verified_reference/` folder that
   is clearly not part of the build.
