# wmt-rev-cdi-prod.persona_labeling_campaign.crm_visit_cmpgn_map_session_slim_copy_v1

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2025-05-01 to 2026-11-30, daily (partition IDs). Gaps: none (no missing day between first and last).
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 30,815,766,691 rows, 4.3 TB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2025-05-01 (column `dt`) |
| Last date | 2026-11-30 |
| Cadence | daily (partition IDs) |
| Gaps | none (no missing day between first and last) |
| Size of the date range | 579 partitions |
| Other date columns | none |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-12-12 |
| Last changed in BigQuery | 2026-12-12 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 62a2e7e7-8ebc-4b5a-9733-70e69c6ef34d) |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_raw.crm_visit_campaign_map_v1](crm_visit_campaign_map_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `dt` | DATE | Date | not profiled | not profiled | — | nullable, partition column |
| `mv` | STRING | This identifies the marketing vehicle associated with the campaign mapping record. | not profiled | not profiled | — | nullable, cluster column 1 |
| `pg_cust_acct_id` | STRING | Customer's send log id (a PCID) on the visit, used to link visits to campaign sends. | not profiled | not profiled | — | nullable |
| `campaign_name` | STRING | Campaign name | not profiled | not profiled | — | nullable, cluster column 2 |
| `campaign_start_dt` | STRING | Campaign start date | not profiled | not profiled | — | nullable |
| `visit_id` | STRING | Visit id | not profiled | not profiled | — | nullable |

## Checked on 2026-12-16: layout

- Columns: `dt` (DATE, partition), `mv` (STRING, marketing vehicle, cluster 1), `pg_cust_acct_id` (STRING, site login id, not our `customer_id`), `campaign_name` (STRING, cluster 2), `campaign_start_dt` (STRING, a date written as text), `visit_id` (STRING).
- One row per site visit credited to a CRM campaign. It links a visit to a campaign name, not to a send. To get to our customer, map `pg_cust_acct_id` through the dated PCID map.
- It is a slim copy of the Hive table `rpt_crm_target.crm_visit_cmpgn_map_session`.

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `dt` | 2026-11-30 | 2026-11-21 | 2026-10-21 |
| `mv` | syn_mv_1 | syn_mv_2 | syn_mv_3 |
| `pg_cust_acct_id` | syn_pg_cust_acct_1 | syn_pg_cust_acct_2 | syn_pg_cust_acct_3 |
| `campaign_name` | syn_campaign_nam_1 | syn_campaign_nam_2 | syn_campaign_nam_3 |
| `campaign_start_dt` | syn_campaign_sta_1 | syn_campaign_sta_2 | syn_campaign_sta_3 |
| `visit_id` | SYN-VISI-1 | SYN-VISI-2 | SYN-VISI-3 |

## Evidence

- TABLES: `773b42e7-d16d-4516-8f60-ab1ab2ac089d` (dataset metadata query).
- COLUMNS: `6803b089-5f44-4930-9fc0-9d16f6553e18` (dataset metadata query).
- COLUMN_FIELD_PATHS: `5c8cb28c-f1fd-4a5f-a393-5cb5db1cf073` (dataset metadata query).
- TABLE_OPTIONS: `2ead557b-3918-4f32-8cf4-59276b76599e` (dataset metadata query).
- PARTITIONS: `1fbce3ed-5d49-49c9-be88-5331e9283eb5` (dataset metadata query).
- VIEWS: `73ef7705-e502-461b-858d-0e2dd8c2d81a` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
