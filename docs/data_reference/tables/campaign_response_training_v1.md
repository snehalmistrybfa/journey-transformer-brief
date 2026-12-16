# wmt-rev-cdi-prod.campaign_training.campaign_response_training_v1

- **Logical names:** `campaign_response_training@1`
- **Layer/status:** training / slice_versioned; BigQuery: **Not listed in current metadata**.
- **What a row means:** Planned, not built: one training row per Segment R campaign send, with features known before the send and labels only for closed windows.
- **Declared grain:** customer_send_id. This is not a uniqueness test.
- **Partition / cluster:** send_date (spec) / customer_bucket, customer_id (spec).
- **Coverage:** not built in BigQuery yet to not built in BigQuery yet, not built. Gaps: not applicable.
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** not in BigQuery yet (checked in `__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, 2026-12-16).
- **Spec:** `tables/training/campaign_response_training/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | not built in BigQuery yet (column `send_date`) |
| Last date | not built in BigQuery yet |
| Cadence | not built |
| Gaps | not applicable |
| Size of the date range | none |
| Other date columns | none |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | not in BigQuery yet |
| Last changed in BigQuery | not in BigQuery yet |
| Evidence | `__TABLES__` and INFORMATION_SCHEMA.COLUMNS show no such table (2026-12-16) |

## Lineage

- Spec input `raw.campaign_send_history@4`. Lookback 0 days; known_from not set.
- Spec input `labels.campaign_outcomes@4`. Lookback 0 days; known_from not set.

## Columns

No column list found: the table is not in BigQuery, its folder has no build.sql and no README column table, and no older copy exists. Source: none found.

## Quirks and traps

- The v4 send and outcome inputs are not in this tree. Their join keys and dates, and the feature list, still need to be pinned.
- There is no build SQL. A null known_from marks an unknown date in this disabled spec, not permission to read an input.

## Synthetic examples

Not given, because the columns are unknown.

## Evidence

- TABLES: `c2882477-0d67-40d7-92d3-e7073c0bbcca` (dataset metadata query).
- COLUMNS: `fa37cb81-9e57-46fb-8fb1-53cc25fec4f5` (dataset metadata query).
- COLUMN_FIELD_PATHS: `15827572-762f-4775-b476-85881dc0e174` (dataset metadata query).
- TABLE_OPTIONS: `ef0edd29-1a7e-47a5-8ff7-80b9078c69f6` (dataset metadata query).
- PARTITIONS: `bd78d7a0-850c-4a71-97dc-9eeaffcf19f5` (dataset metadata query).
- VIEWS: `f59d28c5-f059-41da-a07d-127af360be4d` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
