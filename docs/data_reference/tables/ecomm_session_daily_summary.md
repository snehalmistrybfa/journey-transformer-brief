# wmt-ecomm-analytics.ecomm_traffic.ecomm_session_daily_summary

- **Logical names:** `legacy.ecomm_session_daily_summary`
- **Layer/status:** — / —; BigQuery: **metadata denied**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2023-09-01 or earlier (probe day) to 2026-12-07 or later (probe day), daily partitions (`session_start_dt`); only probe days were counted. Gaps: unknown (only 11 probe days checked, all present).
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** not in BigQuery yet (checked in `__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, 2026-12-16).
- **Spec:** None matched.
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2023-09-01 or earlier (probe day) (column `session_start_dt`) |
| Last date | 2026-12-07 or later (probe day) |
| Cadence | daily partitions (`session_start_dt`); only probe days were counted |
| Gaps | unknown (only 11 probe days checked, all present) |
| Size of the date range | none |
| Other date columns | none |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | not in BigQuery yet |
| Last changed in BigQuery | not in BigQuery yet |
| Evidence | BR1_BROWSE_DATA_DISCOVERY.md (2026-12-08 probe counts); a real read returns 403 on 2026-12-16 (owner check) |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_raw.site_sessions_signed_in_v1](site_sessions_signed_in_v1.md).

## Columns

Schema source: only the columns our browse build reads (BR1_BROWSE_DATA_DISCOVERY.md and the browse v4 table description); full schema not visible (dataset listing denied); types guessed. Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `session_start_dt` | DATE | partition (BigLake hive key) | not profiled | not profiled | — | nullable, partition column |
| `tenant_ste_cd` | STRING | partition (BigLake hive key): site and app tenant | not profiled | not profiled | — | nullable |
| `cust_id` | STRING | signed-in customer id (PCID, with dashes); NULL when not signed in | not profiled | not profiled | — | nullable |
| `device_type` | STRING | device | not profiled | not profiled | — | nullable |
| `experience_device_type` | STRING | app or web experience | not profiled | not profiled | — | nullable |
| `item_pv_cnt` | INT64 | item page views in the session | not profiled | not profiled | — | nullable |
| `search_pv_cnt` | INT64 | search page views | not profiled | not profiled | — | nullable |
| `a2c_cnt` | INT64 | add-to-cart events | not profiled | not profiled | — | nullable |
| `checkout_attempt_cnt` | INT64 | checkout attempts | not profiled | not profiled | — | nullable |
| `sessn_plcd_order_cnt` | INT64 | orders placed in the session | not profiled | not profiled | — | nullable |

## Checked on 2026-12-16: access

- A real read returns **403** (owner check, 2026-12-16). Our dry run (job-less, `bq_build.py dry`) still passes, so the block is on the files under the BigLake table, not on the table metadata.
- On 2026-12-08 the same table could be read (see `helpers/program_plan_20261208/BR1_BROWSE_DATA_DISCOVERY.md`): one row per session, partitions `session_start_dt` and `tenant_ste_cd`, about 44 million sessions on 2023-09-01 and about 104 million on 2026-12-07, about 8 GB a day. Not re-measured today.
- Listing the dataset `wmt-ecomm-analytics.ecomm_traffic` is denied, so the full column list is not visible. The columns below are only the ones our browse build reads.
- Counts only: no item id, no search text. Customer key `cust_id` is a PCID (site login id); it is linked to `customer_id` through the dated PCID map (`cce_idmap_precut_c0531_v1`, `cce_idmap_precut_c0831_v1`).

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `session_start_dt` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `tenant_ste_cd` | syn_tenant_ste_c_1 | syn_tenant_ste_c_2 | syn_tenant_ste_c_3 |
| `cust_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `device_type` | syn_device_type_1 | syn_device_type_2 | syn_device_type_3 |
| `experience_device_type` | syn_experience_d_1 | syn_experience_d_2 | syn_experience_d_3 |
| `item_pv_cnt` | 1 | 3 | 0 |
| `search_pv_cnt` | 1 | 3 | 0 |
| `a2c_cnt` | 1 | 3 | 0 |
| `checkout_attempt_cnt` | 1 | 3 | 0 |
| `sessn_plcd_order_cnt` | 1 | 3 | 0 |

## Evidence

- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
