# wmt-rev-cdi-prod.persona_labeling_campaign.campaign_match_features_v1

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2025-11-01 to 2026-11-01, monthly (partition IDs). Gaps: none (no missing month between first and last).
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 1,065,577,610 rows, 677.8 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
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
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-11-18 |
| Last changed in BigQuery | 2026-11-18 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 62a2e7e7-8ebc-4b5a-9733-70e69c6ef34d) |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_features_level_2.campaign_match_features_v1](wmt-rev-cdi-prod__campaign_features_level_2__campaign_match_features_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `window_month` | DATE | first day of the window (calendar month) | not profiled | not profiled | — | nullable, partition column |
| `window_end` | DATE | last day of the window read; the month end or the send-log end | not profiled | not profiled | — | nullable |
| `cust_uniq_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 4 |
| `elig_load_dt` | DATE | the eligibility load used: the last load before window_month (NULL = none) | not profiled | not profiled | — | nullable |
| `elig_age_days` | INT64 | window_month - elig_load_dt | not profiled | not profiled | — | nullable |
| `in_elig_load` | BOOL | a PCID of this customer is on that load | not profiled | not profiled | — | nullable |
| `n_pcid_load` | INT64 | Number of distinct source customer account identifiers for the customer in the eligibility load. | not profiled | not profiled | — | nullable |
| `email_optin` | BOOL | mktg_email_pref_ind = 1 on any PCID | not profiled | not profiled | — | nullable |
| `email_eligible` | BOOL | is_email_eligible on any PCID | not profiled | not profiled | — | nullable |
| `email_suppressed` | BOOL | hard bounce or marked as spam on every eligible PCID | not profiled | not profiled | — | nullable |
| `batch_email` | BOOL | global_eligibilities batch_email on any PCID | not profiled | not profiled | — | nullable |
| `reach_email` | BOOL | plan v6 2.1: a PCID opted in, email eligible, batch_email, not bounced or spam | not profiled | not profiled | — | nullable |
| `push_subscribed` | BOOL | push_subscribe_ind or a device-level push subscription on any PCID | not profiled | not profiled | — | nullable |
| `push_eligible` | BOOL | Push eligible | not profiled | not profiled | — | nullable |
| `app_installed` | BOOL | App installed | not profiled | not profiled | — | nullable |
| `batch_push` | BOOL | Batch push | not profiled | not profiled | — | nullable |
| `reach_push` | BOOL | a PCID push-subscribed, push eligible and batch_push (app use in 90 days not required; see crm_days_since_app_use) | not profiled | not profiled | — | nullable |
| `reach_channels` | STRING | both, email_only, push_only or none (from reach_email, reach_push) | not profiled | not profiled | — | nullable |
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
| `eng_covered_days` | INT64 | days of the look-back present in campaign_crm_eng_day_v1 (copy gaps lower it) | not profiled | not profiled | — | nullable |
| `eml_send_msgs_90` | INT64 | past dose: email messages sent (distinct day x message_id) | not profiled | not profiled | — | nullable |
| `push_send_msgs_90` | INT64 | Push send messages 90 | not profiled | not profiled | — | nullable |
| `eml_opens_90` | INT64 | Email opens 90 | not profiled | not profiled | — | nullable |
| `eml_clicks_90` | INT64 | Email clicks 90 | not profiled | not profiled | — | nullable |
| `eml_open_days_90` | INT64 | Email open days 90 | not profiled | not profiled | — | nullable |
| `eml_click_days_90` | INT64 | Email click days 90 | not profiled | not profiled | — | nullable |
| `push_opens_90` | INT64 | Push opens 90 | not profiled | not profiled | — | nullable |
| `push_clicks_90` | INT64 | Push clicks 90 | not profiled | not profiled | — | nullable |
| `push_open_days_90` | INT64 | Push open days 90 | not profiled | not profiled | — | nullable |
| `days_since_eml_open` | INT64 | Days since email open | not profiled | not profiled | — | nullable |
| `days_since_eml_click` | INT64 | Days since email click | not profiled | not profiled | — | nullable |
| `days_since_push_open` | INT64 | Days since push open | not profiled | not profiled | — | nullable |
| `eml_resp_days_90` | INT64 | our engagement score: days with a CRM-credited email visit or order (campaign_response_v1) | not profiled | not profiled | — | nullable |
| `push_resp_days_90` | INT64 | This is the number of days with a response to push notifications during the 90 days before the campaign matching window. | not profiled | not profiled | — | nullable |
| `eml_order_days_90` | INT64 | Email order days 90 | not profiled | not profiled | — | nullable |
| `push_order_days_90` | INT64 | Push order days 90 | not profiled | not profiled | — | nullable |
| `days_since_eml_resp` | INT64 | This is the number of days since the customer’s most recent email response before the matching window. | not profiled | not profiled | — | nullable |
| `days_since_push_resp` | INT64 | This is the number of days since the customer’s most recent push notification response before the matching window. | not profiled | not profiled | — | nullable |
| `orders_90` | INT64 | Orders 90 | not profiled | not profiled | — | nullable |
| `online_orders_90` | INT64 | Online orders 90 | not profiled | not profiled | — | nullable |
| `store_orders_90` | INT64 | Store orders 90 | not profiled | not profiled | — | nullable |
| `order_days_90` | INT64 | Order days 90 | not profiled | not profiled | — | nullable |
| `spend_90` | FLOAT64 | Spend 90 | not profiled | not profiled | — | nullable |
| `online_spend_90` | FLOAT64 | Online spend 90 | not profiled | not profiled | — | nullable |
| `store_spend_90` | FLOAT64 | Store spend 90 | not profiled | not profiled | — | nullable |
| `orders_90_capped` | FLOAT64 | orders_90 capped at the window P99 (plan v5 caps) | not profiled | not profiled | — | nullable |
| `spend_90_capped` | FLOAT64 | spend_90 capped at the window P99.5 | not profiled | not profiled | — | nullable |
| `orders_d1_28` | INT64 | The customer's order count from days 1 through 28 before the campaign matching window. | not profiled | not profiled | — | nullable |
| `orders_d29_90` | INT64 | The customer's order count from days 29 through 90 before the campaign matching window. | not profiled | not profiled | — | nullable |
| `spend_d1_28` | FLOAT64 | This is customer spending from 1 through 28 days before the campaign matching window. | not profiled | not profiled | — | nullable |
| `spend_d29_90` | FLOAT64 | This is customer spending from 29 through 90 days before the campaign matching window. | not profiled | not profiled | — | nullable |
| `order_trend` | FLOAT64 | orders per day in days -28..-1 minus per day in -90..-29 (as cmp-targeting 51d) | not profiled | not profiled | — | nullable |
| `days_since_order` | INT64 | days from the last order to window_month, look-back 364 days; NULL = none | not profiled | not profiled | — | nullable |
| `orders_d91_180` | INT64 | held-out pre-period for the balance check (plan v6 P3); not a matching input | not profiled | not profiled | — | nullable |
| `spend_d91_180` | FLOAT64 | This is customer spending from 91 through 180 days before the campaign matching window. | not profiled | not profiled | — | nullable |
| `orders_d181_364` | INT64 | long anchor, days -364..-181 (review fix 5: separate from P3) | not profiled | not profiled | — | nullable |
| `spend_d181_364` | FLOAT64 | This is customer spending from 181 through 364 days before the campaign matching window. | not profiled | not profiled | — | nullable |
| `anchor_covered_days` | INT64 | days of -364..-181 inside the orders table range | not profiled | not profiled | — | nullable |
| `sbu_spend_3m` | FLOAT64 | spend in the 3 calendar months before window_month (campaign_cust_sbu_month_v1) | not profiled | not profiled | — | nullable |
| `share_food` | FLOAT64 | Share food | not profiled | not profiled | — | nullable |
| `share_consumables` | FLOAT64 | Share consumables | not profiled | not profiled | — | nullable |
| `share_hardlines` | FLOAT64 | Share hardlines | not profiled | not profiled | — | nullable |
| `share_style` | FLOAT64 | Share style | not profiled | not profiled | — | nullable |
| `share_health` | FLOAT64 | Share health | not profiled | not profiled | — | nullable |
| `share_other` | FLOAT64 | Share other | not profiled | not profiled | — | nullable |
| `online_share_3m` | FLOAT64 | Online spend divided by total spend across the tracked merchandise groups in the customer's three-month window. | not profiled | not profiled | — | nullable |
| `home_zip3` | STRING | never released | not profiled | not profiled | — | nullable |
| `home_cbsa` | STRING | never released | not profiled | not profiled | — | nullable |
| `home_settlement` | STRING | settlement of the home zip (geo dim); the address was decoded 2026-10-20 | not profiled | not profiled | — | nullable |
| `track_snap_dt` | DATE | T52 snapshot used: the last one ending before window_month | not profiled | not profiled | — | nullable |
| `track_state` | STRING | Track state | not profiled | not profiled | — | nullable |
| `persona_snap` | STRING | Persona snap | not profiled | not profiled | — | nullable |
| `c_channel_mix` | INT64 | This is the code for the customer's shopping channel mix classification. | not profiled | not profiled | — | nullable, cluster column 2 |
| `c_shopping_frequency` | INT64 | This is the code for the customer's shopping frequency classification. | not profiled | not profiled | — | nullable |
| `c_spend_tier` | INT64 | This is the code for the customer's spend tier classification. | not profiled | not profiled | — | nullable, cluster column 3 |
| `c_online_fulfilment_mode` | INT64 | This is the code for the customer's online order fulfillment mode classification. | not profiled | not profiled | — | nullable |
| `c_digital_engagement` | INT64 | This is the code for the customer's digital engagement classification. | not profiled | not profiled | — | nullable |
| `c_basket_mission` | INT64 | This is the code for the customer's basket mission classification. | not profiled | not profiled | — | nullable |
| `c_trip_style` | INT64 | This is the code for the customer's trip style classification. | not profiled | not profiled | — | nullable |
| `c_wplus_membership` | INT64 | This is the code for the customer's Walmart Plus membership classification. | not profiled | not profiled | — | nullable |
| `c_geo_settlement` | INT64 | T52 settlement code at track_snap_dt: the exact-match key | not profiled | not profiled | — | nullable, cluster column 1 |
| `t52_omni_recency_days` | INT64 | This is the number of days since the customer's most recent purchase across online and store channels. | not profiled | not profiled | — | nullable |
| `t52_orders_52w` | INT64 | This is the customer's order count during the trailing 52-week period. | not profiled | not profiled | — | nullable |
| `tenure_years` | FLOAT64 | final_customer_profile_v1 tenure (as of 2026-07-31) minus the years from window_month to then; 0 when first activity is later | not profiled | not profiled | — | nullable |
| `persona_label_asof` | DATE | 2026-07-31 for windows from 2026-08; NULL before (labels measured after the window) | not profiled | not profiled | — | nullable |
| `channel_mix` | STRING | Channel mix | not profiled | not profiled | — | nullable |
| `shopping_frequency` | STRING | Shopping frequency | not profiled | not profiled | — | nullable |
| `spend_tier` | STRING | Spend tier | not profiled | not profiled | — | nullable |
| `lifecycle_trend` | STRING | Lifecycle trend | not profiled | not profiled | — | nullable |
| `online_fulfilment_mode` | STRING | Describes the fulfillment mode associated with the customer's online orders. | not profiled | not profiled | — | nullable |
| `digital_engagement` | STRING | Digital engagement | not profiled | not profiled | — | nullable |
| `basket_mission` | STRING | Basket mission | not profiled | not profiled | — | nullable |
| `trip_style` | STRING | Trip style | not profiled | not profiled | — | nullable |
| `wplus_membership` | STRING | Walmart plus membership | not profiled | not profiled | — | nullable |
| `geo_settlement` | STRING | The settlement classification assigned to the customer's home area. | not profiled | not profiled | — | nullable |
| `ai_asof` | DATE | score date used (campaign_tgt_win_map_v1); NULL = none before the window | not profiled | not profiled | — | nullable |
| `ai_top_pred` | FLOAT64 | This gives the top prediction value used in the matching features for the customer and window month. | not profiled | not profiled | — | nullable |
| `ai_mean_pred` | FLOAT64 | This gives the mean prediction value used in the matching features for the customer and window month. | not profiled | not profiled | — | nullable |
| `ai_purchase_prob` | FLOAT64 | This gives the purchase probability used in the matching features for the customer and window month. | not profiled | not profiled | — | nullable |
| `ai_order_size` | FLOAT64 | Ai order size | not profiled | not profiled | — | nullable |
| `ai_n_cand` | INT64 | This counts the candidates considered for matching for the customer and window month. | not profiled | not profiled | — | nullable |
| `ai_min_sends` | INT64 | Ai min sends | not profiled | not profiled | — | nullable |
| `ai_max_sends` | INT64 | Ai max sends | not profiled | not profiled | — | nullable |
| `ai_n_sched` | INT64 | messages CRM scheduled from this score: description and overlap only, not a matching input | not profiled | not profiled | — | nullable |
| `cas_asof` | DATE | This is the date through which the customer's matching features were calculated before the window. | not profiled | not profiled | — | nullable |
| `cas_email_pref` | INT64 | The recorded email preference value for the customer before the campaign matching window. | not profiled | not profiled | — | nullable |
| `cas_push_pref` | INT64 | The recorded push notification preference value for the customer before the campaign matching window. | not profiled | not profiled | — | nullable |
| `cas_crm_email_tier` | STRING | This is the customer's CRM tier for email before the matching window. | not profiled | not profiled | — | nullable |
| `cas_crm_push_tier` | STRING | This is the customer's CRM tier for push notifications before the matching window. | not profiled | not profiled | — | nullable |
| `cas_crm_tier` | STRING | This is the customer's overall CRM tier before the matching window. | not profiled | not profiled | — | nullable |
| `cas_days_since_email_open` | INT64 | The number of days since the customer last opened an email before the campaign matching window. | not profiled | not profiled | — | nullable |
| `cas_days_since_email_click` | INT64 | The number of days since the customer last clicked an email before the campaign matching window. | not profiled | not profiled | — | nullable |
| `cas_days_since_app_use` | INT64 | This is the number of days since the customer last used the app, measured before the matching window. | not profiled | not profiled | — | nullable |
| `cas_app_engage_score` | FLOAT64 | This is a score of the customer's engagement with the app before the matching window. | not profiled | not profiled | — | nullable |
| `built_at` | TIMESTAMP | Built at | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `window_month` | 2026-11-01 | 2026-10-23 | 2026-09-22 |
| `window_end` | 2026-11-01 | 2026-10-23 | 2026-09-22 |
| `cust_uniq_id` | 1 | 3 | 0 |
| `elig_load_dt` | 2026-11-01 | 2026-10-23 | 2026-09-22 |
| `elig_age_days` | 1 | 3 | 0 |
| `in_elig_load` | true | false | false |
| `n_pcid_load` | 1 | 3 | 0 |
| `email_optin` | true | false | false |
| `email_eligible` | true | false | false |
| `email_suppressed` | true | false | false |
| `batch_email` | true | false | false |
| `reach_email` | true | false | false |
| `push_subscribed` | true | false | false |
| `push_eligible` | true | false | false |
| `app_installed` | true | false | false |
| `batch_push` | true | false | false |
| `reach_push` | true | false | false |
| `reach_channels` | syn_reach_channe_1 | syn_reach_channe_2 | syn_reach_channe_3 |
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
| `eng_covered_days` | 1 | 3 | 0 |
| `eml_send_msgs_90` | 1 | 3 | 0 |
| `push_send_msgs_90` | 1 | 3 | 0 |
| `eml_opens_90` | 1 | 3 | 0 |
| `eml_clicks_90` | 1 | 3 | 0 |
| `eml_open_days_90` | 1 | 3 | 0 |
| `eml_click_days_90` | 1 | 3 | 0 |
| `push_opens_90` | 1 | 3 | 0 |
| `push_clicks_90` | 1 | 3 | 0 |
| `push_open_days_90` | 1 | 3 | 0 |
| `days_since_eml_open` | 1 | 3 | 0 |
| `days_since_eml_click` | 1 | 3 | 0 |
| `days_since_push_open` | 1 | 3 | 0 |
| `eml_resp_days_90` | 1 | 3 | 0 |
| `push_resp_days_90` | 1 | 3 | 0 |
| `eml_order_days_90` | 1 | 3 | 0 |
| `push_order_days_90` | 1 | 3 | 0 |
| `days_since_eml_resp` | 1 | 3 | 0 |
| `days_since_push_resp` | 1 | 3 | 0 |
| `orders_90` | 1 | 3 | 0 |
| `online_orders_90` | 1 | 3 | 0 |
| `store_orders_90` | 1 | 3 | 0 |
| `order_days_90` | 1 | 3 | 0 |
| `spend_90` | 12.48 | 3.97 | 0.0 |
| `online_spend_90` | 12.48 | 3.97 | 0.0 |
| `store_spend_90` | 12.48 | 3.97 | 0.0 |
| `orders_90_capped` | 12.48 | 3.97 | 0.0 |
| `spend_90_capped` | 12.48 | 3.97 | 0.0 |
| `orders_d1_28` | 1 | 3 | 0 |
| `orders_d29_90` | 1 | 3 | 0 |
| `spend_d1_28` | 12.48 | 3.97 | 0.0 |
| `spend_d29_90` | 12.48 | 3.97 | 0.0 |
| `order_trend` | 12.48 | 3.97 | 0.0 |
| `days_since_order` | 1 | 3 | 0 |
| `orders_d91_180` | 1 | 3 | 0 |
| `spend_d91_180` | 12.48 | 3.97 | 0.0 |
| `orders_d181_364` | 1 | 3 | 0 |
| `spend_d181_364` | 12.48 | 3.97 | 0.0 |
| `anchor_covered_days` | 1 | 3 | 0 |
| `sbu_spend_3m` | 12.48 | 3.97 | 0.0 |
| `share_food` | 12.48 | 3.97 | 0.0 |
| `share_consumables` | 12.48 | 3.97 | 0.0 |
| `share_hardlines` | 12.48 | 3.97 | 0.0 |
| `share_style` | 12.48 | 3.97 | 0.0 |
| `share_health` | 12.48 | 3.97 | 0.0 |
| `share_other` | 12.48 | 3.97 | 0.0 |
| `online_share_3m` | 12.48 | 3.97 | 0.0 |
| `home_zip3` | syn_home_zip3_1 | syn_home_zip3_2 | syn_home_zip3_3 |
| `home_cbsa` | syn_home_cbsa_1 | syn_home_cbsa_2 | syn_home_cbsa_3 |
| `home_settlement` | syn_home_settlem_1 | syn_home_settlem_2 | syn_home_settlem_3 |
| `track_snap_dt` | 2026-11-01 | 2026-10-23 | 2026-09-22 |
| `track_state` | syn_track_state_1 | syn_track_state_2 | syn_track_state_3 |
| `persona_snap` | syn_persona_snap_1 | syn_persona_snap_2 | syn_persona_snap_3 |
| `c_channel_mix` | 1 | 3 | 0 |
| `c_shopping_frequency` | 1 | 3 | 0 |
| `c_spend_tier` | 1 | 3 | 0 |
| `c_online_fulfilment_mode` | 1 | 3 | 0 |
| `c_digital_engagement` | 1 | 3 | 0 |
| `c_basket_mission` | 1 | 3 | 0 |
| `c_trip_style` | 1 | 3 | 0 |
| `c_wplus_membership` | 1 | 3 | 0 |
| `c_geo_settlement` | 1 | 3 | 0 |
| `t52_omni_recency_days` | 1 | 3 | 0 |
| `t52_orders_52w` | 1 | 3 | 0 |
| `tenure_years` | 12.48 | 3.97 | 0.0 |
| `persona_label_asof` | 2026-11-01 | 2026-10-23 | 2026-09-22 |
| `channel_mix` | syn_channel_mix_1 | syn_channel_mix_2 | syn_channel_mix_3 |
| `shopping_frequency` | syn_shopping_fre_1 | syn_shopping_fre_2 | syn_shopping_fre_3 |
| `spend_tier` | syn_spend_tier_1 | syn_spend_tier_2 | syn_spend_tier_3 |
| `lifecycle_trend` | syn_lifecycle_tr_1 | syn_lifecycle_tr_2 | syn_lifecycle_tr_3 |
| `online_fulfilment_mode` | syn_online_fulfi_1 | syn_online_fulfi_2 | syn_online_fulfi_3 |
| `digital_engagement` | syn_digital_enga_1 | syn_digital_enga_2 | syn_digital_enga_3 |
| `basket_mission` | syn_basket_missi_1 | syn_basket_missi_2 | syn_basket_missi_3 |
| `trip_style` | syn_trip_style_1 | syn_trip_style_2 | syn_trip_style_3 |
| `wplus_membership` | syn_wplus_member_1 | syn_wplus_member_2 | syn_wplus_member_3 |
| `geo_settlement` | syn_geo_settleme_1 | syn_geo_settleme_2 | syn_geo_settleme_3 |
| `ai_asof` | 2026-11-01 | 2026-10-23 | 2026-09-22 |
| `ai_top_pred` | 12.48 | 3.97 | 0.0 |
| `ai_mean_pred` | 12.48 | 3.97 | 0.0 |
| `ai_purchase_prob` | 12.48 | 3.97 | 0.0 |
| `ai_order_size` | 12.48 | 3.97 | 0.0 |
| `ai_n_cand` | 1 | 3 | 0 |
| `ai_min_sends` | 1 | 3 | 0 |
| `ai_max_sends` | 1 | 3 | 0 |
| `ai_n_sched` | 1 | 3 | 0 |
| `cas_asof` | 2026-11-01 | 2026-10-23 | 2026-09-22 |
| `cas_email_pref` | 1 | 3 | 0 |
| `cas_push_pref` | 1 | 3 | 0 |
| `cas_crm_email_tier` | syn_cas_crm_emai_1 | syn_cas_crm_emai_2 | syn_cas_crm_emai_3 |
| `cas_crm_push_tier` | syn_cas_crm_push_1 | syn_cas_crm_push_2 | syn_cas_crm_push_3 |
| `cas_crm_tier` | syn_cas_crm_tier_1 | syn_cas_crm_tier_2 | syn_cas_crm_tier_3 |
| `cas_days_since_email_open` | 1 | 3 | 0 |
| `cas_days_since_email_click` | 1 | 3 | 0 |
| `cas_days_since_app_use` | 1 | 3 | 0 |
| `cas_app_engage_score` | 12.48 | 3.97 | 0.0 |
| `built_at` | 2026-11-01 10:10:00 | 2026-10-23 10:11:00 | 2026-09-22 10:12:00 |

## Evidence

- TABLES: `773b42e7-d16d-4516-8f60-ab1ab2ac089d` (dataset metadata query).
- COLUMNS: `6803b089-5f44-4930-9fc0-9d16f6553e18` (dataset metadata query).
- COLUMN_FIELD_PATHS: `5c8cb28c-f1fd-4a5f-a393-5cb5db1cf073` (dataset metadata query).
- TABLE_OPTIONS: `2ead557b-3918-4f32-8cf4-59276b76599e` (dataset metadata query).
- PARTITIONS: `1fbce3ed-5d49-49c9-be88-5331e9283eb5` (dataset metadata query).
- VIEWS: `73ef7705-e502-461b-858d-0e2dd8c2d81a` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
