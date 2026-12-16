# wmt-rev-cdi-prod.campaign_features_level_1.push_optin_email_customer_map_v1

- **Logical names:** `push_optin_email_customer_map@1`
- **Layer/status:** features.level_1 / migrated_copy_only; BigQuery: **CLONE**.
- **What a row means:** For every customer who opted in to push messages: the hashed email address and the customer it belongs to, with the customer's bucket.
- **Declared grain:** email_md5_hash, customer_id. This is not a uniqueness test.
- **Partition / cluster:** — / email_md5_hash.
- **Coverage:** no date column to no date column, static table, written once (see Created date). Gaps: not applicable.
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 21,706,764 rows, 1.0 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/features/level_1/push_optin_email_customer_map/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | no date column (column `none`) |
| Last date | no date column |
| Cadence | static table, written once (see Created date) |
| Gaps | not applicable |
| Size of the date range | none |
| Other date columns | none |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | table metadata |

## Lineage

BigQuery description: "optin_storefmt: push opt-in email hash -> cust_uniq_id (buckets 0-9, 20-99) via push_optin_cid_copy (2026-07-16) + cce_idmap_precut_c0831_v1; sql harness/sql/optin_storefmt/02_optin_email_map_c0831_v1.sql"

- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.cce_optin_email_cuid_c0831_v1](cce_optin_email_cuid_c0831_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `email_md5_hash` | STRING | MD5 hash of the email address used for opt-in matching. | not profiled | not profiled | — | nullable, cluster column 1 |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable |
| `customer_bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false): a copy-only table; the runner never writes it and the migrated table is not replaced.
- The opt-in source is an undated copy of an outside table made on 2026-07-16. A copy like this once gave a feature that leaked the outcome (leak guard README); the map must only be used for cuts on or after 2026-08-31.
- A customer who opted in after 2026-07-16 is missing from the map; a customer who opted out afterwards is still in it.
- Only buckets 0-9 and 20-99 are held, the old table was not made for the other ranges.
- The old table sits in the campaign dataset of the old name; whether the migrated copy kept a table expiry was not checked here.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `email_md5_hash` | syn_email_md5_ha_1 | syn_email_md5_ha_2 | syn_email_md5_ha_3 |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `customer_bucket` | 3 | 7 | 0 |

## Evidence

- TABLES: `4c9d50ad-e164-4cfb-842f-e001439ffab7` (dataset metadata query).
- COLUMNS: `3b09b2ef-a05f-43d7-ab5d-121ad657bf6f` (dataset metadata query).
- COLUMN_FIELD_PATHS: `7f93efb6-97db-4c65-9cad-bdc3ed80ee36` (dataset metadata query).
- TABLE_OPTIONS: `776804fe-79ec-42c8-95a4-8ac5c3a0f002` (dataset metadata query).
- PARTITIONS: `d9656a29-137a-4f55-a6ee-d3a45d05e13c` (dataset metadata query).
- VIEWS: `cb209182-63b2-4c23-bae2-b76d783fca57` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
