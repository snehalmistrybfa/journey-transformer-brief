# wmt-rev-cdi-prod.persona_labeling_scratch.cce_camp_resp_v2_p3_send

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2026-05-15 to 2026-05-15, one date only (distinct values of `source_end`). Gaps: not applicable (one date).
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 3,242,551 rows, 394.6 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2026-05-15 (column `source_end`) |
| Last date | 2026-05-15 |
| Cadence | one date only (distinct values of `source_end`) |
| Gaps | not applicable (one date) |
| Size of the date range | 1 distinct dates; about 928,100 rows in buckets 0-9; NULL dates in 0 rows |
| Other date columns | `as_of` runs 2026-08-31 to 2026-08-31 |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-12-10 |
| Last changed in BigQuery | 2026-12-12 |
| Evidence | aggregate query job bf8b2841-638b-4385-8aef-3e6fe9373762, buckets 0-9 only |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_features_level_2.campaign_response_history_p3_send_v2](campaign_response_history_p3_send_v2.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `cust_uniq_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 2 |
| `bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable, cluster column 1 |
| `channel` | STRING | vehicle: eml or push | not profiled | not profiled | — | nullable |
| `n_sends_pm` | INT64 | The number of campaign sends to the customer in this channel from December 1, 2025 through May 15, 2026, excluding health campaigns. | not profiled | not profiled | — | nullable |
| `n_delivered` | INT64 | This counts campaign messages delivered to the customer on the recorded channel. | not profiled | not profiled | — | nullable |
| `n_opened` | INT64 | This counts recorded opens for the campaign send. | not profiled | not profiled | — | nullable |
| `n_clicked` | INT64 | The value counts clicks attributed to the customer’s send. | not profiled | not profiled | — | nullable |
| `n_unsub` | INT64 | This is the number of campaign sends on which the customer unsubscribed. | not profiled | not profiled | — | nullable |
| `n_bounced` | INT64 | The value counts messages sent to the customer that bounced. | not profiled | not profiled | — | nullable |
| `n_visited` | INT64 | This is the number of campaign sends credited with a customer visit. | not profiled | not profiled | — | nullable |
| `n_converted` | INT64 | The value counts sends to the customer marked as converted. | not profiled | not profiled | — | nullable |
| `n_opened_last90` | INT64 | This counts campaign opens recorded during the last 90 days. | not profiled | not profiled | — | nullable |
| `n_clicked_last90` | INT64 | The value counts the customer’s campaign clicks during the last 90 days. | not profiled | not profiled | — | nullable |
| `n_delivered_last90` | INT64 | This counts campaign messages delivered to the customer across channels in the last 90 days. | not profiled | not profiled | — | nullable |
| `opens_never_click` | BOOL | Opens never click | not profiled | not profiled | — | nullable |
| `source_end` | DATE | Source end | not profiled | not profiled | — | nullable |
| `as_of` | DATE | As of | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `cust_uniq_id` | 1 | 3 | 0 |
| `bucket` | 3 | 7 | 0 |
| `channel` | OG | DOTCOM | STORE |
| `n_sends_pm` | 1 | 3 | 0 |
| `n_delivered` | 1 | 3 | 0 |
| `n_opened` | 1 | 3 | 0 |
| `n_clicked` | 1 | 3 | 0 |
| `n_unsub` | 1 | 3 | 0 |
| `n_bounced` | 1 | 3 | 0 |
| `n_visited` | 1 | 3 | 0 |
| `n_converted` | 1 | 3 | 0 |
| `n_opened_last90` | 1 | 3 | 0 |
| `n_clicked_last90` | 1 | 3 | 0 |
| `n_delivered_last90` | 1 | 3 | 0 |
| `opens_never_click` | true | false | false |
| `source_end` | 2026-05-15 | 2026-05-15 | 2026-05-15 |
| `as_of` | 2026-05-15 | 2026-05-15 | 2026-05-15 |

## Evidence

- TABLES: `53c20673-5f52-4102-be31-dfa9978fb3ab` (dataset metadata query).
- COLUMNS: `ab39b48f-ec9b-4ddc-934e-d32be7f163fc` (dataset metadata query).
- COLUMN_FIELD_PATHS: `b0f5b017-5b37-4dab-9cf8-35f60c13d479` (dataset metadata query).
- TABLE_OPTIONS: `ea3f37c6-3f9a-4ab3-92a5-3684662d06ce` (dataset metadata query).
- PARTITIONS: `2fcf07ef-538b-48b8-80e6-dd1c1485e50c` (dataset metadata query).
- VIEWS: `58bea679-7087-4bf1-97bb-b2b8f777ed73` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
