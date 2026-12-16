# wmt-rev-cdi-prod.campaign_raw.crm_campaigns_v1

- **Logical names:** `crm_campaigns@1`
- **Layer/status:** raw / slice_versioned; BigQuery: **CLONE**.
- **What a row means:** One row for each CRM campaign name: the latest text fields, first and last day, number of drops (days it was sent), and the send, delivery, open, click, opt-out, visit, order and sales totals.
- **Declared grain:** campaign_name. This is not a uniqueness test.
- **Partition / cluster:** — / channel, campaign_name.
- **Coverage:** 2025-01-01 to 2026-11-15, daily (distinct values of `first_date`). Gaps: days with no row: 12 gap(s): 2025-09-03 to 2025-09-03 missing; 2025-10-11 to 2025-10-11 missing; 2025-10-29 to 2025-10-29 missing; 2026-01-20 to 2026-01-20 missing; 2026-01-27 to 2026-01-27 missing; 2026-02-19 to 2026-02-19 missing; 2026-06-10 to 2026-06-10 missing; 2026-07-08 to 2026-07-08 missing; plus 4 more gaps (this is an event date in a small table, so a day with no row is normal, not missing data).
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** 9,566 rows, 3.2 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/crm_campaigns/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2025-01-01 (column `first_date`) |
| Last date | 2026-11-15 |
| Cadence | daily (distinct values of `first_date`) |
| Gaps | days with no row: 12 gap(s): 2025-09-03 to 2025-09-03 missing; 2025-10-11 to 2025-10-11 missing; 2025-10-29 to 2025-10-29 missing; 2026-01-20 to 2026-01-20 missing; 2026-01-27 to 2026-01-27 missing; 2026-02-19 to 2026-02-19 missing; 2026-06-10 to 2026-06-10 missing; 2026-07-08 to 2026-07-08 missing; plus 4 more gaps (this is an event date in a small table, so a day with no row is normal, not missing data) |
| Size of the date range | 671 distinct dates; about 9,600 rows; NULL dates in 0 rows |
| Other date columns | `last_date` runs 2025-01-01 to 2026-11-15; `snapshot_date` runs 2026-11-15 to 2026-11-15 |
| Known lag | 1 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | aggregate query job 1ff0a596-7751-4c63-95cc-169f6df09dec |

## Lineage

BigQuery description: "campaign_dim_v1: one row per campaign_name. sql/90_campaign/11_campaign_dim.sql"

- Spec input `raw.crm_campaign_daily@1`. Lookback 0 days; known_from not set.
- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.campaign_dim_v1](campaign_dim_v1.md).
- Downstream: [wmt-rev-cdi-prod.campaign_raw.segment_r_campaign_profile_v1](segment_r_campaign_profile_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `campaign_id` | INT64 | This identifies the campaign associated with the record. | not profiled | not profiled | — | nullable |
| `campaign_name` | STRING | Campaign name | not profiled | not profiled | — | nullable, cluster column 2 |
| `channel` | STRING | vehicle: eml or push | not profiled | not profiled | — | nullable, cluster column 1 |
| `channel_count` | INT64 | The value counts the channels associated with the campaign or message. | not profiled | not profiled | — | nullable |
| `mailing_type` | STRING | Mailing type | not profiled | not profiled | — | nullable |
| `campaign_type` | STRING | Campaign type | not profiled | not profiled | — | nullable |
| `campaign_sub_type` | STRING | Campaign sub type | not profiled | not profiled | — | nullable |
| `stakeholder` | STRING | Stakeholder | not profiled | not profiled | — | nullable |
| `media_division` | STRING | Media division | not profiled | not profiled | — | nullable |
| `audience_segment` | STRING | Audience segment | not profiled | not profiled | — | nullable |
| `audience_segment_count` | INT64 | The number of audience segments associated with the campaign. | not profiled | not profiled | — | nullable |
| `theme` | STRING | Theme | not profiled | not profiled | — | nullable |
| `device_type` | STRING | Device type | not profiled | not profiled | — | nullable |
| `latest_copy` | STRING | Latest copy | not profiled | not profiled | — | nullable |
| `copy_count` | INT64 | The value counts copies associated with the campaign. | not profiled | not profiled | — | nullable |
| `first_date` | DATE | First date | not profiled | not profiled | — | nullable |
| `last_date` | DATE | Last date | not profiled | not profiled | — | nullable |
| `drops` | INT64 | Drops | not profiled | not profiled | — | nullable |
| `impossible_drops` | INT64 | Impossible drops | not profiled | not profiled | — | nullable |
| `small_drops` | INT64 | Small drops | not profiled | not profiled | — | nullable |
| `sends` | INT64 | Sends | not profiled | not profiled | — | nullable |
| `delivered` | INT64 | Delivered | not profiled | not profiled | — | nullable |
| `unique_opens` | INT64 | Unique opens | not profiled | not profiled | — | nullable |
| `unique_clicks` | INT64 | Unique clicks | not profiled | not profiled | — | nullable |
| `opt_out_count` | INT64 | The number of campaign recipients who opted out. | not profiled | not profiled | — | nullable |
| `visits` | INT64 | Visits | not profiled | not profiled | — | nullable |
| `orders` | INT64 | distinct orders that day: online group_order_nbr + store group_order_nbr | not profiled | not profiled | — | nullable |
| `campaign_order_sales_amount` | NUMERIC | This is the sales amount from orders associated with the campaign. | not profiled | not profiled | — | nullable |
| `snapshot_date` | DATE | The date of the snapshot used for the customer score record. | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated v1 table is not replaced.
- OWNER DECISION: the live report is read as it is today, not as of a pinned snapshot, as the old builder did. A later snapshot_date can change old days, so a November snapshot must not be used for an August cutoff.
- Build once over one full source window (full_window_only): the grain has no date, so two chunks would write two partial rows for one key. A rebuild is a new version, never an append. It rolls up the whole daily table, as the old builder did.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `campaign_id` | SYN-CAMP-1 | SYN-CAMP-2 | SYN-CAMP-3 |
| `campaign_name` | syn_campaign_nam_1 | syn_campaign_nam_2 | syn_campaign_nam_3 |
| `channel` | OG | DOTCOM | STORE |
| `channel_count` | 1 | 3 | 0 |
| `mailing_type` | syn_mailing_type_1 | syn_mailing_type_2 | syn_mailing_type_3 |
| `campaign_type` | department | deals_only | walmart_plus |
| `campaign_sub_type` | syn_campaign_sub_1 | syn_campaign_sub_2 | syn_campaign_sub_3 |
| `stakeholder` | syn_stakeholder_1 | syn_stakeholder_2 | syn_stakeholder_3 |
| `media_division` | syn_media_divisi_1 | syn_media_divisi_2 | syn_media_divisi_3 |
| `audience_segment` | syn_audience_seg_1 | syn_audience_seg_2 | syn_audience_seg_3 |
| `audience_segment_count` | 1 | 3 | 0 |
| `theme` | syn_theme_1 | syn_theme_2 | syn_theme_3 |
| `device_type` | syn_device_type_1 | syn_device_type_2 | syn_device_type_3 |
| `latest_copy` | syn_latest_copy_1 | syn_latest_copy_2 | syn_latest_copy_3 |
| `copy_count` | 1 | 3 | 0 |
| `first_date` | 2026-11-15 | 2026-11-06 | 2026-10-06 |
| `last_date` | 2026-11-15 | 2026-11-06 | 2026-10-06 |
| `drops` | 1 | 3 | 0 |
| `impossible_drops` | 1 | 3 | 0 |
| `small_drops` | 1 | 3 | 0 |
| `sends` | 1 | 3 | 0 |
| `delivered` | 1 | 3 | 0 |
| `unique_opens` | 1 | 3 | 0 |
| `unique_clicks` | 1 | 3 | 0 |
| `opt_out_count` | 1 | 3 | 0 |
| `visits` | 1 | 3 | 0 |
| `orders` | 1 | 3 | 0 |
| `campaign_order_sales_amount` | 12.48 | 3.97 | 0.0 |
| `snapshot_date` | 2026-11-15 | 2026-11-06 | 2026-10-06 |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
