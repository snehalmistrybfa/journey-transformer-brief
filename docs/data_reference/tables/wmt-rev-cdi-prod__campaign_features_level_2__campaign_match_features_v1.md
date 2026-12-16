# wmt-rev-cdi-prod.campaign_features_level_2.campaign_match_features_v1

- **Logical names:** `campaign_match_features@1`
- **Layer/status:** features.level_2 / migrated_copy_only; BigQuery: **CLONE**.
- **What a row means:** Matching features for each customer and window month: reachability by email and push, campaign response in the 90 days before, purchases in the 90, 180 and 364 days before, spend mix, area (matching only) and persona codes.
- **Declared grain:** window_month, customer_id. This is not a uniqueness test.
- **Partition / cluster:** window_month / customer_geographic_settlement_code, customer_channel_mix_code, customer_spend_tier_code, customer_id.
- **Coverage:** 2025-11-01 to 2026-11-01, monthly (partition IDs). Gaps: none (no missing month between first and last).
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 1,065,577,610 rows, 677.8 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/features/level_2/campaign_match_features_v1/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2025-11-01 (column `window_month`) |
| Last date | 2026-11-01 |
| Cadence | monthly (partition IDs) |
| Gaps | none (no missing month between first and last) |
| Size of the date range | 13 partitions |
| Other date columns | none |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 5d87fdeb-8577-4f1a-afde-dc23a7849832) |

## Lineage

BigQuery description: "campaign_match_features_v1: matching features per customer x window month, all from before the window. sql/90_campaign/19u; docs/campaign_program/PIPELINE.md"

- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.campaign_match_features_v1](wmt-rev-cdi-prod__persona_labeling_campaign__campaign_match_features_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `window_month` | DATE | first day of the window (calendar month) | not profiled | not profiled | — | nullable, partition column |
| `window_end` | DATE | Window end | not profiled | not profiled | — | nullable |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 4 |
| `eligible_load_date` | DATE | the eligibility load used: the last load before window_month (NULL = none) | not profiled | not profiled | — | nullable |
| `eligible_age_days` | INT64 | window_month - elig_load_dt | not profiled | not profiled | — | nullable |
| `in_eligible_load` | BOOL | a PCID of this customer is on that load | not profiled | not profiled | — | nullable |
| `loaded_customer_account_count` | INT64 | Number of distinct source customer account identifiers for the customer in the eligibility load. | not profiled | not profiled | — | nullable |
| `is_email_opted_in` | BOOL | This indicates whether the customer has an email marketing preference recorded as opted in. | not profiled | not profiled | — | nullable |
| `email_eligible` | BOOL | is_email_eligible on any PCID | not profiled | not profiled | — | nullable |
| `email_suppressed` | BOOL | hard bounce or marked as spam on every eligible PCID | not profiled | not profiled | — | nullable |
| `batch_email` | BOOL | global_eligibilities batch_email on any PCID | not profiled | not profiled | — | nullable |
| `is_reachable_by_email` | BOOL | This indicates whether the customer is opted in, eligible, and available for batch email. | not profiled | not profiled | — | nullable |
| `push_subscribed` | BOOL | push_subscribe_ind or a device-level push subscription on any PCID | not profiled | not profiled | — | nullable |
| `push_eligible` | BOOL | Push eligible | not profiled | not profiled | — | nullable |
| `app_installed` | BOOL | App installed | not profiled | not profiled | — | nullable |
| `batch_push` | BOOL | Batch push | not profiled | not profiled | — | nullable |
| `is_reachable_by_push` | BOOL | This indicates whether the customer is subscribed, eligible, and available for batch push notifications. | not profiled | not profiled | — | nullable |
| `reachable_channels` | STRING | This lists whether the customer can be reached by email, push, both, or neither. | not profiled | not profiled | — | nullable |
| `crm_email_tier` | STRING | email_engagement_type of the PCID with the highest max_email_count | not profiled | not profiled | — | nullable |
| `crm_push_tier` | STRING | Crm push tier | not profiled | not profiled | — | nullable |
| `min_email_count` | INT64 | Min email count | not profiled | not profiled | — | nullable |
| `max_email_count` | INT64 | Max email count | not profiled | not profiled | — | nullable |
| `min_push_count` | INT64 | Min push count | not profiled | not profiled | — | nullable |
| `max_push_count` | INT64 | Max push count | not profiled | not profiled | — | nullable |
| `crm_days_since_open_click` | INT64 | last_open_or_click_activity_days + elig_age_days (days before window_month) | not profiled | not profiled | — | nullable |
| `crm_days_since_purchase` | INT64 | Crm days since purchase | not profiled | not profiled | — | nullable |
| `crm_days_since_push_open` | INT64 | Crm days since push open | not profiled | not profiled | — | nullable |
| `crm_days_since_app_use` | INT64 | Crm days since app use | not profiled | not profiled | — | nullable |
| `guest` | BOOL | Guest | not profiled | not profiled | — | nullable |
| `engagement_covered_days` | INT64 | This is the number of look-back days represented in the campaign engagement data available for the customer. | not profiled | not profiled | — | nullable |
| `email_send_messages_90` | INT64 | past dose: email messages sent (distinct day x message_id) | not profiled | not profiled | — | nullable |
| `push_send_messages_90` | INT64 | Push send messages 90 | not profiled | not profiled | — | nullable |
| `email_opens_90` | INT64 | Email opens 90 | not profiled | not profiled | — | nullable |
| `email_clicks_90` | INT64 | Email clicks 90 | not profiled | not profiled | — | nullable |
| `email_open_days_90` | INT64 | Email open days 90 | not profiled | not profiled | — | nullable |
| `email_click_days_90` | INT64 | Email click days 90 | not profiled | not profiled | — | nullable |
| `push_opens_90` | INT64 | Push opens 90 | not profiled | not profiled | — | nullable |
| `push_clicks_90` | INT64 | Push clicks 90 | not profiled | not profiled | — | nullable |
| `push_open_days_90` | INT64 | Push open days 90 | not profiled | not profiled | — | nullable |
| `days_since_email_open` | INT64 | Days since email open | not profiled | not profiled | — | nullable |
| `days_since_email_click` | INT64 | Days since email click | not profiled | not profiled | — | nullable |
| `days_since_push_open` | INT64 | Days since push open | not profiled | not profiled | — | nullable |
| `email_credited_response_days_last_90d` | INT64 | This is the number of days in the previous 90 days on which the customer had a CRM-credited email visit or order. | not profiled | not profiled | — | nullable |
| `overall_push_response_days_last_90d` | INT64 | This is the number of days with a response to push notifications during the 90 days before the campaign matching window. | not profiled | not profiled | — | nullable |
| `email_order_days_90` | INT64 | Email order days 90 | not profiled | not profiled | — | nullable |
| `push_order_days_90` | INT64 | Push order days 90 | not profiled | not profiled | — | nullable |
| `days_since_email_response` | INT64 | This is the number of days since the customer’s most recent email response before the matching window. | not profiled | not profiled | — | nullable |
| `days_since_push_response` | INT64 | This is the number of days since the customer’s most recent push notification response before the matching window. | not profiled | not profiled | — | nullable |
| `orders_90` | INT64 | Orders 90 | not profiled | not profiled | — | nullable |
| `online_orders_90` | INT64 | Online orders 90 | not profiled | not profiled | — | nullable |
| `store_orders_90` | INT64 | Store orders 90 | not profiled | not profiled | — | nullable |
| `order_days_90` | INT64 | Order days 90 | not profiled | not profiled | — | nullable |
| `spend_90` | FLOAT64 | Spend 90 | not profiled | not profiled | — | nullable |
| `online_spend_90` | FLOAT64 | Online spend 90 | not profiled | not profiled | — | nullable |
| `store_spend_90` | FLOAT64 | Store spend 90 | not profiled | not profiled | — | nullable |
| `orders_90_capped` | FLOAT64 | orders_90 capped at the window P99 (plan v5 caps) | not profiled | not profiled | — | nullable |
| `spend_90_capped` | FLOAT64 | spend_90 capped at the window P99.5 | not profiled | not profiled | — | nullable |
| `overall_order_count_days_1_to_28_before` | INT64 | The customer's order count from days 1 through 28 before the campaign matching window. | not profiled | not profiled | — | nullable |
| `overall_order_count_days_29_to_90_before` | INT64 | The customer's order count from days 29 through 90 before the campaign matching window. | not profiled | not profiled | — | nullable |
| `spend_days_1_to_28_before_window` | FLOAT64 | This is customer spending from 1 through 28 days before the campaign matching window. | not profiled | not profiled | — | nullable |
| `spend_days_29_to_90_before_window` | FLOAT64 | This is customer spending from 29 through 90 days before the campaign matching window. | not profiled | not profiled | — | nullable |
| `order_trend` | FLOAT64 | orders per day in days -28..-1 minus per day in -90..-29 (as cmp-targeting 51d) | not profiled | not profiled | — | nullable |
| `days_since_order` | INT64 | days from the last order to window_month, look-back 364 days; NULL = none | not profiled | not profiled | — | nullable |
| `overall_order_count_days_91_to_180_before` | INT64 | The customer's order count from days 91 through 180 before the campaign matching window. | not profiled | not profiled | — | nullable |
| `spend_days_91_to_180_before_window` | FLOAT64 | This is customer spending from 91 through 180 days before the campaign matching window. | not profiled | not profiled | — | nullable |
| `overall_order_count_days_181_to_364_before` | INT64 | The customer's order count from days 181 through 364 before the campaign matching window. | not profiled | not profiled | — | nullable |
| `spend_days_181_to_364_before_window` | FLOAT64 | This is customer spending from 181 through 364 days before the campaign matching window. | not profiled | not profiled | — | nullable |
| `anchor_covered_days` | INT64 | days of -364..-181 inside the orders table range | not profiled | not profiled | — | nullable |
| `overall_merchandise_spend_total_last_3m` | FLOAT64 | Customer spend summed across the tracked merchandise groups in the three-month window. | not profiled | not profiled | — | nullable |
| `share_food` | FLOAT64 | Share food | not profiled | not profiled | — | nullable |
| `share_consumables` | FLOAT64 | Share consumables | not profiled | not profiled | — | nullable |
| `share_hardlines` | FLOAT64 | Share hardlines | not profiled | not profiled | — | nullable |
| `share_style` | FLOAT64 | Share style | not profiled | not profiled | — | nullable |
| `share_health` | FLOAT64 | Share health | not profiled | not profiled | — | nullable |
| `share_other` | FLOAT64 | Share other | not profiled | not profiled | — | nullable |
| `online_spend_share_last_3m` | FLOAT64 | Online spend divided by total spend across the tracked merchandise groups in the customer's three-month window. | not profiled | not profiled | — | nullable |
| `home_zip_first_3_digits` | STRING | First three digits of the customer's assigned home ZIP code. | not profiled | not profiled | — | nullable |
| `home_core_based_statistical_area` | STRING | Identifies the core-based statistical area associated with the customer's home. | not profiled | not profiled | — | nullable |
| `home_settlement` | STRING | settlement of the home zip (geo dim); the address was decoded 2026-10-20 | not profiled | not profiled | — | nullable |
| `track_snap_date` | DATE | T52 snapshot used: the last one ending before window_month | not profiled | not profiled | — | nullable |
| `track_state` | STRING | Track state | not profiled | not profiled | — | nullable |
| `persona_snap` | STRING | Persona snap | not profiled | not profiled | — | nullable |
| `customer_channel_mix_code` | INT64 | This is the code for the customer's shopping channel mix classification. | not profiled | not profiled | — | nullable, cluster column 2 |
| `customer_shopping_frequency_code` | INT64 | This is the code for the customer's shopping frequency classification. | not profiled | not profiled | — | nullable |
| `customer_spend_tier_code` | INT64 | This is the code for the customer's spend tier classification. | not profiled | not profiled | — | nullable, cluster column 3 |
| `customer_online_fulfillment_mode_code` | INT64 | This is the code for the customer's online order fulfillment mode classification. | not profiled | not profiled | — | nullable |
| `customer_digital_engagement_code` | INT64 | This is the code for the customer's digital engagement classification. | not profiled | not profiled | — | nullable |
| `customer_basket_mission_code` | INT64 | This is the code for the customer's basket mission classification. | not profiled | not profiled | — | nullable |
| `customer_trip_style_code` | INT64 | This is the code for the customer's trip style classification. | not profiled | not profiled | — | nullable |
| `customer_walmart_plus_membership_code` | INT64 | This is the code for the customer's Walmart Plus membership classification. | not profiled | not profiled | — | nullable |
| `customer_geographic_settlement_code` | INT64 | This is the customer's T52 settlement code used as an exact-match key. | not profiled | not profiled | — | nullable, cluster column 1 |
| `omnichannel_purchase_recency_days` | INT64 | This is the number of days since the customer's most recent purchase across online and store channels. | not profiled | not profiled | — | nullable |
| `trailing_52_week_order_count` | INT64 | This is the customer's order count during the trailing 52-week period. | not profiled | not profiled | — | nullable |
| `tenure_years` | FLOAT64 | final_customer_profile_v1 tenure (as of 2026-07-31) minus the years from window_month to then; 0 when first activity is later | not profiled | not profiled | — | nullable |
| `persona_label_as_of` | DATE | 2026-07-31 for windows from 2026-08; NULL before (labels measured after the window) | not profiled | not profiled | — | nullable |
| `channel_mix` | STRING | Channel mix | not profiled | not profiled | — | nullable |
| `shopping_frequency` | STRING | Shopping frequency | not profiled | not profiled | — | nullable |
| `spend_tier` | STRING | Spend tier | not profiled | not profiled | — | nullable |
| `lifecycle_trend` | STRING | Lifecycle trend | not profiled | not profiled | — | nullable |
| `online_fulfillment_mode` | STRING | Describes the fulfillment mode associated with the customer's online orders. | not profiled | not profiled | — | nullable |
| `digital_engagement` | STRING | Digital engagement | not profiled | not profiled | — | nullable |
| `basket_mission` | STRING | Basket mission | not profiled | not profiled | — | nullable |
| `trip_style` | STRING | Trip style | not profiled | not profiled | — | nullable |
| `walmart_plus_membership` | STRING | Walmart plus membership | not profiled | not profiled | — | nullable |
| `geographic_settlement_type` | STRING | The settlement classification assigned to the customer's home area. | not profiled | not profiled | — | nullable |
| `ai_as_of` | DATE | score date used (campaign_tgt_win_map_v1); NULL = none before the window | not profiled | not profiled | — | nullable |
| `ai_top_prediction` | FLOAT64 | This gives the top prediction value used in the matching features for the customer and window month. | not profiled | not profiled | — | nullable |
| `ai_mean_prediction` | FLOAT64 | This gives the mean prediction value used in the matching features for the customer and window month. | not profiled | not profiled | — | nullable |
| `ai_purchase_probability` | FLOAT64 | This gives the purchase probability used in the matching features for the customer and window month. | not profiled | not profiled | — | nullable |
| `ai_order_size` | FLOAT64 | Ai order size | not profiled | not profiled | — | nullable |
| `ai_candidate_count` | INT64 | This counts the candidates considered for matching for the customer and window month. | not profiled | not profiled | — | nullable |
| `ai_min_sends` | INT64 | Ai min sends | not profiled | not profiled | — | nullable |
| `ai_max_sends` | INT64 | Ai max sends | not profiled | not profiled | — | nullable |
| `ai_scheduled_message_count` | INT64 | This counts CRM messages scheduled from the score for the customer and window month. | not profiled | not profiled | — | nullable |
| `customer_features_as_of_date` | DATE | This is the date through which the customer's matching features were calculated before the window. | not profiled | not profiled | — | nullable |
| `campaign_match_email_preference` | INT64 | The recorded email preference value for the customer before the campaign matching window. | not profiled | not profiled | — | nullable |
| `campaign_match_push_preference` | INT64 | The recorded push notification preference value for the customer before the campaign matching window. | not profiled | not profiled | — | nullable |
| `customer_crm_email_tier` | STRING | This is the customer's CRM tier for email before the matching window. | not profiled | not profiled | — | nullable |
| `customer_crm_push_tier` | STRING | This is the customer's CRM tier for push notifications before the matching window. | not profiled | not profiled | — | nullable |
| `customer_crm_tier` | STRING | This is the customer's overall CRM tier before the matching window. | not profiled | not profiled | — | nullable |
| `campaign_match_days_since_email_open` | INT64 | The number of days since the customer last opened an email before the campaign matching window. | not profiled | not profiled | — | nullable |
| `campaign_match_days_since_email_click` | INT64 | The number of days since the customer last clicked an email before the campaign matching window. | not profiled | not profiled | — | nullable |
| `customer_days_since_app_use` | INT64 | This is the number of days since the customer last used the app, measured before the matching window. | not profiled | not profiled | — | nullable |
| `customer_app_engagement_score` | FLOAT64 | This is a score of the customer's engagement with the app before the matching window. | not profiled | not profiled | — | nullable |
| `built_at` | TIMESTAMP | Built at | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated table is not replaced.
- The table has no bucket column and holds customers of every bucket, including the locked test samples (buckets 10-19 and 160-179). Nobody may read it without first joining to the bucket key table and keeping only allowed buckets. The folder's test checks that this warning stays in the spec.
- Customer-level data with fine geography (`home_zip_first_3_digits`, `home_core_based_statistical_area`). The builder says these are matching inputs only and are never released. Aggregates only may leave BigQuery.
- The persona label columns (`channel_mix`, `shopping_frequency` and the others) come from `final_customer_profile_v1`, dated 2026-07-31. They are set only for windows that start after that date (`persona_label_as_of` holds the date, NULL before). A one-off update on 2026-11-17 cleared `persona_label_as_of` for customers with no label; windows built before that fix may differ.
- `tenure_years` is the tenure on 2026-07-31 minus the years from the window to that date, so it uses the 2026-07-31 profile for every window.
- The home geography (zip, area, settlement) was decoded on 2026-10-20 and is applied to every window; for an earlier window it is a later fact.
- The CRM AI scores and the CAS snapshot are picked by a window map table; a window with no score before it has NULL there. The snapshot dates are not recorded in this folder.
- `orders_90_capped` and `spend_90_capped` are capped at the 99th and 99.5th percentile of the window's own population, so a value depends on who else is in the window.
- Orders before the first day of the order table (`campaign_cust_order_days_v3` starts at a fixed date) are missing; `anchor_covered_days` says how many days of the long anchor are inside the table.
- Delete and insert per window, plus a one-off update: the table is rewritten, not append only. A rebuild needs the same parameters (eligibility load, T52 snapshot, score dates), which Python picks from the tables present at build time, so the same code may give different rows later.
- `built_at` is the time of the build, so two builds of the same window never match on it.
- Check whether the old table or the migrated copy has a table expiry. Check that the migrated copy has no expiry; project rules say none of our tables expires.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `window_month` | 2026-11-01 | 2026-10-23 | 2026-09-22 |
| `window_end` | 2026-11-01 | 2026-10-23 | 2026-09-22 |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `eligible_load_date` | 2026-11-01 | 2026-10-23 | 2026-09-22 |
| `eligible_age_days` | 1 | 3 | 0 |
| `in_eligible_load` | true | false | false |
| `loaded_customer_account_count` | 1 | 3 | 0 |
| `is_email_opted_in` | true | false | false |
| `email_eligible` | true | false | false |
| `email_suppressed` | true | false | false |
| `batch_email` | true | false | false |
| `is_reachable_by_email` | true | false | false |
| `push_subscribed` | true | false | false |
| `push_eligible` | true | false | false |
| `app_installed` | true | false | false |
| `batch_push` | true | false | false |
| `is_reachable_by_push` | true | false | false |
| `reachable_channels` | syn_reachable_ch_1 | syn_reachable_ch_2 | syn_reachable_ch_3 |
| `crm_email_tier` | syn_crm_email_ti_1 | syn_crm_email_ti_2 | syn_crm_email_ti_3 |
| `crm_push_tier` | syn_crm_push_tie_1 | syn_crm_push_tie_2 | syn_crm_push_tie_3 |
| `min_email_count` | 1 | 3 | 0 |
| `max_email_count` | 1 | 3 | 0 |
| `min_push_count` | 1 | 3 | 0 |
| `max_push_count` | 1 | 3 | 0 |
| `crm_days_since_open_click` | 1 | 3 | 0 |
| `crm_days_since_purchase` | 1 | 3 | 0 |
| `crm_days_since_push_open` | 1 | 3 | 0 |
| `crm_days_since_app_use` | 1 | 3 | 0 |
| `guest` | true | false | false |
| `engagement_covered_days` | 1 | 3 | 0 |
| `email_send_messages_90` | 1 | 3 | 0 |
| `push_send_messages_90` | 1 | 3 | 0 |
| `email_opens_90` | 1 | 3 | 0 |
| `email_clicks_90` | 1 | 3 | 0 |
| `email_open_days_90` | 1 | 3 | 0 |
| `email_click_days_90` | 1 | 3 | 0 |
| `push_opens_90` | 1 | 3 | 0 |
| `push_clicks_90` | 1 | 3 | 0 |
| `push_open_days_90` | 1 | 3 | 0 |
| `days_since_email_open` | 1 | 3 | 0 |
| `days_since_email_click` | 1 | 3 | 0 |
| `days_since_push_open` | 1 | 3 | 0 |
| `email_credited_response_days_last_90d` | 1 | 3 | 0 |
| `overall_push_response_days_last_90d` | 1 | 3 | 0 |
| `email_order_days_90` | 1 | 3 | 0 |
| `push_order_days_90` | 1 | 3 | 0 |
| `days_since_email_response` | 1 | 3 | 0 |
| `days_since_push_response` | 1 | 3 | 0 |
| `orders_90` | 1 | 3 | 0 |
| `online_orders_90` | 1 | 3 | 0 |
| `store_orders_90` | 1 | 3 | 0 |
| `order_days_90` | 1 | 3 | 0 |
| `spend_90` | 12.48 | 3.97 | 0.0 |
| `online_spend_90` | 12.48 | 3.97 | 0.0 |
| `store_spend_90` | 12.48 | 3.97 | 0.0 |
| `orders_90_capped` | 12.48 | 3.97 | 0.0 |
| `spend_90_capped` | 12.48 | 3.97 | 0.0 |
| `overall_order_count_days_1_to_28_before` | 1 | 3 | 0 |
| `overall_order_count_days_29_to_90_before` | 1 | 3 | 0 |
| `spend_days_1_to_28_before_window` | 12.48 | 3.97 | 0.0 |
| `spend_days_29_to_90_before_window` | 12.48 | 3.97 | 0.0 |
| `order_trend` | 12.48 | 3.97 | 0.0 |
| `days_since_order` | 1 | 3 | 0 |
| `overall_order_count_days_91_to_180_before` | 1 | 3 | 0 |
| `spend_days_91_to_180_before_window` | 12.48 | 3.97 | 0.0 |
| `overall_order_count_days_181_to_364_before` | 1 | 3 | 0 |
| `spend_days_181_to_364_before_window` | 12.48 | 3.97 | 0.0 |
| `anchor_covered_days` | 1 | 3 | 0 |
| `overall_merchandise_spend_total_last_3m` | 12.48 | 3.97 | 0.0 |
| `share_food` | 12.48 | 3.97 | 0.0 |
| `share_consumables` | 12.48 | 3.97 | 0.0 |
| `share_hardlines` | 12.48 | 3.97 | 0.0 |
| `share_style` | 12.48 | 3.97 | 0.0 |
| `share_health` | 12.48 | 3.97 | 0.0 |
| `share_other` | 12.48 | 3.97 | 0.0 |
| `online_spend_share_last_3m` | 12.48 | 3.97 | 0.0 |
| `home_zip_first_3_digits` | syn_home_zip_fir_1 | syn_home_zip_fir_2 | syn_home_zip_fir_3 |
| `home_core_based_statistical_area` | syn_home_core_ba_1 | syn_home_core_ba_2 | syn_home_core_ba_3 |
| `home_settlement` | syn_home_settlem_1 | syn_home_settlem_2 | syn_home_settlem_3 |
| `track_snap_date` | 2026-11-01 | 2026-10-23 | 2026-09-22 |
| `track_state` | syn_track_state_1 | syn_track_state_2 | syn_track_state_3 |
| `persona_snap` | syn_persona_snap_1 | syn_persona_snap_2 | syn_persona_snap_3 |
| `customer_channel_mix_code` | 1 | 3 | 0 |
| `customer_shopping_frequency_code` | 1 | 3 | 0 |
| `customer_spend_tier_code` | 1 | 3 | 0 |
| `customer_online_fulfillment_mode_code` | 1 | 3 | 0 |
| `customer_digital_engagement_code` | 1 | 3 | 0 |
| `customer_basket_mission_code` | 1 | 3 | 0 |
| `customer_trip_style_code` | 1 | 3 | 0 |
| `customer_walmart_plus_membership_code` | 1 | 3 | 0 |
| `customer_geographic_settlement_code` | 1 | 3 | 0 |
| `omnichannel_purchase_recency_days` | 1 | 3 | 0 |
| `trailing_52_week_order_count` | 1 | 3 | 0 |
| `tenure_years` | 12.48 | 3.97 | 0.0 |
| `persona_label_as_of` | 2026-11-01 | 2026-10-23 | 2026-09-22 |
| `channel_mix` | syn_channel_mix_1 | syn_channel_mix_2 | syn_channel_mix_3 |
| `shopping_frequency` | syn_shopping_fre_1 | syn_shopping_fre_2 | syn_shopping_fre_3 |
| `spend_tier` | syn_spend_tier_1 | syn_spend_tier_2 | syn_spend_tier_3 |
| `lifecycle_trend` | syn_lifecycle_tr_1 | syn_lifecycle_tr_2 | syn_lifecycle_tr_3 |
| `online_fulfillment_mode` | syn_online_fulfi_1 | syn_online_fulfi_2 | syn_online_fulfi_3 |
| `digital_engagement` | syn_digital_enga_1 | syn_digital_enga_2 | syn_digital_enga_3 |
| `basket_mission` | syn_basket_missi_1 | syn_basket_missi_2 | syn_basket_missi_3 |
| `trip_style` | syn_trip_style_1 | syn_trip_style_2 | syn_trip_style_3 |
| `walmart_plus_membership` | syn_walmart_plus_1 | syn_walmart_plus_2 | syn_walmart_plus_3 |
| `geographic_settlement_type` | syn_geographic_s_1 | syn_geographic_s_2 | syn_geographic_s_3 |
| `ai_as_of` | 2026-11-01 | 2026-10-23 | 2026-09-22 |
| `ai_top_prediction` | 12.48 | 3.97 | 0.0 |
| `ai_mean_prediction` | 12.48 | 3.97 | 0.0 |
| `ai_purchase_probability` | 12.48 | 3.97 | 0.0 |
| `ai_order_size` | 12.48 | 3.97 | 0.0 |
| `ai_candidate_count` | 1 | 3 | 0 |
| `ai_min_sends` | 1 | 3 | 0 |
| `ai_max_sends` | 1 | 3 | 0 |
| `ai_scheduled_message_count` | 1 | 3 | 0 |
| `customer_features_as_of_date` | 2026-11-01 | 2026-10-23 | 2026-09-22 |
| `campaign_match_email_preference` | 1 | 3 | 0 |
| `campaign_match_push_preference` | 1 | 3 | 0 |
| `customer_crm_email_tier` | syn_customer_crm_1 | syn_customer_crm_2 | syn_customer_crm_3 |
| `customer_crm_push_tier` | syn_customer_crm_1 | syn_customer_crm_2 | syn_customer_crm_3 |
| `customer_crm_tier` | syn_customer_crm_1 | syn_customer_crm_2 | syn_customer_crm_3 |
| `campaign_match_days_since_email_open` | 1 | 3 | 0 |
| `campaign_match_days_since_email_click` | 1 | 3 | 0 |
| `customer_days_since_app_use` | 1 | 3 | 0 |
| `customer_app_engagement_score` | 12.48 | 3.97 | 0.0 |
| `built_at` | 2026-11-01 10:10:00 | 2026-10-23 10:11:00 | 2026-09-22 10:12:00 |

## Evidence

- TABLES: `f25fdd9c-3b3e-4055-b627-64772fd82835` (dataset metadata query).
- COLUMNS: `b8ce7dd1-4de6-418b-ba8f-eaafc96ba518` (dataset metadata query).
- COLUMN_FIELD_PATHS: `282a95a4-7d4f-4a9c-bbc8-2c763a21b491` (dataset metadata query).
- TABLE_OPTIONS: `851501d4-2bb7-4a37-9b83-bfa45ce54045` (dataset metadata query).
- PARTITIONS: `cf7ff785-fdee-4fba-b2f2-4a8003399f3c` (dataset metadata query).
- VIEWS: `50bc1010-bb2f-4cb5-b58f-12dace6e5651` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
