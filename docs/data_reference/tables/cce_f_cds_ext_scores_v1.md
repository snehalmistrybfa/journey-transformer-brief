# wmt-rev-cdi-prod.persona_labeling_campaign.cce_f_cds_ext_scores_v1

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2026-05-31 to 2026-08-31, irregular snapshots (2 dates, median 92 days apart) (distinct values of `cut_date`). Gaps: all dates: 2026-05-31, 2026-08-31.
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 4,107,106 rows, 649.3 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2026-05-31 (column `cut_date`) |
| Last date | 2026-08-31 |
| Cadence | irregular snapshots (2 dates, median 92 days apart) (distinct values of `cut_date`) |
| Gaps | all dates: 2026-05-31, 2026-08-31 |
| Size of the date range | 2 distinct dates; about 4,107,100 rows in buckets 0-9; NULL dates in 0 rows |
| Other date columns | `cas_snapshot_dt` runs 2026-04-20 to 2026-04-20; `spend_snapshot_end_dt` runs 2026-07-31 to 2026-07-31 |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-12-12 |
| Last changed in BigQuery | 2026-12-12 |
| Evidence | aggregate query job da69645e-5610-47b2-be36-15745fb48471, buckets 0-9 only |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_features_level_2.customer_data_store_scores_v1](customer_data_store_scores_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable, cluster column 1 |
| `cust_uniq_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 2 |
| `cut_date` | DATE | Cut date | not profiled | not profiled | — | nullable |
| `includes_health_spend` | BOOL | Includes health spend | not profiled | not profiled | — | nullable |
| `cds_score_hs_cas_wplus_paid_prpnst` | FLOAT64 | Model score for how likely the customer is to have a paid Walmart Plus membership. | not profiled | not profiled | — | nullable |
| `cds_score_hs_cas_online_prch_prpnst` | FLOAT64 | This is the customer's estimated propensity to make an online purchase. | not profiled | not profiled | — | nullable |
| `cds_score_hs_cas_online_gm_prch_prpnst` | FLOAT64 | Model score for how likely the customer is to buy general merchandise online. | not profiled | not profiled | — | nullable |
| `cds_score_hs_cas_app_engage_prpnst` | FLOAT64 | Model score for how likely the customer is to engage with the app. | not profiled | not profiled | — | nullable |
| `cds_score_hs_cas_sched_pckup_prpnst` | FLOAT64 | This is the customer's estimated propensity to use scheduled pickup. | not profiled | not profiled | — | nullable |
| `cds_score_hs_cas_sched_dlvr_prpnst` | FLOAT64 | This is the customer's estimated propensity to use scheduled delivery. | not profiled | not profiled | — | nullable |
| `cds_score_hs_cas_fast_dlvr_prpnst` | FLOAT64 | Model score for how likely the customer is to use fast delivery. | not profiled | not profiled | — | nullable |
| `cds_score_hs_cas_opd_prpnst` | FLOAT64 | Model score for how likely the customer is to use online pickup or delivery. | not profiled | not profiled | — | nullable |
| `cas_snapshot_dt` | DATE | The date of the snapshot used for the customer score record. | not profiled | not profiled | — | nullable |
| `cds_score_hs_pspc_store_gmv` | FLOAT64 | Customer’s predicted store purchase dollars from the predictive spending snapshot. | not profiled | not profiled | — | nullable |
| `cds_score_hs_pspc_online_gmv` | FLOAT64 | Customer’s predicted online purchase dollars from the predictive spending snapshot. | not profiled | not profiled | — | nullable |
| `cds_score_hs_5y_tp0_store_gmv` | FLOAT64 | Customer’s predicted store purchase dollars for period 0 from the five-year model. | not profiled | not profiled | — | nullable |
| `cds_score_hs_5y_tp0_online_gmv` | FLOAT64 | Customer’s predicted online purchase dollars for period 0 from the five-year model. | not profiled | not profiled | — | nullable |
| `cds_score_hs_5y_tp1_store_gmv` | FLOAT64 | Customer’s predicted store purchase dollars for period 1 from the five-year model. | not profiled | not profiled | — | nullable |
| `cds_score_hs_5y_tp1_online_gmv` | FLOAT64 | Customer’s predicted online purchase dollars for period 1 from the five-year model. | not profiled | not profiled | — | nullable |
| `spend_snapshot_end_dt` | DATE | Spend snapshot end date | not profiled | not profiled | — | nullable |
| `spend_snapshot_ver_dt` | DATE | This is the date of the snapshot version used to calculate the customer's spend score. | not profiled | not profiled | — | nullable |
| `spend_missing_reason` | STRING | Spend missing reason | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `bucket` | 3 | 7 | 0 |
| `cust_uniq_id` | 1 | 3 | 0 |
| `cut_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `includes_health_spend` | true | false | false |
| `cds_score_hs_cas_wplus_paid_prpnst` | 12.48 | 3.97 | 0.0 |
| `cds_score_hs_cas_online_prch_prpnst` | 12.48 | 3.97 | 0.0 |
| `cds_score_hs_cas_online_gm_prch_prpnst` | 12.48 | 3.97 | 0.0 |
| `cds_score_hs_cas_app_engage_prpnst` | 12.48 | 3.97 | 0.0 |
| `cds_score_hs_cas_sched_pckup_prpnst` | 12.48 | 3.97 | 0.0 |
| `cds_score_hs_cas_sched_dlvr_prpnst` | 12.48 | 3.97 | 0.0 |
| `cds_score_hs_cas_fast_dlvr_prpnst` | 12.48 | 3.97 | 0.0 |
| `cds_score_hs_cas_opd_prpnst` | 12.48 | 3.97 | 0.0 |
| `cas_snapshot_dt` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `cds_score_hs_pspc_store_gmv` | 12.48 | 3.97 | 0.0 |
| `cds_score_hs_pspc_online_gmv` | 12.48 | 3.97 | 0.0 |
| `cds_score_hs_5y_tp0_store_gmv` | 12.48 | 3.97 | 0.0 |
| `cds_score_hs_5y_tp0_online_gmv` | 12.48 | 3.97 | 0.0 |
| `cds_score_hs_5y_tp1_store_gmv` | 12.48 | 3.97 | 0.0 |
| `cds_score_hs_5y_tp1_online_gmv` | 12.48 | 3.97 | 0.0 |
| `spend_snapshot_end_dt` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `spend_snapshot_ver_dt` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `spend_missing_reason` | syn_spend_missin_1 | syn_spend_missin_2 | syn_spend_missin_3 |

## Evidence

- TABLES: `773b42e7-d16d-4516-8f60-ab1ab2ac089d` (dataset metadata query).
- COLUMNS: `6803b089-5f44-4930-9fc0-9d16f6553e18` (dataset metadata query).
- COLUMN_FIELD_PATHS: `5c8cb28c-f1fd-4a5f-a393-5cb5db1cf073` (dataset metadata query).
- TABLE_OPTIONS: `2ead557b-3918-4f32-8cf4-59276b76599e` (dataset metadata query).
- PARTITIONS: `1fbce3ed-5d49-49c9-be88-5331e9283eb5` (dataset metadata query).
- VIEWS: `73ef7705-e502-461b-858d-0e2dd8c2d81a` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
