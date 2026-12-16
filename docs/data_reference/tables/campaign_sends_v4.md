# wmt-rev-cdi-prod.campaign_features_level_1.campaign_sends_v4

- **Logical names:** `campaign_sends@4`
- **Layer/status:** features.level_1 / slice_versioned; BigQuery: **VIEW**.
- **What a row means:** The same as version 3, with a type from the message labels when the campaign has none, and the column `type_source`.
- **Declared grain:** customer_send_id. This is not a uniqueness test.
- **Partition / cluster:** send_date (spec) / customer_bucket, customer_id (spec).
- **Coverage:** 2024-12-01 to 2026-10-18, planned window in spec.yaml; not built in BigQuery. Gaps: unknown (not built).
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** view (no stored rows) rows, 0 logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/features/level_1/campaign_sends_v4/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2024-12-01 (column `send_date`) |
| Last date | 2026-10-18 |
| Cadence | planned window in spec.yaml; not built in BigQuery |
| Gaps | unknown (not built) |
| Size of the date range | none |
| Other date columns | none |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | input `legacy.cce_camp_send_spine_c0831_v3` known from 2026-08-31 |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | spec.yaml window |

## Lineage

BigQuery description: "Inventory shows this is a VIEW over the send tables, not a table: recreated under the new name, old view stays. v5 merges the two cut views into one with cut_id. v1-v4 predate the Segment R flag; full-window comparison only. View inputs with customer buckets are restricted to buckets 0–9, 20–119, and 120–159; any narrower view filters still apply."

- Spec input `legacy.cce_camp_send_spine_c0831_v3`. Lookback 0 days; known_from 2026-08-31.
- Spec input `legacy.segr_campaign_info_v1`. Lookback 0 days; known_from not set.
- Spec input `legacy.cce_camp_text_labels_v3`. Lookback 0 days; known_from not set.
- Spec input `legacy.cce_camp_msg_type_labels_v1`. Lookback 0 days; known_from not set.

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `customer_bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable |
| `campaign_id` | INT64 | This identifies the campaign associated with the record. | not profiled | not profiled | — | nullable |
| `campaign_type` | STRING | This describes the type assigned to the campaign. | not profiled | not profiled | — | nullable |
| `quarterly_send_sample_cap` | INT64 | Maximum sends the sampling rule keeps in the stratum for the covered part of the quarter. | not profiled | not profiled | — | nullable |
| `cap_rank` | INT64 | Cap rank | not profiled | not profiled | — | nullable |
| `cap_weight` | FLOAT64 | Cap weight | not profiled | not profiled | — | nullable |
| `channel` | STRING | vehicle: eml or push | not profiled | not profiled | — | nullable |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable |
| `has_pre_cut_id_map` | INT64 | This indicates whether the customer has a mapping in the frozen identifier map created before the cut date. | not profiled | not profiled | — | nullable |
| `label_needs_store_data_after_cutoff` | INT64 | This indicates whether the anchor's label requires in-store data from after the cutoff. | not profiled | not profiled | — | nullable |
| `map_source` | STRING | Map source | not profiled | not profiled | — | nullable |
| `message_id` | STRING | Braze message_id | not profiled | not profiled | — | nullable |
| `available_count_in_stratum` | INT64 | The number of records available in the sampling stratum for the associated send or customer row. | not profiled | not profiled | — | nullable |
| `purge_gap_days` | INT64 | Purge gap days | not profiled | not profiled | — | nullable |
| `purge_until` | DATE | Purge until | not profiled | not profiled | — | nullable |
| `send_row_date` | DATE | Send date used as the reference date for this sampling row. | not profiled | not profiled | — | nullable |
| `customer_send_id` | STRING | From the name: customer send id. | not profiled | not profiled | — | nullable |
| `send_date` | DATE | From the name: send date. | not profiled | not profiled | — | nullable |
| `message_send_id` | STRING | From the name: message send id. | not profiled | not profiled | — | nullable |
| `send_quarter` | DATE | Send quarter | not profiled | not profiled | — | nullable |
| `split_role` | STRING | Split role | not profiled | not profiled | — | nullable |
| `type_source` | STRING | Type source | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can build a whole window in one run and the owner settles the known issues; a date range fill of this table is refused (whole window only).
- WHOLE WINDOW ONLY: the cap looks at every send of a customer in a calendar quarter, so a date range fill cannot reproduce it: a range that cuts a quarter keeps other sends (a test shows a send that the whole window cut coming back in a one month range). The table goes under `whole_window_only` and the spec says `full_window_only: true`, so the runner refuses a date range fill. A build must be run once for the whole window (first send day to last send day); the first and last quarter are then cut at the window edges, as in the old view. The cap itself is scaled by the days of the window inside each quarter (`cap_q`), so the first and last day of the window change the cap of the first and last quarter. A shorter window gives a different cap, not only fewer rows.
- OWNER DECISION: the send source `cce_camp_send_spine_c0831_v3` was made at the 2026-08-31 cut (`known_from: 2026-08-31` on the input) and is applied to every send day; not for historical features before 2026-08-31.
- Only customers of buckets 0-9 are read. The old view also read the buckets from 20 to 99; those rows are not in this table (the cap is counted for each customer, so the rows of a customer are the same either way, by reading the query; not compared on data). The role `ladder`, which the old view gave to those other buckets, cannot occur here.
- The date 2026-08-31 (the store data cutoff) is written in the query for `label_needs_store_data_after_cutoff`, as in the old view, because it is a fact about the store data and not a window date. It should come from a setting (to do).
- The old view used `ANY_VALUE(camp_type)` for the campaign type; this build uses `MIN(camp_type)` so a rebuild gives the same rows. They differ only for a campaign with two type rows; whether any campaign has two was not checked.
- A send of a message in no Segment R campaign, or in more than one, stays in the table with an empty `campaign_id` and type `untyped`, as in the old view (the old views come before the Segment R rule); the Segment R rule is applied later, by the modeling steps.
- The input lookups (the campaign list and the type labels) have no `known_from`: the campaign list has no recorded date, and the labels were made on 2026-12-12 (label folder READMEs), long after the sends they type; no date rule is applied to them. Whether text-only labels may type earlier sends is an owner question.
- The old view wrote its window (2024-12-01 to 2026-10-18) in the query; here the window is the start and end date of the run. The send source holds sends up to 2026-11-17, so a longer window is possible.
- The offline tests use a stand-in hash in duckdb. They prove the rule (the smallest hash is kept first) but not which sends BigQuery `FARM_FINGERPRINT` picks.
- No comparison with the old view on data was run yet (status `slice_versioned`); the new table name does not exist in BigQuery yet (checked with a dry run).
- Sends from 2026-08-31 on only; no parity with the old view is possible. The send source has `known_from: 2026-08-31`, so the runner refuses every window that starts before 2026-08-31 (test runs included), and the old view's window 2024-12-01..2026-10-18 cannot be run. The migrated name is kept for test tables only; before any real write this build moves to the next free version.
- A message label row with an empty type is ignored. A message with several typed rows gets the smallest type.
- This is a view. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `customer_bucket` | 3 | 7 | 0 |
| `campaign_id` | SYN-CAMP-1 | SYN-CAMP-2 | SYN-CAMP-3 |
| `campaign_type` | department | deals_only | walmart_plus |
| `quarterly_send_sample_cap` | 1 | 3 | 0 |
| `cap_rank` | 1 | 3 | 0 |
| `cap_weight` | 12.48 | 3.97 | 0.0 |
| `channel` | OG | DOTCOM | STORE |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `has_pre_cut_id_map` | 1 | 3 | 0 |
| `label_needs_store_data_after_cutoff` | 1 | 3 | 0 |
| `map_source` | syn_map_source_1 | syn_map_source_2 | syn_map_source_3 |
| `message_id` | SYN-MESS-1 | SYN-MESS-2 | SYN-MESS-3 |
| `available_count_in_stratum` | 1 | 3 | 0 |
| `purge_gap_days` | 1 | 3 | 0 |
| `purge_until` | 2026-10-18 | 2026-10-09 | 2026-09-08 |
| `send_row_date` | 2026-10-18 | 2026-10-09 | 2026-09-08 |
| `customer_send_id` | SYN-CUST-1 | SYN-CUST-2 | SYN-CUST-3 |
| `send_date` | 2026-10-18 | 2026-10-09 | 2026-09-08 |
| `message_send_id` | SYN-MESS-1 | SYN-MESS-2 | SYN-MESS-3 |
| `send_quarter` | 2026-10-18 | 2026-10-09 | 2026-09-08 |
| `split_role` | fit | tune | calibrate |
| `type_source` | syn_type_source_1 | syn_type_source_2 | syn_type_source_3 |

## Evidence

- TABLES: `4c9d50ad-e164-4cfb-842f-e001439ffab7` (dataset metadata query).
- COLUMNS: `3b09b2ef-a05f-43d7-ab5d-121ad657bf6f` (dataset metadata query).
- COLUMN_FIELD_PATHS: `7f93efb6-97db-4c65-9cad-bdc3ed80ee36` (dataset metadata query).
- TABLE_OPTIONS: `776804fe-79ec-42c8-95a4-8ac5c3a0f002` (dataset metadata query).
- PARTITIONS: `d9656a29-137a-4f55-a6ee-d3a45d05e13c` (dataset metadata query).
- VIEWS: `cb209182-63b2-4c23-bae2-b76d783fca57` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
