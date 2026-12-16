# wmt-rev-cdi-prod.persona_labeling_campaign.segx_receiver_v1

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2025-12-01 to 2026-11-01, monthly partitions (partition IDs). Gaps: none (no missing month between first and last).
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 4,130,160,197 rows, 312.0 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2025-12-01 (column `first_send_dt`) |
| Last date | 2026-11-01 |
| Cadence | monthly partitions (partition IDs) |
| Gaps | none (no missing month between first and last) |
| Size of the date range | 12 partitions |
| Other date columns | none |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-11-19 |
| Last changed in BigQuery | 2026-11-20 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 62a2e7e7-8ebc-4b5a-9733-70e69c6ef34d) |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_raw.segment_r_campaign_receivers_v1](segment_r_campaign_receivers_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `campaign_id` | INT64 | This identifies the campaign associated with the record. | not profiled | not profiled | — | nullable, cluster column 1 |
| `cust_uniq_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 2 |
| `pcid_key` | STRING | This is the key for a campaign send-log identifier when no customer identifier is available. | not profiled | not profiled | — | nullable |
| `channel` | STRING | vehicle: eml or push | not profiled | not profiled | — | nullable |
| `first_send_dt` | DATE | First send date | not profiled | not profiled | — | nullable, partition column |
| `send_count` | INT64 | Send count | not profiled | not profiled | — | nullable |
| `keyed` | BOOL | Keyed | not profiled | not profiled | — | nullable |
| `send_source` | STRING | Send source | not profiled | not profiled | — | nullable |
| `code_version` | STRING | Code version | not profiled | not profiled | — | nullable |
| `built_at` | TIMESTAMP | Built at | not profiled | not profiled | — | nullable |
| `message_id_shared` | BOOL | Message id shared | not profiled | not profiled | — | nullable |
| `in_rebuilt_audience` | BOOL | In rebuilt audience | not profiled | not profiled | — | nullable |
| `audience_snapshot_dt` | DATE | Audience snapshot date | not profiled | not profiled | — | nullable |
| `audience_label_after_send` | BOOL | Audience label after send | not profiled | not profiled | — | nullable |
| `audience_bindings_version` | STRING | Audience bindings version | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `campaign_id` | SYN-CAMP-1 | SYN-CAMP-2 | SYN-CAMP-3 |
| `cust_uniq_id` | 1 | 3 | 0 |
| `pcid_key` | syn_pcid_key_1 | syn_pcid_key_2 | syn_pcid_key_3 |
| `channel` | OG | DOTCOM | STORE |
| `first_send_dt` | 2026-11-01 | 2026-10-23 | 2026-09-22 |
| `send_count` | 1 | 3 | 0 |
| `keyed` | true | false | false |
| `send_source` | syn_send_source_1 | syn_send_source_2 | syn_send_source_3 |
| `code_version` | syn_code_version_1 | syn_code_version_2 | syn_code_version_3 |
| `built_at` | 2026-11-01 10:10:00 | 2026-10-23 10:11:00 | 2026-09-22 10:12:00 |
| `message_id_shared` | true | false | false |
| `in_rebuilt_audience` | true | false | false |
| `audience_snapshot_dt` | 2026-11-01 | 2026-10-23 | 2026-09-22 |
| `audience_label_after_send` | true | false | false |
| `audience_bindings_version` | syn_audience_bin_1 | syn_audience_bin_2 | syn_audience_bin_3 |

## Evidence

- TABLES: `773b42e7-d16d-4516-8f60-ab1ab2ac089d` (dataset metadata query).
- COLUMNS: `6803b089-5f44-4930-9fc0-9d16f6553e18` (dataset metadata query).
- COLUMN_FIELD_PATHS: `5c8cb28c-f1fd-4a5f-a393-5cb5db1cf073` (dataset metadata query).
- TABLE_OPTIONS: `2ead557b-3918-4f32-8cf4-59276b76599e` (dataset metadata query).
- PARTITIONS: `1fbce3ed-5d49-49c9-be88-5331e9283eb5` (dataset metadata query).
- VIEWS: `73ef7705-e502-461b-858d-0e2dd8c2d81a` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
