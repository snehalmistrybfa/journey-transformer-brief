# wmt-rev-cdi-prod.campaign_raw.site_sessions_signed_in_v1

- **Logical names:** `raw.site_sessions_signed_in@1`, `site_sessions_signed_in@1`
- **Layer/status:** raw / slice_versioned; BigQuery: **Not listed in current metadata**.
- **What a row means:** Signed-in sessions on the website and app for each customer, day and id map source: sessions, page views, searches, add-to-cart events, checkout attempts and orders placed in a session.
- **Declared grain:** session_date, customer_id, map_source, id_map_cut_date. This is not a uniqueness test.
- **Partition / cluster:** session_date (spec) / customer_bucket, customer_id (spec).
- **Coverage:** not built in BigQuery yet to not built in BigQuery yet, not built. Gaps: not applicable.
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** not in BigQuery yet (checked in `__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, 2026-12-16).
- **Spec:** `tables/raw/site_sessions_signed_in/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | not built in BigQuery yet (column `session_date`) |
| Last date | not built in BigQuery yet |
| Cadence | not built |
| Gaps | not applicable |
| Size of the date range | none |
| Other date columns | none |
| Known lag | 1 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | input `legacy.cce_idmap_precut_c0831_v1` known from 2026-08-31 |
| Created in BigQuery | not in BigQuery yet |
| Last changed in BigQuery | not in BigQuery yet |
| Evidence | `__TABLES__` and INFORMATION_SCHEMA.COLUMNS show no such table (2026-12-16) |

## Lineage

- Spec input `legacy.ecomm_session_daily_summary`. Lookback 0 days; known_from not set.
- Spec input `legacy.cce_idmap_precut_c0831_v1`. Lookback 0 days; known_from 2026-08-31.
- Upstream: [wmt-ecomm-analytics.ecomm_traffic.ecomm_session_daily_summary](ecomm_session_daily_summary.md).
- Upstream: [wmt-rev-cdi-prod.persona_labeling_scratch.cce_idmap_precut_c0831_v1](cce_idmap_precut_c0831_v1.md).

## Columns

Schema source: final SELECT of `tables/raw/site_sessions_signed_in/build.sql` (table not in BigQuery yet; types guessed from the same column name elsewhere, else from the name). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `session_date` | DATE | From the name: session date. | not profiled | not profiled | — | nullable |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable |
| `customer_bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable |
| `map_source` | STRING | Map source | not profiled | not profiled | — | nullable |
| `id_map_cut_date` | DATE | From the name: id map cut date. | not profiled | not profiled | — | nullable |
| `sessions` | INT64 | Sessions | not profiled | not profiled | — | nullable |
| `page_views` | INT64 | visit map rows (one per page view) | not profiled | not profiled | — | nullable |
| `searches` | INT64 | From the name: searches. | not profiled | not profiled | — | nullable |
| `add_to_cart_count` | FLOAT64 | This records the number of add-to-cart actions in the customer's browse activity for the event date. | not profiled | not profiled | — | nullable |
| `checkout_attempts` | INT64 | Checkout attempts | not profiled | not profiled | — | nullable |
| `session_orders` | INT64 | Session orders | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false): test builds only (`--test --inputs migrated`) until a review and the owner settle the known issues. It replaces the work table `persona_labeling_scratch.cce_browse_v3_work_pcid_day` (7c move M9) and is the input of `features.level_1.daily_customer_browsing@5`.
- Test builds only. The external session summary uses a capped data proof for each required day in buckets 0–9; the dry-run estimate can understate the actual scan.
- OWNER DECISION: the id map is frozen at the 2026-08-31 cut (cce_idmap_precut_c0831_v1) and is applied to every session day. For an earlier day a customer can be matched from facts known later. Not for historical features before 2026-08-31. The input has `known_from: 2026-08-31`, so the runner refuses earlier days unless a test run says `--reproduce-old`.
- Only the 2026-08-31 map is read. The old browse table also had a slice linked through the 2026-05-31 map (`cce_idmap_precut_c0531_v1`), which is not on the list of frozen inputs.
- Every map source is kept (`map_source` is in the grain); the browse table reads `feb26` only. A send log id that the map gives to two customers counts for both, and a customer with two send log ids gets their sum, as in the old work table and browse build. A map row listed twice would count its sessions twice, as in the old build.
- Only customers of buckets 0-9 are kept. The old work table also held buckets 20-64.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `session_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `customer_bucket` | 3 | 7 | 0 |
| `map_source` | syn_map_source_1 | syn_map_source_2 | syn_map_source_3 |
| `id_map_cut_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `sessions` | 1 | 3 | 0 |
| `page_views` | 1 | 3 | 0 |
| `searches` | 1 | 3 | 0 |
| `add_to_cart_count` | 12.48 | 3.97 | 0.0 |
| `checkout_attempts` | 1 | 3 | 0 |
| `session_orders` | 1 | 3 | 0 |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
