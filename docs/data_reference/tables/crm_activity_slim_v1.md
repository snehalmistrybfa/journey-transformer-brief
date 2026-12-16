# wmt-rev-cdi-prod.campaign_raw.crm_activity_slim_v1

- **Logical names:** `crm_activity_slim@1`, `raw.crm_activity_slim@1`
- **Layer/status:** raw / migrated_copy_only; BigQuery: **CLONE**.
- **What a row means:** One row for each CRM event in the Hive table `daily_crm_activity` (email and push, from 2026-05-16 on): planning events, Braze sends, deliveries, opens, clicks and the like, with the send log id of the customer, the message id and the Braze ids.
- **Declared grain:** activity_date, vehicle, activity_type, data_source, campaign_send_log_id, message_id, timestamp. This is not a uniqueness test.
- **Partition / cluster:** activity_date / vehicle, activity_type.
- **Coverage:** 2024-12-01 to 2026-11-17, daily (partition IDs). Gaps: 1 gap(s): 2025-12-01 to 2026-05-02 missing.
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** 360,585,390,210 rows, 91.8 TB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/crm_activity_slim/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2024-12-01 (column `activity_date`) |
| Last date | 2026-11-17 |
| Cadence | daily (partition IDs) |
| Gaps | 1 gap(s): 2025-12-01 to 2026-05-02 missing |
| Size of the date range | 564 partitions |
| Other date columns | none |
| Known lag | 1 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 1fe12f90-0dfb-4494-ab2a-0a59384357ab) |

## Lineage

BigQuery description: "Slim copy of Hive crm_datasets_prod.daily_crm_activity, layout v2 (pcid, hem, campaign/canvas/message ids). Customer-level: stays in BigQuery."

- Upstream: [wmt-rev-cdi-prod.spark_hive_access_scratch.crm_activity_slim](crm_activity_slim.md).
- Downstream: [wmt-rev-cdi-prod.campaign_raw.campaign_send_history_v1](campaign_send_history_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_raw.campaign_send_history_v4](campaign_send_history_v4.md).
- Downstream: [wmt-rev-cdi-prod.campaign_raw.crm_engagement_daily_v1](crm_engagement_daily_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `activity_date` | DATE | From the name: activity date. | not profiled | not profiled | — | nullable, partition column |
| `tenant_id` | STRING | Tenant id | not profiled | not profiled | — | nullable |
| `date_string` | STRING | Date string | not profiled | not profiled | — | nullable |
| `vehicle` | STRING | Vehicle | not profiled | not profiled | — | nullable, cluster column 1 |
| `activity_type` | STRING | Activity type | not profiled | not profiled | — | nullable, cluster column 2 |
| `data_source` | STRING | Data source | not profiled | not profiled | — | nullable |
| `timestamp` | INT64 | Timestamp | not profiled | not profiled | — | nullable |
| `campaign_send_log_id` | STRING | This is the normalized identifier for a campaign send-log record. | not profiled | not profiled | — | nullable |
| `hashed_email` | STRING | Hashed email from the customer identifiers, falling back to the event attributes when it is missing there. | not profiled | not profiled | — | nullable |
| `campaign_id` | STRING | This identifies the campaign associated with the record. | not profiled | not profiled | — | nullable |
| `canvas_id` | STRING | Canvas id | not profiled | not profiled | — | nullable |
| `canvas_variation_id` | STRING | Canvas variation id | not profiled | not profiled | — | nullable |
| `variation_id` | STRING | Variation id | not profiled | not profiled | — | nullable |
| `step_id` | STRING | Step id | not profiled | not profiled | — | nullable |
| `message_id` | STRING | Braze message_id | not profiled | not profiled | — | nullable |
| `dispatch_id` | STRING | Dispatch id | not profiled | not profiled | — | nullable |
| `type` | STRING | Type | not profiled | not profiled | — | nullable |
| `event_group_id` | STRING | Identifier of the group recorded in the source event attributes. | not profiled | not profiled | — | nullable |
| `event_batch_id` | STRING | Identifier of the batch recorded in the source event attributes. | not profiled | not profiled | — | nullable |
| `event_status_code` | STRING | Status code recorded in the source event attributes. | not profiled | not profiled | — | nullable |
| `event_prediction_date` | STRING | Prediction date recorded as text in the source event attributes. | not profiled | not profiled | — | nullable |
| `event_prediction_hour` | STRING | Hour recorded for the prediction in the source event attributes. | not profiled | not profiled | — | nullable |
| `schedule_date` | STRING | Schedule date | not profiled | not profiled | — | nullable |
| `device_current_run_id` | STRING | Identifier of the current run recorded in the activity's device attributes. | not profiled | not profiled | — | nullable |
| `device_current_load_date` | STRING | Current load date recorded in the activity's device attributes, stored as supplied by the source. | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated v1 table is not replaced.
- OWNER DECISION: this is a copy of a Hive table made by a script outside the pipeline, not a daily history that the pipeline can rebuild. Its rows are known from the day the copy ran (not recorded here), not from the dates inside the rows. Not for historical features before that day.
- A date filter on `activity_date` is required by the table; one day of two columns reads about 8 GB.
- The old build notes mention copy gaps (about 2026-09-21 to 2026-10-08) that were to be filled later; this slice did not check which days exist.
- The table holds a hashed email address (`hashed_email`) and send log ids for every row: customer-level data that stays in BigQuery.
- The log ends where Hive was copied; the table has a different layout from `raw.crm_activity_daily` (one row for each event, not a daily count).
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `activity_date` | 2026-11-17 | 2026-11-08 | 2026-10-08 |
| `tenant_id` | syn_tenant_id_1 | syn_tenant_id_2 | syn_tenant_id_3 |
| `date_string` | syn_date_string_1 | syn_date_string_2 | syn_date_string_3 |
| `vehicle` | syn_vehicle_1 | syn_vehicle_2 | syn_vehicle_3 |
| `activity_type` | syn_activity_typ_1 | syn_activity_typ_2 | syn_activity_typ_3 |
| `data_source` | syn_data_source_1 | syn_data_source_2 | syn_data_source_3 |
| `timestamp` | 1 | 3 | 0 |
| `campaign_send_log_id` | syn_campaign_sen_1 | syn_campaign_sen_2 | syn_campaign_sen_3 |
| `hashed_email` | syn_hashed_email_1 | syn_hashed_email_2 | syn_hashed_email_3 |
| `campaign_id` | SYN-CAMP-1 | SYN-CAMP-2 | SYN-CAMP-3 |
| `canvas_id` | syn_canvas_id_1 | syn_canvas_id_2 | syn_canvas_id_3 |
| `canvas_variation_id` | syn_canvas_varia_1 | syn_canvas_varia_2 | syn_canvas_varia_3 |
| `variation_id` | syn_variation_id_1 | syn_variation_id_2 | syn_variation_id_3 |
| `step_id` | syn_step_id_1 | syn_step_id_2 | syn_step_id_3 |
| `message_id` | SYN-MESS-1 | SYN-MESS-2 | SYN-MESS-3 |
| `dispatch_id` | syn_dispatch_id_1 | syn_dispatch_id_2 | syn_dispatch_id_3 |
| `type` | syn_type_1 | syn_type_2 | syn_type_3 |
| `event_group_id` | syn_event_group__1 | syn_event_group__2 | syn_event_group__3 |
| `event_batch_id` | syn_event_batch__1 | syn_event_batch__2 | syn_event_batch__3 |
| `event_status_code` | syn_event_status_1 | syn_event_status_2 | syn_event_status_3 |
| `event_prediction_date` | syn_event_predic_1 | syn_event_predic_2 | syn_event_predic_3 |
| `event_prediction_hour` | syn_event_predic_1 | syn_event_predic_2 | syn_event_predic_3 |
| `schedule_date` | syn_schedule_dat_1 | syn_schedule_dat_2 | syn_schedule_dat_3 |
| `device_current_run_id` | syn_device_curre_1 | syn_device_curre_2 | syn_device_curre_3 |
| `device_current_load_date` | syn_device_curre_1 | syn_device_curre_2 | syn_device_curre_3 |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
