# wmt-rev-cdi-prod.persona_labeling_campaign.campaign_track_snap_v1

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2024-05-03 to 2026-07-31, irregular snapshots (10 dates, median 91 days apart) (partition IDs). Gaps: all dates: 2024-05-03, 2024-08-02, 2024-11-01, 2025-01-31, 2025-05-02, 2025-08-01, 2025-10-31, 2026-01-30, 2026-05-01, 2026-07-31.
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 2,524,824,218 rows, 396.3 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2024-05-03 (column `snapshot_end_dt`) |
| Last date | 2026-07-31 |
| Cadence | irregular snapshots (10 dates, median 91 days apart) (partition IDs) |
| Gaps | all dates: 2024-05-03, 2024-08-02, 2024-11-01, 2025-01-31, 2025-05-02, 2025-08-01, 2025-10-31, 2026-01-30, 2026-05-01, 2026-07-31 |
| Size of the date range | 10 partitions |
| Other date columns | none |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-11-18 |
| Last changed in BigQuery | 2026-11-19 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 62a2e7e7-8ebc-4b5a-9733-70e69c6ef34d) |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_raw.customer_track_snapshot_v1](customer_track_snapshot_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `snapshot_end_dt` | DATE | Snapshot end date | not profiled | not profiled | — | nullable, partition column |
| `snap_prev` | DATE | the T52 snapshot ~52 weeks earlier that the track state compares with | not profiled | not profiled | — | nullable |
| `cust_uniq_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 1 |
| `wk_now` | INT64 | This holds the current week value associated with the customer's campaign track snapshot. | not profiled | not profiled | — | nullable |
| `wk_prev` | INT64 | This holds the previous week value associated with the customer's campaign track snapshot. | not profiled | not profiled | — | nullable |
| `band_now` | INT64 | Band now | not profiled | not profiled | — | nullable |
| `band_prev` | INT64 | Activity band from the previous tracking snapshot. | not profiled | not profiled | — | nullable |
| `track_state` | STRING | campaign.targeting.states.track_state rules | not profiled | not profiled | — | nullable |
| `persona_snap` | STRING | now = persona codes at snapshot_end_dt; prev = at snap_prev (no active week now) | not profiled | not profiled | — | nullable |
| `c_channel_mix` | INT64 | This is the code for the customer's shopping channel mix classification. | not profiled | not profiled | — | nullable |
| `c_shopping_frequency` | INT64 | This is the code for the customer's shopping frequency classification. | not profiled | not profiled | — | nullable |
| `c_spend_tier` | INT64 | This is the code for the customer's spend tier classification. | not profiled | not profiled | — | nullable |
| `c_online_fulfilment_mode` | INT64 | This is the code for the customer's online order fulfillment mode classification. | not profiled | not profiled | — | nullable |
| `c_digital_engagement` | INT64 | This is the code for the customer's digital engagement classification. | not profiled | not profiled | — | nullable |
| `c_basket_mission` | INT64 | This is the code for the customer's basket mission classification. | not profiled | not profiled | — | nullable |
| `c_trip_style` | INT64 | This is the code for the customer's trip style classification. | not profiled | not profiled | — | nullable |
| `c_wplus_membership` | INT64 | This is the code for the customer's Walmart Plus membership classification. | not profiled | not profiled | — | nullable |
| `c_geo_settlement` | INT64 | This is the customer's T52 settlement code used as an exact-match key. | not profiled | not profiled | — | nullable |
| `t52_omni_recency_days` | INT64 | This is the number of days since the customer's most recent purchase across online and store channels. | not profiled | not profiled | — | nullable |
| `t52_store_orders` | INT64 | This is the number of orders the customer placed through stores. | not profiled | not profiled | — | nullable |
| `t52_online_orders` | INT64 | This is the customer's count of online orders during the trailing 52-week period. | not profiled | not profiled | — | nullable |
| `gap_days` | INT64 | Gap days | not profiled | not profiled | — | nullable |
| `persona_rule` | STRING | Persona rule | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `snapshot_end_dt` | 2026-07-31 | 2026-07-22 | 2026-06-21 |
| `snap_prev` | 2026-07-31 | 2026-07-22 | 2026-06-21 |
| `cust_uniq_id` | 1 | 3 | 0 |
| `wk_now` | 1 | 3 | 0 |
| `wk_prev` | 1 | 3 | 0 |
| `band_now` | 1 | 3 | 0 |
| `band_prev` | 1 | 3 | 0 |
| `track_state` | syn_track_state_1 | syn_track_state_2 | syn_track_state_3 |
| `persona_snap` | syn_persona_snap_1 | syn_persona_snap_2 | syn_persona_snap_3 |
| `c_channel_mix` | 1 | 3 | 0 |
| `c_shopping_frequency` | 1 | 3 | 0 |
| `c_spend_tier` | 1 | 3 | 0 |
| `c_online_fulfilment_mode` | 1 | 3 | 0 |
| `c_digital_engagement` | 1 | 3 | 0 |
| `c_basket_mission` | 1 | 3 | 0 |
| `c_trip_style` | 1 | 3 | 0 |
| `c_wplus_membership` | 1 | 3 | 0 |
| `c_geo_settlement` | 1 | 3 | 0 |
| `t52_omni_recency_days` | 1 | 3 | 0 |
| `t52_store_orders` | 1 | 3 | 0 |
| `t52_online_orders` | 1 | 3 | 0 |
| `gap_days` | 1 | 3 | 0 |
| `persona_rule` | syn_persona_rule_1 | syn_persona_rule_2 | syn_persona_rule_3 |

## Evidence

- TABLES: `773b42e7-d16d-4516-8f60-ab1ab2ac089d` (dataset metadata query).
- COLUMNS: `6803b089-5f44-4930-9fc0-9d16f6553e18` (dataset metadata query).
- COLUMN_FIELD_PATHS: `5c8cb28c-f1fd-4a5f-a393-5cb5db1cf073` (dataset metadata query).
- TABLE_OPTIONS: `2ead557b-3918-4f32-8cf4-59276b76599e` (dataset metadata query).
- PARTITIONS: `1fbce3ed-5d49-49c9-be88-5331e9283eb5` (dataset metadata query).
- VIEWS: `73ef7705-e502-461b-858d-0e2dd8c2d81a` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
