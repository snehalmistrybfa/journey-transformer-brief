# wmt-mnm-core-intel.cds_core.crm_activity

- **Logical names:** `legacy.crm_activity`
- **Layer/status:** — / —; BigQuery: **BASE TABLE**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** date_string / —.
- **Coverage:** 2025-12-01 to 2026-05-15, daily (partition IDs). Gaps: none (no missing day between first and last).
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** not readable from `__TABLES__` (other project); see the dates section.
- **Spec:** None matched.
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2025-12-01 (column `date_string`) |
| Last date | 2026-05-15 |
| Cadence | daily (partition IDs) |
| Gaps | none (no missing day between first and last) |
| Size of the date range | 166 partitions |
| Other date columns | none |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | unknown |
| Last changed in BigQuery | unknown |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job prior run, see profile_data/partitions.tsv) |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_raw.crm_activity_daily_v1](crm_activity_daily_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job ff8e112e-643d-4d2a-afd6-5f428c26156e). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `ts` | INT64 | Timestamp | not profiled | not profiled | — | nullable |
| `message_attrs` | STRUCT<key_value ARRAY<STRUCT<key STRING, value STRING>>> | From the name: message attrs. | not profiled | not profiled | — | nullable |
| `customer_ids` | STRUCT<key_value ARRAY<STRUCT<key STRING, value STRING>>> | From the name: customer ids. | not profiled | not profiled | — | nullable |
| `event_attrs` | STRUCT<key_value ARRAY<STRUCT<key STRING, value STRING>>> | From the name: event attrs. | not profiled | not profiled | — | nullable |
| `device_attrs` | STRUCT<key_value ARRAY<STRUCT<key STRING, value STRING>>> | From the name: device attrs. | not profiled | not profiled | — | nullable |
| `metrics` | STRUCT<key_value ARRAY<STRUCT<key STRING, value FLOAT64>>> | From the name: metrics. | not profiled | not profiled | — | nullable |
| `date_string` | DATE | Date string | not profiled | not profiled | — | nullable, partition column |
| `vehicle` | STRING | Vehicle | not profiled | not profiled | — | nullable |
| `activity_type` | STRING | predicted, ineligible or activated | not profiled | not profiled | — | nullable |
| `data_source` | STRING | crm_ai, p13n_ae, braze, ... | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `ts` | 1 | 3 | 0 |
| `message_attrs` | (struct) | (struct) | (struct) |
| `customer_ids` | (struct) | (struct) | (struct) |
| `event_attrs` | (struct) | (struct) | (struct) |
| `device_attrs` | (struct) | (struct) | (struct) |
| `metrics` | (struct) | (struct) | (struct) |
| `date_string` | 2026-05-15 | 2026-05-06 | 2026-04-05 |
| `vehicle` | syn_vehicle_1 | syn_vehicle_2 | syn_vehicle_3 |
| `activity_type` | syn_activity_typ_1 | syn_activity_typ_2 | syn_activity_typ_3 |
| `data_source` | syn_data_source_1 | syn_data_source_2 | syn_data_source_3 |

## Evidence

- TABLES: `835f348f-103d-475f-9be0-8563293f102a` (dataset metadata query).
- COLUMNS: `89a36022-2d7f-458f-b1a3-35433a26fd48` (dataset metadata query).
- COLUMN_FIELD_PATHS: `48981871-b798-4bc9-9a93-fd51362a20a3` (dataset metadata query).
- TABLE_OPTIONS: `e06ce2e0-c4e1-433a-838f-8ff78dde369c` (dataset metadata query).
- PARTITIONS: `1c87681c-3199-4c18-9474-8e1d6caf3d6a` (dataset metadata query).
- VIEWS: `7292c247-e358-408a-9325-dd0854e0a94e` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
