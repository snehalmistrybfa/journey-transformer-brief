# wmt-rev-cdi-prod.campaign_raw.tender_types_top10_v1

- **Logical names:** `raw.tender_types_top10@1`, `tender_types_top10@1`
- **Layer/status:** raw / slice_versioned; BigQuery: **CLONE**.
- **What a row means:** The ten tender types (payment types) with the most purchase dollars in each channel (store and online), ranked 1 to 10.
- **Declared grain:** window_end_date, channel, tender_rank. This is not a uniqueness test.
- **Partition / cluster:** window_end_date (spec) / —.
- **Coverage:** 2025-09-01 to 2026-05-31, planned window in spec.yaml; not built in BigQuery. Gaps: unknown (not built).
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 20 rows, 459.0 B logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/tender_types_top10/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2025-09-01 (column `window_end_date`) |
| Last date | 2026-05-31 |
| Cadence | planned window in spec.yaml; not built in BigQuery |
| Gaps | unknown (not built) |
| Size of the date range | none |
| Other date columns | none |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | input `raw.store_order_lines_health_free@1` known from 2026-08-31; input `raw.online_order_lines_health_free@1` known from 2026-08-31 |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | spec.yaml window |

## Lineage

BigQuery description: "20 rows. EBT tender is to be unmasked as a feature (ruling 6)."

- Spec input `raw.store_order_lines_health_free@1`. Lookback 0 days; known_from 2026-08-31.
- Spec input `raw.online_order_lines_health_free@1`. Lookback 0 days; known_from 2026-08-31.
- Upstream: [wmt-rev-cdi-prod.campaign_raw.online_order_lines_health_free_v1](online_order_lines_health_free_v1.md).
- Upstream: [wmt-rev-cdi-prod.campaign_raw.store_order_lines_health_free_v1](store_order_lines_health_free_v1.md).
- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.cce_l0_tender_top10_v1](cce_l0_tender_top10_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `channel` | STRING | vehicle: eml or push | not profiled | not profiled | — | nullable |
| `tender_type` | STRING | Tender type | not profiled | not profiled | — | nullable |
| `tender_rank` | INT64 | Tender rank | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated table is not replaced.
- NOT a rebuild of the migrated table: only customers of buckets 0-9 are read (the old table was buckets 0-9 too, but read the scratch line tables). The migrated table stays the real one and this build must not fill it.
- The old builder repeated the health rule on the health-free tables (a second, harmless filter); here the input is already health-free.
- Store tender codes 20 and 21 and the online health and benefit tenders are not ranked (a rule written in the SQL).
- Online dollars count every line with amount above zero, with no return filter, as the old builder did; only the store side leaves out returns.
- The old build used the cut 2026-05-31 only. For the 2026-08-31 cut the old table was reused, so the window must end at 2026-05-31 to give the same list.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `channel` | OG | DOTCOM | STORE |
| `tender_type` | syn_tender_type_1 | syn_tender_type_2 | syn_tender_type_3 |
| `tender_rank` | 1 | 3 | 0 |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
