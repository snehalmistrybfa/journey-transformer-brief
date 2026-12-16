# wmt-rev-cdi-prod.campaign_features_level_1.campaign_exposure_monthly_v1

- **Logical names:** `campaign_exposure_monthly@1`
- **Layer/status:** features.level_1 / slice_versioned; BigQuery: **CLONE**.
- **What a row means:** For each calendar month, channel (`eml` or `push`) and customer: how many messages the customer was sent in that month, in total and for each campaign type (batch deals, seasonal, category story, membership, marketplace, other; trigger browse and cart, onboarding, replenishment, membership, life stage, other), how many were untyped, internal tests or typed through the visit co-occurrence name, on how many days, the first day of each batch type, and how many messages the customer was sent in the 3 months before. "Sent yes or no" for a type is its count above 0.
- **Declared grain:** window_month, channel, customer_id. This is not a uniqueness test.
- **Partition / cluster:** window_month / channel, customer_id.
- **Coverage:** 2025-12-01 to 2026-11-01, monthly (partition IDs). Gaps: none (no missing month between first and last).
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** 1,077,400,222 rows, 251.9 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/features/level_1/campaign_exposure_monthly/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2025-12-01 (column `window_month`) |
| Last date | 2026-11-01 |
| Cadence | monthly (partition IDs) |
| Gaps | none (no missing month between first and last) |
| Size of the date range | 12 partitions |
| Other date columns | none |
| Known lag | 1 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | input `legacy.cce_camp_send_mapstatus_c0831_v3` known from 2026-08-31 |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 2fb1a33a-6e47-40b3-ba3a-f03fc42948e7) |

## Lineage

BigQuery description: "campaign_exposure_v1: customer x window month x channel, messages per campaign type (round 6, cmp-mechanics). sql/90_campaign/81-82. No outcomes."

- Spec input `legacy.cce_camp_send_mapstatus_c0831_v3`. Lookback 0 days; known_from 2026-08-31.
- Spec input `raw.crm_sends@1`. Lookback 0 days; known_from not set.
- Spec input `raw.crm_message_campaign_types@1`. Lookback 0 days; known_from not set.
- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.campaign_exposure_v1](campaign_exposure_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `window_month` | DATE | first day of the calendar month | not profiled | not profiled | — | nullable, partition column |
| `window_end` | DATE | last day of the window read; the month end or the send-log end | not profiled | not profiled | — | nullable |
| `window_complete` | BOOL | FALSE when the send log ends inside the month | not profiled | not profiled | — | nullable |
| `lookback_start` | DATE | first day of the look-back (up to 3 calendar months back, never before the send log) | not profiled | not profiled | — | nullable |
| `lookback_days` | INT64 | Lookback days | not profiled | not profiled | — | nullable |
| `channel` | STRING | eml or push | not profiled | not profiled | — | nullable, cluster column 1 |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 2 |
| `sent_in_window` | BOOL | at least one message of any kind on this channel in the window | not profiled | not profiled | — | nullable |
| `messages_any` | INT64 | messages in the window: distinct send day x message_id | not profiled | not profiled | — | nullable |
| `messages_batch` | INT64 | Messages batch | not profiled | not profiled | — | nullable |
| `messages_trigger` | INT64 | Messages trigger | not profiled | not profiled | — | nullable |
| `messages_untyped` | INT64 | no campaign type: no name, name not in the dimension, or no type | not profiled | not profiled | — | nullable |
| `messages_internal_test` | INT64 | Messages internal test | not profiled | not profiled | — | nullable |
| `messages_typed_by_cooccurrence` | INT64 | typed through the visit co-occurrence name; drop for a sensitivity check | not profiled | not profiled | — | nullable |
| `send_days` | INT64 | Send days | not profiled | not profiled | — | nullable |
| `lookback_messages` | INT64 | messages on this channel in the look-back (before the window) | not profiled | not profiled | — | nullable |
| `batch_deals_message_count` | INT64 | The number of batch campaign messages classified as deals for the customer in the table's day or monthly period. | not profiled | not profiled | — | nullable |
| `batch_seasonal_message_count` | INT64 | The number of batch campaign messages classified as seasonal for the customer in the table's day or monthly period. | not profiled | not profiled | — | nullable |
| `batch_category_story_message_count` | INT64 | The number of batch campaign messages classified as category stories for the customer in the table's day or monthly period. | not profiled | not profiled | — | nullable |
| `batch_membership_message_count` | INT64 | The number of batch campaign messages classified as membership for the customer in the table's day or monthly period. | not profiled | not profiled | — | nullable |
| `batch_marketplace_message_count` | INT64 | The number of batch campaign messages classified as marketplace for the customer in the table's day or monthly period. | not profiled | not profiled | — | nullable |
| `other_batch_message_count` | INT64 | The number of batch campaign messages classified as other for the customer in the table's day or monthly period. | not profiled | not profiled | — | nullable |
| `browse_cart_trigger_message_count` | INT64 | Counts customer campaign messages classified as browse or cart triggers in the table's day or window. | not profiled | not profiled | — | nullable |
| `onboarding_trigger_message_count` | INT64 | Counts customer campaign messages classified as onboarding triggers in the table's day or window. | not profiled | not profiled | — | nullable |
| `replenishment_trigger_message_count` | INT64 | Counts customer campaign messages classified as replenishment triggers in the table's day or window. | not profiled | not profiled | — | nullable |
| `membership_trigger_message_count` | INT64 | Counts customer campaign messages classified as membership triggers in the table's day or window. | not profiled | not profiled | — | nullable |
| `life_stage_trigger_message_count` | INT64 | Counts customer campaign messages classified as life-stage triggers in the table's day or window. | not profiled | not profiled | — | nullable |
| `other_trigger_message_count` | INT64 | Counts customer campaign messages classified as other triggers in the table's day or window. | not profiled | not profiled | — | nullable |
| `types_version` | STRING | Types version | not profiled | not profiled | — | nullable |
| `first_batch_day` | DATE | First batch day | not profiled | not profiled | — | nullable |
| `first_day_batch_deals` | DATE | First day batch deals | not profiled | not profiled | — | nullable |
| `first_day_batch_seasonal` | DATE | First day batch seasonal | not profiled | not profiled | — | nullable |
| `first_day_batch_category_story` | DATE | First day batch category story | not profiled | not profiled | — | nullable |
| `first_day_batch_membership` | DATE | First day batch membership | not profiled | not profiled | — | nullable |
| `first_day_batch_marketplace` | DATE | First day batch marketplace | not profiled | not profiled | — | nullable |
| `first_day_batch_other` | DATE | First day batch other | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated v1 table is not replaced. Sample build only: see the known issues.
- NOT a v1 rebuild of the migrated table: only customers of buckets 0-9 in the bucket key table are read, while the old table holds every customer with a message. The migrated v1 table stays the real one and this build must not fill it.
- Only the months of the first send log (2025-12 to 2026-05) are covered. The old table also holds months from 2026-06 on that another old script built (`82b_mech_exposure_insert_slim.sql`, from the slim activity copy, an all-ids map and the window B name tables). This build does not read those inputs. The inventory named only `crm_sends_v1` as input; the two builders it lists read it and the message types table, and the later months were not in the inventory. Which months the migrated table holds was not checked.
- Month grain. A window month is a calendar month whose first day lies inside the build range, and its row is dated by that first day (`window_month`, the partition column). A month that starts before the range is left out with its sends. The last month is cut at the last day of the range (`window_complete` FALSE, `window_end` = that day). A range that cuts a month in two would write two partial rows for one key, and a later range would repeat the key, so the table is built once over one full window (`full_window_only`), starting on the first day of a month.
- The 3-month look-back reads only months inside the build range. The old script read the months already in the table and never before the first month of its run, which is the same rule when the same months are built in one run. A shorter range shows a shorter look-back for its first months (`lookback_start` says where it began). Not compared with the migrated table on real data.
- A month row describes the whole month, including days after any send inside it. As-of use: take a month only for a send day after its `window_end`.
- OWNER DECISION: the bucket key table (cce_camp_send_mapstatus_c0831_v3) was made at the 2026-08-31 cut and is applied to every month. For an earlier month a customer can be placed in a bucket from facts known later. Kept as is for v1; not for historical features before 2026-08-31. The input has `known_from: 2026-08-31`, so the runner refuses earlier dates, and while the send log ends in 2026-05 a real run gives no rows.
- The message types table gives each message its type from names ranked with evidence up to the end of its own build (a retrospective lookup), and its types are a draft that no CRM manager checked. Descriptive use only; not for features as of an earlier date. Neither input has a known date.
- A window exists only for a month with at least one send. The old script also made a window for a month with no sends (its rows would all be look-back rows). Not seen in the send log; not checked.
- `types_version` is the text `r6-types-1`, the constant of the old Python code, written in the SQL. A new type list needs a new value there.
- A message is a distinct send day, channel and message id for a customer, so a message in the send log twice or under two send log ids counts once (the old script said the same about the doubled load of 2026-02-01).
- The message types table is read as one row for each channel and message id, as the old builder did; if it holds two rows for one message, the counts double. Not checked on real data.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `window_month` | 2026-11-01 | 2026-10-23 | 2026-09-22 |
| `window_end` | 2026-11-01 | 2026-10-23 | 2026-09-22 |
| `window_complete` | true | false | false |
| `lookback_start` | 2026-11-01 | 2026-10-23 | 2026-09-22 |
| `lookback_days` | 1 | 3 | 0 |
| `channel` | OG | DOTCOM | STORE |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `sent_in_window` | true | false | false |
| `messages_any` | 1 | 3 | 0 |
| `messages_batch` | 1 | 3 | 0 |
| `messages_trigger` | 1 | 3 | 0 |
| `messages_untyped` | 1 | 3 | 0 |
| `messages_internal_test` | 1 | 3 | 0 |
| `messages_typed_by_cooccurrence` | 1 | 3 | 0 |
| `send_days` | 1 | 3 | 0 |
| `lookback_messages` | 1 | 3 | 0 |
| `batch_deals_message_count` | 1 | 3 | 0 |
| `batch_seasonal_message_count` | 1 | 3 | 0 |
| `batch_category_story_message_count` | 1 | 3 | 0 |
| `batch_membership_message_count` | 1 | 3 | 0 |
| `batch_marketplace_message_count` | 1 | 3 | 0 |
| `other_batch_message_count` | 1 | 3 | 0 |
| `browse_cart_trigger_message_count` | 1 | 3 | 0 |
| `onboarding_trigger_message_count` | 1 | 3 | 0 |
| `replenishment_trigger_message_count` | 1 | 3 | 0 |
| `membership_trigger_message_count` | 1 | 3 | 0 |
| `life_stage_trigger_message_count` | 1 | 3 | 0 |
| `other_trigger_message_count` | 1 | 3 | 0 |
| `types_version` | syn_types_versio_1 | syn_types_versio_2 | syn_types_versio_3 |
| `first_batch_day` | 2026-11-01 | 2026-10-23 | 2026-09-22 |
| `first_day_batch_deals` | 2026-11-01 | 2026-10-23 | 2026-09-22 |
| `first_day_batch_seasonal` | 2026-11-01 | 2026-10-23 | 2026-09-22 |
| `first_day_batch_category_story` | 2026-11-01 | 2026-10-23 | 2026-09-22 |
| `first_day_batch_membership` | 2026-11-01 | 2026-10-23 | 2026-09-22 |
| `first_day_batch_marketplace` | 2026-11-01 | 2026-10-23 | 2026-09-22 |
| `first_day_batch_other` | 2026-11-01 | 2026-10-23 | 2026-09-22 |

## Evidence

- TABLES: `4c9d50ad-e164-4cfb-842f-e001439ffab7` (dataset metadata query).
- COLUMNS: `3b09b2ef-a05f-43d7-ab5d-121ad657bf6f` (dataset metadata query).
- COLUMN_FIELD_PATHS: `7f93efb6-97db-4c65-9cad-bdc3ed80ee36` (dataset metadata query).
- TABLE_OPTIONS: `776804fe-79ec-42c8-95a4-8ac5c3a0f002` (dataset metadata query).
- PARTITIONS: `d9656a29-137a-4f55-a6ee-d3a45d05e13c` (dataset metadata query).
- VIEWS: `cb209182-63b2-4c23-bae2-b76d783fca57` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
