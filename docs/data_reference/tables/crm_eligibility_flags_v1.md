# wmt-rev-cdi-prod.campaign_raw.crm_eligibility_flags_v1

- **Logical names:** `crm_eligibility_flags@1`
- **Layer/status:** raw / slice_versioned; BigQuery: **CLONE**.
- **What a row means:** For each eligibility load, run and send log id: the CRM email and push eligibility flags (email and push opt-ins, bounces, device subscriptions, app installs, engagement tiers, send caps, and days since the last open, purchase, push open and app use).
- **Declared grain:** load_dt, run_id, campaign_send_log_id. This is not a uniqueness test.
- **Partition / cluster:** load_dt / customer_id.
- **Coverage:** 2025-07-20 to 2026-11-17, irregular snapshots (7 dates, median 33 days apart) (partition IDs). Gaps: all dates: 2025-07-20, 2026-05-31, 2026-06-24, 2026-07-04, 2026-08-15, 2026-10-31, 2026-11-17.
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** 726,454,964 rows, 154.5 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/crm_eligibility_flags/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2025-07-20 (column `load_dt`) |
| Last date | 2026-11-17 |
| Cadence | irregular snapshots (7 dates, median 33 days apart) (partition IDs) |
| Gaps | all dates: 2025-07-20, 2026-05-31, 2026-06-24, 2026-07-04, 2026-08-15, 2026-10-31, 2026-11-17 |
| Size of the date range | 7 partitions |
| Other date columns | none |
| Known lag | 1 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | input `legacy.cce_idmap_precut_c0831_v1` known from 2026-08-31 |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 1fe12f90-0dfb-4494-ab2a-0a59384357ab) |

## Lineage

BigQuery description: "campaign_elig_flags_v1: CRM eligibility load flags (email, push, tier, caps, recency) per PCID x load, with cust_uniq_id. sql/90_campaign/19q"

- Spec input `legacy.cce_idmap_precut_c0831_v1`. Lookback 0 days; known_from 2026-08-31.
- Spec input `legacy.cmpdata_elig_flags`. Lookback 0 days; known_from not set.
- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.campaign_elig_flags_v1](campaign_elig_flags_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `load_dt` | DATE | Load date | not profiled | not profiled | — | nullable, partition column |
| `run_id` | STRING | Run id | not profiled | not profiled | — | nullable |
| `campaign_send_log_id` | STRING | This is the normalized identifier for a campaign send-log record. | not profiled | not profiled | — | nullable |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 1 |
| `hashed_email` | STRING | Hashed email value carried through from the marketing eligibility source. | not profiled | not profiled | — | nullable |
| `has_marketing_email_preference` | INT64 | This indicates whether the customer has a marketing email preference recorded for the campaign eligibility load. | not profiled | not profiled | — | nullable |
| `is_email_eligible` | BOOL | Is email eligible | not profiled | not profiled | — | nullable |
| `is_email_hard_bounced` | INT64 | This indicates whether email sent to the customer has received a hard bounce. | not profiled | not profiled | — | nullable |
| `is_email_marked_as_spam` | INT64 | This indicates whether the customer's email was marked as spam. | not profiled | not profiled | — | nullable |
| `soft_bounce` | INT64 | Soft bounce | not profiled | not profiled | — | nullable |
| `is_push_subscribed` | INT64 | This indicates whether the customer is subscribed to push notifications for the eligibility load. | not profiled | not profiled | — | nullable |
| `is_ios_device_push_subscribed` | INT64 | Whether push notifications are subscribed to at the customer's iOS device level. | not profiled | not profiled | — | nullable |
| `is_android_device_level_push_subscribed` | INT64 | This indicates whether the customer's Android device is subscribed to push notifications. | not profiled | not profiled | — | nullable |
| `is_push_eligible` | BOOL | Is push eligible | not profiled | not profiled | — | nullable |
| `has_ios_app` | INT64 | Whether the customer is indicated as having an iOS app. | not profiled | not profiled | — | nullable |
| `has_android_app` | INT64 | This indicates whether the customer has the Android app. | not profiled | not profiled | — | nullable |
| `email_engagement_type` | STRING | Email engagement type | not profiled | not profiled | — | nullable |
| `min_email_count` | INT64 | Min email count | not profiled | not profiled | — | nullable |
| `max_email_count` | INT64 | Max email count | not profiled | not profiled | — | nullable |
| `push_engagement_type` | STRING | Push engagement type | not profiled | not profiled | — | nullable |
| `min_push_count` | INT64 | Min push count | not profiled | not profiled | — | nullable |
| `max_push_count` | INT64 | Max push count | not profiled | not profiled | — | nullable |
| `last_open_or_click_activity_days` | INT64 | Last open or click activity days | not profiled | not profiled | — | nullable |
| `last_purchase_days` | INT64 | Last purchase days | not profiled | not profiled | — | nullable |
| `last_push_open_days` | INT64 | Last push open days | not profiled | not profiled | — | nullable |
| `ios_last_use_days` | INT64 | Ios last use days | not profiled | not profiled | — | nullable |
| `android_last_use_days` | INT64 | Android last use days | not profiled | not profiled | — | nullable |
| `is_guest` | INT64 | This indicates whether the customer is identified as a guest. | not profiled | not profiled | — | nullable |
| `batch_email` | BOOL | Batch email | not profiled | not profiled | — | nullable |
| `batch_push` | BOOL | Batch push | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated v1 table is not replaced. Sample build only: see the known issues.
- NOT a v1 rebuild of the migrated table: only customers of buckets 0-9 whose id is in the frozen id map are read, while the old builder kept every id (and mapped them with the November 2026 id map, which the leak guard bans). The migrated v1 table stays the real one and this build must not fill it. A faithful full build needs a bucket-range placeholder and a safe way to keep unmapped ids (a later version).
- OWNER DECISION: the id map is frozen at the 2026-08-31 cut (cce_idmap_precut_c0831_v1; orders to 2026-08-31 fill gaps) and is applied to every date in the range. For an earlier date a customer can be matched, or given a different customer, from facts known later. Kept as is for v1; not for historical features before 2026-08-31.
- The table holds a hashed email address (`hashed_email`) and send log ids for every row: customer-level data that stays in BigQuery.
- The old table kept every id and gave NULL to ids with no single owner; here only ids of customers in buckets 0-9 are kept.
- Build once over all loads (`full_window_only`): the scratch table is not partitioned by load date, so every build reads all of it (167 GB); a day-by-day fill would cost 167 GB a day.
- Loads are picked by hand (the old script's `pick` and `copy` steps), so there is no row for most days.
- The source is a scratch copy of a Hive table: its past loads cannot be rebuilt if the scratch table is replaced.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `load_dt` | 2026-11-17 | 2026-11-08 | 2026-10-08 |
| `run_id` | syn_run_id_1 | syn_run_id_2 | syn_run_id_3 |
| `campaign_send_log_id` | syn_campaign_sen_1 | syn_campaign_sen_2 | syn_campaign_sen_3 |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `hashed_email` | syn_hashed_email_1 | syn_hashed_email_2 | syn_hashed_email_3 |
| `has_marketing_email_preference` | 1 | 3 | 0 |
| `is_email_eligible` | true | false | false |
| `is_email_hard_bounced` | 1 | 3 | 0 |
| `is_email_marked_as_spam` | 1 | 3 | 0 |
| `soft_bounce` | 1 | 3 | 0 |
| `is_push_subscribed` | 1 | 3 | 0 |
| `is_ios_device_push_subscribed` | 1 | 3 | 0 |
| `is_android_device_level_push_subscribed` | 1 | 3 | 0 |
| `is_push_eligible` | true | false | false |
| `has_ios_app` | 1 | 3 | 0 |
| `has_android_app` | 1 | 3 | 0 |
| `email_engagement_type` | syn_email_engage_1 | syn_email_engage_2 | syn_email_engage_3 |
| `min_email_count` | 1 | 3 | 0 |
| `max_email_count` | 1 | 3 | 0 |
| `push_engagement_type` | syn_push_engagem_1 | syn_push_engagem_2 | syn_push_engagem_3 |
| `min_push_count` | 1 | 3 | 0 |
| `max_push_count` | 1 | 3 | 0 |
| `last_open_or_click_activity_days` | 1 | 3 | 0 |
| `last_purchase_days` | 1 | 3 | 0 |
| `last_push_open_days` | 1 | 3 | 0 |
| `ios_last_use_days` | 1 | 3 | 0 |
| `android_last_use_days` | 1 | 3 | 0 |
| `is_guest` | 1 | 3 | 0 |
| `batch_email` | true | false | false |
| `batch_push` | true | false | false |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
