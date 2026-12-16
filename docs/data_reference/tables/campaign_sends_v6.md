# wmt-rev-cdi-prod.campaign_features_level_1.campaign_sends_v6

- **Logical names:** `campaign_sends@6`, `features.level_1.campaign_sends@6`
- **Layer/status:** features.level_1 / slice_versioned; BigQuery: **Not listed in current metadata**.
- **What a row means:** One row for each customer send of a Segment R campaign, capped like version 5.
- **Declared grain:** cut_id, customer_send_id. This is not a uniqueness test.
- **Partition / cluster:** send_date (spec) / customer_bucket, customer_id (spec).
- **Coverage:** 2024-12-01 to 2026-08-31, planned window in spec.yaml; not built in BigQuery. Gaps: unknown (not built).
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** not in BigQuery yet (checked in `__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, 2026-12-16).
- **Spec:** `tables/features/level_1/campaign_sends_v6/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2024-12-01 (column `send_date`) |
| Last date | 2026-08-31 |
| Cadence | planned window in spec.yaml; not built in BigQuery |
| Gaps | unknown (not built) |
| Size of the date range | none |
| Other date columns | none |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | input `raw.campaign_send_history@3` known from 2026-08-31 |
| Created in BigQuery | not in BigQuery yet |
| Last changed in BigQuery | not in BigQuery yet |
| Evidence | spec.yaml window |

## Lineage

- Spec input `raw.campaign_send_history@3`. Lookback 0 days; known_from 2026-08-31.
- Spec input `raw.segment_r_campaigns@2`. Lookback 0 days; known_from not set.
- Spec input `legacy.cce_camp_msg_type_labels_v2`. Lookback 0 days; known_from not set.
- Upstream: [wmt-rev-cdi-prod.campaign_raw.campaign_send_history_v3](campaign_send_history_v3.md).
- Upstream: [wmt-rev-cdi-prod.campaign_raw.segment_r_campaigns_v2](segment_r_campaigns_v2.md).
- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.cce_camp_msg_type_labels_v2](cce_camp_msg_type_labels_v2.md).

## Columns

Schema source: final SELECT of `tables/features/level_1/campaign_sends_v6/build.sql` (table not in BigQuery yet; types guessed from the same column name elsewhere, else from the name). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable |
| `customer_bucket` | INT64 | Customer bucket | not profiled | not profiled | — | nullable |
| `customer_send_id` | STRING | From the name: customer send id. | not profiled | not profiled | — | nullable |
| `row_date` | DATE | Send date used as the reference date for this sampling row. | not profiled | not profiled | — | nullable |
| `message_send_id` | STRING | From the name: message send id. | not profiled | not profiled | — | nullable |
| `send_date` | DATE | From the name: send date. | not profiled | not profiled | — | nullable |
| `send_quarter` | DATE | Send quarter | not profiled | not profiled | — | nullable |
| `channel` | STRING | vehicle: eml or push | not profiled | not profiled | — | nullable |
| `message_id` | STRING | Braze message_id | not profiled | not profiled | — | nullable |
| `campaign_id` | INT64 | This identifies the campaign associated with the record. | not profiled | not profiled | — | nullable |
| `campaign_type` | STRING | Campaign type | not profiled | not profiled | — | nullable |
| `type_source` | STRING | Type source | not profiled | not profiled | — | nullable |
| `map_source` | STRING | Map source | not profiled | not profiled | — | nullable |
| `has_pre_cut_id_map` | INT64 | This indicates whether the customer has a mapping in the frozen identifier map created before the cut date. | not profiled | not profiled | — | nullable |
| `label_needs_store_data_after_cutoff` | INT64 | This indicates whether the anchor's label requires in-store data from after the cutoff. | not profiled | not profiled | — | nullable |
| `split_role` | STRING | Split role | not profiled | not profiled | — | nullable |
| `purge_gap_days` | INT64 | Purge gap days | not profiled | not profiled | — | nullable |
| `purge_until` | DATE | Purge until | not profiled | not profiled | — | nullable |
| `cap_rank` | INT64 | Cap rank | not profiled | not profiled | — | nullable |
| `cap_q` | INT64 | Maximum sends the sampling rule keeps in the stratum for the covered part of the quarter. | not profiled | not profiled | — | nullable |
| `available_count_in_stratum` | INT64 | The number of records available in the sampling stratum for the associated send or customer row. | not profiled | not profiled | — | nullable |
| `cap_weight` | FLOAT64 | Cap weight | not profiled | not profiled | — | nullable |
| `cut_id` | STRING | From the name: cut id. | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner can build a whole window in one run and the owner settles the known issues; a date range fill of this table is refused (whole window only).
- WHOLE WINDOW ONLY: the cap looks at every send of a customer in a calendar quarter, so a date range fill cannot reproduce it: a range that cuts a quarter keeps other sends (a test shows a send that the whole window cut coming back in a one month range). The table goes under `whole_window_only` and the spec says `full_window_only: true`, so the runner refuses a date range fill. A build must be run once for the whole window (first send day to last send day); the first and last quarter are then cut at the window edges, as in the old view. The cap itself is scaled by the days of the window inside each quarter (`cap_q`), so the first and last day of the window change the cap of the first and last quarter. A shorter window gives a different cap, not only fewer rows.
- NEW TABLE, NOT A REBUILD: there is no old object to compare with. The columns, the type rule and the cap rule are guesses made from version 5 (see the open questions).
- `raw.campaign_send_history@3` is the Segment R filtered build of the folder `tables/raw/campaign_send_history`. The migrated table `campaign_raw.campaign_send_history_v3` has other columns (`cut_date`, no `customer_send_id`, `message_send_id` or `cut_id`) and no date partition, so this build cannot read it. Dry run bytes for this table could not be measured on the real inputs (see the dry run section).
- `raw.segment_r_campaigns@2` is a whole-window table (one row for each cut and campaign) that does not exist in BigQuery yet. This build only reads its `campaign_id` and `message_ids`, over the cuts up to the window end (`text_cut_date <= end_date`; a later cut is not used), so a campaign listed under two cuts counts once. The runner's input check treats it as a dated table (its partition is `text_cut_date`); how it will check a table like this is not known.
- The campaign type comes from the message labels only (`cce_camp_msg_type_labels_v2`). There is no campaign label input, so `type_source` is `message_v2` or `none`.
- The store cutoff for `label_needs_store_data_after_cutoff` is taken from the `cut_id` of the row (the cut date), not from a date written in the query.
- OWNER DECISION: the send source `raw.campaign_send_history@3` (made from `cce_camp_send_spine_c0831_v3`) was made at the 2026-08-31 cut (`known_from: 2026-08-31` on the input) and is applied to every send day; not for historical features before 2026-08-31.
- Only customers of buckets 0-9 are read; the role `ladder` cannot occur.
- The campaign list and the type labels have no `known_from`: the labels were made on 2026-12-12 (label folder READMEs), long after the sends they type, and no date rule is applied to them. The campaign list is read only up to the window end (`text_cut_date <= end_date`). Whether text-only labels may type earlier sends is an owner question.
- The offline tests use a stand-in hash in duckdb. They prove the rule (the smallest hash is kept first) but not which sends BigQuery `FARM_FINGERPRINT` picks.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `customer_bucket` | 3 | 7 | 0 |
| `customer_send_id` | SYN-CUST-1 | SYN-CUST-2 | SYN-CUST-3 |
| `row_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `message_send_id` | SYN-MESS-1 | SYN-MESS-2 | SYN-MESS-3 |
| `send_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `send_quarter` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `channel` | OG | DOTCOM | STORE |
| `message_id` | SYN-MESS-1 | SYN-MESS-2 | SYN-MESS-3 |
| `campaign_id` | SYN-CAMP-1 | SYN-CAMP-2 | SYN-CAMP-3 |
| `campaign_type` | department | deals_only | walmart_plus |
| `type_source` | syn_type_source_1 | syn_type_source_2 | syn_type_source_3 |
| `map_source` | syn_map_source_1 | syn_map_source_2 | syn_map_source_3 |
| `has_pre_cut_id_map` | 1 | 3 | 0 |
| `label_needs_store_data_after_cutoff` | 1 | 3 | 0 |
| `split_role` | fit | tune | calibrate |
| `purge_gap_days` | 1 | 3 | 0 |
| `purge_until` | 2026-08-31 | 2026-08-22 | 2026-07-22 |
| `cap_rank` | 1 | 3 | 0 |
| `cap_q` | 1 | 3 | 0 |
| `available_count_in_stratum` | 1 | 3 | 0 |
| `cap_weight` | 12.48 | 3.97 | 0.0 |
| `cut_id` | c0831 | c0831 | c0531 |

## Evidence

- TABLES: `4c9d50ad-e164-4cfb-842f-e001439ffab7` (dataset metadata query).
- COLUMNS: `3b09b2ef-a05f-43d7-ab5d-121ad657bf6f` (dataset metadata query).
- COLUMN_FIELD_PATHS: `7f93efb6-97db-4c65-9cad-bdc3ed80ee36` (dataset metadata query).
- TABLE_OPTIONS: `776804fe-79ec-42c8-95a4-8ac5c3a0f002` (dataset metadata query).
- PARTITIONS: `d9656a29-137a-4f55-a6ee-d3a45d05e13c` (dataset metadata query).
- VIEWS: `cb209182-63b2-4c23-bae2-b76d783fca57` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
