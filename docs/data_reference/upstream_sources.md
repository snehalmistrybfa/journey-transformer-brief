# Original sources in other projects

> These are the tables our pipeline copies from. Access was checked on 2026-12-16. Two important ones are now blocked or unusable: the session summary (403) and the item-level clickstream (only tiny extracts with no item id).

"Dry run passes" means BigQuery accepted the query plan. It does not prove a real read works: for BigLake tables a real read can still fail on the files.

| Source | What we take | Dates | Access on 2026-12-16 | Our copies |
| --- | --- | --- | --- | --- |
| `wmt-marketing-gcia-prod.cai_core_tables.csol_v4_online` | online order lines: customer, order, item, amount, fulfilment, platform | 2023-08-01 to 2026-12-14, daily, no gap | read works (metadata and earlier profile) | `online_order_lines_*`, `purchase_lines_*` |
| `wmt-marketing-gcia-prod.cai_core_tables.csol_v4_store` | store visit lines: customer, visit, store, item, amount, tender | 2023-08-01 to 2026-12-14, daily, no gap | read works | `store_order_lines_*`, `purchase_lines_*` |
| `wmt-mnm-core-intel.cds_core.crm_activity` | CRM email and push events (send, open, click, unsubscribe) | 2025-12-01 to 2026-05-15, daily | metadata readable | `crm_activity_daily_v1` |
| `wmt-mnm-core-intel.cds_core.message_meta_data1` | message metadata (workflow dates, names) | `wf_start_dt` 2020-04-25 to 2026-06-06 | read works (job 2928f339-26bb-49fd-aa1f-01c591a391bb) | message lookups |
| `wmt-ecommerce-operations.gpa_wplus_stg.v_message_metadata_cp_adhoc` | message metadata, Walmart+ team copy | `wf_start_dt` 2020-04-25 to 2026-11-16 | read works (job 12e04b79-a1a7-4eaa-bc80-97868a6a8bed) | message lookups |
| `wmt-marketing-analytics-prod.RPT_CRM_TARGET.crm_campaign_performance_overall` | campaign-level CRM performance | no date column | metadata readable | `crm_campaign_daily_v1` |
| `wmt-ecommerce-operations.ecomm_ops_tables.store_dim` | store number, state, store ZIP, store type, latitude and longitude | no date column (current list) | read works (earlier profile job 390d6d22-b812-45f5-9651-c19233cec8d5) | `store_format_v1`, geo store tables |
| `wmt-ecomm-analytics.ecomm_traffic.ecomm_session_daily_summary` | one row per site session: login id, page views, searches, add-to-cart, checkout, orders | probe days 2023-09-01 to 2026-12-07 present (2026-12-08 note) | **real read returns 403** (owner check); dry run passes; dataset listing denied | `daily_customer_browsing_v4` (frozen at 2026-08-31) |
| `wmt-edw-prod.WW_CSD_DL_VM.CSD_EVENT_ITEM_SESSN_DTL` | item-level site events (views, clicks, add-to-cart, search text) | probe days 2023-09-01 to 2026-12-07 (2026-12-08 note) | dry run passes; real read not tried today; about 10 TB a month | none |
| `wmt-ecommerce-operations.gpadata_analytics.search_atc_intgtn` | search results with item clicks and add-to-cart | probe days 2024-09-01 to 2026-12-06 (2026-12-08 note) | dry run passes; real read not tried today | none |
| `wmt-ecomm-analytics.ecomm_traffic.gpa_atc_intgtn_glass_v` | add-to-cart events with item | probe days 2024-09-01 to 2026-12-06 (2026-12-08 note) | **dry run fails today** | none |
| `wmt-rev-cdi-prod.cdi_anallytics_ms.acc_page_clickstream` | tiny clickstream extract | 2025-07-28 to 2025-08-03, 42,286 rows | read works | none; item id empty, not usable |
| `wmt-rev-cdi-prod.cdi_anallytics_ms.cpc_clickstream` | tiny clickstream extract | 2025-08-06 to 2025-08-08, 306 rows | read works | none; item id empty, not usable |
| `wmt-rev-cdi-prod.cdi_dqg_biglake.interactions_l3_session_stats_daily` | session stats, external | not measured | dry run passes | none; keyed by `cbbid_set`, needs the banned decode map |
| Hive `rpt_crm_target.crm_visit_cmpgn_map_session` | site visit to CRM campaign credit | copy holds 2025-05-01 to 2026-11-30 | Hive only; one copy in BigQuery | `crm_visit_cmpgn_map_session_slim_copy_v1` (`dt`, `mv`, `pg_cust_acct_id`, `campaign_name`, `campaign_start_dt`, `visit_id`) |
| Hive `rpt_crm_target.crm_order_cmpgn_map_session` | order to CRM campaign credit | copy holds 2024-02-01 to 2026-12-10 | Hive only; one-time copy, copy date not recorded | `crm_order_campaign_map_v1` |
| Segment R and Braze exports | campaign list, message ids, campaign text | campaigns starting 2025-11-04 to 2026-11-23 (880 campaigns) | files and our tables | `segment_r_campaigns_v1` = `segr_campaign_info_v1` |
| Public geography data (BLS county jobs, FEMA declarations and risk index, Census ZCTA to county, CDC PLACES, USDA food access and RUCA, IRS income by ZIP, NOAA normals, ZIP business patterns) | area facts by ZIP, ZCTA or county | BLS 2024-11 to 2026-10 monthly; FEMA declarations 2023-01-09 to 2026-12-02; others are one snapshot each | loaded into `campaign_raw.geo_*` | `geo_*` tables |

## Banned sources (listed, never read)

| Source | Why |
| --- | --- |
| `cust_decode_cbbid` | identity decode from CBB id; restricted. Also blocks `interactions_l3_session_stats_daily`. |
| `customer_geo_keys_v1`-`v3`, `cce_geo_cust_keys_v1`-`v3` | unapproved home-geography rule |
| preferred-store proxy | stands in for home location; not approved |
| ethnicity, religion, language tables | sensitive traits |

## Earlier notes

Kept from `out/upstream_sources.md` (worker dataref01):


| BigQuery source | Metadata status | Purpose, when declared |
| --- | --- | --- |
| [wmt-ecomm-analytics.ecomm_traffic.ecomm_session_daily_summary](tables/ecomm_session_daily_summary.md) | metadata denied | — |
| [wmt-ecommerce-operations.ecomm_ops_tables.store_dim](tables/store_dim.md) | BASE TABLE | — |
| [wmt-ecommerce-operations.gpa_wplus_stg.v_message_metadata_cp_adhoc](tables/v_message_metadata_cp_adhoc.md) | BASE TABLE | — |
| [wmt-marketing-analytics-prod.RPT_CRM_TARGET.crm_campaign_performance_overall](tables/crm_campaign_performance_overall.md) | BASE TABLE | — |
| [wmt-marketing-gcia-prod.cai_core_tables.csol_v4_online](tables/csol_v4_online.md) | BASE TABLE | — |
| [wmt-marketing-gcia-prod.cai_core_tables.csol_v4_store](tables/csol_v4_store.md) | BASE TABLE | — |
| [wmt-mnm-core-intel.cds_core.crm_activity](tables/crm_activity.md) | BASE TABLE | — |
| [wmt-mnm-core-intel.cds_core.message_meta_data1](tables/message_meta_data1.md) | BASE TABLE | — |

## Banned sources

- [cust_decode_cbbid](tables/cust_decode_cbbid.md): Restricted identity decode. Do not join or profile.
- [ethnicity_tables](tables/ethnicity_tables.md): Sensitive ethnicity, religion, or language attribute. Do not use as a feature.
- [language_tables](tables/language_tables.md): Sensitive ethnicity, religion, or language attribute. Do not use as a feature.
- [preferred_store_proxy](tables/preferred_store_proxy.md): Restricted geography or preferred-store proxy. No values were profiled.
- [religion_tables](tables/religion_tables.md): Sensitive ethnicity, religion, or language attribute. Do not use as a feature.
- [wmt-rev-cdi-prod.campaign_features_level_1.customer_geo_keys_v1](tables/customer_geo_keys_v1.md): Restricted geography or preferred-store proxy. No values were profiled.
- [wmt-rev-cdi-prod.campaign_features_level_1.customer_geo_keys_v2](tables/customer_geo_keys_v2.md): Restricted geography or preferred-store proxy. No values were profiled.
- [wmt-rev-cdi-prod.campaign_features_level_1.customer_geo_keys_v3](tables/customer_geo_keys_v3.md): Restricted geography or preferred-store proxy. No values were profiled.
- [wmt-rev-cdi-prod.persona_labeling_scratch.cce_geo_cust_keys_v1](tables/cce_geo_cust_keys_v1.md): Restricted geography or preferred-store proxy. No values were profiled.
- [wmt-rev-cdi-prod.persona_labeling_scratch.cce_geo_cust_keys_v2](tables/cce_geo_cust_keys_v2.md): Restricted geography or preferred-store proxy. No values were profiled.
- [wmt-rev-cdi-prod.persona_labeling_scratch.cce_geo_cust_keys_v3](tables/cce_geo_cust_keys_v3.md): Restricted geography or preferred-store proxy. No values were profiled.
