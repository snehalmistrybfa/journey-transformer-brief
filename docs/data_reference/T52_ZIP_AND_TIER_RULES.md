# T52 zip, tier and flow rules, from the build code (2026-12-16)

Source: the zip-clustering lane read the real build code (cds-data-foundation @76cc6d0,
shared by its builder) and checked it against live data through bq_build (8.6 + 114 GB).
Their write-up:
/home/s0m0ohl/smart_seg_latest/customer-clustering-eval/helpers/zip_clustering_20261216/findings/1p_t52_build_code.md

This is code-level truth, so it outranks the CDS pages in `CDS_PAGES_FACTS.md`.

## Tier rule, exactly

An **active week** is a distinct Saturday-start week containing a purchase. The ladder
counts active weeks over the 52 weeks before the snapshot:

    0            inactive
    1-11         casual
    12-23        monthly
    24-47        bi-weekly
    48+          weekly

So `1_CASUAL_1_11` means 1 to 11 active weeks, not 1 to 11 purchases. Our label and
feature code must use Saturday-start weeks to match.

## Preferred zip: the rule, and a bug we must work around

Rule: the zip with the most distinct orders in the 364 days ending on the snapshot date,
ties to the lowest zip. The channels use different address fields - **online uses
`billing_zip`, store uses `cust_zip_5_cd`**, which is worth knowing when the two disagree.

**Bug (omni builder, lines 288-299): blanks are not removed before ranking, so a blank zip
can win the ranking.** Measured over buckets 0-9 and 20-119:

    omni-active customers with a valid store or online zip but a blank omni zip   ~1.05M
    omni-active customers with no zip in any column                               ~4.76M

So a blank `omni_purchase_preferred_zip_code` does not mean "we do not know where this
customer is". For about 1.05M of them we do know.

**Rule for all our work: never read `omni_purchase_preferred_zip_code` alone. Use the
fallback omni, else store, else online, from the same snapshot**, and carry a flag saying
which column supplied it. Only after all three are blank is the zip genuinely unknown.
This is the same fallback the zip lane uses, so the two projects stay comparable.

## Missing post row = inactive, and what that costs us

The build treats a customer with no row on the post side as inactive. That has a direct
consequence we already saw and could not explain:

**It explains the 2025-07-25 snapshot showing 100% churn.** Its post side is empty, so
every customer was read as inactive and every pre-active customer was labelled CHURN.
The number was never a real churn rate; it is the signature of a missing partition.

What this means for our labels:
- Absence is not evidence. Before trusting any churn or level-change label, check that the
  post window's source partitions are actually populated, and refuse the date otherwise.
- Our existing `stay_inactive` fix is the right shape, and this is a second reason for it.
- Add a coverage check per anchor date: if the post side of a window is thin or empty,
  mark the label `no_data`, never 0.

## What to change in our code

1. Zip features: use the three-column fallback plus a `zip_source` flag.
2. Active-week features: Saturday-start weeks.
3. Every label that depends on a post window: a populated-partition check first, and
   `no_data` rather than a churn label when it fails.
4. Treat 2025-07-25 as unusable for any flow, churn or level-change label.

## What counts inside an active week (code-level, 2026-12-16)

Source: same build code, `1p_t52_build_code.md:131-137` (omni builder :143 and :165,
store :128, online :118).

A week is **binary**: it counts once if it holds at least one qualifying purchase row.
It is not a count of orders, visits or days. The measure is
`n_distinct(wk_start_dt)` with `wk_start_dt = DATE_TRUNC(visit_date, WEEK(SATURDAY))`.

What qualifies differs by channel, and **the channels are not symmetric**:

    store    any traceable store order row
    online   only rows with gmv_ind = 1
    omni     store and online rows pooled, so a week with both counts once

**Consequence we must handle:** online drops rows that store keeps. Zero-value, non-GMV
and similar online rows do not make a week active, while the store side counts any
traceable row. So a store active-week count and an online active-week count are not
measured the same way, and a store-versus-online comparison built from them will favour
store by construction. Where we compare channels, say this in the feature note, or build
our own symmetric counts from order lines instead of using the T52 ladders.

Weeks are cut at the window edges, so up to **53 partial weeks** can appear in principle;
the observed maximum is 52. Our features should accept 53 without failing a range check.
