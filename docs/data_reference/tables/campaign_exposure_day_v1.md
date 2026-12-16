# wmt-rev-cdi-prod.persona_labeling_campaign.campaign_exposure_day_v1

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2026-06-01 to 2026-11-16, daily (partition IDs). Gaps: none (no missing day between first and last).
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 3,491,118,739 rows, 660.2 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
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
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-11-18 |
| Last changed in BigQuery | 2026-11-18 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 62a2e7e7-8ebc-4b5a-9733-70e69c6ef34d) |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_features_level_1.campaign_exposure_daily_v1](campaign_exposure_daily_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `day` | DATE | Day | not profiled | not profiled | — | nullable, partition column |
| `channel` | STRING | vehicle: eml or push | not profiled | not profiled | — | nullable, cluster column 1 |
| `cust_uniq_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 2 |
| `key_source` | STRING | pcid (unique PCID map), hem_cas (email hash -> CAS 2026-04-20, unique owner) or both | not profiled | not profiled | — | nullable |
| `messages_any` | INT64 | Messages any | not profiled | not profiled | — | nullable |
| `messages_batch` | INT64 | Messages batch | not profiled | not profiled | — | nullable |
| `messages_trigger` | INT64 | Messages trigger | not profiled | not profiled | — | nullable |
| `messages_untyped` | INT64 | own type (decision 2026-11-18 00:59): no name, or a name with no type; not internal tests | not profiled | not profiled | — | nullable |
| `messages_internal_test` | INT64 | Messages internal test | not profiled | not profiled | — | nullable |
| `messages_typed_by_cooccurrence` | INT64 | Messages typed by cooccurrence | not profiled | not profiled | — | nullable |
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
| `first_any_ts` | TIMESTAMP | First any timestamp | not profiled | not profiled | — | nullable |
| `first_batch_ts` | TIMESTAMP | First batch timestamp | not profiled | not profiled | — | nullable |
| `first_trigger_ts` | TIMESTAMP | First trigger timestamp | not profiled | not profiled | — | nullable |
| `first_untyped_ts` | TIMESTAMP | First untyped timestamp | not profiled | not profiled | — | nullable |
| `copy_gap_day` | BOOL | day copied in the late gap fill: 2026-09-21..10-09, 11-03, 11-04 | not profiled | not profiled | — | nullable |
| `types_version` | STRING | Types version | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `day` | 2026-11-16 | 2026-11-07 | 2026-10-07 |
| `channel` | OG | DOTCOM | STORE |
| `cust_uniq_id` | 1 | 3 | 0 |
| `key_source` | syn_key_source_1 | syn_key_source_2 | syn_key_source_3 |
| `messages_any` | 1 | 3 | 0 |
| `messages_batch` | 1 | 3 | 0 |
| `messages_trigger` | 1 | 3 | 0 |
| `messages_untyped` | 1 | 3 | 0 |
| `messages_internal_test` | 1 | 3 | 0 |
| `messages_typed_by_cooccurrence` | 1 | 3 | 0 |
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
| `first_any_ts` | 2026-11-16 10:10:00 | 2026-11-07 10:11:00 | 2026-10-07 10:12:00 |
| `first_batch_ts` | 2026-11-16 10:10:00 | 2026-11-07 10:11:00 | 2026-10-07 10:12:00 |
| `first_trigger_ts` | 2026-11-16 10:10:00 | 2026-11-07 10:11:00 | 2026-10-07 10:12:00 |
| `first_untyped_ts` | 2026-11-16 10:10:00 | 2026-11-07 10:11:00 | 2026-10-07 10:12:00 |
| `copy_gap_day` | true | false | false |
| `types_version` | syn_types_versio_1 | syn_types_versio_2 | syn_types_versio_3 |

## Evidence

- TABLES: `773b42e7-d16d-4516-8f60-ab1ab2ac089d` (dataset metadata query).
- COLUMNS: `6803b089-5f44-4930-9fc0-9d16f6553e18` (dataset metadata query).
- COLUMN_FIELD_PATHS: `5c8cb28c-f1fd-4a5f-a393-5cb5db1cf073` (dataset metadata query).
- TABLE_OPTIONS: `2ead557b-3918-4f32-8cf4-59276b76599e` (dataset metadata query).
- PARTITIONS: `1fbce3ed-5d49-49c9-be88-5331e9283eb5` (dataset metadata query).
- VIEWS: `73ef7705-e502-461b-858d-0e2dd8c2d81a` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
