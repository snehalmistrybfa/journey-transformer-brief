# wmt-rev-cdi-prod.campaign_features_level_1.campaign_exposure_daily_v1

- **Logical names:** `campaign_exposure_daily@1`
- **Layer/status:** features.level_1 / slice_versioned; BigQuery: **CLONE**.
- **What a row means:** For each day, channel and customer who was sent at least one push message that day: how many messages (in total and by campaign type, untyped, internal tests and typed through the visit co-occurrence name), and the time of the first message of each kind.
- **Declared grain:** day, channel, customer_id. This is not a uniqueness test.
- **Partition / cluster:** day / channel, customer_id.
- **Coverage:** 2026-06-01 to 2026-11-16, daily (partition IDs). Gaps: none (no missing day between first and last).
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** 3,491,118,739 rows, 660.2 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/features/level_1/campaign_exposure_daily/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2026-06-01 (column `day`) |
| Last date | 2026-11-16 |
| Cadence | daily (partition IDs) |
| Gaps | none (no missing day between first and last) |
| Size of the date range | 169 partitions |
| Other date columns | none |
| Known lag | 1 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | input `legacy.cce_idmap_precut_c0831_v1` known from 2026-08-31; input `raw.crm_message_campaign_names_window_b@1` known from 2026-11-17; input `raw.crm_campaign_name_types@1` known from 2026-11-17 |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 2fb1a33a-6e47-40b3-ba3a-f03fc42948e7) |

## Lineage

BigQuery description: "campaign_exposure_day_v1: customer x day x channel messages by campaign type (round 6 Plan B, cmp-mechanics). sql/90_campaign/100-102. No outcomes."

- Spec input `legacy.cce_idmap_precut_c0831_v1`. Lookback 0 days; known_from 2026-08-31.
- Spec input `raw.crm_activity_slim@1`. Lookback 0 days; known_from not set.
- Spec input `raw.crm_message_campaign_names_window_b@1`. Lookback 0 days; known_from 2026-11-17.
- Spec input `raw.crm_campaign_name_types@1`. Lookback 0 days; known_from 2026-11-17.
- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.campaign_exposure_day_v1](campaign_exposure_day_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `day` | DATE | Day | not profiled | not profiled | — | nullable, partition column |
| `channel` | STRING | vehicle: eml or push | not profiled | not profiled | — | nullable, cluster column 1 |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 2 |
| `key_source` | STRING | pcid (unique PCID map), hem_cas (email hash -> CAS 2026-04-20, unique owner) or both | not profiled | not profiled | — | nullable |
| `messages_any` | INT64 | Messages any | not profiled | not profiled | — | nullable |
| `messages_batch` | INT64 | Messages batch | not profiled | not profiled | — | nullable |
| `messages_trigger` | INT64 | Messages trigger | not profiled | not profiled | — | nullable |
| `messages_untyped` | INT64 | own type (decision 2026-11-18 00:59): no name, or a name with no type; not internal tests | not profiled | not profiled | — | nullable |
| `messages_internal_test` | INT64 | Messages internal test | not profiled | not profiled | — | nullable |
| `messages_typed_by_cooccurrence` | INT64 | Messages typed by cooccurrence | not profiled | not profiled | — | nullable |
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
| `first_any_timestamp` | TIMESTAMP | First any timestamp | not profiled | not profiled | — | nullable |
| `first_batch_timestamp` | TIMESTAMP | First batch timestamp | not profiled | not profiled | — | nullable |
| `first_trigger_timestamp` | TIMESTAMP | First trigger timestamp | not profiled | not profiled | — | nullable |
| `first_untyped_timestamp` | TIMESTAMP | First untyped timestamp | not profiled | not profiled | — | nullable |
| `copy_gap_day` | BOOL | day copied in the late gap fill: 2026-09-21..10-09, 11-03, 11-04 | not profiled | not profiled | — | nullable |
| `types_version` | STRING | Types version | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated v1 table is not replaced. Sample build only: see the known issues.
- NOT a v1 rebuild of the migrated table. The migrated v1 table stays the real one and this build must not fill it. Differences: (1) only customers of buckets 0-9 are read; (2) the customer comes from the frozen pre-cut id map (`cce_idmap_precut_c0831_v1`), not from the old all-ids pcid map in the scratch dataset, which has no new name and which the leak guard bans (no proven date before the cut); (3) the old email-hash fallback is not built, so `key_source` is always `pcid` and customers that the old table reached only by email hash have no row; (4) a send log id counts as unique when it points to one customer inside buckets 0-9, not across all buckets; (5) `copy_gap_day` is NULL; (6) only push is read.
- The old SQL also read the customer attribute snapshot `wmt-mnm-core-intel.cds_core.cas_attribute_snapshot_20260420_propensity` (email hash to customer). It is in another project and cannot be a declared input here. The inventory listed only the slim copy, the name types and the window B names; the id map inputs were missing from it.
- `copy_gap_day` is written as NULL, not FALSE. The old table flagged the days copied late (2026-09-21 to 2026-10-09, 2026-11-03 and 2026-11-04) with a list of dates passed in by the Python script; a build file may not carry dates. A row on those days is not marked.
- Push only, as the migrated table (the old runner default; the old notes say it holds push only, 2026-06-01 to 2026-11-16). Email sends are not read.
- The slim copy has gaps (the old notes name about 2026-09-21 to 2026-10-08, copied late). A gap day has no row: it is absent, not zero. Its README says it starts on 2026-05-16, but dry runs read data on 2024-12-05 (7.29 GB) and 2026-03-02 to 08 read 0.16 GB (only the small fixed inputs, so the slim copy is empty there). Which days the slim copy holds was not checked beyond these dry runs.
- The window B message names exist for the months of the old run (2026-06 on). A send on a day outside those months finds no name and is counted as untyped (`messages_untyped`), not as unknown.
- OWNER DECISION: the id map is frozen at the 2026-08-31 cut (cce_idmap_precut_c0831_v1) and is applied to every day. For an earlier day a customer can be matched from facts known later. Kept as is for v1; not for historical features before 2026-08-31. The input has `known_from: 2026-08-31`, so the runner refuses earlier days.
- Retrospective lookup: the message names table ranks names from visit or click evidence up to the end of its own build, and the name types are a draft that no CRM manager checked. Descriptive use only; not for features as of an earlier day. These two inputs have `known_from: 2026-11-17` (the day after the names evidence ends, 2026-11-16), so the runner refuses any day before 2026-11-17; the old run 2026-06-01..2026-11-16 and the dry-run windows of August cannot be run as builds. The copy day of the slim partitions is not recorded.
- The day is the activity date, the UTC date of the send time (the old note); a push sent late in the evening in the US belongs to the next day. The first-send times are UTC.
- A message is a distinct day and Braze id set (message, campaign, canvas, step) for a customer. If the name types table holds two rows for one upper-case name, the counts double (its grain is a guess; not checked).
- `types_version` is the text `r6-types-1`, the constant of the old Python code, written in the SQL.
- Parity grade KNOWN-DIFF by owner decision (DECISIONS.md 2026-12-15; d1all record, 2026-09-07..13, buckets 0-9). Cause: the frozen id map (the owner's choice; the old rows were keyed through the November map, which the leak guard bans) plus the old email-hash fallback (C2: the new build has no such fallback). Measured C2 counts: missing_in_new 61,966 = 61,559 old key_source pcid + 406 hem_cas + 1 both; missing_in_old 215,871; 51,602 changed rows, of which all 22,508 key_source differences are old hem_cas (22,470) or both (38) rows. The id-map share of the difference is NOT measured: the table keeps no send log id and the slim activity copy it reads has no old customer id, so no key can be traced to send rows (jobs/d3_fails2). The grader pins the exact counts, window and build (tools/parity_grader.py `DECISIONS`); any other number is a FAIL. The compare itself stays strict.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `day` | 2026-11-16 | 2026-11-07 | 2026-10-07 |
| `channel` | OG | DOTCOM | STORE |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `key_source` | syn_key_source_1 | syn_key_source_2 | syn_key_source_3 |
| `messages_any` | 1 | 3 | 0 |
| `messages_batch` | 1 | 3 | 0 |
| `messages_trigger` | 1 | 3 | 0 |
| `messages_untyped` | 1 | 3 | 0 |
| `messages_internal_test` | 1 | 3 | 0 |
| `messages_typed_by_cooccurrence` | 1 | 3 | 0 |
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
| `first_any_timestamp` | 2026-11-16 10:10:00 | 2026-11-07 10:11:00 | 2026-10-07 10:12:00 |
| `first_batch_timestamp` | 2026-11-16 10:10:00 | 2026-11-07 10:11:00 | 2026-10-07 10:12:00 |
| `first_trigger_timestamp` | 2026-11-16 10:10:00 | 2026-11-07 10:11:00 | 2026-10-07 10:12:00 |
| `first_untyped_timestamp` | 2026-11-16 10:10:00 | 2026-11-07 10:11:00 | 2026-10-07 10:12:00 |
| `copy_gap_day` | true | false | false |
| `types_version` | syn_types_versio_1 | syn_types_versio_2 | syn_types_versio_3 |

## Evidence

- TABLES: `4c9d50ad-e164-4cfb-842f-e001439ffab7` (dataset metadata query).
- COLUMNS: `3b09b2ef-a05f-43d7-ab5d-121ad657bf6f` (dataset metadata query).
- COLUMN_FIELD_PATHS: `7f93efb6-97db-4c65-9cad-bdc3ed80ee36` (dataset metadata query).
- TABLE_OPTIONS: `776804fe-79ec-42c8-95a4-8ac5c3a0f002` (dataset metadata query).
- PARTITIONS: `d9656a29-137a-4f55-a6ee-d3a45d05e13c` (dataset metadata query).
- VIEWS: `cb209182-63b2-4c23-bae2-b76d783fca57` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
