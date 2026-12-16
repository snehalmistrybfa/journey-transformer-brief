# wmt-rev-cdi-prod.campaign_features_level_2.campaign_response_history_v2

- **Logical names:** `campaign_response_history@2`, `features.level_2.campaign_response_history@2`
- **Layer/status:** features.level_2 / migrated_copy_only; BigQuery: **CLONE**.
- **What a row means:** The assembled response history: one row per customer with the columns of the four pieces side by side, an email state, a smoothed 90-day email click rate and a click trend.
- **Declared grain:** customer_id. This is not a uniqueness test.
- **Partition / cluster:** — / customer_bucket, customer_id.
- **Coverage:** 2026-08-31 to 2026-08-31, one date only (distinct values of `as_of`). Gaps: not applicable (one date).
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 7,183,672 rows, 1.3 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/features/level_2/campaign_response_history_v2/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2026-08-31 (column `as_of`) |
| Last date | 2026-08-31 |
| Cadence | one date only (distinct values of `as_of`) |
| Gaps | not applicable (one date) |
| Size of the date range | 1 distinct dates; about 2,053,600 rows in buckets 0-9; NULL dates in 0 rows |
| Other date columns | none |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | aggregate query job d47282b9-18ce-4994-919f-c994aab1c916, buckets 0-9 only |

## Lineage

BigQuery description: "F.camp_resp.v2: response history per customer (counts in windows, fading counts, days since, credited response by purpose, per-send flags to 2026-05-15, marketer band, smoothed rates), as_of 2026-08-31, build_resp_v2_p5_assemble.sql"

- Upstream: [wmt-rev-cdi-prod.persona_labeling_scratch.cce_camp_resp_v2](cce_camp_resp_v2.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 2 |
| `customer_bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable, cluster column 1 |
| `email_send_count_last_7d` | INT64 | This is the number of email messages sent to the customer during the previous 7 days. | not profiled | not profiled | — | nullable |
| `email_send_count_last_30d` | INT64 | This is the number of email messages sent to the customer during the previous 30 days. | not profiled | not profiled | — | nullable |
| `email_send_count_last_90d` | INT64 | This is the number of email messages sent to the customer during the previous 90 days. | not profiled | not profiled | — | nullable |
| `email_send_count_last_180d` | INT64 | This is the number of email messages sent to the customer during the previous 180 days. | not profiled | not profiled | — | nullable |
| `email_send_count_last_365d` | INT64 | This is the number of email messages sent to the customer during the previous 365 days. | not profiled | not profiled | — | nullable |
| `email_send_count_fade_14d` | FLOAT64 | This is an exponentially fading count of email messages sent to the customer, using a 14-day fade. | not profiled | not profiled | — | nullable |
| `email_send_count_fade_60d` | FLOAT64 | This is an exponentially fading count of email messages sent to the customer, using a 60-day fade. | not profiled | not profiled | — | nullable |
| `overall_email_open_count_last_7d` | INT64 | This is the number of emails the customer opened during the last 7 days. | not profiled | not profiled | — | nullable |
| `overall_email_open_count_last_30d` | INT64 | This is the number of emails the customer opened during the last 30 days. | not profiled | not profiled | — | nullable |
| `overall_email_open_count_last_90d` | INT64 | This is the number of emails the customer opened during the last 90 days. | not profiled | not profiled | — | nullable |
| `overall_email_open_count_last_180d` | INT64 | This is the number of emails the customer opened during the last 180 days. | not profiled | not profiled | — | nullable |
| `overall_email_open_count_last_365d` | INT64 | This is the number of emails the customer opened during the last 365 days. | not profiled | not profiled | — | nullable |
| `overall_email_open_fading_count_14d` | FLOAT64 | This is the exponentially fading count of the customer's email opens, using a 14-day fade. | not profiled | not profiled | — | nullable |
| `overall_email_open_fading_count_60d` | FLOAT64 | This is the exponentially fading count of the customer's email opens, using a 60-day fade. | not profiled | not profiled | — | nullable |
| `overall_email_click_count_last_7d` | INT64 | This is the number of email clicks for the customer during the last 7 days. | not profiled | not profiled | — | nullable |
| `overall_email_click_count_last_30d` | INT64 | Counts the customer's email clicks over the last 30 days. | not profiled | not profiled | — | nullable |
| `overall_email_click_count_last_90d` | INT64 | This is the number of email clicks for the customer during the last 90 days. | not profiled | not profiled | — | nullable |
| `overall_email_click_count_last_180d` | INT64 | Counts the customer's email clicks over the last 180 days. | not profiled | not profiled | — | nullable |
| `overall_email_click_count_last_365d` | INT64 | Counts the customer's email clicks over the last 365 days. | not profiled | not profiled | — | nullable |
| `overall_email_click_fading_count_14d` | FLOAT64 | This is the exponentially fading count of the customer's email clicks, using a 14-day fade. | not profiled | not profiled | — | nullable |
| `overall_email_click_fading_count_60d` | FLOAT64 | This is the exponentially fading count of the customer's email clicks, using a 60-day fade. | not profiled | not profiled | — | nullable |
| `days_since_last_email_send` | INT64 | This is the number of days since an email was last sent to the customer. | not profiled | not profiled | — | nullable |
| `days_since_last_email_click` | INT64 | This is the number of days since the customer last clicked an email. | not profiled | not profiled | — | nullable |
| `days_since_last_email_open` | INT64 | This is the number of days since the customer last opened an email. | not profiled | not profiled | — | nullable |
| `overall_email_send_days_count_last_90d` | INT64 | This is the number of distinct days on which the customer was sent email during the last 90 days. | not profiled | not profiled | — | nullable |
| `credited_email_order_count_last_30d` | INT64 | This is the count of the customer's orders credited to email over the last 30 days. | not profiled | not profiled | — | nullable |
| `credited_email_sales_amount_last_30d` | FLOAT64 | This is the customer's sales amount credited to email over the last 30 days. | not profiled | not profiled | — | nullable |
| `credited_email_visit_count_last_30d` | INT64 | This is the count of the customer's visits credited to email over the last 30 days. | not profiled | not profiled | — | nullable |
| `credited_email_order_count_last_90d` | INT64 | This is the count of the customer's orders credited to email over the last 90 days. | not profiled | not profiled | — | nullable |
| `credited_email_sales_amount_last_90d` | FLOAT64 | This is the customer's sales amount credited to email over the last 90 days. | not profiled | not profiled | — | nullable |
| `credited_email_visit_count_last_90d` | INT64 | This is the count of the customer's visits credited to email over the last 90 days. | not profiled | not profiled | — | nullable |
| `credited_email_order_count_last_365d` | INT64 | This is the count of the customer's orders credited to email over the last 365 days. | not profiled | not profiled | — | nullable |
| `credited_email_sales_amount_last_365d` | FLOAT64 | This is the customer's sales amount credited to email over the last 365 days. | not profiled | not profiled | — | nullable |
| `credited_email_visit_count_last_365d` | INT64 | This is the count of the customer's visits credited to email over the last 365 days. | not profiled | not profiled | — | nullable |
| `credited_email_order_count_fading_14d` | FLOAT64 | This is the customer's exponentially fading count of orders credited to email, using a 14-day fade. | not profiled | not profiled | — | nullable |
| `credited_email_order_count_fading_60d` | FLOAT64 | This is the customer's exponentially fading count of orders credited to email, using a 60-day fade. | not profiled | not profiled | — | nullable |
| `credited_email_days_since_order` | INT64 | For the customer, this is the number of days since their most recent order credited to email. | not profiled | not profiled | — | nullable |
| `credited_response_push_orders_count_last_30d` | INT64 | The number of orders credited to push notifications for the customer in the last 30 days. | not profiled | not profiled | — | nullable |
| `credited_response_push_sales_amount_last_30d` | FLOAT64 | The sales amount from orders credited to push notifications for the customer in the last 30 days. | not profiled | not profiled | — | nullable |
| `credited_response_push_visits_count_last_30d` | INT64 | The number of visits credited to push notifications for the customer in the last 30 days. | not profiled | not profiled | — | nullable |
| `credited_response_push_orders_count_last_90d` | INT64 | The number of orders credited to push notifications for the customer in the last 90 days. | not profiled | not profiled | — | nullable |
| `credited_response_push_sales_amount_last_90d` | FLOAT64 | The sales amount from orders credited to push notifications for the customer in the last 90 days. | not profiled | not profiled | — | nullable |
| `credited_response_push_visits_count_last_90d` | INT64 | The number of visits credited to push notifications for the customer in the last 90 days. | not profiled | not profiled | — | nullable |
| `credited_response_push_orders_count_last_365d` | INT64 | The number of orders credited to push notifications for the customer in the last 365 days. | not profiled | not profiled | — | nullable |
| `credited_response_push_sales_amount_last_365d` | FLOAT64 | The sales amount from orders credited to push notifications for the customer in the last 365 days. | not profiled | not profiled | — | nullable |
| `credited_response_push_visits_count_last_365d` | INT64 | The number of visits credited to push notifications for the customer in the last 365 days. | not profiled | not profiled | — | nullable |
| `credited_response_push_orders_fading_count_14d` | FLOAT64 | The exponentially fading count of orders credited to push notifications for the customer, using a 14-day fade. | not profiled | not profiled | — | nullable |
| `credited_response_push_orders_fading_count_60d` | FLOAT64 | The exponentially fading count of orders credited to push notifications for the customer, using a 60-day fade. | not profiled | not profiled | — | nullable |
| `credited_response_push_days_since_order` | INT64 | The number of days since the customer's most recent order credited to a push notification. | not profiled | not profiled | — | nullable |
| `value_deals_credited_order_count_last_30d` | INT64 | This is the number of orders credited to value-deals campaigns for the customer over the last 30 days. | not profiled | not profiled | — | nullable |
| `value_deals_credited_order_count_last_90d` | INT64 | This is the number of orders credited to value-deals campaigns for the customer over the last 90 days. | not profiled | not profiled | — | nullable |
| `value_deals_credited_order_count_last_365d` | INT64 | This is the number of orders credited to value-deals campaigns for the customer over the last 365 days. | not profiled | not profiled | — | nullable |
| `value_deals_credited_sales_amount_last_365d` | FLOAT64 | This is the sales amount credited to value-deals campaigns for the customer over the last 365 days. | not profiled | not profiled | — | nullable |
| `days_since_last_value_deals_credited_order` | INT64 | This is the number of days since the customer's most recent order credited to value-deals campaigns. | not profiled | not profiled | — | nullable |
| `seasonal_event_credited_order_count_last_30d` | INT64 | This is the number of orders credited to seasonal-event campaigns for the customer over the last 30 days. | not profiled | not profiled | — | nullable |
| `seasonal_event_credited_order_count_last_90d` | INT64 | This is the number of orders credited to seasonal-event campaigns for the customer over the last 90 days. | not profiled | not profiled | — | nullable |
| `seasonal_event_credited_order_count_last_365d` | INT64 | This is the number of orders credited to seasonal-event campaigns for the customer over the last 365 days. | not profiled | not profiled | — | nullable |
| `seasonal_event_credited_sales_amount_last_365d` | FLOAT64 | This is the sales amount credited to seasonal-event campaigns for the customer over the last 365 days. | not profiled | not profiled | — | nullable |
| `credited_response_seasonal_event_days_since_order` | INT64 | The number of days since the customer's most recent order credited to a seasonal event campaign. | not profiled | not profiled | — | nullable |
| `credited_category_story_order_count_last_30d` | INT64 | This is the count of the customer's orders credited to category story campaigns over the last 30 days. | not profiled | not profiled | — | nullable |
| `credited_category_story_order_count_last_90d` | INT64 | This is the count of the customer's orders credited to category story campaigns over the last 90 days. | not profiled | not profiled | — | nullable |
| `credited_category_story_order_count_last_365d` | INT64 | This is the count of the customer's orders credited to category story campaigns over the last 365 days. | not profiled | not profiled | — | nullable |
| `credited_category_story_sales_amount_last_365d` | FLOAT64 | This is the customer's sales amount credited to category story campaigns over the last 365 days. | not profiled | not profiled | — | nullable |
| `credited_category_story_days_since_order` | INT64 | For the customer, this is the number of days since their most recent order credited to a category story campaign. | not profiled | not profiled | — | nullable |
| `credited_response_membership_walmart_plus_orders_count_last_30d` | INT64 | The number of orders per customer credited to Walmart Plus membership campaigns in the last 30 days. | not profiled | not profiled | — | nullable |
| `credited_response_membership_walmart_plus_orders_count_last_90d` | INT64 | The number of orders per customer credited to Walmart Plus membership campaigns in the last 90 days. | not profiled | not profiled | — | nullable |
| `credited_response_membership_walmart_plus_orders_count_last_365d` | INT64 | The number of orders per customer credited to Walmart Plus membership campaigns in the last 365 days. | not profiled | not profiled | — | nullable |
| `credited_response_membership_walmart_plus_sales_amount_last_365d` | FLOAT64 | The sales amount per customer credited to Walmart Plus membership campaigns in the last 365 days. | not profiled | not profiled | — | nullable |
| `credited_response_membership_walmart_plus_days_since_order` | INT64 | The number of days since the customer's most recent order credited to Walmart Plus membership campaigns. | not profiled | not profiled | — | nullable |
| `credited_response_marketplace_orders_count_last_30d` | INT64 | The number of orders per customer credited to marketplace campaigns in the last 30 days. | not profiled | not profiled | — | nullable |
| `credited_response_marketplace_orders_count_last_90d` | INT64 | The number of orders per customer credited to marketplace campaigns in the last 90 days. | not profiled | not profiled | — | nullable |
| `credited_response_marketplace_orders_count_last_365d` | INT64 | The number of orders per customer credited to marketplace campaigns in the last 365 days. | not profiled | not profiled | — | nullable |
| `credited_response_marketplace_sales_amount_last_365d` | FLOAT64 | The sales amount per customer credited to marketplace campaigns in the last 365 days. | not profiled | not profiled | — | nullable |
| `credited_response_marketplace_days_since_order` | INT64 | The number of days since the customer's most recent order credited to marketplace campaigns. | not profiled | not profiled | — | nullable |
| `credited_browse_cart_recovery_order_count_last_30d` | INT64 | The number of orders credited to browse-and-cart recovery responses for the customer over the last 30 days. | not profiled | not profiled | — | nullable |
| `credited_browse_cart_recovery_order_count_last_90d` | INT64 | The number of orders credited to browse-and-cart recovery responses for the customer over the last 90 days. | not profiled | not profiled | — | nullable |
| `credited_browse_cart_recovery_order_count_last_365d` | INT64 | The number of orders credited to browse-and-cart recovery responses for the customer over the last 365 days. | not profiled | not profiled | — | nullable |
| `credited_browse_cart_recovery_sales_amount_last_365d` | FLOAT64 | The sales amount credited to browse-and-cart recovery responses for the customer over the last 365 days. | not profiled | not profiled | — | nullable |
| `credited_browse_cart_recovery_days_since_order` | INT64 | The number of days since the customer's order associated with credited browse-and-cart recovery responses. | not profiled | not profiled | — | nullable |
| `credited_response_post_purchase_replenishment_orders_count_last_30d` | INT64 | The number of orders credited to post-purchase replenishment campaigns for the customer in the last 30 days. | not profiled | not profiled | — | nullable |
| `credited_response_post_purchase_replenishment_orders_count_last_90d` | INT64 | The number of orders credited to post-purchase replenishment campaigns for the customer in the last 90 days. | not profiled | not profiled | — | nullable |
| `credited_response_post_purchase_replenishment_orders_count_last_365d` | INT64 | The number of orders credited to post-purchase replenishment campaigns for the customer in the last 365 days. | not profiled | not profiled | — | nullable |
| `credited_response_post_purchase_replenishment_sales_amount_last_365d` | FLOAT64 | The sales amount from orders credited to post-purchase replenishment campaigns for the customer in the last 365 days. | not profiled | not profiled | — | nullable |
| `credited_response_post_purchase_replenishment_days_since_order` | INT64 | The number of days since the customer's most recent order credited to a post-purchase replenishment campaign. | not profiled | not profiled | — | nullable |
| `credited_response_onboarding_welcome_orders_count_last_30d` | INT64 | The number of orders per customer credited to onboarding welcome campaigns in the last 30 days. | not profiled | not profiled | — | nullable |
| `credited_response_onboarding_welcome_orders_count_last_90d` | INT64 | The number of orders per customer credited to onboarding welcome campaigns in the last 90 days. | not profiled | not profiled | — | nullable |
| `credited_response_onboarding_welcome_orders_count_last_365d` | INT64 | The number of orders per customer credited to onboarding welcome campaigns in the last 365 days. | not profiled | not profiled | — | nullable |
| `credited_response_onboarding_welcome_sales_amount_last_365d` | FLOAT64 | The sales amount per customer credited to onboarding welcome campaigns in the last 365 days. | not profiled | not profiled | — | nullable |
| `credited_response_onboarding_welcome_days_since_order` | INT64 | The number of days since the customer's most recent order credited to onboarding welcome campaigns. | not profiled | not profiled | — | nullable |
| `credited_life_stage_order_count_last_30d` | INT64 | This is the count of the customer's orders credited to life stage campaigns over the last 30 days. | not profiled | not profiled | — | nullable |
| `credited_response_life_stage_orders_count_last_90d` | INT64 | The number of orders per customer credited to life-stage campaigns in the last 90 days. | not profiled | not profiled | — | nullable |
| `credited_response_life_stage_orders_count_last_365d` | INT64 | The number of orders per customer credited to life-stage campaigns in the last 365 days. | not profiled | not profiled | — | nullable |
| `credited_life_stage_sales_amount_last_365d` | FLOAT64 | This is the customer's sales amount credited to life stage campaigns over the last 365 days. | not profiled | not profiled | — | nullable |
| `credited_life_stage_days_since_order` | INT64 | For the customer, this is the number of days since their most recent order credited to a life stage campaign. | not profiled | not profiled | — | nullable |
| `credited_response_other_orders_count_last_30d` | INT64 | The number of orders per customer credited to campaigns in the other-purpose group in the last 30 days. | not profiled | not profiled | — | nullable |
| `credited_response_other_orders_count_last_90d` | INT64 | The number of orders credited to campaigns with other purposes for the customer in the last 90 days. | not profiled | not profiled | — | nullable |
| `credited_response_other_orders_count_last_365d` | INT64 | The number of orders credited to campaigns with other purposes for the customer in the last 365 days. | not profiled | not profiled | — | nullable |
| `credited_response_other_sales_amount_last_365d` | FLOAT64 | The sales amount per customer credited to campaigns in the other-purpose group in the last 365 days. | not profiled | not profiled | — | nullable |
| `credited_response_other_days_since_order` | INT64 | The number of days since the customer's most recent order credited to campaigns in the other-purpose group. | not profiled | not profiled | — | nullable |
| `customer_email_send_count_per_month` | INT64 | The customer's email campaign sends per month. | not profiled | not profiled | — | nullable |
| `customer_email_delivery_count` | INT64 | The number of email messages delivered to the customer across the available campaign history. | not profiled | not profiled | — | nullable |
| `customer_email_open_count` | INT64 | The number of email messages the customer opened across the available campaign history. | not profiled | not profiled | — | nullable |
| `customer_email_click_count` | INT64 | The number of email campaign links the customer clicked across the available campaign history. | not profiled | not profiled | — | nullable |
| `customer_email_unsubscribe_count` | INT64 | The number of email campaign unsubscribes by the customer across the available campaign history. | not profiled | not profiled | — | nullable |
| `customer_email_bounce_count` | INT64 | The number of email messages sent to the customer that bounced across the available campaign history. | not profiled | not profiled | — | nullable |
| `customer_email_visit_count` | INT64 | The number of visits attributed to the customer's email campaign activity across the available campaign history. | not profiled | not profiled | — | nullable |
| `customer_email_conversion_count` | INT64 | The number of campaign conversions attributed to the customer after email activity across the available campaign history. | not profiled | not profiled | — | nullable |
| `customer_email_open_count_last_90d` | INT64 | The number of email messages the customer opened in the last 90 days. | not profiled | not profiled | — | nullable |
| `customer_email_click_count_last_90d` | INT64 | The number of email campaign links the customer clicked in the last 90 days. | not profiled | not profiled | — | nullable |
| `customer_email_delivery_count_last_90d` | INT64 | The number of email messages delivered to the customer in the last 90 days. | not profiled | not profiled | — | nullable |
| `has_customer_email_opens_without_clicks` | BOOL | Whether the customer opened email messages but never clicked an email campaign link. | not profiled | not profiled | — | nullable |
| `push_history_sends_per_month` | INT64 | This is the average number of push notifications sent to the customer per month in the recorded push history. | not profiled | not profiled | — | nullable |
| `customer_push_delivery_count` | INT64 | The number of push notifications delivered to the customer across the available campaign history. | not profiled | not profiled | — | nullable |
| `customer_push_open_count` | INT64 | The number of push notifications the customer opened across the available campaign history. | not profiled | not profiled | — | nullable |
| `customer_push_click_count` | INT64 | The number of push campaign links the customer clicked across the available campaign history. | not profiled | not profiled | — | nullable |
| `push_history_unsubscribe_count` | INT64 | This is the number of push notification unsubscribes recorded for the customer. | not profiled | not profiled | — | nullable |
| `customer_push_bounce_count` | INT64 | The number of push notifications sent to the customer that bounced across the available campaign history. | not profiled | not profiled | — | nullable |
| `push_history_visit_count` | INT64 | This is the number of visits attributed to the customer's recorded push notification history. | not profiled | not profiled | — | nullable |
| `customer_push_conversion_count` | INT64 | The number of campaign conversions attributed to the customer after push activity across the available campaign history. | not profiled | not profiled | — | nullable |
| `customer_push_open_count_last_90d` | INT64 | The number of push notifications the customer opened in the last 90 days. | not profiled | not profiled | — | nullable |
| `customer_push_click_count_last_90d` | INT64 | The number of push campaign links the customer clicked in the last 90 days. | not profiled | not profiled | — | nullable |
| `customer_push_delivery_count_last_90d` | INT64 | The number of push notifications delivered to the customer in the last 90 days. | not profiled | not profiled | — | nullable |
| `has_push_history_opens_without_clicks` | BOOL | This indicates whether the customer opened push notifications without clicking them in the recorded history. | not profiled | not profiled | — | nullable |
| `email_eligible` | BOOL | Email eligible | not profiled | not profiled | — | nullable |
| `email_preference_indicator` | INT64 | This records the customer's email preference or opt-in status. | not profiled | not profiled | — | nullable |
| `hard_bounce` | INT64 | Hard bounce | not profiled | not profiled | — | nullable |
| `spam_mark` | INT64 | Spam mark | not profiled | not profiled | — | nullable |
| `soft_bounce` | INT64 | Soft bounce | not profiled | not profiled | — | nullable |
| `email_engagement_type` | STRING | Email engagement type | not profiled | not profiled | — | nullable |
| `min_email_count` | INT64 | Min email count | not profiled | not profiled | — | nullable |
| `max_email_count` | INT64 | Max email count | not profiled | not profiled | — | nullable |
| `last_open_or_click_days` | INT64 | Last open or click days | not profiled | not profiled | — | nullable |
| `batch_email` | BOOL | Batch email | not profiled | not profiled | — | nullable |
| `email_state` | STRING | Email state | not profiled | not profiled | — | nullable |
| `overall_email_click_rate_smoothed_last_90d` | FLOAT64 | Measures the customer's smoothed email click rate over the last 90 days. | not profiled | not profiled | — | nullable |
| `email_click_trend` | FLOAT64 | Describes the direction of change in the customer's email clicking behavior. | not profiled | not profiled | — | nullable |
| `email_marketing_band` | INT64 | Groups the customer into a band based on their email marketing response history. | not profiled | not profiled | — | nullable |
| `as_of` | DATE | As of | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated table is not replaced.
- The old table holds customers of buckets 10-14. Buckets 10-19 are locked test samples that nobody may read. Read only buckets 0-9 or 20-39. Use `-- buckets: 0-9` with `customer_bucket BETWEEN 0 AND 9`, or `-- buckets: 20-99` with `customer_bucket BETWEEN 20 AND 39`. Leave locked buckets out of any new version.
- The old table sits in the scratch dataset and was made with a table expiry of 2027-05-31 (see the old builder). Check that the migrated copy has no expiry; project rules say none of our tables expires.
- `overall_email_click_rate_smoothed_last_90d` (old `em_click_rate_sm_90d`) is not capped at 1 (clicks can exceed sends); the narrower table `cce_camp_resp_v2_crep03` caps it at 1. That narrower table (19 columns, buckets 0-14) has no new name and no folder here.
- A mix of cuts: piece 1 and 2 reach 2026-08-31, piece 3 ends 2026-05-15, piece 4 is the 2026-08-15 load. The row is dated `as_of` 2026-08-31 as a whole.
- The email state `ordered` uses credited orders in 365 days; it is not a label and not the new label rule.
- The assembly is only as exact as its four scratch pieces; none of the four has been compared with a rebuild.
- Only one cut exists (2026-08-31), so the table cannot serve a send before 2026-09-01 and cannot show how a customer changed over time.
- Its main source is a scratch table that has no new name and no folder in the pipeline.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `customer_bucket` | 3 | 7 | 0 |
| `email_send_count_last_7d` | 1 | 3 | 0 |
| `email_send_count_last_30d` | 1 | 3 | 0 |
| `email_send_count_last_90d` | 1 | 3 | 0 |
| `email_send_count_last_180d` | 1 | 3 | 0 |
| `email_send_count_last_365d` | 1 | 3 | 0 |
| `email_send_count_fade_14d` | 12.48 | 3.97 | 0.0 |
| `email_send_count_fade_60d` | 12.48 | 3.97 | 0.0 |
| `overall_email_open_count_last_7d` | 1 | 3 | 0 |
| `overall_email_open_count_last_30d` | 1 | 3 | 0 |
| `overall_email_open_count_last_90d` | 1 | 3 | 0 |
| `overall_email_open_count_last_180d` | 1 | 3 | 0 |
| `overall_email_open_count_last_365d` | 1 | 3 | 0 |
| `overall_email_open_fading_count_14d` | 12.48 | 3.97 | 0.0 |
| `overall_email_open_fading_count_60d` | 12.48 | 3.97 | 0.0 |
| `overall_email_click_count_last_7d` | 1 | 3 | 0 |
| `overall_email_click_count_last_30d` | 1 | 3 | 0 |
| `overall_email_click_count_last_90d` | 1 | 3 | 0 |
| `overall_email_click_count_last_180d` | 1 | 3 | 0 |
| `overall_email_click_count_last_365d` | 1 | 3 | 0 |
| `overall_email_click_fading_count_14d` | 12.48 | 3.97 | 0.0 |
| `overall_email_click_fading_count_60d` | 12.48 | 3.97 | 0.0 |
| `days_since_last_email_send` | 1 | 3 | 0 |
| `days_since_last_email_click` | 1 | 3 | 0 |
| `days_since_last_email_open` | 1 | 3 | 0 |
| `overall_email_send_days_count_last_90d` | 1 | 3 | 0 |
| `credited_email_order_count_last_30d` | 1 | 3 | 0 |
| `credited_email_sales_amount_last_30d` | 12.48 | 3.97 | 0.0 |
| `credited_email_visit_count_last_30d` | 1 | 3 | 0 |
| `credited_email_order_count_last_90d` | 1 | 3 | 0 |
| `credited_email_sales_amount_last_90d` | 12.48 | 3.97 | 0.0 |
| `credited_email_visit_count_last_90d` | 1 | 3 | 0 |
| `credited_email_order_count_last_365d` | 1 | 3 | 0 |
| `credited_email_sales_amount_last_365d` | 12.48 | 3.97 | 0.0 |
| `credited_email_visit_count_last_365d` | 1 | 3 | 0 |
| `credited_email_order_count_fading_14d` | 12.48 | 3.97 | 0.0 |
| `credited_email_order_count_fading_60d` | 12.48 | 3.97 | 0.0 |
| `credited_email_days_since_order` | 1 | 3 | 0 |
| `credited_response_push_orders_count_last_30d` | 1 | 3 | 0 |
| `credited_response_push_sales_amount_last_30d` | 12.48 | 3.97 | 0.0 |
| `credited_response_push_visits_count_last_30d` | 1 | 3 | 0 |
| `credited_response_push_orders_count_last_90d` | 1 | 3 | 0 |
| `credited_response_push_sales_amount_last_90d` | 12.48 | 3.97 | 0.0 |
| `credited_response_push_visits_count_last_90d` | 1 | 3 | 0 |
| `credited_response_push_orders_count_last_365d` | 1 | 3 | 0 |
| `credited_response_push_sales_amount_last_365d` | 12.48 | 3.97 | 0.0 |
| `credited_response_push_visits_count_last_365d` | 1 | 3 | 0 |
| `credited_response_push_orders_fading_count_14d` | 12.48 | 3.97 | 0.0 |
| `credited_response_push_orders_fading_count_60d` | 12.48 | 3.97 | 0.0 |
| `credited_response_push_days_since_order` | 1 | 3 | 0 |
| `value_deals_credited_order_count_last_30d` | 1 | 3 | 0 |
| `value_deals_credited_order_count_last_90d` | 1 | 3 | 0 |
| `value_deals_credited_order_count_last_365d` | 1 | 3 | 0 |
| `value_deals_credited_sales_amount_last_365d` | 12.48 | 3.97 | 0.0 |
| `days_since_last_value_deals_credited_order` | 1 | 3 | 0 |
| `seasonal_event_credited_order_count_last_30d` | 1 | 3 | 0 |
| `seasonal_event_credited_order_count_last_90d` | 1 | 3 | 0 |
| `seasonal_event_credited_order_count_last_365d` | 1 | 3 | 0 |
| `seasonal_event_credited_sales_amount_last_365d` | 12.48 | 3.97 | 0.0 |
| `credited_response_seasonal_event_days_since_order` | 1 | 3 | 0 |
| `credited_category_story_order_count_last_30d` | 1 | 3 | 0 |
| `credited_category_story_order_count_last_90d` | 1 | 3 | 0 |
| `credited_category_story_order_count_last_365d` | 1 | 3 | 0 |
| `credited_category_story_sales_amount_last_365d` | 12.48 | 3.97 | 0.0 |
| `credited_category_story_days_since_order` | 1 | 3 | 0 |
| `credited_response_membership_walmart_plus_orders_count_last_30d` | 1 | 3 | 0 |
| `credited_response_membership_walmart_plus_orders_count_last_90d` | 1 | 3 | 0 |
| `credited_response_membership_walmart_plus_orders_count_last_365d` | 1 | 3 | 0 |
| `credited_response_membership_walmart_plus_sales_amount_last_365d` | 12.48 | 3.97 | 0.0 |
| `credited_response_membership_walmart_plus_days_since_order` | 1 | 3 | 0 |
| `credited_response_marketplace_orders_count_last_30d` | 1 | 3 | 0 |
| `credited_response_marketplace_orders_count_last_90d` | 1 | 3 | 0 |
| `credited_response_marketplace_orders_count_last_365d` | 1 | 3 | 0 |
| `credited_response_marketplace_sales_amount_last_365d` | 12.48 | 3.97 | 0.0 |
| `credited_response_marketplace_days_since_order` | 1 | 3 | 0 |
| `credited_browse_cart_recovery_order_count_last_30d` | 1 | 3 | 0 |
| `credited_browse_cart_recovery_order_count_last_90d` | 1 | 3 | 0 |
| `credited_browse_cart_recovery_order_count_last_365d` | 1 | 3 | 0 |
| `credited_browse_cart_recovery_sales_amount_last_365d` | 12.48 | 3.97 | 0.0 |
| `credited_browse_cart_recovery_days_since_order` | 1 | 3 | 0 |
| `credited_response_post_purchase_replenishment_orders_count_last_30d` | 1 | 3 | 0 |
| `credited_response_post_purchase_replenishment_orders_count_last_90d` | 1 | 3 | 0 |
| `credited_response_post_purchase_replenishment_orders_count_last_365d` | 1 | 3 | 0 |
| `credited_response_post_purchase_replenishment_sales_amount_last_365d` | 12.48 | 3.97 | 0.0 |
| `credited_response_post_purchase_replenishment_days_since_order` | 1 | 3 | 0 |
| `credited_response_onboarding_welcome_orders_count_last_30d` | 1 | 3 | 0 |
| `credited_response_onboarding_welcome_orders_count_last_90d` | 1 | 3 | 0 |
| `credited_response_onboarding_welcome_orders_count_last_365d` | 1 | 3 | 0 |
| `credited_response_onboarding_welcome_sales_amount_last_365d` | 12.48 | 3.97 | 0.0 |
| `credited_response_onboarding_welcome_days_since_order` | 1 | 3 | 0 |
| `credited_life_stage_order_count_last_30d` | 1 | 3 | 0 |
| `credited_response_life_stage_orders_count_last_90d` | 1 | 3 | 0 |
| `credited_response_life_stage_orders_count_last_365d` | 1 | 3 | 0 |
| `credited_life_stage_sales_amount_last_365d` | 12.48 | 3.97 | 0.0 |
| `credited_life_stage_days_since_order` | 1 | 3 | 0 |
| `credited_response_other_orders_count_last_30d` | 1 | 3 | 0 |
| `credited_response_other_orders_count_last_90d` | 1 | 3 | 0 |
| `credited_response_other_orders_count_last_365d` | 1 | 3 | 0 |
| `credited_response_other_sales_amount_last_365d` | 12.48 | 3.97 | 0.0 |
| `credited_response_other_days_since_order` | 1 | 3 | 0 |
| `customer_email_send_count_per_month` | 1 | 3 | 0 |
| `customer_email_delivery_count` | 1 | 3 | 0 |
| `customer_email_open_count` | 1 | 3 | 0 |
| `customer_email_click_count` | 1 | 3 | 0 |
| `customer_email_unsubscribe_count` | 1 | 3 | 0 |
| `customer_email_bounce_count` | 1 | 3 | 0 |
| `customer_email_visit_count` | 1 | 3 | 0 |
| `customer_email_conversion_count` | 1 | 3 | 0 |
| `customer_email_open_count_last_90d` | 1 | 3 | 0 |
| `customer_email_click_count_last_90d` | 1 | 3 | 0 |
| `customer_email_delivery_count_last_90d` | 1 | 3 | 0 |
| `has_customer_email_opens_without_clicks` | true | false | false |
| `push_history_sends_per_month` | 1 | 3 | 0 |
| `customer_push_delivery_count` | 1 | 3 | 0 |
| `customer_push_open_count` | 1 | 3 | 0 |
| `customer_push_click_count` | 1 | 3 | 0 |
| `push_history_unsubscribe_count` | 1 | 3 | 0 |
| `customer_push_bounce_count` | 1 | 3 | 0 |
| `push_history_visit_count` | 1 | 3 | 0 |
| `customer_push_conversion_count` | 1 | 3 | 0 |
| `customer_push_open_count_last_90d` | 1 | 3 | 0 |
| `customer_push_click_count_last_90d` | 1 | 3 | 0 |
| `customer_push_delivery_count_last_90d` | 1 | 3 | 0 |
| `has_push_history_opens_without_clicks` | true | false | false |
| `email_eligible` | true | false | false |
| `email_preference_indicator` | 1 | 3 | 0 |
| `hard_bounce` | 1 | 3 | 0 |
| `spam_mark` | 1 | 3 | 0 |
| `soft_bounce` | 1 | 3 | 0 |
| `email_engagement_type` | syn_email_engage_1 | syn_email_engage_2 | syn_email_engage_3 |
| `min_email_count` | 1 | 3 | 0 |
| `max_email_count` | 1 | 3 | 0 |
| `last_open_or_click_days` | 1 | 3 | 0 |
| `batch_email` | true | false | false |
| `email_state` | syn_email_state_1 | syn_email_state_2 | syn_email_state_3 |
| `overall_email_click_rate_smoothed_last_90d` | 12.48 | 3.97 | 0.0 |
| `email_click_trend` | 12.48 | 3.97 | 0.0 |
| `email_marketing_band` | 1 | 3 | 0 |
| `as_of` | 2026-08-31 | 2026-08-31 | 2026-08-31 |

## Evidence

- TABLES: `f25fdd9c-3b3e-4055-b627-64772fd82835` (dataset metadata query).
- COLUMNS: `b8ce7dd1-4de6-418b-ba8f-eaafc96ba518` (dataset metadata query).
- COLUMN_FIELD_PATHS: `282a95a4-7d4f-4a9c-bbc8-2c763a21b491` (dataset metadata query).
- TABLE_OPTIONS: `851501d4-2bb7-4a37-9b83-bfa45ce54045` (dataset metadata query).
- PARTITIONS: `cf7ff785-fdee-4fba-b2f2-4a8003399f3c` (dataset metadata query).
- VIEWS: `50bc1010-bb2f-4cb5-b58f-12dace6e5651` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
