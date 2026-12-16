# Journey input starts — 2026-12-15

**Release decision: hold the fit and backfill.** The calendar is known, but no family has demonstrated normal point-in-time coverage and correct population for the entire fit window. Do not move the training cutoff to make a source appear complete.

## Send days and SVD fit

The exact set is `final_days` in the owner design's `design_doc/send_day_plan.json` (`20261212_owner_op162`), with selection and splits in `CAMPAIGN_MODEL_DESIGN.md` §§3.3 and 4.2. The selection was reproduced from saved aggregate send-day and labelled-campaign-day audits using `design_doc/scripts/make_day_plan.py`. It yields **117** unique days, **2025-11-13–2026-11-02**; **95** training days, **3** first-gap days, **6** validation days, **4** second-gap days and **9** locked final-test days. **2025-11-13** is the first planned training send day (not the 2025-11-03 split boundary; materialized train rows are not proven here). `campaign_labels_v2` is a campaign/setup-as-of snapshot, not the calendar; its live load is parked in the labels coordinator's report.

The 12-month day-relative fit interval is **[2024-11-13, 2025-11-13)**. The corresponding last 12 **finished** monthly snapshots are **November 2024 through October 2025** (month ends 2024-11-30 through 2025-10-31), on buckets 120–159 only. Exact windows still stop at the send cutoff and do not read its day. Prior-year outcomes and trailing-reference price calculations need source warm-up earlier than the fit months.

| Month | Selected days of month |
|---|---|
| 2025-11 | 13, 14, 15, 24, 25, 26, 27, 28, 30 |
| 2025-12 | 01, 04, 09, 11, 13, 15, 17, 19, 21, 22, 24, 25, 26, 31 |
| 2026-01 | 01, 03, 04, 05, 06, 07, 08, 09, 12, 26, 31 |
| 2026-02 | 05, 07, 14, 15, 16, 17, 18, 20, 21 |
| 2026-03 | 01, 05, 07, 09, 10, 11, 19, 26, 27 |
| 2026-04 | 01, 02, 03, 05, 18, 21, 26, 27, 29 |
| 2026-05 | 04, 07, 08, 10, 13, 16, 21, 25, 26, 31 |
| 2026-06 | 09, 10, 19, 20, 21, 22, 25, 28, 30 |
| 2026-07 | 02, 04, 05, 14, 15, 17, 20, 23, 25, 30 |
| 2026-08 | 02, 12, 13, 14, 15, 17, 18, 22 |
| 2026-09 | 02, 03, 07, 08, 12, 18, 27, 29 |
| 2026-10 | 02, 03, 05, 08, 11, 20, 21, 24, 31 |
| 2026-11 | 01, 02 |

## Reading the inventory

```bash
PY=/home/s0m0ohl/vm_envs/unified_model/bin/python
"$PY" -m tools.journey_input_starts --lineage
"$PY" -m tools.journey_input_starts --proof-purchase-day 2025-10-31 --check-only
"$PY" -m tools.journey_input_starts --proof-purchase-day 2025-10-31
"$PY" -m tools.journey_input_starts --dry-cost
```

The inventory uses the spec's grain and normal-name resolver, nonempty matching physical date partitions, and local old-reproduction receipts. Partition presence does **not** prove population, source availability as of a send, or coverage of every day inside a monthly partition. Missing metadata, unresolved bindings and absent run records are not proof that all upstream data are absent. `campaign_ops.pipeline_runs_v2` returned 404 in US; this run could not verify normal production lineage. Migrated copies are not normal runs simply because their names lack `test_`. Scratch tables and `known_from_ignored` receipts are never feature inputs. The inventory does not read them. No external session proof was run: the M9 option-b equivalent requires an approved frozen-key join scoped to 0–9 and an independent external-byte estimate; a zero dry estimate is not a cost cap by itself.

A capped 0–9 proof found the with-health purchase source on **2025-10-31** with at least 50 distinct customers. This proves one date only, neither the pool nor the source's endpoints or continuity. The source spec documents the legacy view's start as **2024-06-01**, not an observed normal-run start.

## Family status as of 2026-12-15

`Short history` means evidence exists for part of a feature family, but not for all required dates, measures or lineage; `No data` means no usable family-specific evidence for the fit in this check, not universal upstream absence. No `OK` rows.

| Family | Status | Fit consequence |
|---|---|---|
| 6a Purchase history | Short history | Health-free physical month partitions cover fit months but pool and point-in-time status are unproven; only one with-health day was proven on 0–9. Fulfilment starts in 2025-09. |
| 6b Category affinity | Short history | Browsing and business-unit history start 2025-08 physically. Require dated hierarchy and fit-period scope and verify pool coverage. |
| 6c Deals | Short history | Design documents native online K4 deal data 2025-06–2026-08; not a live verified source. Weekly proxy and deal share were not listed. No real-store flag confirmed. |
| 6d Past response | No data | CRM engagement starts 2025-08 physically; the copied response-history binding is blocked by the leak guard and a clean closed Segment R binding isn't pinned. |
| 6e Fatigue | Short history | Push-opt-in begins 2026-07-30 and unsubscribe partitions 2025-12-01; clean pre-cap history not proven for fit. |
| 6f Campaign context | No data | v2 labels are not live; selected send days are proven from design, not point-in-time context. `crm_campaign_daily` stays held per lead note (f). |
| 6g Calendar/season | Short history | Calendar rules can be versioned without customer data; dated rule set and a complete normal transaction/seasonal baseline are not yet proven. |
| 6h Membership | Short history | Observed customer-track snapshots are sparse: ten snapshot partitions. Event history and fit-period benefit completeness unknown. |
| 6i Payment/household | Short history | Fulfilment starts 2025-09 physically; tender history, dated household and health semantics need proof. |
| 6j Last year | Short history | Earliest physical purchase partition 2024-06 does not cover prior-year windows for the early fit months; closed responses also unresolved. |
| 6k Journey behavior | Short history | Physical purchases/browsing show partial evidence; pool spine, repeat, price state and popularity lack normal fit-period proof. |

Browsing@4's physical dates are **2025-08-01–2026-08-31**, but the spec's slices use later cut maps (`2026-05-31` and `2026-08-31`). Retain the pre-Feb-2026 freeze flag and enforce the actual cut's `known_from` separately. Do not bind browsing@5.

## Dry-run cost evidence (decimal GB)

Pilot August 2026; backfill scan November 2024–October 2026. These are source scans for a 0–9 comparison slice, **not** Journey build totals or 120–159 estimates. They exclude joins, intermediate tables, warm-up, exact send-day windows, transformations and validation. A source scan may be shared across families. In particular, missing spend columns/bucket names in the migrated business-unit table make its scan estimate unavailable; do not count or read it whole.

| Family | Pilot partial source scan | Backfill partial source scan | Missing from this estimate |
|---|---:|---:|---|
| 6a | 6.74 | 137.05 | Health arm, trips/order days, fulfilment, delivery and business-unit spend |
| 6b | 7.57 | 159.61 | Dated hierarchy and any second purchase arm; browsing is cost-only evidence |
| 6c | — | — | Real deal binding and price-state proxy graph |
| 6d | — | — | Clean closed response inputs |
| 6e | — | — | Clean send/event bindings |
| 6f | — | — | Normal send/context and labels plan |
| 6g | 6.74 | 137.05 | Season rules, pool denominators and tender |
| 6h | — | — | Membership history and fees |
| 6i | 6.74 | 137.05 | Tender, household and inclusive purchase arm |
| 6j | 6.74 | 137.05 | Prior-year warm-up scans and closed response |
| 6k | 7.57 | 159.61 | Price, popularity, repeat, time and reference rolls |
| Distinct measured scans | **7.57** | **159.61** | Full cost remains unestimated; no zero substitution |

A defensible full-build estimate requires the actual rendered pilot and backfill queries after the coordinator resolves graph/layer constraints, scopes and normal input bindings. For external tables estimate readable bytes independently of BigQuery's zero-byte dry output; aggregate billed bytes from the integer-byte ledger.

## Per-input inventory

Endpoints below are physical, unscoped evidence unless otherwise stated. `—` means not proven; a missing cadence is not treated as daily for irregular snapshots. Old-test `yes` means a local old-as-of reproduction receipt exists **for a separate test artifact**; it is not the provenance of the normal-name table. `—` means no such receipt was found in the checked paths. Full spec grain names are included in the inventory command's output.

| Candidate | Grain (declared) | First | Last | Internal gaps or status | Base provenance | Old-test |
|---|---|---|---|---|---|---|
| features.level_1.campaign_category_map@2 | map_version, campaign_category_id, hierarchy_level, hierarchy_node_id | — | — | not listed in metadata | normal lineage unverified | — |
| features.level_1.campaign_department_category@3 | campaign_id, hierarchy_level, node_rank | — | — | not listed in metadata | normal lineage unverified | — |
| features.level_1.campaign_sends@6 | cut_id, customer_send_id | — | — | not listed in metadata | normal lineage unverified | — |
| features.level_1.campaign_text_labels@3 | campaign_key, level, label_id | — | — | date range not proven by metadata | migrated copy | — |
| features.level_1.category_hierarchy@1 | node_id | — | — | date range not proven by metadata | migrated copy | — |
| features.level_1.category_hierarchy@2 | node_id | — | — | not listed in metadata | normal lineage unverified | — |
| features.level_1.customer_demographics@1 | customer_id | — | — | date range not proven by metadata | migrated copy | yes |
| features.level_1.customer_geo_keys@4 | customer_id | — | — | not listed in metadata | normal lineage unverified | — |
| features.level_1.customer_id_map@1 | cut_date, campaign_send_log_id | — | — | date range not proven by metadata | migrated copy | — |
| features.level_1.daily_customer_browsing@4 | cut_id, customer_id, customer_bucket, event_date, hierarchy_level, hierarchy_node_id | 2025-08-01 | 2026-08-31 | none at stated cadence | migrated copy | yes |
| features.level_1.daily_customer_category_activity@2 | customer_id, activity_date, hierarchy_level, node_id, is_health_line | — | — | not listed in metadata | normal lineage unverified | — |
| features.level_1.daily_customer_order_days@3 | customer_id, activity_date | — | — | date range not proven by metadata | migrated copy | — |
| features.level_1.daily_customer_order_days@4 | customer_id, activity_date | — | — | not listed in metadata | normal lineage unverified | — |
| features.level_1.daily_customer_push_optin@1 | customer_id, snapshot_dt | 2026-07-30 | 2026-08-31 | none at stated cadence | migrated copy | yes |
| features.level_1.daily_customer_trips@1 | customer_id, activity_date | — | — | date range not proven by metadata | migrated copy | — |
| features.level_1.daily_customer_trips@2 | customer_id, activity_date | — | — | not listed in metadata | normal lineage unverified | — |
| features.level_1.department_super_department_map@2 | cut_id, merchandise_hierarchy_department_id | — | — | not listed in metadata | normal lineage unverified | — |
| features.level_1.item_attributes@1 | channel, item_id, valid_from | — | — | not listed in metadata | normal lineage unverified | — |
| features.level_1.item_category_map@3 | source_channel, source_item_id | — | — | not listed in metadata | normal lineage unverified | — |
| features.level_1.item_price_state_weekly@1 | channel, item_number, week_start | — | — | not listed in metadata | normal lineage unverified | — |
| features.level_1.message_types@3 | message_id, label_level, node_rank | — | — | not listed in metadata | normal lineage unverified | — |
| features.level_1.monthly_customer_spend_by_business_unit@1 | customer_id, month_start | 2025-08-01 | 2026-10-01 | none at stated cadence | migrated copy | yes |
| features.level_1.sample_bucket_register@1 | range_low | — | — | date range not proven by metadata | migrated copy | — |
| features.level_1.sampling_days@4 | cut_id, anchor_date | — | — | not listed in metadata | normal lineage unverified | — |
| features.level_1.store_format@1 | store_number | — | — | date range not proven by metadata | migrated copy | — |
| features.level_2.campaign_labels@2 | as_of_date, campaign_id, level, node_rank | — | — | not listed in metadata | normal lineage unverified | — |
| features.level_2.campaign_response_history@2 | customer_id | — | — | date range not proven by metadata | blocked | — |
| features.level_2.customer_own_item_history@1 | customer_bucket, customer_id | — | — | not listed in metadata | normal lineage unverified | — |
| features.level_2.item_deal_share@1 | channel, item_number, as_of_date | — | — | not listed in metadata | normal lineage unverified | — |
| features.level_2.item_popularity@1 | item_number, as_of_date | — | — | not listed in metadata | normal lineage unverified | — |
| features.level_2.spend_same_period_last_year@2 | customer_id, as_of_date | — | — | not listed in metadata | normal lineage unverified | — |
| raw.campaign_send_history@4 | send_date, channel, customer_id, map_source, message_id | — | — | not listed in metadata | normal lineage unverified | — |
| raw.campaign_setup_text@1 | as_of_date, campaign_id | — | — | not listed in metadata | normal lineage unverified | — |
| raw.crm_campaign_daily@1 | campaign_name, campaign_date | 2025-01-01 | 2026-11-15 | none at stated cadence | migrated copy | — |
| raw.crm_engagement_daily@1 | customer_id, d, channel | 2025-08-03 | 2026-10-31 | none at stated cadence | migrated copy | yes |
| raw.crm_order_campaign_map@1 | dt, sales_order_number, campaign_name, campaign_start_date, campaign_marketing_vehicle, actvt_bu | 2024-02-01 | 2026-12-10 | none at stated cadence | migrated copy | — |
| raw.crm_unsubscribes_daily@1 | activity_date, channel, message_id | 2025-12-01 | 2026-05-15 | none at stated cadence | migrated copy | — |
| raw.customer_track_snapshot@1 | snapshot_end_dt, customer_id | 2024-05-03 | 2026-07-31 | cadence not pinned | migrated copy | — |
| raw.online_fulfilment_lines_health_free@1 | customer_id, visit_date, group_order_number, financial_accounting_department_number, financial_subgroup_number | — | — | date range not proven by metadata | migrated copy | — |
| raw.online_fulfilment_lines_with_health@1 | customer_id, visit_date, group_order_number, financial_accounting_department_number, financial_subgroup_number | 2025-09 | 2026-11 | none at stated cadence | migrated copy | — |
| raw.online_order_lines_with_health@2 | customer_id, visit_date, visit_timestamp, item_number, group_order_number | — | — | date range not proven by metadata | migrated copy | — |
| raw.order_line_price_delivery@2 | customer_id, order_number | — | — | date range not proven by metadata | migrated copy | — |
| raw.purchase_lines_health_free@1 | customer_id, visit_date, visit_timestamp, item_number, line_source | 2024-06 | 2026-08 | none at stated cadence | migrated copy | — |
| raw.purchase_lines_with_health@1 | customer_id, visit_date, visit_timestamp, item_number, line_source | — | — | date range not proven by metadata | migrated copy | — |
| raw.site_sessions_signed_in@1 | session_date, customer_id, map_source, id_map_cut_date | — | — | not listed in metadata | normal lineage unverified | — |
| raw.store_order_lines_with_health@2 | customer_id, visit_date, visit_timestamp, item_number, visit_number | — | — | date range not proven by metadata | migrated copy | — |
| raw.tender_types_top10@1 | window_end_date, channel, tender_rank | — | — | date range not proven by metadata | migrated copy | — |
| unbound: dated pool customer membership spine | — | — | — | not checked | unbound | — |
| unbound: historical household, approved primary profile and dated store tender codes | — | — | — | not checked | unbound | — |
| unbound: normal Segment R pre-cap send and closed response history | — | — | — | not checked | unbound | — |
| unbound: normal pre-cap send and unsubscribe-by-customer history | — | — | — | not checked | unbound | — |
| unbound: point-in-time Walmart+ activation, plan, tenure and benefit events | — | — | — | not checked | unbound | — |
| unbound: point-in-time service/return/cancel history | — | — | — | not checked | unbound | — |
| unbound: published holiday, payday, SNAP and deals calendar | — | — | — | not checked | unbound | — |
| unbound: real store deals and promo-code source | — | — | — | not checked | unbound | — |
