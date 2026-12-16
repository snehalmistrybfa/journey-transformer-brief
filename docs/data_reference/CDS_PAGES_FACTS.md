# Facts from the three CDS pages (2026-12-16)

Source: the zip-clustering lane's scan of the owner's CDS pages (modeling overview,
source-tables deep dive, campaign data guide), at
/home/s0m0ohl/smart_seg_latest/customer-clustering-eval/helpers/zip_clustering_20261216/findings/1o_cds_pages_scan.md
(section "For the coordinator"). Local page copies: ~/.code_puppy/puppy_share/.

These are page statements, not our own measurements. Our rule still holds: a fact we
measured against live BigQuery wins over a page. Where a page agrees with a measurement,
it is marked.

## Settled by the pages

- **Preferred zip** = the zip with the most distinct orders in the 364 days ending on the
  snapshot date; ties go to the lowest zip. Preferred store = most distinct weeks, then
  GMV, then recency, then lowest store number. `confident_ind` = at least 2 active weeks
  and at least half of active weeks; it is a label only, not a filter. The pages do not
  say why the zip is blank for 38% of customers.
- **No ZIP-to-ZCTA crosswalk exists anywhere.** The pages state plainly that PDFM and ACS
  are keyed by ZCTA while our zip is a USPS ZIP, and that the two are joined as equal
  keys. ACS tables use a ZIP3 average for missing ZCTAs. This confirms our measured gap of
  29,442 zips with no embedding.
- **No monthly home zip exists.** The only zip-carrying table is `cds_core.cbb_52w_address_pixel`,
  one snapshot (2026-10-20), 222.5M customers, 137.7M with a valid first-party zip. The
  dated option (`coim_addr_per_cust` + `latest_geo_addr`) has an address id and pixel but
  no zip, for two windows ending 2025-08-01 and 2026-07-31.
- **No new T52 snapshots after 2026-07-31.** All builds are manual notebook runs with no
  scheduler. The 2026-09-15 omni-hierarchy migration means the production notebook cannot
  add cohorts past 2026-07-31 without overrides that write only to `cds_adhoc`.
  Built by Chang Su (foundation) and Julia Karpf (the enhanced table).
- **Walmart+ codes are still unconfirmed.** The pages use text labels (PAID, TRIAL,
  NON MEMBER), not a 1-to-5 code list, so our inference stays an inference. Two useful
  page facts: paid = `INHOME_ACTV_PD_IND = 1 OR ACTV_PD_IND = 1`, and re-subscribing
  within 30 days counts as continuous membership. Also a warning that a
  `MAX(CASE ...)` over those labels is a lexicographic max, so TRIAL beats PAID.
- **No written campaign attribution rule.** No window length and no last-touch rule on any
  page. The order map repeats 14% of orders, so count distinct `sales_order_num`.
- **Push clicks are always 0**, which matches our brief.

## History depth per source (page statements)

The longest history is campaign-level, not customer-level.

    sends, opens, clicks (team table ext_final_mtx_3)   2021 -> 2026-11-15
    campaign-to-order and visit map                     2024-02-01 -> 2026-11-15
    customer events (daily_crm_activity copy)           2024-12-01 -> 2026-11-17
    orders and spend per customer-day (v3)              2024-12-01 -> 2026-11-15
    browse session summary (one notebook's filter)      2024-11-01 onward
    browse lean table                                   90-day delete-and-refresh

So customer-level campaign history starts 2024-12-01, as we already had it. The 2021
depth is campaign-level only and cannot be joined per customer.

## Browsing: the 403 table is not on the pages

`ecomm_session_daily_summary` is never named. It is an EXTERNAL table, 117 columns,
created 2025-02-14, last changed 2026-08-03, no description and so no stated owner.
Page-side alternatives for the same job, readability unknown:
`wmt-edw-prod.WW_CSD_DL_VM.CSD_EVENT_SESSN_SUMM_DLY`, `CSD_EVENT_ITEM_SESSN_DTL`,
`CSD_EVENT_SRCH_SESSN_DTL`, and the CDS copy `cds_core.CSD_EVENT_SESSN_SUMM_DLY_LEAN[_zip]`
(40.6 billion rows).

**New and worth following up:** T52 already carries per-customer funnel-stage active weeks
and session flags - add-to-cart, book-slot, cart, product and search page views, product
click, buy-now, checkout. These are weekly and session counts, not item level, but they
are a real add-to-cart signal we did not know we had. Item-level browse would need
`CSD_EVENT_ITEM_SESSN_DTL`.

## Identity freeze dates

The freeze is per partition, not global: `analysis_decode_ver_dt` is the single `ver_dt`
in the identity source at build time, and old partitions are never rebuilt, so different
partitions carry different identity vintages. The column `snapshot_ver_dt` says which.
Known freezes: 2026-08-01 (BIS_v2 notebook 004), 2026-10-20 (`CUST_COVERAGE_DECODE` and
`cbb_52w_address_pixel`). The pages warn about drift between vintages but do not say
whether earlier maps still exist.

**What this changes for us:** our `frozen_id_maps: flag` default is right. Do not switch it
off, and read `snapshot_ver_dt` where it exists instead of assuming one date.

## Page claims that match our measurements

- `t52_snapshots_cust_uniq_id`: 12 cohorts, 241.9M rows at 2026-07-31 - matches.
- The paired table: 7 pairs, 279.6M rows - matches. **The page names each pair by its post
  date**, so the partition we read as 2025-08-01 is the pre side and its post side ends
  2026-07-31. That is the same leak rule we already wrote: flow, migration and rate
  columns look forward to about 2026-08-01.

**Useful split that follows:** stock features can be built for 12 dates (the unpaired
table), while flow features exist for only 7 pairs. Prefer the unpaired table when a
feature needs no post side.
