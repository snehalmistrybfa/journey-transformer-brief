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

## What you must deliver

Six things. None of them is optional, and none of them counts as done until it runs end to
end on simulated data.

**1. The feature pipeline, as code that a driver runs.** Not a folder of queries someone
runs by hand. One command builds any table for any date range:

    python3 -m pipeline.run --step browse_windows --from 2026-01-01 --to 2026-03-31

Every table, final **and** intermediate, must be rebuildable for a date range on its own,
so a fix to one month does not mean rebuilding two years. Steps know what they read, so the
driver works out the order and refuses to run a step whose inputs are not there yet. Re-running
the same range twice gives the same table, not doubled rows.

**2. The label pipeline, to the same standard.** Same driver, same date ranges. Every label
carries its availability rule: a window that reaches past the data end is NULL, dropped from
that head's loss, never read as a no.

**3. Output that is ready to consume.** The last step writes training rows that a model can
read with no further cleaning: one row per customer per anchor day, every feature with its
coverage flag, every label with its availability flag, the bucket column, and a written
schema. "Ready to consume" means someone can point a data loader at it and train, without
asking you what a column means.

**4. Modelling code with parts you can swap from YAML.** Every piece behind a name in a
registry: the item encoder, the basket pooler, the browse pooler, the time encoding, the
prefix tokens, the backbone, each head, each loss. Changing a backbone is a one-line config
change, not a code change, and that includes **replacing the transformer with something
else entirely** — a gradient-boosted tree on flat features must be a valid arm, because on
our own next-purchase work the tree beat the deep model and we need to be able to show that
again. A new part is added by registering it, not by editing the trainer.

**5. The experiment system.** Driven by YAML, as described in
`configs/experiments/experiments.yaml`, which is our sketch of it and not the finished
thing. It must have:

- **Four speeds**, so a decision costs what it is worth: a smoke run in minutes, a fast run
  for a first read, a medium run for a real comparison, a long run for the final answer.
- **Several hold-outs**, each answering a different question: unseen customers, future
  weeks, cold-start customers with little history, and website-only customers.
- **Arms**: one named change each, against a shared base.
- **Mega experiments**: one name that runs a whole matrix of arms against hold-outs, in
  parallel, and prints how the question is decided before it starts.
- **A run folder per run** holding the exact config it was given. A number that cannot be
  traced to a config in a run folder is not a result.
- **A guard that refuses to start** anything reading buckets 10-19 or 160-179. Test it by
  planting a bad bucket range and checking it stops.
- **Suggestions for what to run next, worked out from the results.** A command that reads
  every finished run and says what the results call for: which arms are answered and should
  stop, which earned a longer run, which won on one hold-out and must be tried on the
  others before anyone believes it, and which two winners are worth combining because they
  change different things. It prints a new arm as YAML for a person to paste; it never
  edits the spec and never starts a run on its own. It must refuse to call a difference
  inside the noise band a win, and it must say plainly when the noise band has not been
  measured yet. `experiments/suggest.py` is our version — read it, then write yours.

**6. A simulated-data generator, and it is what proves the other five work.**
`docs/data_reference/simulator_spec.md` holds measured row counts, date ranges and gaps to
copy. Build a generator that writes synthetic tables with **the same names, columns and
types as the real ones**, including the awkward parts:

- the real gaps and short histories, so coverage flags get exercised,
- tables that end on different days, so a label window really does run off the end,
- the string-typed columns that look like flags, so a type error shows up locally,
- customers spread across all 1,000 buckets, so the split logic is tested,
- a few customers with one event and a few with thousands.

Then run **the whole thing** on it: build every feature table, build every label, train
every arm, run a mega experiment, and produce a report. That full pass on simulated data is
your test suite. It must run on CPU, from a clean checkout, in one command, and it must be
green before you say any step is finished.

**Plant faults in the simulated data and check your own code catches them.** Put a leak in
(a feature that reads the anchor day), a doubled row, a label filled with 0 instead of NULL.
If your checks pass on data you broke on purpose, your checks are worth nothing. We learned
this the hard way: our first column checker reported "0 problems" because it was comparing
nothing, and only a planted fault exposed it.

## Everything runs from a script, in parallel

We do not want to drive this step by step, and neither should you. Assume whole matrices of
runs and whole date ranges, started together:

    python3 -m pipeline.run --from 2024-06-01 --to 2026-11-30 --jobs 8
    python3 experiments/run.py --mega everything --tier medium --jobs 8

Independent steps run at the same time; dependent ones wait. Every long job is resumable:
killed halfway and restarted, it skips what finished and does not redo it. Every script
prints what it is about to do, and `--plan` shows the work without starting it.

**Measure before you build.** Add a mode that dry-runs one chunk of each step and prints
what a chunk really costs, so the byte caps come from a measurement rather than a guess.
Ours found a cap set from a one-day sample that was five times too small for a 30-day
chunk: the backfill would have stopped on its first chunk. `pipeline/backfill.py` and
`pipeline/backfill_all_dates.sh` show the shape, including the measured table.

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
