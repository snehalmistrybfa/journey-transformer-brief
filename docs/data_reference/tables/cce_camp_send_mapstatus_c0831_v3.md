# wmt-rev-cdi-prod.persona_labeling_campaign.cce_camp_send_mapstatus_c0831_v3

- **Logical names:** `legacy.cce_camp_send_mapstatus_c0831_v3`
- **Layer/status:** — / —; BigQuery: **BASE TABLE**.
- **What a row means:** "1.4a r2: per-customer pre-cut map status (c0831) and send counts with and without the online-orders fill; buckets 0-9, 20-99; sql harness/sql/send_spine_1_4a/r2/gen_r2.py"
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / bucket, cust_uniq_id.
- **Coverage:** 2026-08-31 to 2026-08-31, one date only (distinct values of `cut_date`). Gaps: not applicable (one date).
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 19,209,817 rows, 1.2 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2026-08-31 (column `cut_date`) |
| Last date | 2026-08-31 |
| Cadence | one date only (distinct values of `cut_date`) |
| Gaps | not applicable (one date) |
| Size of the date range | 1 distinct dates; about 2,135,700 rows in buckets 0-9; NULL dates in 0 rows |
| Other date columns | none |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-12-12 |
| Last changed in BigQuery | 2026-12-12 |
| Evidence | aggregate query job c4261e7d-a25f-4c71-a753-71f964a1f016, buckets 0-9 only |

## Lineage

BigQuery description: "1.4a r2: per-customer pre-cut map status (c0831) and send counts with and without the online-orders fill; buckets 0-9, 20-99; sql harness/sql/send_spine_1_4a/r2/gen_r2.py"

- Downstream: [wmt-rev-cdi-prod.campaign_features_level_1.daily_customer_order_days_v3](daily_customer_order_days_v3.md).
- Downstream: [wmt-rev-cdi-prod.campaign_features_level_1.monthly_customer_spend_by_business_unit_v1](monthly_customer_spend_by_business_unit_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_raw.crm_unsubscribes_daily_v1](crm_unsubscribes_daily_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `cust_uniq_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 2 |
| `bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable, cluster column 1 |
| `map_status` | STRING | Map status | not profiled | not profiled | — | nullable |
| `n_pcid_feb26` | INT64 | Number of customer ID mappings from the approved February 2026 source. | not profiled | not profiled | — | nullable |
| `n_pcid_fill` | INT64 | Number of customer ID mappings that came from sources other than the approved February mapping. | not profiled | not profiled | — | nullable |
| `sends_default` | INT64 | Sends default | not profiled | not profiled | — | nullable |
| `sends_fill` | INT64 | Sends fill | not profiled | not profiled | — | nullable |
| `cut_date` | DATE | Cut date | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `cust_uniq_id` | 1 | 3 | 0 |
| `bucket` | 3 | 7 | 0 |
| `map_status` | syn_map_status_1 | syn_map_status_2 | syn_map_status_3 |
| `n_pcid_feb26` | 1 | 3 | 0 |
| `n_pcid_fill` | 1 | 3 | 0 |
| `sends_default` | 1 | 3 | 0 |
| `sends_fill` | 1 | 3 | 0 |
| `cut_date` | 2026-08-31 | 2026-08-31 | 2026-08-31 |

## Evidence

- TABLES: `773b42e7-d16d-4516-8f60-ab1ab2ac089d` (dataset metadata query).
- COLUMNS: `6803b089-5f44-4930-9fc0-9d16f6553e18` (dataset metadata query).
- COLUMN_FIELD_PATHS: `5c8cb28c-f1fd-4a5f-a393-5cb5db1cf073` (dataset metadata query).
- TABLE_OPTIONS: `2ead557b-3918-4f32-8cf4-59276b76599e` (dataset metadata query).
- PARTITIONS: `1fbce3ed-5d49-49c9-be88-5331e9283eb5` (dataset metadata query).
- VIEWS: `73ef7705-e502-461b-858d-0e2dd8c2d81a` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
