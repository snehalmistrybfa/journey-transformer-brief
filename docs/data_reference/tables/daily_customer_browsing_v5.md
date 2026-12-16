# wmt-rev-cdi-prod.campaign_features_level_1.daily_customer_browsing_v5

- **Logical names:** `daily_customer_browsing@5`
- **Layer/status:** features.level_1 / slice_versioned; BigQuery: **Not listed in current metadata**.
- **What a row means:** For each customer and each day with signed-in browsing on the site, made from the sources: page views, searches, add-to-cart events, sessions, checkout attempts and orders placed in a session.
- **Declared grain:** cut_id, customer_id, customer_bucket, event_date, hierarchy_level, hierarchy_node_id. This is not a uniqueness test.
- **Partition / cluster:** event_date (spec) / cut_id, customer_bucket, customer_id (spec).
- **Coverage:** not built in BigQuery yet to not built in BigQuery yet, not built. Gaps: not applicable.
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** not in BigQuery yet (checked in `__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, 2026-12-16).
- **Spec:** `tables/features/level_1/daily_customer_browsing_v5/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | not built in BigQuery yet (column `event_date`) |
| Last date | not built in BigQuery yet |
| Cadence | not built |
| Gaps | not applicable |
| Size of the date range | none |
| Other date columns | none |
| Known lag | 1 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | input `raw.site_sessions_signed_in@1` known from 2026-08-31 |
| Created in BigQuery | not in BigQuery yet |
| Last changed in BigQuery | not in BigQuery yet |
| Evidence | `__TABLES__` and INFORMATION_SCHEMA.COLUMNS show no such table (2026-12-16) |

## Lineage

- Spec input `raw.site_sessions_signed_in@1`. Lookback 0 days; known_from 2026-08-31.

## Columns

Schema source: final SELECT of `tables/features/level_1/daily_customer_browsing_v5/build.sql` (table not in BigQuery yet; types guessed from the same column name elsewhere, else from the name). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `cut_id` | STRING | From the name: cut id. | not profiled | not profiled | — | nullable |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable |
| `customer_bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable |
| `event_date` | DATE | From the name: event date. | not profiled | not profiled | — | nullable |
| `hierarchy_level` | STRING | Identifies the level of the hierarchy assigned to the campaign or category node. | not profiled | not profiled | — | nullable |
| `hierarchy_node_id` | STRING | Holds the identifier for the hierarchy node assigned to the campaign or category. | not profiled | not profiled | — | nullable |
| `page_views` | INT64 | visit map rows (one per page view) | not profiled | not profiled | — | nullable |
| `search` | INT64 | Search | not profiled | not profiled | — | nullable |
| `add_to_cart_count` | FLOAT64 | This records the number of add-to-cart actions in the customer's browse activity for the event date. | not profiled | not profiled | — | nullable |
| `sessions` | INT64 | Sessions | not profiled | not profiled | — | nullable |
| `sessions_email` | INT64 | Sessions email | not profiled | not profiled | — | nullable |
| `sessions_push` | INT64 | Sessions push | not profiled | not profiled | — | nullable |
| `checkout_attempts` | INT64 | Checkout attempts | not profiled | not profiled | — | nullable |
| `session_orders` | INT64 | Session orders | not profiled | not profiled | — | nullable |
| `max_source_date` | DATE | Max source date | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false): test builds only (`--test --inputs migrated`) until a review and the owner settle the known issues. It replaces version 4, which copied the old table `cce_daily_cust_browse_v4` (7c move M9).
- Test build and v4 comparison passed for 2026-08-31, buckets 0–9, cut c0831 (m9b1). Real builds remain disabled.
- Made from the sources: the sessions table `raw.site_sessions_signed_in@1` (from the site's session summary and the frozen id map) instead of the old table. Version 4 copied `cce_daily_cust_browse_v4`; its builder `features/rollups/browse.py` and the work table it read are retired (rule R0).
- One cut slice: `cut_id` comes from the day the id map was frozen (`c` and the month and day, `c0831` for 2026-08-31), as in the old table. The old table also had a `c0531` slice from the 2026-05-31 map; that map is not a frozen input, so this version has no such slice (see the sessions table).
- Days after the cut are kept: the map is known from its cut day on, so a later day is linked by it too. The old table stopped each slice at its cut day and started on 2025-08-01.
- Only id map rows with map_source feb26 are used (rule G1 C1/C3), as in the old table.
- Sessions with an email or push link are never logged: sessions_email and sessions_push are always NULL (as in the old table).
- add_to_cart_count is a floating point column (the source counts it that way); the other counts are whole numbers.
- max_source_date is the day itself when the day has any activity, otherwise NULL (as in the old table).

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `cut_id` | c0831 | c0831 | c0531 |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `customer_bucket` | 3 | 7 | 0 |
| `event_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `hierarchy_level` | site | site | site |
| `hierarchy_node_id` | all | all | all |
| `page_views` | 1 | 3 | 0 |
| `search` | 1 | 3 | 0 |
| `add_to_cart_count` | 12.48 | 3.97 | 0.0 |
| `sessions` | 1 | 3 | 0 |
| `sessions_email` | 1 | 3 | 0 |
| `sessions_push` | 1 | 3 | 0 |
| `checkout_attempts` | 1 | 3 | 0 |
| `session_orders` | 1 | 3 | 0 |
| `max_source_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |

## Evidence

- TABLES: `4c9d50ad-e164-4cfb-842f-e001439ffab7` (dataset metadata query).
- COLUMNS: `3b09b2ef-a05f-43d7-ab5d-121ad657bf6f` (dataset metadata query).
- COLUMN_FIELD_PATHS: `7f93efb6-97db-4c65-9cad-bdc3ed80ee36` (dataset metadata query).
- TABLE_OPTIONS: `776804fe-79ec-42c8-95a4-8ac5c3a0f002` (dataset metadata query).
- PARTITIONS: `d9656a29-137a-4f55-a6ee-d3a45d05e13c` (dataset metadata query).
- VIEWS: `cb209182-63b2-4c23-bae2-b76d783fca57` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
