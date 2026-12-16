# wmt-rev-cdi-prod.campaign_features_level_2.customer_journey_payment_household_v1

- **Logical names:** `customer_journey_payment_household@1`, `features.level_2.customer_journey_payment_household@1`
- **Layer/status:** features.level_2 / slice_versioned; BigQuery: **Not listed in current metadata**.
- **What a row means:** For each customer and finished calendar month: online EBT and tender mix, health and online pharmacy buying, and the household, demographic and store-context measures that have no source yet (shown as no data with a dated reason).
- **Declared grain:** customer_id, as_of_date, window_end, window_days, window_kind. This is not a uniqueness test.
- **Partition / cluster:** as_of_date (spec) / customer_bucket, customer_id (spec).
- **Coverage:** not built in BigQuery yet to not built in BigQuery yet, not built. Gaps: not applicable.
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** not in BigQuery yet (checked in `__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, 2026-12-16).
- **Spec:** `tables/features/level_2/customer_journey/payment_household/spec.yaml` (see sibling README and SQL)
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

- Spec input `features.level_1.daily_customer_activity_with_health@1`. Lookback 365 days; known_from not set.
- Spec input `raw.online_fulfilment_lines_with_health@1`. Lookback 365 days; known_from not set.
- Spec input `raw.online_order_lines_with_health@2`. Lookback 90 days; known_from not set.
- Spec input `raw.purchase_lines_with_health@1`. Lookback 90 days; known_from not set.
- Upstream: [wmt-rev-cdi-prod.campaign_features_level_1.daily_customer_activity_with_health_v1](daily_customer_activity_with_health_v1.md).
- Upstream: [wmt-rev-cdi-prod.campaign_raw.online_fulfilment_lines_with_health_v1](online_fulfilment_lines_with_health_v1.md).
- Upstream: [wmt-rev-cdi-prod.campaign_raw.online_order_lines_with_health_v2](online_order_lines_with_health_v2.md).
- Upstream: [wmt-rev-cdi-prod.campaign_raw.purchase_lines_with_health_v1](purchase_lines_with_health_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_features_level_2.customer_journey_monthly_matrix_v1](customer_journey_monthly_matrix_v1.md).

## Columns

Schema source: final SELECT of `tables/features/level_2/customer_journey/payment_household/build.sql` (table not in BigQuery yet; types guessed from the same column name elsewhere, else from the name). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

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
| `ebt_history_covered_days` | INT64 | From the name: ebt history covered days. | not profiled | not profiled | — | nullable |
| `tender_covered_days` | INT64 | From the name: tender covered days. | not profiled | not profiled | — | nullable |
| `health_covered_days` | INT64 | From the name: health covered days. | not profiled | not profiled | — | nullable |
| `max_input_known_date` | DATE | From the name: max input known date. | not profiled | not profiled | — | nullable |
| `input_versions` | STRING | From the name: input versions. | not profiled | not profiled | — | nullable |
| `purchase_arm` | STRING | From the name: purchase arm. | not profiled | not profiled | — | nullable |
| `online_order_count_last_90d` | INT64 | From the name: online order count last 90d. | not profiled | not profiled | — | nullable |
| `ebt_order_count_last_90d` | INT64 | From the name: ebt order count last 90d. | not profiled | not profiled | — | nullable |
| `ebt_order_share_last_90d` | FLOAT64 | From the name: ebt order share last 90d. | not profiled | not profiled | — | nullable |
| `online_order_count_last_365d` | INT64 | From the name: online order count last 365d. | not profiled | not profiled | — | nullable |
| `ebt_order_count_last_365d` | INT64 | From the name: ebt order count last 365d. | not profiled | not profiled | — | nullable |
| `ebt_order_share_last_365d` | FLOAT64 | From the name: ebt order share last 365d. | not profiled | not profiled | — | nullable |
| `associate_online_order_flag_last_365d` | BOOL | From the name: associate online order flag last 365d. | not profiled | not profiled | — | nullable |
| `tender_known_order_count_last_90d` | INT64 | From the name: tender known order count last 90d. | not profiled | not profiled | — | nullable |
| `ebt_tender_order_share_last_90d` | FLOAT64 | From the name: ebt tender order share last 90d. | not profiled | not profiled | — | nullable |
| `paypal_tender_order_share_last_90d` | FLOAT64 | From the name: paypal tender order share last 90d. | not profiled | not profiled | — | nullable |
| `split_tender_order_share_last_90d` | FLOAT64 | From the name: split tender order share last 90d. | not profiled | not profiled | — | nullable |
| `purchase_spend_last_90d` | FLOAT64 | From the name: purchase spend last 90d. | not profiled | not profiled | — | nullable |
| `health_spend_last_90d` | FLOAT64 | From the name: health spend last 90d. | not profiled | not profiled | — | nullable |
| `health_spend_share_last_90d` | FLOAT64 | From the name: health spend share last 90d. | not profiled | not profiled | — | nullable |
| `online_pharmacy_spend_last_90d` | FLOAT64 | From the name: online pharmacy spend last 90d. | not profiled | not profiled | — | nullable |
| `online_pharmacy_share_of_health_spend_last_90d` | FLOAT64 | From the name: online pharmacy share of health spend last 90d. | not profiled | not profiled | — | nullable |
| `online_pharmacy_fill_day_count_last_90d` | INT64 | From the name: online pharmacy fill day count last 90d. | not profiled | not profiled | — | nullable |
| `online_pharmacy_median_gap_days_last_90d` | INT64 | From the name: online pharmacy median gap days last 90d. | not profiled | not profiled | — | nullable |
| `ebt_store_tender_share_last_90d` | FLOAT64 | From the name: ebt store tender share last 90d. | not profiled | not profiled | — | nullable |
| `ebt_store_tender_share_last_365d` | FLOAT64 | From the name: ebt store tender share last 365d. | not profiled | not profiled | — | nullable |
| `ebt_tender_order_share_last_365d` | FLOAT64 | From the name: ebt tender order share last 365d. | not profiled | not profiled | — | nullable |
| `tender_top10_share_last_365d` | FLOAT64 | From the name: tender top10 share last 365d. | not profiled | not profiled | — | nullable |
| `card_or_wallet_tender_share_last_365d` | FLOAT64 | From the name: card or wallet tender share last 365d. | not profiled | not profiled | — | nullable |
| `snapshot_ebt_flag` | FLOAT64 | From the name: snapshot ebt flag. | not profiled | not profiled | — | nullable |
| `snapshot_wallet_pay_flag` | FLOAT64 | From the name: snapshot wallet pay flag. | not profiled | not profiled | — | nullable |
| `household_kids_flag` | FLOAT64 | From the name: household kids flag. | not profiled | not profiled | — | nullable |
| `household_pet_flag` | FLOAT64 | From the name: household pet flag. | not profiled | not profiled | — | nullable |
| `household_baby_flag` | FLOAT64 | From the name: household baby flag. | not profiled | not profiled | — | nullable |
| `household_stage_proxy` | STRING | From the name: household stage proxy. | not profiled | not profiled | — | nullable |
| `moved_home_zip_last_365d_flag` | FLOAT64 | From the name: moved home zip last 365d flag. | not profiled | not profiled | — | nullable |
| `moved_shipping_address_last_365d_flag` | FLOAT64 | From the name: moved shipping address last 365d flag. | not profiled | not profiled | — | nullable |
| `household_target_spend_last_90d` | FLOAT64 | From the name: household target spend last 90d. | not profiled | not profiled | — | nullable |
| `household_total_spend_last_90d` | FLOAT64 | From the name: household total spend last 90d. | not profiled | not profiled | — | nullable |
| `household_plus_paid_flag` | FLOAT64 | From the name: household plus paid flag. | not profiled | not profiled | — | nullable |
| `age_band` | STRING | Age band | not profiled | not profiled | — | nullable |
| `gender` | STRING | Gender | not profiled | not profiled | — | nullable |
| `household_size` | FLOAT64 | From the name: household size. | not profiled | not profiled | — | nullable |
| `income_band` | STRING | Income band | not profiled | not profiled | — | nullable |
| `homeowner_flag` | FLOAT64 | From the name: homeowner flag. | not profiled | not profiled | — | nullable |
| `urban_rural` | STRING | From the name: urban rural. | not profiled | not profiled | — | nullable |
| `zip_to_store_miles` | FLOAT64 | From the name: zip to store miles. | not profiled | not profiled | — | nullable |
| `preferred_store_format` | STRING | From the name: preferred store format. | not profiled | not profiled | — | nullable |
| `neighborhood_market_trip_share` | FLOAT64 | From the name: neighborhood market trip share. | not profiled | not profiled | — | nullable |
| `store_satisfaction_score_last_52w` | FLOAT64 | From the name: store satisfaction score last 52w. | not profiled | not profiled | — | nullable |
| `store_in_stock_rate_last_52w` | FLOAT64 | From the name: store in stock rate last 52w. | not profiled | not profiled | — | nullable |
| `store_pharmacy_spend_last_90d` | FLOAT64 | From the name: store pharmacy spend last 90d. | not profiled | not profiled | — | nullable |
| `health_spend_last_365d` | FLOAT64 | From the name: health spend last 365d. | not profiled | not profiled | — | nullable |
| `health_spend_share_last_365d` | FLOAT64 | From the name: health spend share last 365d. | not profiled | not profiled | — | nullable |
| `no_data_measures` | STRING | From the name: no data measures. | not profiled | not profiled | — | nullable |
| `no_data_reason` | STRING | From the name: no data reason. | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false): test builds only (`--test --inputs migrated`). Two of its inputs (`raw.online_order_lines_with_health@2`, `raw.purchase_lines_with_health@1`) are switched-off raw builds that only their migrated copies serve, so the default tree cannot load it; same as the other journey families.
- Population: customers of buckets 0-9 with at least one purchase day in the 365 days before as_of_date, read from the daily activity copy (it starts in 2025-03). The dated pool membership spine does not exist yet (INPUT_STARTS, 'unbound'); the monthly matrix job adds customers without a row and reads the coverage columns, which are the same for every row of a month.
- Coverage is per month and the same for every customer. `ok`: every day of the 365-day fulfilment window and of the 90-day tender and purchase windows is built; `no_data`: none of the three sources has a built day in the month; `short_history`: anything between. Each measure is empty unless every day of its own window is built; partial totals are never published. `coverage_reason` names the short source.
- Health arm: the purchase lines keep health lines (department 38, 40, 49, 50 or the online pharmacy service). `purchase_arm` says `with_health`; no health measure is read from the health-free arm.
- Store pharmacy cannot be told apart: store lines carry no service name, so pharmacy and refill measures cover online pharmacy lines only (named `online_pharmacy_*`). Store prescription and over-the-counter split are no data.
- Online tender type is a comma list of tender words per order line. Only `ebt` (ebtsnap, ebtcash), `Paypal` and more-than-one-tender are read; no other word is decoded.
- no data (2026-12-15): store tender (codes have no dictionary), the tender top-10 shares (the top-10 list was ranked on data to 2026-05-31, known later), the customer-track snapshot EBT and wallet flags (one frozen snapshot), household and life-stage flags and household spend (no dated household link; the life-stage table was built 2026-08-31), moved-home flags (no dated address history), safe demographics (frozen 2026-04-20 and 2026-08-31 snapshots), store distance, format and store experience, and every 365-day health and tender window (365 days of purchase and order lines cost about four times the 90-day scan; a level 1 monthly roll-up is the cheaper source).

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
| `ebt_history_covered_days` | 1 | 3 | 0 |
| `tender_covered_days` | 1 | 3 | 0 |
| `health_covered_days` | 1 | 3 | 0 |
| `max_input_known_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `input_versions` | syn_input_versio_1 | syn_input_versio_2 | syn_input_versio_3 |
| `purchase_arm` | syn_purchase_arm_1 | syn_purchase_arm_2 | syn_purchase_arm_3 |
| `online_order_count_last_90d` | 1 | 3 | 0 |
| `ebt_order_count_last_90d` | 1 | 3 | 0 |
| `ebt_order_share_last_90d` | 12.48 | 3.97 | 0.0 |
| `online_order_count_last_365d` | 1 | 3 | 0 |
| `ebt_order_count_last_365d` | 1 | 3 | 0 |
| `ebt_order_share_last_365d` | 12.48 | 3.97 | 0.0 |
| `associate_online_order_flag_last_365d` | true | false | false |
| `tender_known_order_count_last_90d` | 1 | 3 | 0 |
| `ebt_tender_order_share_last_90d` | 12.48 | 3.97 | 0.0 |
| `paypal_tender_order_share_last_90d` | 12.48 | 3.97 | 0.0 |
| `split_tender_order_share_last_90d` | 12.48 | 3.97 | 0.0 |
| `purchase_spend_last_90d` | 12.48 | 3.97 | 0.0 |
| `health_spend_last_90d` | 12.48 | 3.97 | 0.0 |
| `health_spend_share_last_90d` | 12.48 | 3.97 | 0.0 |
| `online_pharmacy_spend_last_90d` | 12.48 | 3.97 | 0.0 |
| `online_pharmacy_share_of_health_spend_last_90d` | 12.48 | 3.97 | 0.0 |
| `online_pharmacy_fill_day_count_last_90d` | 1 | 3 | 0 |
| `online_pharmacy_median_gap_days_last_90d` | 1 | 3 | 0 |
| `ebt_store_tender_share_last_90d` | 12.48 | 3.97 | 0.0 |
| `ebt_store_tender_share_last_365d` | 12.48 | 3.97 | 0.0 |
| `ebt_tender_order_share_last_365d` | 12.48 | 3.97 | 0.0 |
| `tender_top10_share_last_365d` | 12.48 | 3.97 | 0.0 |
| `card_or_wallet_tender_share_last_365d` | 12.48 | 3.97 | 0.0 |
| `snapshot_ebt_flag` | 12.48 | 3.97 | 0.0 |
| `snapshot_wallet_pay_flag` | 12.48 | 3.97 | 0.0 |
| `household_kids_flag` | 12.48 | 3.97 | 0.0 |
| `household_pet_flag` | 12.48 | 3.97 | 0.0 |
| `household_baby_flag` | 12.48 | 3.97 | 0.0 |
| `household_stage_proxy` | syn_household_st_1 | syn_household_st_2 | syn_household_st_3 |
| `moved_home_zip_last_365d_flag` | 12.48 | 3.97 | 0.0 |
| `moved_shipping_address_last_365d_flag` | 12.48 | 3.97 | 0.0 |
| `household_target_spend_last_90d` | 12.48 | 3.97 | 0.0 |
| `household_total_spend_last_90d` | 12.48 | 3.97 | 0.0 |
| `household_plus_paid_flag` | 12.48 | 3.97 | 0.0 |
| `age_band` | syn_age_band_1 | syn_age_band_2 | syn_age_band_3 |
| `gender` | syn_gender_1 | syn_gender_2 | syn_gender_3 |
| `household_size` | 12.48 | 3.97 | 0.0 |
| `income_band` | syn_income_band_1 | syn_income_band_2 | syn_income_band_3 |
| `homeowner_flag` | 12.48 | 3.97 | 0.0 |
| `urban_rural` | syn_urban_rural_1 | syn_urban_rural_2 | syn_urban_rural_3 |
| `zip_to_store_miles` | 12.48 | 3.97 | 0.0 |
| `preferred_store_format` | syn_preferred_st_1 | syn_preferred_st_2 | syn_preferred_st_3 |
| `neighborhood_market_trip_share` | 12.48 | 3.97 | 0.0 |
| `store_satisfaction_score_last_52w` | 12.48 | 3.97 | 0.0 |
| `store_in_stock_rate_last_52w` | 12.48 | 3.97 | 0.0 |
| `store_pharmacy_spend_last_90d` | 12.48 | 3.97 | 0.0 |
| `health_spend_last_365d` | 12.48 | 3.97 | 0.0 |
| `health_spend_share_last_365d` | 12.48 | 3.97 | 0.0 |
| `no_data_measures` | syn_no_data_meas_1 | syn_no_data_meas_2 | syn_no_data_meas_3 |
| `no_data_reason` | syn_no_data_reas_1 | syn_no_data_reas_2 | syn_no_data_reas_3 |

## Evidence

- TABLES: `f25fdd9c-3b3e-4055-b627-64772fd82835` (dataset metadata query).
- COLUMNS: `b8ce7dd1-4de6-418b-ba8f-eaafc96ba518` (dataset metadata query).
- COLUMN_FIELD_PATHS: `282a95a4-7d4f-4a9c-bbc8-2c763a21b491` (dataset metadata query).
- TABLE_OPTIONS: `851501d4-2bb7-4a37-9b83-bfa45ce54045` (dataset metadata query).
- PARTITIONS: `cf7ff785-fdee-4fba-b2f2-4a8003399f3c` (dataset metadata query).
- VIEWS: `50bc1010-bb2f-4cb5-b58f-12dace6e5651` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
