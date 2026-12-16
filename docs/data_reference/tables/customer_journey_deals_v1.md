# wmt-rev-cdi-prod.campaign_features_level_2.customer_journey_deals_v1

- **Logical names:** `customer_journey_deals@1`, `features.level_2.customer_journey_deals@1`
- **Layer/status:** features.level_2 / slice_versioned; BigQuery: **Not listed in current metadata**.
- **What a row means:** For each customer and finished calendar month: how much of what the customer bought was bought at a reduced price. The real deal measures (the native online deal state, which ends in 2026-08, and a store deal state) have no pinned source and are no_data; the `proxy_` measures use a weekly price drop below the item's trailing reference price. Journey family 6c.
- **Declared grain:** customer_id, as_of_date, window_end, window_days, window_kind. This is not a uniqueness test.
- **Partition / cluster:** as_of_date (spec) / customer_bucket, customer_id (spec).
- **Coverage:** not built in BigQuery yet to not built in BigQuery yet, not built. Gaps: not applicable.
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** not in BigQuery yet (checked in `__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, 2026-12-16).
- **Spec:** `tables/features/level_2/customer_journey/deals/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | not built in BigQuery yet (column `as_of_date`) |
| Last date | not built in BigQuery yet |
| Cadence | not built |
| Gaps | not applicable |
| Size of the date range | none |
| Other date columns | none |
| Known lag | 1 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | not in BigQuery yet |
| Last changed in BigQuery | not in BigQuery yet |
| Evidence | `__TABLES__` and INFORMATION_SCHEMA.COLUMNS show no such table (2026-12-16) |

## Lineage

- Spec input `raw.purchase_lines_health_free@1`. Lookback 31 days; known_from not set.
- Spec input `features.level_1.item_price_state_weekly@1`. Lookback 37 days; known_from not set.
- Upstream: [wmt-rev-cdi-prod.campaign_features_level_1.item_price_state_weekly_v1](item_price_state_weekly_v1.md).
- Upstream: [wmt-rev-cdi-prod.campaign_raw.purchase_lines_health_free_v1](purchase_lines_health_free_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_features_level_2.customer_journey_monthly_matrix_v1](customer_journey_monthly_matrix_v1.md).

## Columns

Schema source: final SELECT of `tables/features/level_2/customer_journey/deals/build.sql` (table not in BigQuery yet; types guessed from the same column name elsewhere, else from the name). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable |
| `customer_bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable |
| `as_of_date` | DATE | From the name: as of date. | not profiled | not profiled | — | nullable |
| `window_end` | DATE | last day of the window read; the month end or the send-log end | not profiled | not profiled | — | nullable |
| `window_days` | INT64 | From the name: window days. | not profiled | not profiled | — | nullable |
| `window_kind` | STRING | From the name: window kind. | not profiled | not profiled | — | nullable |
| `coverage_status` | STRING | From the name: coverage status. | not profiled | not profiled | — | nullable |
| `coverage_reason` | STRING | From the name: coverage reason. | not profiled | not profiled | — | nullable |
| `covered_days` | INT64 | From the name: covered days. | not profiled | not profiled | — | nullable |
| `max_input_known_date` | DATE | From the name: max input known date. | not profiled | not profiled | — | nullable |
| `proxy_method` | STRING | From the name: proxy method. | not profiled | not profiled | — | nullable |
| `proxy_qualifying_lines` | INT64 | From the name: proxy qualifying lines. | not profiled | not profiled | — | nullable |
| `proxy_reduced_lines` | INT64 | From the name: proxy reduced lines. | not profiled | not profiled | — | nullable |
| `proxy_regular_lines` | INT64 | From the name: proxy regular lines. | not profiled | not profiled | — | nullable |
| `proxy_unknown_lines` | INT64 | From the name: proxy unknown lines. | not profiled | not profiled | — | nullable |
| `proxy_deal_line_share` | FLOAT64 | From the name: proxy deal line share. | not profiled | not profiled | — | nullable |
| `proxy_deal_dollar_share` | FLOAT64 | From the name: proxy deal dollar share. | not profiled | not profiled | — | nullable |
| `proxy_unknown_line_share` | FLOAT64 | From the name: proxy unknown line share. | not profiled | not profiled | — | nullable |
| `proxy_unknown_dollar_share` | FLOAT64 | From the name: proxy unknown dollar share. | not profiled | not profiled | — | nullable |
| `proxy_deal_line_share_online` | FLOAT64 | From the name: proxy deal line share online. | not profiled | not profiled | — | nullable |
| `proxy_deal_line_share_store` | FLOAT64 | From the name: proxy deal line share store. | not profiled | not profiled | — | nullable |
| `proxy_known_lines_online` | INT64 | From the name: proxy known lines online. | not profiled | not profiled | — | nullable |
| `proxy_known_lines_store` | INT64 | From the name: proxy known lines store. | not profiled | not profiled | — | nullable |
| `proxy_deal_order_share` | FLOAT64 | From the name: proxy deal order share. | not profiled | not profiled | — | nullable |
| `proxy_deal_depth` | FLOAT64 | From the name: proxy deal depth. | not profiled | not profiled | — | nullable |
| `proxy_deal_mix_lift` | FLOAT64 | From the name: proxy deal mix lift. | not profiled | not profiled | — | nullable |
| `proxy_deal_mix_lift_status` | STRING | From the name: proxy deal mix lift status. | not profiled | not profiled | — | nullable |
| `proxy_deal_mix_lift_note` | STRING | From the name: proxy deal mix lift note. | not profiled | not profiled | — | nullable |
| `actual_deal_line_share` | FLOAT64 | From the name: actual deal line share. | not profiled | not profiled | — | nullable |
| `actual_deal_dollar_share` | FLOAT64 | From the name: actual deal dollar share. | not profiled | not profiled | — | nullable |
| `actual_unknown_line_share` | FLOAT64 | From the name: actual unknown line share. | not profiled | not profiled | — | nullable |
| `actual_unknown_dollar_share` | FLOAT64 | From the name: actual unknown dollar share. | not profiled | not profiled | — | nullable |
| `actual_deal_line_share_online` | FLOAT64 | From the name: actual deal line share online. | not profiled | not profiled | — | nullable |
| `actual_deal_line_share_store` | FLOAT64 | From the name: actual deal line share store. | not profiled | not profiled | — | nullable |
| `actual_deal_order_share` | FLOAT64 | From the name: actual deal order share. | not profiled | not profiled | — | nullable |
| `actual_deal_depth` | FLOAT64 | From the name: actual deal depth. | not profiled | not profiled | — | nullable |
| `actual_deal_mix_lift` | FLOAT64 | From the name: actual deal mix lift. | not profiled | not profiled | — | nullable |
| `promo_code_order_share` | FLOAT64 | From the name: promo code order share. | not profiled | not profiled | — | nullable |
| `campaign_mapped_order_share` | FLOAT64 | From the name: campaign mapped order share. | not profiled | not profiled | — | nullable |
| `rollback_line_share` | FLOAT64 | From the name: rollback line share. | not profiled | not profiled | — | nullable |
| `clearance_line_share` | FLOAT64 | From the name: clearance line share. | not profiled | not profiled | — | nullable |
| `actual_deal_status` | STRING | From the name: actual deal status. | not profiled | not profiled | — | nullable |
| `actual_deal_note` | STRING | From the name: actual deal note. | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false): test builds only (`--test`) until the coordinator approves the journey backfill (journey vectors wave 1, 2026-12-15). Its input `features.level_1.item_price_state_weekly@1` is switched off too (pool bucket range, weekly cadence).
- All `actual_` deal measures are no_data (never 0) on 2026-12-15: the native online deal state (2025-06 to 2026-08) and the store deal state are not pinned pipeline inputs, so there is no real deal flag in this build. The `proxy_` measures are therefore NOT checked against real flags: the agreement check needs a bound real deal source for at least one month, and none exists.
- The proxy is a weekly price drop: a line is 'reduced' when its item's pool median price of the line's week is at most 90% of the item's trailing 12-week reference (`features.level_1.item_price_state_weekly@1`, buckets 120-159 only). It cannot tell a rollback, clearance, promo code or coupon from any other price cut, and the customer's own price is not used.
- A week counts only after it closed (`known_at` before the cutoff day). Lines in a week that is still open on the cutoff day, in a week with fewer than 5 pool lines, or with no trailing reference are `unknown`, a state of its own: the share of unknown lines is published and unknown is never counted as regular.
- Shares are among lines with a known state: a month in which no line has a known state has NULL shares, not 0. Dollars are line amounts of qualifying lines (not a return, quantity and amount above 0, item known).
- Mix lift (deal share against the share the customer's department mix would give) is no_data: the department-level pool baseline is not a pinned input. Promo-code and campaign-mapped order shares are no_data: the promo-code fields broke after 2026-04 and the CRM order campaign map is not bound in wave 1. Rollback and clearance cannot be told apart in any source.
- One row per customer with at least one qualifying purchase in the month; a customer with none has no row here (the monthly matrix adds such customers from its own key list). Fill only the first day of a month; any other day writes no rows.
- Health-free arm only (`raw.purchase_lines_health_free@1`, first day 2024-06-01, last day 2026-08-31): health lines are not in these totals, and a month after 2026-08-31 has no source rows.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `customer_bucket` | 3 | 7 | 0 |
| `as_of_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `window_end` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `window_days` | 1 | 3 | 0 |
| `window_kind` | syn_window_kind_1 | syn_window_kind_2 | syn_window_kind_3 |
| `coverage_status` | syn_coverage_sta_1 | syn_coverage_sta_2 | syn_coverage_sta_3 |
| `coverage_reason` | syn_coverage_rea_1 | syn_coverage_rea_2 | syn_coverage_rea_3 |
| `covered_days` | 1 | 3 | 0 |
| `max_input_known_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `proxy_method` | syn_proxy_method_1 | syn_proxy_method_2 | syn_proxy_method_3 |
| `proxy_qualifying_lines` | 1 | 3 | 0 |
| `proxy_reduced_lines` | 1 | 3 | 0 |
| `proxy_regular_lines` | 1 | 3 | 0 |
| `proxy_unknown_lines` | 1 | 3 | 0 |
| `proxy_deal_line_share` | 12.48 | 3.97 | 0.0 |
| `proxy_deal_dollar_share` | 12.48 | 3.97 | 0.0 |
| `proxy_unknown_line_share` | 12.48 | 3.97 | 0.0 |
| `proxy_unknown_dollar_share` | 12.48 | 3.97 | 0.0 |
| `proxy_deal_line_share_online` | 12.48 | 3.97 | 0.0 |
| `proxy_deal_line_share_store` | 12.48 | 3.97 | 0.0 |
| `proxy_known_lines_online` | 1 | 3 | 0 |
| `proxy_known_lines_store` | 1 | 3 | 0 |
| `proxy_deal_order_share` | 12.48 | 3.97 | 0.0 |
| `proxy_deal_depth` | 12.48 | 3.97 | 0.0 |
| `proxy_deal_mix_lift` | 12.48 | 3.97 | 0.0 |
| `proxy_deal_mix_lift_status` | syn_proxy_deal_m_1 | syn_proxy_deal_m_2 | syn_proxy_deal_m_3 |
| `proxy_deal_mix_lift_note` | syn_proxy_deal_m_1 | syn_proxy_deal_m_2 | syn_proxy_deal_m_3 |
| `actual_deal_line_share` | 12.48 | 3.97 | 0.0 |
| `actual_deal_dollar_share` | 12.48 | 3.97 | 0.0 |
| `actual_unknown_line_share` | 12.48 | 3.97 | 0.0 |
| `actual_unknown_dollar_share` | 12.48 | 3.97 | 0.0 |
| `actual_deal_line_share_online` | 12.48 | 3.97 | 0.0 |
| `actual_deal_line_share_store` | 12.48 | 3.97 | 0.0 |
| `actual_deal_order_share` | 12.48 | 3.97 | 0.0 |
| `actual_deal_depth` | 12.48 | 3.97 | 0.0 |
| `actual_deal_mix_lift` | 12.48 | 3.97 | 0.0 |
| `promo_code_order_share` | 12.48 | 3.97 | 0.0 |
| `campaign_mapped_order_share` | 12.48 | 3.97 | 0.0 |
| `rollback_line_share` | 12.48 | 3.97 | 0.0 |
| `clearance_line_share` | 12.48 | 3.97 | 0.0 |
| `actual_deal_status` | syn_actual_deal__1 | syn_actual_deal__2 | syn_actual_deal__3 |
| `actual_deal_note` | syn_actual_deal__1 | syn_actual_deal__2 | syn_actual_deal__3 |

## Evidence

- TABLES: `f25fdd9c-3b3e-4055-b627-64772fd82835` (dataset metadata query).
- COLUMNS: `b8ce7dd1-4de6-418b-ba8f-eaafc96ba518` (dataset metadata query).
- COLUMN_FIELD_PATHS: `282a95a4-7d4f-4a9c-bbc8-2c763a21b491` (dataset metadata query).
- TABLE_OPTIONS: `851501d4-2bb7-4a37-9b83-bfa45ce54045` (dataset metadata query).
- PARTITIONS: `cf7ff785-fdee-4fba-b2f2-4a8003399f3c` (dataset metadata query).
- VIEWS: `50bc1010-bb2f-4cb5-b58f-12dace6e5651` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
