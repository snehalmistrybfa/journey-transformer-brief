# wmt-rev-cdi-prod.campaign_raw.crm_message_campaign_types_v1

- **Logical names:** `crm_message_campaign_types@1`
- **Layer/status:** raw / slice_versioned; BigQuery: **CLONE**.
- **What a row means:** One row for each Braze message id with its campaign key, campaign type and family, and `type_source`, which says whether the type came from the exact CRM name, from the co-occurrence name, or why the message has no type.
- **Declared grain:** channel, message_id. This is not a uniqueness test.
- **Partition / cluster:** — / channel, message_id.
- **Coverage:** 2025-12-01 to 2026-05-15, daily (distinct values of `first_send`). Gaps: days with no row: 1 gap(s): 2026-02-27 to 2026-02-27 missing (this is an event date in a small table, so a day with no row is normal, not missing data).
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** 2,870 rows, 391.3 KB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/crm_message_campaign_types/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2025-12-01 (column `first_send`) |
| Last date | 2026-05-15 |
| Cadence | daily (distinct values of `first_send`) |
| Gaps | days with no row: 1 gap(s): 2026-02-27 to 2026-02-27 missing (this is an event date in a small table, so a day with no row is normal, not missing data) |
| Size of the date range | 165 distinct dates; about 2,900 rows; NULL dates in 0 rows |
| Other date columns | `last_send` runs 2025-12-01 to 2026-05-15 |
| Known lag | 1 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | aggregate query job 4fb9f95e-3f4a-4146-aee0-95a583b454d2 (run on the twin copy `wmt-rev-cdi-prod.persona_labeling_campaign.campaign_message_type_v1`, same rows and columns) |

## Lineage

BigQuery description: "campaign_message_type_v1: message_id -> campaign_key and campaign type (round 6). sql/90_campaign/80_mech_message_type.sql"

- Spec input `legacy.campaign_mech_name_dim_v1`. Lookback 0 days; known_from not set.
- Spec input `raw.crm_message_campaign_names@1`. Lookback 0 days; known_from not set.
- Spec input `raw.crm_campaign_types@1`. Lookback 0 days; known_from not set.
- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.campaign_message_type_v1](campaign_message_type_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `channel` | STRING | vehicle: eml or push | not profiled | not profiled | — | nullable, cluster column 1 |
| `message_id` | STRING | Braze message_id | not profiled | not profiled | — | nullable, cluster column 2 |
| `first_send` | DATE | First send | not profiled | not profiled | — | nullable |
| `last_send` | DATE | Last send | not profiled | not profiled | — | nullable |
| `customer_sends` | INT64 | Customer sends | not profiled | not profiled | — | nullable |
| `campaign_key` | STRING | Campaign key | not profiled | not profiled | — | nullable |
| `campaign_type` | STRING | Campaign type | not profiled | not profiled | — | nullable |
| `family` | STRING | Family | not profiled | not profiled | — | nullable |
| `type_source` | STRING | Type source | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated v1 table is not replaced.
- The old name list campaign_mech_name_dim_v1 is not in the migration map; it stays an old table input.
- OWNER DECISION: inherits the id map date issue of crm_activity_daily (the map is frozen at 2026-08-31 and applied to every date); not for historical features before 2026-08-31.
- Retrospective lookup: names are ranked from visit or click evidence up to the end of the build range, so a send on 17 August can get its name from 23 August responses. Descriptive use only; not for features as of an earlier date.
- Build once over one full source window (full_window_only): the grain has no date, so two chunks would write two partial rows for one key. A rebuild is a new version, never an append.
- Reads every message of the names table, as the old builder did (no first-send cut).
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `channel` | OG | DOTCOM | STORE |
| `message_id` | SYN-MESS-1 | SYN-MESS-2 | SYN-MESS-3 |
| `first_send` | 2026-05-15 | 2026-05-06 | 2026-04-05 |
| `last_send` | 2026-05-15 | 2026-05-06 | 2026-04-05 |
| `customer_sends` | 1 | 3 | 0 |
| `campaign_key` | syn_campaign_key_1 | syn_campaign_key_2 | syn_campaign_key_3 |
| `campaign_type` | department | deals_only | walmart_plus |
| `family` | syn_family_1 | syn_family_2 | syn_family_3 |
| `type_source` | syn_type_source_1 | syn_type_source_2 | syn_type_source_3 |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
