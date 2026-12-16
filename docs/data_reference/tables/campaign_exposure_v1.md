# wmt-rev-cdi-prod.persona_labeling_campaign.campaign_exposure_v1

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2025-12-01 to 2026-11-01, monthly (partition IDs). Gaps: none (no missing month between first and last).
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 1,077,400,222 rows, 251.9 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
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
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-11-18 |
| Last changed in BigQuery | 2026-11-18 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 62a2e7e7-8ebc-4b5a-9733-70e69c6ef34d) |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_features_level_1.campaign_exposure_monthly_v1](campaign_exposure_monthly_v1.md).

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
| `cust_uniq_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 2 |
| `sent_in_window` | BOOL | at least one message of any kind on this channel in the window | not profiled | not profiled | — | nullable |
| `messages_any` | INT64 | messages in the window: distinct send day x message_id | not profiled | not profiled | — | nullable |
| `messages_batch` | INT64 | Messages batch | not profiled | not profiled | — | nullable |
| `messages_trigger` | INT64 | Messages trigger | not profiled | not profiled | — | nullable |
| `messages_untyped` | INT64 | no campaign type: no name, name not in the dimension, or no type | not profiled | not profiled | — | nullable |
| `messages_internal_test` | INT64 | Messages internal test | not profiled | not profiled | — | nullable |
| `messages_typed_by_cooccurrence` | INT64 | typed through the visit co-occurrence name; drop for a sensitivity check | not profiled | not profiled | — | nullable |
| `send_days` | INT64 | Send days | not profiled | not profiled | — | nullable |
| `lookback_messages` | INT64 | messages on this channel in the look-back (before the window) | not profiled | not profiled | — | nullable |
| `n_batch_deals` | INT64 | The number of batch campaign messages classified as deals for the customer in the table's day or monthly period. | not profiled | not profiled | — | nullable |
| `n_batch_seasonal` | INT64 | The number of batch campaign messages classified as seasonal for the customer in the table's day or monthly period. | not profiled | not profiled | — | nullable |
| `n_batch_category_story` | INT64 | The number of batch campaign messages classified as category stories for the customer in the table's day or monthly period. | not profiled | not profiled | — | nullable |
| `n_batch_membership` | INT64 | The number of batch campaign messages classified as membership for the customer in the table's day or monthly period. | not profiled | not profiled | — | nullable |
| `n_batch_marketplace` | INT64 | The number of batch campaign messages classified as marketplace for the customer in the table's day or monthly period. | not profiled | not profiled | — | nullable |
| `n_batch_other` | INT64 | The number of batch campaign messages classified as other for the customer in the table's day or monthly period. | not profiled | not profiled | — | nullable |
| `n_trigger_browse_cart` | INT64 | Counts customer campaign messages classified as browse or cart triggers in the table's day or window. | not profiled | not profiled | — | nullable |
| `n_trigger_onboarding` | INT64 | Counts customer campaign messages classified as onboarding triggers in the table's day or window. | not profiled | not profiled | — | nullable |
| `n_trigger_replenish` | INT64 | Counts customer campaign messages classified as replenishment triggers in the table's day or window. | not profiled | not profiled | — | nullable |
| `n_trigger_membership` | INT64 | Counts customer campaign messages classified as membership triggers in the table's day or window. | not profiled | not profiled | — | nullable |
| `n_trigger_life_stage` | INT64 | Counts customer campaign messages classified as life-stage triggers in the table's day or window. | not profiled | not profiled | — | nullable |
| `n_trigger_other` | INT64 | Counts customer campaign messages classified as other triggers in the table's day or window. | not profiled | not profiled | — | nullable |
| `types_version` | STRING | Types version | not profiled | not profiled | — | nullable |
| `first_batch_day` | DATE | First batch day | not profiled | not profiled | — | nullable |
| `first_day_batch_deals` | DATE | First day batch deals | not profiled | not profiled | — | nullable |
| `first_day_batch_seasonal` | DATE | First day batch seasonal | not profiled | not profiled | — | nullable |
| `first_day_batch_category_story` | DATE | First day batch category story | not profiled | not profiled | — | nullable |
| `first_day_batch_membership` | DATE | First day batch membership | not profiled | not profiled | — | nullable |
| `first_day_batch_marketplace` | DATE | First day batch marketplace | not profiled | not profiled | — | nullable |
| `first_day_batch_other` | DATE | First day batch other | not profiled | not profiled | — | nullable |

## Quirks and traps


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
| `cust_uniq_id` | 1 | 3 | 0 |
| `sent_in_window` | true | false | false |
| `messages_any` | 1 | 3 | 0 |
| `messages_batch` | 1 | 3 | 0 |
| `messages_trigger` | 1 | 3 | 0 |
| `messages_untyped` | 1 | 3 | 0 |
| `messages_internal_test` | 1 | 3 | 0 |
| `messages_typed_by_cooccurrence` | 1 | 3 | 0 |
| `send_days` | 1 | 3 | 0 |
| `lookback_messages` | 1 | 3 | 0 |
| `n_batch_deals` | 1 | 3 | 0 |
| `n_batch_seasonal` | 1 | 3 | 0 |
| `n_batch_category_story` | 1 | 3 | 0 |
| `n_batch_membership` | 1 | 3 | 0 |
| `n_batch_marketplace` | 1 | 3 | 0 |
| `n_batch_other` | 1 | 3 | 0 |
| `n_trigger_browse_cart` | 1 | 3 | 0 |
| `n_trigger_onboarding` | 1 | 3 | 0 |
| `n_trigger_replenish` | 1 | 3 | 0 |
| `n_trigger_membership` | 1 | 3 | 0 |
| `n_trigger_life_stage` | 1 | 3 | 0 |
| `n_trigger_other` | 1 | 3 | 0 |
| `types_version` | syn_types_versio_1 | syn_types_versio_2 | syn_types_versio_3 |
| `first_batch_day` | 2026-11-01 | 2026-10-23 | 2026-09-22 |
| `first_day_batch_deals` | 2026-11-01 | 2026-10-23 | 2026-09-22 |
| `first_day_batch_seasonal` | 2026-11-01 | 2026-10-23 | 2026-09-22 |
| `first_day_batch_category_story` | 2026-11-01 | 2026-10-23 | 2026-09-22 |
| `first_day_batch_membership` | 2026-11-01 | 2026-10-23 | 2026-09-22 |
| `first_day_batch_marketplace` | 2026-11-01 | 2026-10-23 | 2026-09-22 |
| `first_day_batch_other` | 2026-11-01 | 2026-10-23 | 2026-09-22 |

## Evidence

- TABLES: `773b42e7-d16d-4516-8f60-ab1ab2ac089d` (dataset metadata query).
- COLUMNS: `6803b089-5f44-4930-9fc0-9d16f6553e18` (dataset metadata query).
- COLUMN_FIELD_PATHS: `5c8cb28c-f1fd-4a5f-a393-5cb5db1cf073` (dataset metadata query).
- TABLE_OPTIONS: `2ead557b-3918-4f32-8cf4-59276b76599e` (dataset metadata query).
- PARTITIONS: `1fbce3ed-5d49-49c9-be88-5331e9283eb5` (dataset metadata query).
- VIEWS: `73ef7705-e502-461b-858d-0e2dd8c2d81a` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
