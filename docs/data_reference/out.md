# Data reference run, worker dataref02 (2026-12-16)

This run finished the job the earlier worker (dataref01) stopped on a quota error. Everything is in `out_claude/`. Nothing in `out/` was changed.

## What was done

- Copied the 424 earlier files, then rebuilt every table card from live BigQuery metadata: columns and types (`INFORMATION_SCHEMA.COLUMNS`), rows and size (`__TABLES__`), partition lists (`INFORMATION_SCHEMA.PARTITIONS`).
- Added a Dates table to every card: first date, last date, cadence, gaps, known lag, known_from, created and last-changed dates, evidence job.
- Ran one date query per table that has no date partition (134 tables), plus day-level reads of the monthly-partitioned line tables.
- For the 80 tables not in BigQuery yet, took columns from build.sql, an older migrated copy, or the folder README, and said so on the card.
- Added cards: `acc_page_clickstream`, `cpc_clickstream`, `interactions_l3_session_stats_daily`, `customer_day_stage_outcomes_v3`, `customer_day_spend_outcomes_v2`, `customer_day_walmart_plus_signup_outcomes_v2`, `customer_day_rows_with_split_v2`.
- Checked with aggregates: Walmart+ membership code meanings, the app-order column, fulfilment values, store line values, browsing table contents, clickstream extracts, rows per customer per month for 11 customer tables.
- Rewrote DATA_REFERENCE.md (join map, bucket rule, time rules, coverage, checked facts, spec-versus-real name table), coverage_timeline.md, label_sources.md, simulator_spec.md, upstream_sources.md.
- Privacy grep over `out_claude/`: no email addresses, no customer ids, no customer rows. Long numbers found are only rounded aggregate counts and decimals.

## Still missing

- 4 cards have no column list because the tables are not designed yet: `campaign_response_training_v1`, `customer_journey_svd_basis_v1`, `customer_persona_v1`, `item_regular_price_v1`.
- 73 cards are for tables not built in BigQuery yet, so they have no real dates.
- Walmart+ codes 1 and 2 are both paid; the data does not say how they differ. Code 4 is read as "former member" from data, not from a code list.
- Value profiles (null share, distinct, top values) exist only for the 11 tables the earlier run profiled plus the checks above. Other columns say "not profiled".
- `ecomm_session_daily_summary` returns 403, so its full column list and dates are from an earlier note.

DONE
Total GB billed this run: 1,166.8 GB in 166 jobs (worker dataref02; see profile_data/billing_dataref02.tsv). Earlier run: 24.8 GB (dataref01).
Tables with checked columns and dates: 414 cards (330 with BigQuery columns); value checks on 9 tables; date queries on 134 tables.
Tables skipped: 11 banned sources (no values read); `purchase_lines_b20_64_v1` (holds buckets 20-64 only); `interactions_l3_session_stats_daily` dates (external table, banned key).
