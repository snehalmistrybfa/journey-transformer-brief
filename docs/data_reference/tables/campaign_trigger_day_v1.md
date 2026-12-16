# wmt-rev-cdi-prod.persona_labeling_campaign.campaign_trigger_day_v1

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2026-06-01 to 2026-11-16, daily (partition IDs). Gaps: none (no missing day between first and last).
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 4,288,102,248 rows, 193.9 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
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

- Downstream: [wmt-rev-cdi-prod.campaign_raw.crm_trigger_events_daily_v1](crm_trigger_events_daily_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `day` | DATE | UTC date of the hand-off or send row (activity_date) | not profiled | not profiled | — | nullable, partition column |
| `cust_uniq_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 1 |
| `key_source` | STRING | pcid (unique PCID map), hem_cas (email hash -> CAS 2026-04-20, unique owner) or both | not profiled | not profiled | — | nullable |
| `ae_trigger_bc_handoffs` | INT64 | AE push trigger hand-offs (activated, push_trigger), distinct messages, whose canvas has the single type trigger_browse_cart (campaign_slim_message_name_v1 -> campaign_name_type_v1) | not profiled | not profiled | — | nullable |
| `eml_trigger_bc_sends` | INT64 | email sends typed trigger_browse_cart, distinct id sets (as campaign_exposure_v1) | not profiled | not profiled | — | nullable |
| `first_eml_trigger_bc_ts` | TIMESTAMP | This is the timestamp of the first email send triggered by a browse or cart activity for the customer on that day. | not profiled | not profiled | — | nullable |
| `late_batch_sends` | INT64 | Braze campaign push sends with an AE batch hand-off of the same pcid and message_id the day before but not the same day: the late send of the previous day plan (not a new attempt) | not profiled | not profiled | — | nullable |
| `copy_gap_day` | BOOL | day copied in the late gap fill: 2026-09-21..10-09, 11-03, 11-04 | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `day` | 2026-11-16 | 2026-11-07 | 2026-10-07 |
| `cust_uniq_id` | 1 | 3 | 0 |
| `key_source` | syn_key_source_1 | syn_key_source_2 | syn_key_source_3 |
| `ae_trigger_bc_handoffs` | 1 | 3 | 0 |
| `eml_trigger_bc_sends` | 1 | 3 | 0 |
| `first_eml_trigger_bc_ts` | 2026-11-16 10:10:00 | 2026-11-07 10:11:00 | 2026-10-07 10:12:00 |
| `late_batch_sends` | 1 | 3 | 0 |
| `copy_gap_day` | true | false | false |

## Evidence

- TABLES: `773b42e7-d16d-4516-8f60-ab1ab2ac089d` (dataset metadata query).
- COLUMNS: `6803b089-5f44-4930-9fc0-9d16f6553e18` (dataset metadata query).
- COLUMN_FIELD_PATHS: `5c8cb28c-f1fd-4a5f-a393-5cb5db1cf073` (dataset metadata query).
- TABLE_OPTIONS: `2ead557b-3918-4f32-8cf4-59276b76599e` (dataset metadata query).
- PARTITIONS: `1fbce3ed-5d49-49c9-be88-5331e9283eb5` (dataset metadata query).
- VIEWS: `73ef7705-e502-461b-858d-0e2dd8c2d81a` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
