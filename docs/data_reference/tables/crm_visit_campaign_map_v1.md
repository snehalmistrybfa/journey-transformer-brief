# wmt-rev-cdi-prod.campaign_raw.crm_visit_campaign_map_v1

- **Logical names:** `crm_visit_campaign_map@1`
- **Layer/status:** raw / migrated_copy_only; BigQuery: **CLONE**.
- **What a row means:** Page views that a CRM campaign gets credit for after a customer clicked a message (click-through credit).
- **Declared grain:** dt, visit_id, campaign_name, campaign_start_date, campaign_marketing_vehicle, pg_cust_acct_id. This is not a uniqueness test.
- **Partition / cluster:** dt / campaign_marketing_vehicle, campaign_name.
- **Coverage:** 2025-05-01 to 2026-11-30, daily (partition IDs). Gaps: none (no missing day between first and last).
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** 30,815,766,691 rows, 4.3 TB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/crm_visit_campaign_map/spec.yaml` (see sibling README and SQL)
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
| Known lag | 1 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 1fe12f90-0dfb-4494-ab2a-0a59384357ab) |

## Lineage

BigQuery description: "Copy of the Hive visit-to-campaign map (30.8 billion rows)."

- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.crm_visit_cmpgn_map_session_slim_copy_v1](crm_visit_cmpgn_map_session_slim_copy_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `dt` | DATE | Date | not profiled | not profiled | — | nullable, partition column |
| `campaign_marketing_vehicle` | STRING | This identifies the marketing vehicle associated with the campaign mapping record. | not profiled | not profiled | — | nullable, cluster column 1 |
| `pg_cust_acct_id` | STRING | Customer's send log id (a PCID) on the visit, used to link visits to campaign sends. | not profiled | not profiled | — | nullable |
| `campaign_name` | STRING | Campaign name | not profiled | not profiled | — | nullable, cluster column 2 |
| `campaign_start_date` | STRING | Campaign start date | not profiled | not profiled | — | nullable |
| `visit_id` | STRING | Visit id | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated v1 table is not replaced.
- OWNER DECISION: this is a copy of a Hive table made by a script outside the pipeline, not a daily history that the pipeline can rebuild. Its rows are known from the day the copy ran (not recorded here), not from the dates inside the rows. Not for historical features before that day.
- CRM click-through credit (visits after a click), NOT FOR USE AS OUTCOMES of effect designs.
- About 3% of rows (old note: 97.0% filled) have no customer send log id.
- A visit repeats on every page view: count distinct `visit_id`, never rows.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `dt` | 2026-11-30 | 2026-11-21 | 2026-10-21 |
| `campaign_marketing_vehicle` | syn_campaign_mar_1 | syn_campaign_mar_2 | syn_campaign_mar_3 |
| `pg_cust_acct_id` | syn_pg_cust_acct_1 | syn_pg_cust_acct_2 | syn_pg_cust_acct_3 |
| `campaign_name` | syn_campaign_nam_1 | syn_campaign_nam_2 | syn_campaign_nam_3 |
| `campaign_start_date` | syn_campaign_sta_1 | syn_campaign_sta_2 | syn_campaign_sta_3 |
| `visit_id` | SYN-VISI-1 | SYN-VISI-2 | SYN-VISI-3 |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
