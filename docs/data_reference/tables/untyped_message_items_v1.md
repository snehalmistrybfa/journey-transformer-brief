# wmt-rev-cdi-prod.campaign_features_level_1.untyped_message_items_v1

- **Logical names:** `untyped_message_items@1`
- **Layer/status:** features.level_1 / slice_versioned; BigQuery: **CLONE**.
- **What a row means:** One row for each message id that was sent in the window and is not one of the labelled Segment R campaigns.
- **Declared grain:** message_id. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2024-12-01 to 2026-10-18, daily (distinct values of `first_send`). Gaps: days with no row: 26 gap(s): 2025-05-30 to 2025-05-30 missing; 2025-07-18 to 2025-07-18 missing; 2025-08-13 to 2025-08-13 missing; 2025-10-11 to 2025-10-11 missing; 2025-10-31 to 2025-10-31 missing; 2025-12-24 to 2025-12-24 missing; 2025-12-29 to 2025-12-29 missing; 2025-12-31 to 2025-12-31 missing; plus 18 more gaps (this is an event date in a small table, so a day with no row is normal, not missing data).
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 9,005 rows, 4.6 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/features/level_1/untyped_message_items/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2024-12-01 (column `first_send`) |
| Last date | 2026-10-18 |
| Cadence | daily (distinct values of `first_send`) |
| Gaps | days with no row: 26 gap(s): 2025-05-30 to 2025-05-30 missing; 2025-07-18 to 2025-07-18 missing; 2025-08-13 to 2025-08-13 missing; 2025-10-11 to 2025-10-11 missing; 2025-10-31 to 2025-10-31 missing; 2025-12-24 to 2025-12-24 missing; 2025-12-29 to 2025-12-29 missing; 2025-12-31 to 2025-12-31 missing; plus 18 more gaps (this is an event date in a small table, so a day with no row is normal, not missing data) |
| Size of the date range | 659 distinct dates; about 9,000 rows; NULL dates in 0 rows |
| Other date columns | `last_send` runs 2024-12-01 to 2026-10-18 |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | input `legacy.cce_camp_send_spine_c0831_v3` known from 2026-08-31; input `legacy.v_message_metadata_cp_adhoc` known from 2026-11-05; input `legacy.message_meta_data1` known from 2026-05-21 |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | aggregate query job 5b6d1b2f-1940-4fe3-a601-c8c96a95d158 |

## Lineage

BigQuery description: "One row = one untyped message id (not in the 855 labelled Segment R campaigns; same test as cce_spine_p1_send_v3), sends over buckets 0-9 and 20-99 of cce_camp_send_spine_c0831_v3, 2024-12-01 to 2026-10-18. Text from campaign_crm_message_v1, v_message_metadata_cp_adhoc (Nov), message_meta_data1 (May). For after_0531 rows, taggers may use only name + May email text. Built by helpers/untyped_msg_items_20261212 (step v4-untyped-items)."

- Spec input `legacy.cce_camp_send_spine_c0831_v3`. Lookback 0 days; known_from 2026-08-31.
- Spec input `legacy.segr_campaign_info_v1`. Lookback 0 days; known_from not set.
- Spec input `legacy.cce_camp_text_labels_v3`. Lookback 0 days; known_from not set.
- Spec input `raw.crm_messages@1`. Lookback 0 days; known_from not set.
- Spec input `legacy.v_message_metadata_cp_adhoc`. Lookback 0 days; known_from 2026-11-05.
- Spec input `legacy.message_meta_data1`. Lookback 0 days; known_from 2026-05-21.
- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.cce_untyped_msg_items_v1](cce_untyped_msg_items_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `message_id` | STRING | Braze message_id | not profiled | not profiled | — | nullable |
| `channel` | STRING | vehicle: eml or push | not profiled | not profiled | — | nullable |
| `channel_count` | INT64 | The value counts the channels associated with the campaign or message. | not profiled | not profiled | — | nullable |
| `send_rows` | INT64 | Send rows | not profiled | not profiled | — | nullable |
| `first_send` | DATE | First send | not profiled | not profiled | — | nullable |
| `last_send` | DATE | Last send | not profiled | not profiled | — | nullable |
| `name` | STRING | Name | not profiled | not profiled | — | nullable |
| `push_alert` | STRING | Push alert | not profiled | not profiled | — | nullable |
| `email_subject` | STRING | Email subject | not profiled | not profiled | — | nullable |
| `email_preheader` | STRING | Email preheader | not profiled | not profiled | — | nullable |
| `email_body_text` | STRING | Email body text | not profiled | not profiled | — | nullable |
| `crm_goal` | STRING | Crm goal | not profiled | not profiled | — | nullable |
| `crm_theme` | STRING | Crm theme | not profiled | not profiled | — | nullable |
| `workfront_theme` | STRING | This holds the Workfront marketing theme associated with the campaign or message. | not profiled | not profiled | — | nullable |
| `has_send_after_may_cutoff` | BOOL | Whether the message had any send after the May cutoff. | not profiled | not profiled | — | nullable |
| `has_send_after_august_cutoff` | BOOL | Whether the message had any send after the August cutoff. | not profiled | not profiled | — | nullable |
| `send_rank` | INT64 | Send rank | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false) until the runner knows the outside old tables and the owner settles the known issues; the migrated v1 table is not replaced. Sample build only: see the known issues.
- NOT a v1 rebuild of the migrated table: only sends of customers in buckets 0-9 are read (the old table also read buckets 20-99), and the window is the one you give (the old table used 2024-12-01 to 2026-10-18). Message counts, `send_rows`, `send_rank` and the set of messages differ. The migrated v1 table stays the real one: the message labels (message_types_v1 and v2) were made for exactly its 9,005 messages, and this build must not fill it.
- UNDER THE TIME RULE NO WINDOW GIVES ANY ROWS: the push text table has `known_from: 2026-11-05`, so the runner refuses any window that starts before 2026-11-05, and the only send source (`cce_camp_send_spine_c0831_v3`) ends on 2026-10-18. Every window the runner allows has zero sends, so this build can never give any of the old rows; the four dry-run windows named in the spec (2026-08-17..23, 2026-03-02..08, one day 2026-08-17, 2024-12-01..2026-10-18) are all refused by the runner. The migrated copy stays the only source of these rows. `known_from` is kept as it is and must not be loosened.
- The two cutoff flags `has_send_after_may_cutoff` and `has_send_after_august_cutoff` are not built. The old query wrote the cut dates in the code; here no date may be written in code and the runner has no placeholder for a cut date yet. The migrated copy keeps both columns.
- Whole window only (`full_window_only`): `first_send`, `last_send`, `send_rows`, `channel_count` and `send_rank` are worked out over the whole window. Two date ranges would write two partial rows for one message.
- A message sent on more than one channel gets one of its channels (any one, as in the old query); `channel_count` tells you it has more than one.
- Email subject and preheader: the old query took any one non-empty value. This build takes the first one in alphabetical order, so the same input always gives the same text. The body is the longest cleaned body, cut at 1500 characters, as before.
- The old query read the email text of only the messages in the item list; this build reads all of the table and joins later. Same rows; only the speed differs (bytes billed not compared).
- Input dates (the old query's comments, not checked): push text and Workfront theme were loaded on 2026-11-05 (`known_from` on `legacy.v_message_metadata_cp_adhoc`), email text on 2026-05-21 (`known_from` on `legacy.message_meta_data1`). The old table used both texts for every send day. The runner will refuse a window that starts before 2026-11-05.
- The date rule for the labeling (a0_date_rule option 2: for a message last sent after 2026-05-31, push alert, goal and theme must not be shown to a labeler) is applied when the items are exported, not in this table. The table holds all the text.
- `raw.crm_messages@1` is a one-time Hive export; the day it was made is not recorded. `legacy.segr_campaign_info_v1` has no recorded date either. `legacy.cce_camp_text_labels_v3` was made on 2026-12-12 (job folder name), but no `known_from` is declared for it: it only decides which messages are already typed. The owner decides if that is right.
- The two outside tables (`wmt-mnm-core-intel.cds_core.message_meta_data1` and `wmt-ecommerce-operations.gpa_wplus_stg.v_message_metadata_cp_adhoc`) are not in this repository; they are live tables or views and their rows can change after the old table was made. The dry run reads them; a real run was not tried.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `message_id` | SYN-MESS-1 | SYN-MESS-2 | SYN-MESS-3 |
| `channel` | OG | DOTCOM | STORE |
| `channel_count` | 1 | 3 | 0 |
| `send_rows` | 1 | 3 | 0 |
| `first_send` | 2026-10-18 | 2026-10-09 | 2026-09-08 |
| `last_send` | 2026-10-18 | 2026-10-09 | 2026-09-08 |
| `name` | syn_name_1 | syn_name_2 | syn_name_3 |
| `push_alert` | syn_push_alert_1 | syn_push_alert_2 | syn_push_alert_3 |
| `email_subject` | syn_email_subjec_1 | syn_email_subjec_2 | syn_email_subjec_3 |
| `email_preheader` | syn_email_prehea_1 | syn_email_prehea_2 | syn_email_prehea_3 |
| `email_body_text` | syn_email_body_t_1 | syn_email_body_t_2 | syn_email_body_t_3 |
| `crm_goal` | syn_crm_goal_1 | syn_crm_goal_2 | syn_crm_goal_3 |
| `crm_theme` | syn_crm_theme_1 | syn_crm_theme_2 | syn_crm_theme_3 |
| `workfront_theme` | syn_workfront_th_1 | syn_workfront_th_2 | syn_workfront_th_3 |
| `has_send_after_may_cutoff` | true | false | false |
| `has_send_after_august_cutoff` | true | false | false |
| `send_rank` | 1 | 3 | 0 |

## Evidence

- TABLES: `4c9d50ad-e164-4cfb-842f-e001439ffab7` (dataset metadata query).
- COLUMNS: `3b09b2ef-a05f-43d7-ab5d-121ad657bf6f` (dataset metadata query).
- COLUMN_FIELD_PATHS: `7f93efb6-97db-4c65-9cad-bdc3ed80ee36` (dataset metadata query).
- TABLE_OPTIONS: `776804fe-79ec-42c8-95a4-8ac5c3a0f002` (dataset metadata query).
- PARTITIONS: `d9656a29-137a-4f55-a6ee-d3a45d05e13c` (dataset metadata query).
- VIEWS: `cb209182-63b2-4c23-bae2-b76d783fca57` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
