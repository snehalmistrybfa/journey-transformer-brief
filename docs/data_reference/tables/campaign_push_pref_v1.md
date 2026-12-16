# wmt-rev-cdi-prod.persona_labeling_campaign.campaign_push_pref_v1

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2026-05-31 to 2026-11-17, irregular snapshots (6 dates, median 24 days apart) (partition IDs). Gaps: all dates: 2026-05-31, 2026-06-24, 2026-07-04, 2026-08-15, 2026-10-31, 2026-11-17.
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 622,236,724 rows, 52.3 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2026-05-31 (column `load_dt`) |
| Last date | 2026-11-17 |
| Cadence | irregular snapshots (6 dates, median 24 days apart) (partition IDs) |
| Gaps | all dates: 2026-05-31, 2026-06-24, 2026-07-04, 2026-08-15, 2026-10-31, 2026-11-17 |
| Size of the date range | 6 partitions |
| Other date columns | none |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-11-18 |
| Last changed in BigQuery | 2026-11-18 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 62a2e7e7-8ebc-4b5a-9733-70e69c6ef34d) |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_raw.crm_push_preferences_v1](crm_push_preferences_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `load_dt` | DATE | Load date | not profiled | not profiled | — | nullable, partition column |
| `load_date` | STRING | Original text value of the push preference load date. | not profiled | not profiled | — | nullable |
| `run_id` | STRING | Run id | not profiled | not profiled | — | nullable |
| `pcid` | STRING | This is the normalized identifier for a campaign send-log record. | not profiled | not profiled | — | nullable, cluster column 1 |
| `push_subscribe_ind` | INT64 | This indicates whether the customer is subscribed to push notifications for the eligibility load. | not profiled | not profiled | — | nullable |
| `ios_dev_lvl_push_subscribe_ind` | INT64 | Whether push notifications are subscribed to at the customer's iOS device level. | not profiled | not profiled | — | nullable |
| `android_dev_lvl_push_subscribe_ind` | INT64 | This indicates whether the customer's Android device is subscribed to push notifications. | not profiled | not profiled | — | nullable |
| `is_push_eligible` | BOOL | Is push eligible | not profiled | not profiled | — | nullable |
| `ios_app_ind` | INT64 | Whether the customer is indicated as having an iOS app. | not profiled | not profiled | — | nullable |
| `android_app_ind` | INT64 | This indicates whether the customer has the Android app. | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `load_dt` | 2026-11-17 | 2026-11-08 | 2026-10-08 |
| `load_date` | syn_load_date_1 | syn_load_date_2 | syn_load_date_3 |
| `run_id` | syn_run_id_1 | syn_run_id_2 | syn_run_id_3 |
| `pcid` | syn_pcid_1 | syn_pcid_2 | syn_pcid_3 |
| `push_subscribe_ind` | 1 | 3 | 0 |
| `ios_dev_lvl_push_subscribe_ind` | 1 | 3 | 0 |
| `android_dev_lvl_push_subscribe_ind` | 1 | 3 | 0 |
| `is_push_eligible` | true | false | false |
| `ios_app_ind` | 1 | 3 | 0 |
| `android_app_ind` | 1 | 3 | 0 |

## Evidence

- TABLES: `773b42e7-d16d-4516-8f60-ab1ab2ac089d` (dataset metadata query).
- COLUMNS: `6803b089-5f44-4930-9fc0-9d16f6553e18` (dataset metadata query).
- COLUMN_FIELD_PATHS: `5c8cb28c-f1fd-4a5f-a393-5cb5db1cf073` (dataset metadata query).
- TABLE_OPTIONS: `2ead557b-3918-4f32-8cf4-59276b76599e` (dataset metadata query).
- PARTITIONS: `1fbce3ed-5d49-49c9-be88-5331e9283eb5` (dataset metadata query).
- VIEWS: `73ef7705-e502-461b-858d-0e2dd8c2d81a` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
