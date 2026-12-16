# Customer-level T52 reference (for the customer sequence model team)

Written 2026-12-16. These files show which T52 columns we use and how the tiers and moves are worked out.
They are per customer, with no zip roll-ups. They are references, not production code.

## Files

| File | What it shows | Reads | Dry-run size (one date) |
|---|---|---|---|
| `t52_customer_features_reference.sql` | One row per customer per snapshot: zips, tier, status and active weeks for 13 blocks, Walmart+ status | single T52 table | 119 GB |
| `t52_lastyear_transitions_reference.sql` | Tier a year ago, tier now, and the move label, per block | single T52 table, two dates | 101 GB |
| `t52_paired_change_reference.sql` | The pre/post paired table: pre, post and change columns | paired T52 table | 364 GB |
| `tier_rule.sql` | The active-week ladder as SQL, and how weeks are counted | single T52 table | 21 GB |
| `more_flow_stock_columns_original.sql` | Copy of the SQL behind 4 hand-added rate columns | paired T52 table | 25 GB |

Every file starts with `-- buckets: 0-9,20-119` and reads only customer buckets 0-9 and 20-119.
The bucket is our own hash, `MOD(ABS(FARM_FINGERPRINT(CAST(cust_uniq_id AS STRING))), 1000)`. T52 has no bucket column.
Keep the same two ranges in anything you build on these files.
Nothing was run. Only dry runs were done.

Tables:
- single: `wmt-mnm-core-intel.cds_core.t52_snapshots_cust_uniq_id` (12 dates, one row per customer per date)
- paired: `wmt-mnm-core-intel.cds_core.t52_snapshots_cust_uniq_id_pre_post_paired` (7 start dates)

## The as-of rule (read this first)

> For an anchor date A, use the latest snapshot with `snapshot_end_dt` strictly before A.
> Never join every anchor to one fixed snapshot.

- Each snapshot describes the 364 days that end on `snapshot_end_dt`. It holds nothing later.
- Single-table columns and `t52_lastyear_transitions_reference.sql` follow the rule. They only look backward.
- Paired-table `post_*` and `*_change` columns look one year AFTER the snapshot. They are future data for any anchor before `snapshot_end_dt + 364`. Use them as labels only.
- Snapshot dates in the single table: 2024-05-03, 2024-08-02, 2024-11-01, 2025-01-31, 2025-05-02, 2025-07-25, 2025-08-01, 2025-10-31, 2026-01-30, 2026-05-01, 2026-07-24, 2026-07-31.
- Paired start dates: 2024-05-03, 2024-08-02, 2024-11-01, 2025-01-31, 2025-05-02, 2025-07-25, 2025-08-01. Never use 2025-07-25 (its post side is empty, so every customer reads as churn).
- Year-earlier partner exists (so last-year transitions work) for S = 2025-05-02, 2025-08-01, 2025-10-31, 2026-01-30, 2026-05-01, 2026-07-31.

## Tiers in one paragraph

Tier is the first digit of any `*_subseg` text. It comes from the number of Saturday-start calendar weeks in the 364-day window with at least one purchase: 0 = none, 1 = 1-11 weeks, 2 = 12-23, 3 = 24-47, 4 = 48 or more. Status is `1. ACTIVE` when the week count is 1 or more. Details and counting rules are in `tier_rule.sql`.

## Is private label in T52? Yes

Confirmed from the T52 column list (`findings/schemas/t52_snapshots_cust_uniq_id.cols`):
- store: `store_purchase_subseg_PRIVATE_LABEL`, `store_purchase_status_PRIVATE_LABEL`, `store_purchase_active_wk_cnt_PRIVATE_LABEL`
- online: `online_purchase_subseg_PRIVATE_LABEL`, `online_purchase_status_PRIVATE_LABEL`, `online_purchase_active_wk_cnt_PRIVATE_LABEL`, plus order count, spend, quantity and recency columns for private label
- omni: `omni_purchase_subseg_PRIVATE_LABEL`, `omni_purchase_status_PRIVATE_LABEL`, `omni_purchase_active_wk_cnt_PRIVATE_LABEL`

The paired table has the same columns with `post_` copies and `*_subseg_PRIVATE_LABEL_change` / `*_status_PRIVATE_LABEL_change` labels.
Our zip blocks use store and online private label. Omni private label is in the table but we do not use it.

## The 34 hand-added columns, mapped to T52 columns

Background: the zip behavior table has 326 columns. The committed R code makes 292. The last 34 were added by hand.
This comes from the project README and from the live column list. Our zip tables are zip-level shares; below, each one is shown as the customer-level T52 input you would use.
Zip-level meaning in every case: customers in the zip with that value, divided by customers in the zip (`pre_pop`).
Column names follow the pattern `<prefix>_stock_<k>_<TIER NAME>_share` and `<prefix>_flow_<LABEL>_share`. The exact names were not re-listed from the live table; they come from the code's naming pattern.

| Block | Columns | Count | T52 input (customer level) | Notes |
|---|---|---|---|---|
| omni overall | `omni_stock_1..4_*_share` and `omni_flow_UPGRADE / DOWNGRADE / MAINTAIN / CHURN _share` | 8 | `omni_purchase_subseg`; flows from `omni_purchase_subseg_change` (paired table) | Incomplete block: no stock tier 0, no `0_INACTIVE` flow, no ACTIVATE flow. Reference file column: `omni_tier`, `omni_purchase_active_wk_cnt`. |
| online EXPRESS_DELIVERY | `online_EXPRESS_DELIVERY_stock_0..4_*_share` (5) and flows UPGRADE / DOWNGRADE / MAINTAIN / CHURN / ACTIVATE / 0_INACTIVE (6) | 11 | `online_purchase_subseg_EXPRESS_DELIVERY`; flows from `..._EXPRESS_DELIVERY_change` | Reference file column: `online_EXPRESS_DELIVERY_tier`. |
| omni EBT (food benefits) | `omni_EBT_stock_0..4_*_share` (5) and the same 6 flows | 11 | `omni_purchase_subseg_EBT`; flows from `omni_purchase_subseg_EBT_change` | Reference file column: `omni_EBT_tier`. |
| 4 rates | `online_monthly_plus_churn_rate`, `store_monthly_plus_churn_rate`, `online_inactive_monthly_plus_rate`, `online_casual_monthly_plus_rate` | 4 | see below | From `more_flow_stock_columns.sql`. Pinned to snapshot 2025-08-01. Use the post side, so they look one year ahead. |

Total: 8 + 11 + 11 + 4 = 34. The first three blocks were switched on by hand in the R notebook (`fn_domain_engagement_specs("omni", "overall")`, `("online", "EXPRESS_DELIVERY")`, `("omni", "EBT")`). The 4 rates come from the SQL file.

Flow labels in the stock/flow blocks come from the paired table, so they use data up to one year after the snapshot. For a model that must not see the future, rebuild moves from `t52_lastyear_transitions_reference.sql` instead.

## The 4 rates, in plain words

The original SQL (copied as `more_flow_stock_columns_original.sql`) groups by omni preferred zip on snapshot 2025-08-01, from the paired table. Each rate is a share inside a start group.
"Monthly plus" means start tier 2, 3 or 4 (12 or more active weeks).

| Rate | Start group (denominator) | Counted in the top (numerator) | Customer-level version |
|---|---|---|---|
| `online_monthly_plus_churn_rate` | online tier 2-4 at the snapshot | online change label is `CHURN` (tier 0 a year later) | start tier >= 2 and `online_purchase_subseg_change = 'CHURN'` |
| `store_monthly_plus_churn_rate` | store tier 2-4 | store change label is `CHURN` | same, with store |
| `online_inactive_monthly_plus_rate` | online tier 0 | online tier 2-4 a year later (`post_online_purchase_subseg`) | start tier 0 and post tier >= 2 |
| `online_casual_monthly_plus_rate` | online tier 1 | online tier 2-4 a year later | start tier 1 and post tier >= 2 |

No minimum group size is applied. A zip with an empty start group gets NULL.
All four use post-side data (one year ahead), so treat them as outcomes, not inputs.
Per customer, each rate is just a yes/no flag inside its start group; the rate is the zip's average of that flag.

## What each reference file shows

- `t52_customer_features_reference.sql`: raw `*_subseg`, `*_status` and `*_active_wk_cnt` for store, store FOOD, store PRIVATE_LABEL, online, online FOOD, online PRIVATE_LABEL, online OPD, online SCHEDULED_DELIVERY, online EXPRESS_DELIVERY, omni, omni EBT and browse_app, with a derived `<block>_tier`. Also online SCHEDULED_PICKUP (not in your list, but one of our pop_share columns needs it). Walmart+ has status text only (`membership_wplus_paid_status`, `membership_wplus_status`), no tier and no active weeks.
- Zips: `omni_purchase_preferred_zip_code`, `store_purchase_preferred_zip_code`, `online_purchase_preferred_zip_code`, then `zip5` (first clean 5-digit one of omni, store, online) and `zip_source`. Rule: the zip with the most distinct orders in the window, ties to the lowest zip; online billing zip and store customer zip; blanks are not removed, so about 38 percent of customers have no omni zip.
- `t52_lastyear_transitions_reference.sql`: `<block>_tier_prev`, `<block>_tier_cur`, `<block>_transition` with the rule written as a CASE. The rule matches the paired table's change labels to the customer (checked on 2025-08-01: store churn 1,639,671 and online churn 2,552,404 in both).
- `t52_paired_change_reference.sql`: `pre_*`, `post_*`, `*_change`, with three warnings at the top.
- `tier_rule.sql`: ladder as CASE, and the week-counting rules.

## Known limits

- Customers with no activity in the 364 days are not in the snapshot at all. Last-year transitions treat a missing row as tier 0.
- Snapshot partitions may have used different customer-id decode dates. In the paired table `post_snapshot_ver_dt` is filled in by the build and is not proof of what the post side used.
- The code that built T52 is the repo as of 2026-12-16. We could not prove which version produced the 2026-08 data, but the data fits the code.
- Only dry runs were done for these files. No result tables exist.

## The 34 hand-added columns, checked against the live table (2026-12-16)

Source: INFORMATION_SCHEMA.COLUMNS of wmt-mnm-core-intel.cds_core.aashraful_zip_geo_insights_multi_domain (326 columns). Full list: findings/schemas/aashraful_zip_geo_insights_multi_domain.cols.csv. Positions 293-326 are the 34 hand-added columns:

- 293: `omni_stock_1_CASUAL_1_11_share`
- 294: `omni_stock_2_MONTHLY_12_23_share`
- 295: `omni_stock_3_BI_WEEKLY_24_47_share`
- 296: `omni_stock_4_WEEKLY_48_share`
- 297: `omni_flow_CHURN_share`
- 298: `omni_flow_DOWNGRADE_share`
- 299: `omni_flow_MAINTAIN_share`
- 300: `omni_flow_UPGRADE_share`
- 301: `online_EXPRESS_DELIVERY_stock_0_INACTIVE_share`
- 302: `online_EXPRESS_DELIVERY_stock_1_CASUAL_1_11_share`
- 303: `online_EXPRESS_DELIVERY_stock_2_MONTHLY_12_23_share`
- 304: `online_EXPRESS_DELIVERY_stock_3_BI_WEEKLY_24_47_share`
- 305: `online_EXPRESS_DELIVERY_stock_4_WEEKLY_48_share`
- 306: `online_EXPRESS_DELIVERY_flow_0_INACTIVE_share`
- 307: `online_EXPRESS_DELIVERY_flow_ACTIVATE_share`
- 308: `online_EXPRESS_DELIVERY_flow_CHURN_share`
- 309: `online_EXPRESS_DELIVERY_flow_DOWNGRADE_share`
- 310: `online_EXPRESS_DELIVERY_flow_MAINTAIN_share`
- 311: `online_EXPRESS_DELIVERY_flow_UPGRADE_share`
- 312: `omni_EBT_stock_0_INACTIVE_share`
- 313: `omni_EBT_stock_1_CASUAL_1_11_share`
- 314: `omni_EBT_stock_2_MONTHLY_12_23_share`
- 315: `omni_EBT_stock_3_BI_WEEKLY_24_47_share`
- 316: `omni_EBT_stock_4_WEEKLY_48_share`
- 317: `omni_EBT_flow_0_INACTIVE_share`
- 318: `omni_EBT_flow_ACTIVATE_share`
- 319: `omni_EBT_flow_CHURN_share`
- 320: `omni_EBT_flow_DOWNGRADE_share`
- 321: `omni_EBT_flow_MAINTAIN_share`
- 322: `omni_EBT_flow_UPGRADE_share`
- 323: `online_monthly_plus_churn_rate`
- 324: `store_monthly_plus_churn_rate`
- 325: `online_inactive_monthly_plus_rate`
- 326: `online_casual_monthly_plus_rate`

The last 4 rate columns are pinned to 2025-08-01 and use the post side (the year after). They are outcomes, never inputs: nothing built on them may go into a feature table.
