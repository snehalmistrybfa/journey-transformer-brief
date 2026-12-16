# wmt-rev-cdi-prod.persona_labeling_scratch.cce_camp_resp_v2

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2026-08-31 to 2026-08-31, one date only (distinct values of `as_of`). Gaps: not applicable (one date).
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 7,183,672 rows, 1.3 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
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
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-12-10 |
| Last changed in BigQuery | 2026-12-12 |
| Evidence | aggregate query job 84a2fe22-bc3c-495f-8689-243b86b41581, buckets 0-9 only |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_features_level_2.campaign_response_history_v2](campaign_response_history_v2.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `cust_uniq_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 2 |
| `bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable, cluster column 1 |
| `em_snd_7d` | INT64 | This is the number of email messages sent to the customer during the previous 7 days. | not profiled | not profiled | — | nullable |
| `em_snd_30d` | INT64 | This is the number of email messages sent to the customer during the previous 30 days. | not profiled | not profiled | — | nullable |
| `em_snd_90d` | INT64 | This is the number of email messages sent to the customer during the previous 90 days. | not profiled | not profiled | — | nullable |
| `em_snd_180d` | INT64 | This is the number of email messages sent to the customer during the previous 180 days. | not profiled | not profiled | — | nullable |
| `em_snd_365d` | INT64 | This is the number of email messages sent to the customer during the previous 365 days. | not profiled | not profiled | — | nullable |
| `em_snd_fade14` | FLOAT64 | This is an exponentially fading count of email messages sent to the customer, using a 14-day fade. | not profiled | not profiled | — | nullable |
| `em_snd_fade60` | FLOAT64 | This is an exponentially fading count of email messages sent to the customer, using a 60-day fade. | not profiled | not profiled | — | nullable |
| `em_opn_7d` | INT64 | This is the number of emails the customer opened during the last 7 days. | not profiled | not profiled | — | nullable |
| `em_opn_30d` | INT64 | This is the number of emails the customer opened during the last 30 days. | not profiled | not profiled | — | nullable |
| `em_opn_90d` | INT64 | This is the number of emails the customer opened during the last 90 days. | not profiled | not profiled | — | nullable |
| `em_opn_180d` | INT64 | This is the number of emails the customer opened during the last 180 days. | not profiled | not profiled | — | nullable |
| `em_opn_365d` | INT64 | This is the number of emails the customer opened during the last 365 days. | not profiled | not profiled | — | nullable |
| `em_opn_fade14` | FLOAT64 | This is the exponentially fading count of the customer's email opens, using a 14-day fade. | not profiled | not profiled | — | nullable |
| `em_opn_fade60` | FLOAT64 | This is the exponentially fading count of the customer's email opens, using a 60-day fade. | not profiled | not profiled | — | nullable |
| `em_clk_7d` | INT64 | This is the number of email clicks for the customer during the last 7 days. | not profiled | not profiled | — | nullable |
| `em_clk_30d` | INT64 | Counts the customer's email clicks over the last 30 days. | not profiled | not profiled | — | nullable |
| `em_clk_90d` | INT64 | This is the number of email clicks for the customer during the last 90 days. | not profiled | not profiled | — | nullable |
| `em_clk_180d` | INT64 | Counts the customer's email clicks over the last 180 days. | not profiled | not profiled | — | nullable |
| `em_clk_365d` | INT64 | Counts the customer's email clicks over the last 365 days. | not profiled | not profiled | — | nullable |
| `em_clk_fade14` | FLOAT64 | This is the exponentially fading count of the customer's email clicks, using a 14-day fade. | not profiled | not profiled | — | nullable |
| `em_clk_fade60` | FLOAT64 | This is the exponentially fading count of the customer's email clicks, using a 60-day fade. | not profiled | not profiled | — | nullable |
| `em_days_since_send` | INT64 | This is the number of days since an email was last sent to the customer. | not profiled | not profiled | — | nullable |
| `em_days_since_click` | INT64 | This is the number of days since the customer last clicked an email. | not profiled | not profiled | — | nullable |
| `em_days_since_open` | INT64 | This is the number of days since the customer last opened an email. | not profiled | not profiled | — | nullable |
| `em_send_days_90d` | INT64 | This is the number of distinct days on which the customer was sent email during the last 90 days. | not profiled | not profiled | — | nullable |
| `cr_em_ord_30d` | INT64 | This is the count of the customer's orders credited to email over the last 30 days. | not profiled | not profiled | — | nullable |
| `cr_em_gmv_30d` | FLOAT64 | This is the customer's sales amount credited to email over the last 30 days. | not profiled | not profiled | — | nullable |
| `cr_em_vis_30d` | INT64 | This is the count of the customer's visits credited to email over the last 30 days. | not profiled | not profiled | — | nullable |
| `cr_em_ord_90d` | INT64 | This is the count of the customer's orders credited to email over the last 90 days. | not profiled | not profiled | — | nullable |
| `cr_em_gmv_90d` | FLOAT64 | This is the customer's sales amount credited to email over the last 90 days. | not profiled | not profiled | — | nullable |
| `cr_em_vis_90d` | INT64 | This is the count of the customer's visits credited to email over the last 90 days. | not profiled | not profiled | — | nullable |
| `cr_em_ord_365d` | INT64 | This is the count of the customer's orders credited to email over the last 365 days. | not profiled | not profiled | — | nullable |
| `cr_em_gmv_365d` | FLOAT64 | This is the customer's sales amount credited to email over the last 365 days. | not profiled | not profiled | — | nullable |
| `cr_em_vis_365d` | INT64 | This is the count of the customer's visits credited to email over the last 365 days. | not profiled | not profiled | — | nullable |
| `cr_em_ord_fade14` | FLOAT64 | This is the customer's exponentially fading count of orders credited to email, using a 14-day fade. | not profiled | not profiled | — | nullable |
| `cr_em_ord_fade60` | FLOAT64 | This is the customer's exponentially fading count of orders credited to email, using a 60-day fade. | not profiled | not profiled | — | nullable |
| `cr_em_days_since_order` | INT64 | For the customer, this is the number of days since their most recent order credited to email. | not profiled | not profiled | — | nullable |
| `cr_pu_ord_30d` | INT64 | The number of orders credited to push notifications for the customer in the last 30 days. | not profiled | not profiled | — | nullable |
| `cr_pu_gmv_30d` | FLOAT64 | The sales amount from orders credited to push notifications for the customer in the last 30 days. | not profiled | not profiled | — | nullable |
| `cr_pu_vis_30d` | INT64 | The number of visits credited to push notifications for the customer in the last 30 days. | not profiled | not profiled | — | nullable |
| `cr_pu_ord_90d` | INT64 | The number of orders credited to push notifications for the customer in the last 90 days. | not profiled | not profiled | — | nullable |
| `cr_pu_gmv_90d` | FLOAT64 | The sales amount from orders credited to push notifications for the customer in the last 90 days. | not profiled | not profiled | — | nullable |
| `cr_pu_vis_90d` | INT64 | The number of visits credited to push notifications for the customer in the last 90 days. | not profiled | not profiled | — | nullable |
| `cr_pu_ord_365d` | INT64 | The number of orders credited to push notifications for the customer in the last 365 days. | not profiled | not profiled | — | nullable |
| `cr_pu_gmv_365d` | FLOAT64 | The sales amount from orders credited to push notifications for the customer in the last 365 days. | not profiled | not profiled | — | nullable |
| `cr_pu_vis_365d` | INT64 | The number of visits credited to push notifications for the customer in the last 365 days. | not profiled | not profiled | — | nullable |
| `cr_pu_ord_fade14` | FLOAT64 | The exponentially fading count of orders credited to push notifications for the customer, using a 14-day fade. | not profiled | not profiled | — | nullable |
| `cr_pu_ord_fade60` | FLOAT64 | The exponentially fading count of orders credited to push notifications for the customer, using a 60-day fade. | not profiled | not profiled | — | nullable |
| `cr_pu_days_since_order` | INT64 | The number of days since the customer's most recent order credited to a push notification. | not profiled | not profiled | — | nullable |
| `cr_value_deals_ord_30d` | INT64 | This is the number of orders credited to value-deals campaigns for the customer over the last 30 days. | not profiled | not profiled | — | nullable |
| `cr_value_deals_ord_90d` | INT64 | This is the number of orders credited to value-deals campaigns for the customer over the last 90 days. | not profiled | not profiled | — | nullable |
| `cr_value_deals_ord_365d` | INT64 | This is the number of orders credited to value-deals campaigns for the customer over the last 365 days. | not profiled | not profiled | — | nullable |
| `cr_value_deals_gmv_365d` | FLOAT64 | This is the sales amount credited to value-deals campaigns for the customer over the last 365 days. | not profiled | not profiled | — | nullable |
| `cr_value_deals_days_since_order` | INT64 | This is the number of days since the customer's most recent order credited to value-deals campaigns. | not profiled | not profiled | — | nullable |
| `cr_seasonal_event_ord_30d` | INT64 | This is the number of orders credited to seasonal-event campaigns for the customer over the last 30 days. | not profiled | not profiled | — | nullable |
| `cr_seasonal_event_ord_90d` | INT64 | This is the number of orders credited to seasonal-event campaigns for the customer over the last 90 days. | not profiled | not profiled | — | nullable |
| `cr_seasonal_event_ord_365d` | INT64 | This is the number of orders credited to seasonal-event campaigns for the customer over the last 365 days. | not profiled | not profiled | — | nullable |
| `cr_seasonal_event_gmv_365d` | FLOAT64 | This is the sales amount credited to seasonal-event campaigns for the customer over the last 365 days. | not profiled | not profiled | — | nullable |
| `cr_seasonal_event_days_since_order` | INT64 | The number of days since the customer's most recent order credited to a seasonal event campaign. | not profiled | not profiled | — | nullable |
| `cr_category_story_ord_30d` | INT64 | This is the count of the customer's orders credited to category story campaigns over the last 30 days. | not profiled | not profiled | — | nullable |
| `cr_category_story_ord_90d` | INT64 | This is the count of the customer's orders credited to category story campaigns over the last 90 days. | not profiled | not profiled | — | nullable |
| `cr_category_story_ord_365d` | INT64 | This is the count of the customer's orders credited to category story campaigns over the last 365 days. | not profiled | not profiled | — | nullable |
| `cr_category_story_gmv_365d` | FLOAT64 | This is the customer's sales amount credited to category story campaigns over the last 365 days. | not profiled | not profiled | — | nullable |
| `cr_category_story_days_since_order` | INT64 | For the customer, this is the number of days since their most recent order credited to a category story campaign. | not profiled | not profiled | — | nullable |
| `cr_membership_wplus_ord_30d` | INT64 | The number of orders per customer credited to Walmart Plus membership campaigns in the last 30 days. | not profiled | not profiled | — | nullable |
| `cr_membership_wplus_ord_90d` | INT64 | The number of orders per customer credited to Walmart Plus membership campaigns in the last 90 days. | not profiled | not profiled | — | nullable |
| `cr_membership_wplus_ord_365d` | INT64 | The number of orders per customer credited to Walmart Plus membership campaigns in the last 365 days. | not profiled | not profiled | — | nullable |
| `cr_membership_wplus_gmv_365d` | FLOAT64 | The sales amount per customer credited to Walmart Plus membership campaigns in the last 365 days. | not profiled | not profiled | — | nullable |
| `cr_membership_wplus_days_since_order` | INT64 | The number of days since the customer's most recent order credited to Walmart Plus membership campaigns. | not profiled | not profiled | — | nullable |
| `cr_marketplace_ord_30d` | INT64 | The number of orders per customer credited to marketplace campaigns in the last 30 days. | not profiled | not profiled | — | nullable |
| `cr_marketplace_ord_90d` | INT64 | The number of orders per customer credited to marketplace campaigns in the last 90 days. | not profiled | not profiled | — | nullable |
| `cr_marketplace_ord_365d` | INT64 | The number of orders per customer credited to marketplace campaigns in the last 365 days. | not profiled | not profiled | — | nullable |
| `cr_marketplace_gmv_365d` | FLOAT64 | The sales amount per customer credited to marketplace campaigns in the last 365 days. | not profiled | not profiled | — | nullable |
| `cr_marketplace_days_since_order` | INT64 | The number of days since the customer's most recent order credited to marketplace campaigns. | not profiled | not profiled | — | nullable |
| `cr_browse_cart_recovery_ord_30d` | INT64 | The number of orders credited to browse-and-cart recovery responses for the customer over the last 30 days. | not profiled | not profiled | — | nullable |
| `cr_browse_cart_recovery_ord_90d` | INT64 | The number of orders credited to browse-and-cart recovery responses for the customer over the last 90 days. | not profiled | not profiled | — | nullable |
| `cr_browse_cart_recovery_ord_365d` | INT64 | The number of orders credited to browse-and-cart recovery responses for the customer over the last 365 days. | not profiled | not profiled | — | nullable |
| `cr_browse_cart_recovery_gmv_365d` | FLOAT64 | The sales amount credited to browse-and-cart recovery responses for the customer over the last 365 days. | not profiled | not profiled | — | nullable |
| `cr_browse_cart_recovery_days_since_order` | INT64 | The number of days since the customer's order associated with credited browse-and-cart recovery responses. | not profiled | not profiled | — | nullable |
| `cr_post_purchase_replenish_ord_30d` | INT64 | The number of orders credited to post-purchase replenishment campaigns for the customer in the last 30 days. | not profiled | not profiled | — | nullable |
| `cr_post_purchase_replenish_ord_90d` | INT64 | The number of orders credited to post-purchase replenishment campaigns for the customer in the last 90 days. | not profiled | not profiled | — | nullable |
| `cr_post_purchase_replenish_ord_365d` | INT64 | The number of orders credited to post-purchase replenishment campaigns for the customer in the last 365 days. | not profiled | not profiled | — | nullable |
| `cr_post_purchase_replenish_gmv_365d` | FLOAT64 | The sales amount from orders credited to post-purchase replenishment campaigns for the customer in the last 365 days. | not profiled | not profiled | — | nullable |
| `cr_post_purchase_replenish_days_since_order` | INT64 | The number of days since the customer's most recent order credited to a post-purchase replenishment campaign. | not profiled | not profiled | — | nullable |
| `cr_onboarding_welcome_ord_30d` | INT64 | The number of orders per customer credited to onboarding welcome campaigns in the last 30 days. | not profiled | not profiled | — | nullable |
| `cr_onboarding_welcome_ord_90d` | INT64 | The number of orders per customer credited to onboarding welcome campaigns in the last 90 days. | not profiled | not profiled | — | nullable |
| `cr_onboarding_welcome_ord_365d` | INT64 | The number of orders per customer credited to onboarding welcome campaigns in the last 365 days. | not profiled | not profiled | — | nullable |
| `cr_onboarding_welcome_gmv_365d` | FLOAT64 | The sales amount per customer credited to onboarding welcome campaigns in the last 365 days. | not profiled | not profiled | — | nullable |
| `cr_onboarding_welcome_days_since_order` | INT64 | The number of days since the customer's most recent order credited to onboarding welcome campaigns. | not profiled | not profiled | — | nullable |
| `cr_life_stage_ord_30d` | INT64 | This is the count of the customer's orders credited to life stage campaigns over the last 30 days. | not profiled | not profiled | — | nullable |
| `cr_life_stage_ord_90d` | INT64 | The number of orders per customer credited to life-stage campaigns in the last 90 days. | not profiled | not profiled | — | nullable |
| `cr_life_stage_ord_365d` | INT64 | The number of orders per customer credited to life-stage campaigns in the last 365 days. | not profiled | not profiled | — | nullable |
| `cr_life_stage_gmv_365d` | FLOAT64 | This is the customer's sales amount credited to life stage campaigns over the last 365 days. | not profiled | not profiled | — | nullable |
| `cr_life_stage_days_since_order` | INT64 | For the customer, this is the number of days since their most recent order credited to a life stage campaign. | not profiled | not profiled | — | nullable |
| `cr_other_ord_30d` | INT64 | The number of orders per customer credited to campaigns in the other-purpose group in the last 30 days. | not profiled | not profiled | — | nullable |
| `cr_other_ord_90d` | INT64 | The number of orders credited to campaigns with other purposes for the customer in the last 90 days. | not profiled | not profiled | — | nullable |
| `cr_other_ord_365d` | INT64 | The number of orders credited to campaigns with other purposes for the customer in the last 365 days. | not profiled | not profiled | — | nullable |
| `cr_other_gmv_365d` | FLOAT64 | The sales amount per customer credited to campaigns in the other-purpose group in the last 365 days. | not profiled | not profiled | — | nullable |
| `cr_other_days_since_order` | INT64 | The number of days since the customer's most recent order credited to campaigns in the other-purpose group. | not profiled | not profiled | — | nullable |
| `ps_em_n_sends_pm` | INT64 | The customer's email campaign sends per month. | not profiled | not profiled | — | nullable |
| `ps_em_n_delivered` | INT64 | The number of email messages delivered to the customer across the available campaign history. | not profiled | not profiled | — | nullable |
| `ps_em_n_opened` | INT64 | The number of email messages the customer opened across the available campaign history. | not profiled | not profiled | — | nullable |
| `ps_em_n_clicked` | INT64 | The number of email campaign links the customer clicked across the available campaign history. | not profiled | not profiled | — | nullable |
| `ps_em_n_unsub` | INT64 | The number of email campaign unsubscribes by the customer across the available campaign history. | not profiled | not profiled | — | nullable |
| `ps_em_n_bounced` | INT64 | The number of email messages sent to the customer that bounced across the available campaign history. | not profiled | not profiled | — | nullable |
| `ps_em_n_visited` | INT64 | The number of visits attributed to the customer's email campaign activity across the available campaign history. | not profiled | not profiled | — | nullable |
| `ps_em_n_converted` | INT64 | The number of campaign conversions attributed to the customer after email activity across the available campaign history. | not profiled | not profiled | — | nullable |
| `ps_em_n_opened_last90` | INT64 | The number of email messages the customer opened in the last 90 days. | not profiled | not profiled | — | nullable |
| `ps_em_n_clicked_last90` | INT64 | The number of email campaign links the customer clicked in the last 90 days. | not profiled | not profiled | — | nullable |
| `ps_em_n_delivered_last90` | INT64 | The number of email messages delivered to the customer in the last 90 days. | not profiled | not profiled | — | nullable |
| `ps_em_opens_never_click` | BOOL | Whether the customer opened email messages but never clicked an email campaign link. | not profiled | not profiled | — | nullable |
| `ps_pu_n_sends_pm` | INT64 | This is the average number of push notifications sent to the customer per month in the recorded push history. | not profiled | not profiled | — | nullable |
| `ps_pu_n_delivered` | INT64 | The number of push notifications delivered to the customer across the available campaign history. | not profiled | not profiled | — | nullable |
| `ps_pu_n_opened` | INT64 | The number of push notifications the customer opened across the available campaign history. | not profiled | not profiled | — | nullable |
| `ps_pu_n_clicked` | INT64 | The number of push campaign links the customer clicked across the available campaign history. | not profiled | not profiled | — | nullable |
| `ps_pu_n_unsub` | INT64 | This is the number of push notification unsubscribes recorded for the customer. | not profiled | not profiled | — | nullable |
| `ps_pu_n_bounced` | INT64 | The number of push notifications sent to the customer that bounced across the available campaign history. | not profiled | not profiled | — | nullable |
| `ps_pu_n_visited` | INT64 | This is the number of visits attributed to the customer's recorded push notification history. | not profiled | not profiled | — | nullable |
| `ps_pu_n_converted` | INT64 | The number of campaign conversions attributed to the customer after push activity across the available campaign history. | not profiled | not profiled | — | nullable |
| `ps_pu_n_opened_last90` | INT64 | The number of push notifications the customer opened in the last 90 days. | not profiled | not profiled | — | nullable |
| `ps_pu_n_clicked_last90` | INT64 | The number of push campaign links the customer clicked in the last 90 days. | not profiled | not profiled | — | nullable |
| `ps_pu_n_delivered_last90` | INT64 | The number of push notifications delivered to the customer in the last 90 days. | not profiled | not profiled | — | nullable |
| `ps_pu_opens_never_click` | BOOL | This indicates whether the customer opened push notifications without clicking them in the recorded history. | not profiled | not profiled | — | nullable |
| `email_elig` | BOOL | Email eligible | not profiled | not profiled | — | nullable |
| `email_pref` | INT64 | This records the customer's email preference or opt-in status. | not profiled | not profiled | — | nullable |
| `hard_bounce` | INT64 | Hard bounce | not profiled | not profiled | — | nullable |
| `spam_mark` | INT64 | Spam mark | not profiled | not profiled | — | nullable |
| `soft_bounce` | INT64 | Soft bounce | not profiled | not profiled | — | nullable |
| `email_engagement_type` | STRING | Email engagement type | not profiled | not profiled | — | nullable |
| `min_email_count` | INT64 | Min email count | not profiled | not profiled | — | nullable |
| `max_email_count` | INT64 | Max email count | not profiled | not profiled | — | nullable |
| `last_open_or_click_days` | INT64 | Last open or click days | not profiled | not profiled | — | nullable |
| `batch_email` | BOOL | Batch email | not profiled | not profiled | — | nullable |
| `email_state` | STRING | Email state | not profiled | not profiled | — | nullable |
| `em_click_rate_sm_90d` | FLOAT64 | Measures the customer's smoothed email click rate over the last 90 days. | not profiled | not profiled | — | nullable |
| `em_click_trend` | FLOAT64 | Describes the direction of change in the customer's email clicking behavior. | not profiled | not profiled | — | nullable |
| `em_band` | INT64 | Groups the customer into a band based on their email marketing response history. | not profiled | not profiled | — | nullable |
| `as_of` | DATE | As of | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `cust_uniq_id` | 1 | 3 | 0 |
| `bucket` | 3 | 7 | 0 |
| `em_snd_7d` | 1 | 3 | 0 |
| `em_snd_30d` | 1 | 3 | 0 |
| `em_snd_90d` | 1 | 3 | 0 |
| `em_snd_180d` | 1 | 3 | 0 |
| `em_snd_365d` | 1 | 3 | 0 |
| `em_snd_fade14` | 12.48 | 3.97 | 0.0 |
| `em_snd_fade60` | 12.48 | 3.97 | 0.0 |
| `em_opn_7d` | 1 | 3 | 0 |
| `em_opn_30d` | 1 | 3 | 0 |
| `em_opn_90d` | 1 | 3 | 0 |
| `em_opn_180d` | 1 | 3 | 0 |
| `em_opn_365d` | 1 | 3 | 0 |
| `em_opn_fade14` | 12.48 | 3.97 | 0.0 |
| `em_opn_fade60` | 12.48 | 3.97 | 0.0 |
| `em_clk_7d` | 1 | 3 | 0 |
| `em_clk_30d` | 1 | 3 | 0 |
| `em_clk_90d` | 1 | 3 | 0 |
| `em_clk_180d` | 1 | 3 | 0 |
| `em_clk_365d` | 1 | 3 | 0 |
| `em_clk_fade14` | 12.48 | 3.97 | 0.0 |
| `em_clk_fade60` | 12.48 | 3.97 | 0.0 |
| `em_days_since_send` | 1 | 3 | 0 |
| `em_days_since_click` | 1 | 3 | 0 |
| `em_days_since_open` | 1 | 3 | 0 |
| `em_send_days_90d` | 1 | 3 | 0 |
| `cr_em_ord_30d` | 1 | 3 | 0 |
| `cr_em_gmv_30d` | 12.48 | 3.97 | 0.0 |
| `cr_em_vis_30d` | 1 | 3 | 0 |
| `cr_em_ord_90d` | 1 | 3 | 0 |
| `cr_em_gmv_90d` | 12.48 | 3.97 | 0.0 |
| `cr_em_vis_90d` | 1 | 3 | 0 |
| `cr_em_ord_365d` | 1 | 3 | 0 |
| `cr_em_gmv_365d` | 12.48 | 3.97 | 0.0 |
| `cr_em_vis_365d` | 1 | 3 | 0 |
| `cr_em_ord_fade14` | 12.48 | 3.97 | 0.0 |
| `cr_em_ord_fade60` | 12.48 | 3.97 | 0.0 |
| `cr_em_days_since_order` | 1 | 3 | 0 |
| `cr_pu_ord_30d` | 1 | 3 | 0 |
| `cr_pu_gmv_30d` | 12.48 | 3.97 | 0.0 |
| `cr_pu_vis_30d` | 1 | 3 | 0 |
| `cr_pu_ord_90d` | 1 | 3 | 0 |
| `cr_pu_gmv_90d` | 12.48 | 3.97 | 0.0 |
| `cr_pu_vis_90d` | 1 | 3 | 0 |
| `cr_pu_ord_365d` | 1 | 3 | 0 |
| `cr_pu_gmv_365d` | 12.48 | 3.97 | 0.0 |
| `cr_pu_vis_365d` | 1 | 3 | 0 |
| `cr_pu_ord_fade14` | 12.48 | 3.97 | 0.0 |
| `cr_pu_ord_fade60` | 12.48 | 3.97 | 0.0 |
| `cr_pu_days_since_order` | 1 | 3 | 0 |
| `cr_value_deals_ord_30d` | 1 | 3 | 0 |
| `cr_value_deals_ord_90d` | 1 | 3 | 0 |
| `cr_value_deals_ord_365d` | 1 | 3 | 0 |
| `cr_value_deals_gmv_365d` | 12.48 | 3.97 | 0.0 |
| `cr_value_deals_days_since_order` | 1 | 3 | 0 |
| `cr_seasonal_event_ord_30d` | 1 | 3 | 0 |
| `cr_seasonal_event_ord_90d` | 1 | 3 | 0 |
| `cr_seasonal_event_ord_365d` | 1 | 3 | 0 |
| `cr_seasonal_event_gmv_365d` | 12.48 | 3.97 | 0.0 |
| `cr_seasonal_event_days_since_order` | 1 | 3 | 0 |
| `cr_category_story_ord_30d` | 1 | 3 | 0 |
| `cr_category_story_ord_90d` | 1 | 3 | 0 |
| `cr_category_story_ord_365d` | 1 | 3 | 0 |
| `cr_category_story_gmv_365d` | 12.48 | 3.97 | 0.0 |
| `cr_category_story_days_since_order` | 1 | 3 | 0 |
| `cr_membership_wplus_ord_30d` | 1 | 3 | 0 |
| `cr_membership_wplus_ord_90d` | 1 | 3 | 0 |
| `cr_membership_wplus_ord_365d` | 1 | 3 | 0 |
| `cr_membership_wplus_gmv_365d` | 12.48 | 3.97 | 0.0 |
| `cr_membership_wplus_days_since_order` | 1 | 3 | 0 |
| `cr_marketplace_ord_30d` | 1 | 3 | 0 |
| `cr_marketplace_ord_90d` | 1 | 3 | 0 |
| `cr_marketplace_ord_365d` | 1 | 3 | 0 |
| `cr_marketplace_gmv_365d` | 12.48 | 3.97 | 0.0 |
| `cr_marketplace_days_since_order` | 1 | 3 | 0 |
| `cr_browse_cart_recovery_ord_30d` | 1 | 3 | 0 |
| `cr_browse_cart_recovery_ord_90d` | 1 | 3 | 0 |
| `cr_browse_cart_recovery_ord_365d` | 1 | 3 | 0 |
| `cr_browse_cart_recovery_gmv_365d` | 12.48 | 3.97 | 0.0 |
| `cr_browse_cart_recovery_days_since_order` | 1 | 3 | 0 |
| `cr_post_purchase_replenish_ord_30d` | 1 | 3 | 0 |
| `cr_post_purchase_replenish_ord_90d` | 1 | 3 | 0 |
| `cr_post_purchase_replenish_ord_365d` | 1 | 3 | 0 |
| `cr_post_purchase_replenish_gmv_365d` | 12.48 | 3.97 | 0.0 |
| `cr_post_purchase_replenish_days_since_order` | 1 | 3 | 0 |
| `cr_onboarding_welcome_ord_30d` | 1 | 3 | 0 |
| `cr_onboarding_welcome_ord_90d` | 1 | 3 | 0 |
| `cr_onboarding_welcome_ord_365d` | 1 | 3 | 0 |
| `cr_onboarding_welcome_gmv_365d` | 12.48 | 3.97 | 0.0 |
| `cr_onboarding_welcome_days_since_order` | 1 | 3 | 0 |
| `cr_life_stage_ord_30d` | 1 | 3 | 0 |
| `cr_life_stage_ord_90d` | 1 | 3 | 0 |
| `cr_life_stage_ord_365d` | 1 | 3 | 0 |
| `cr_life_stage_gmv_365d` | 12.48 | 3.97 | 0.0 |
| `cr_life_stage_days_since_order` | 1 | 3 | 0 |
| `cr_other_ord_30d` | 1 | 3 | 0 |
| `cr_other_ord_90d` | 1 | 3 | 0 |
| `cr_other_ord_365d` | 1 | 3 | 0 |
| `cr_other_gmv_365d` | 12.48 | 3.97 | 0.0 |
| `cr_other_days_since_order` | 1 | 3 | 0 |
| `ps_em_n_sends_pm` | 1 | 3 | 0 |
| `ps_em_n_delivered` | 1 | 3 | 0 |
| `ps_em_n_opened` | 1 | 3 | 0 |
| `ps_em_n_clicked` | 1 | 3 | 0 |
| `ps_em_n_unsub` | 1 | 3 | 0 |
| `ps_em_n_bounced` | 1 | 3 | 0 |
| `ps_em_n_visited` | 1 | 3 | 0 |
| `ps_em_n_converted` | 1 | 3 | 0 |
| `ps_em_n_opened_last90` | 1 | 3 | 0 |
| `ps_em_n_clicked_last90` | 1 | 3 | 0 |
| `ps_em_n_delivered_last90` | 1 | 3 | 0 |
| `ps_em_opens_never_click` | true | false | false |
| `ps_pu_n_sends_pm` | 1 | 3 | 0 |
| `ps_pu_n_delivered` | 1 | 3 | 0 |
| `ps_pu_n_opened` | 1 | 3 | 0 |
| `ps_pu_n_clicked` | 1 | 3 | 0 |
| `ps_pu_n_unsub` | 1 | 3 | 0 |
| `ps_pu_n_bounced` | 1 | 3 | 0 |
| `ps_pu_n_visited` | 1 | 3 | 0 |
| `ps_pu_n_converted` | 1 | 3 | 0 |
| `ps_pu_n_opened_last90` | 1 | 3 | 0 |
| `ps_pu_n_clicked_last90` | 1 | 3 | 0 |
| `ps_pu_n_delivered_last90` | 1 | 3 | 0 |
| `ps_pu_opens_never_click` | true | false | false |
| `email_elig` | true | false | false |
| `email_pref` | 1 | 3 | 0 |
| `hard_bounce` | 1 | 3 | 0 |
| `spam_mark` | 1 | 3 | 0 |
| `soft_bounce` | 1 | 3 | 0 |
| `email_engagement_type` | syn_email_engage_1 | syn_email_engage_2 | syn_email_engage_3 |
| `min_email_count` | 1 | 3 | 0 |
| `max_email_count` | 1 | 3 | 0 |
| `last_open_or_click_days` | 1 | 3 | 0 |
| `batch_email` | true | false | false |
| `email_state` | syn_email_state_1 | syn_email_state_2 | syn_email_state_3 |
| `em_click_rate_sm_90d` | 12.48 | 3.97 | 0.0 |
| `em_click_trend` | 12.48 | 3.97 | 0.0 |
| `em_band` | 1 | 3 | 0 |
| `as_of` | 2026-08-31 | 2026-08-31 | 2026-08-31 |

## Evidence

- TABLES: `53c20673-5f52-4102-be31-dfa9978fb3ab` (dataset metadata query).
- COLUMNS: `ab39b48f-ec9b-4ddc-934e-d32be7f163fc` (dataset metadata query).
- COLUMN_FIELD_PATHS: `b0f5b017-5b37-4dab-9cf8-35f60c13d479` (dataset metadata query).
- TABLE_OPTIONS: `ea3f37c6-3f9a-4ab3-92a5-3684662d06ce` (dataset metadata query).
- PARTITIONS: `2fcf07ef-538b-48b8-80e6-dd1c1485e50c` (dataset metadata query).
- VIEWS: `58bea679-7087-4bf1-97bb-b2b8f777ed73` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
