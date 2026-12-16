# wmt-rev-cdi-prod.spark_hive_access_scratch.crm_activity_slim

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2024-12-01 to 2026-11-17, daily (partition IDs). Gaps: 1 gap(s): 2025-12-01 to 2026-05-02 missing.
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 360,585,390,210 rows, 91.8 TB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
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
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-11-17 |
| Last changed in BigQuery | 2026-11-19 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 1193fac4-8762-48b4-bbd8-f68d7f8264b7) |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_raw.crm_activity_slim_v1](crm_activity_slim_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `activity_date` | DATE | From the name: activity date. | not profiled | not profiled | — | nullable, partition column |
| `tenant_id` | STRING | Tenant id | not profiled | not profiled | — | nullable |
| `date_string` | STRING | Date string | not profiled | not profiled | — | nullable |
| `vehicle` | STRING | Vehicle | not profiled | not profiled | — | nullable, cluster column 1 |
| `activity_type` | STRING | predicted, ineligible or activated | not profiled | not profiled | — | nullable, cluster column 2 |
| `data_source` | STRING | crm_ai, p13n_ae, braze, ... | not profiled | not profiled | — | nullable |
| `ts` | INT64 | Timestamp | not profiled | not profiled | — | nullable |
| `pcid` | STRING | This is the normalized identifier for a campaign send-log record. | not profiled | not profiled | — | nullable |
| `hem` | STRING | Hashed email value carried through from the marketing eligibility source. | not profiled | not profiled | — | nullable |
| `campaign_id` | STRING | This identifies the campaign associated with the record. | not profiled | not profiled | — | nullable |
| `canvas_id` | STRING | Canvas id | not profiled | not profiled | — | nullable |
| `canvas_variation_id` | STRING | Canvas variation id | not profiled | not profiled | — | nullable |
| `variation_id` | STRING | Variation id | not profiled | not profiled | — | nullable |
| `step_id` | STRING | Step id | not profiled | not profiled | — | nullable |
| `message_id` | STRING | Braze message_id | not profiled | not profiled | — | nullable |
| `dispatch_id` | STRING | Dispatch id | not profiled | not profiled | — | nullable |
| `type` | STRING | Type | not profiled | not profiled | — | nullable |
| `ev_group_id` | STRING | Identifier of the group recorded in the source event attributes. | not profiled | not profiled | — | nullable |
| `ev_batch_id` | STRING | Identifier of the batch recorded in the source event attributes. | not profiled | not profiled | — | nullable |
| `ev_status_code` | STRING | Status code recorded in the source event attributes. | not profiled | not profiled | — | nullable |
| `ev_prediction_ds` | STRING | Prediction date recorded as text in the source event attributes. | not profiled | not profiled | — | nullable |
| `ev_prediction_hour` | STRING | Hour recorded for the prediction in the source event attributes. | not profiled | not profiled | — | nullable |
| `schedule_date` | STRING | Schedule date | not profiled | not profiled | — | nullable |
| `dev_curr_run_id` | STRING | Identifier of the current run recorded in the activity's device attributes. | not profiled | not profiled | — | nullable |
| `dev_curr_load_date` | STRING | Current load date recorded in the activity's device attributes, stored as supplied by the source. | not profiled | not profiled | — | nullable |

## Quirks and traps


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
| `ts` | 1 | 3 | 0 |
| `pcid` | syn_pcid_1 | syn_pcid_2 | syn_pcid_3 |
| `hem` | syn_hem_1 | syn_hem_2 | syn_hem_3 |
| `campaign_id` | SYN-CAMP-1 | SYN-CAMP-2 | SYN-CAMP-3 |
| `canvas_id` | syn_canvas_id_1 | syn_canvas_id_2 | syn_canvas_id_3 |
| `canvas_variation_id` | syn_canvas_varia_1 | syn_canvas_varia_2 | syn_canvas_varia_3 |
| `variation_id` | syn_variation_id_1 | syn_variation_id_2 | syn_variation_id_3 |
| `step_id` | syn_step_id_1 | syn_step_id_2 | syn_step_id_3 |
| `message_id` | SYN-MESS-1 | SYN-MESS-2 | SYN-MESS-3 |
| `dispatch_id` | syn_dispatch_id_1 | syn_dispatch_id_2 | syn_dispatch_id_3 |
| `type` | syn_type_1 | syn_type_2 | syn_type_3 |
| `ev_group_id` | syn_ev_group_id_1 | syn_ev_group_id_2 | syn_ev_group_id_3 |
| `ev_batch_id` | syn_ev_batch_id_1 | syn_ev_batch_id_2 | syn_ev_batch_id_3 |
| `ev_status_code` | syn_ev_status_co_1 | syn_ev_status_co_2 | syn_ev_status_co_3 |
| `ev_prediction_ds` | syn_ev_predictio_1 | syn_ev_predictio_2 | syn_ev_predictio_3 |
| `ev_prediction_hour` | syn_ev_predictio_1 | syn_ev_predictio_2 | syn_ev_predictio_3 |
| `schedule_date` | syn_schedule_dat_1 | syn_schedule_dat_2 | syn_schedule_dat_3 |
| `dev_curr_run_id` | syn_dev_curr_run_1 | syn_dev_curr_run_2 | syn_dev_curr_run_3 |
| `dev_curr_load_date` | syn_dev_curr_loa_1 | syn_dev_curr_loa_2 | syn_dev_curr_loa_3 |

## Evidence

- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
