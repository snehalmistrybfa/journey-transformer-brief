# wmt-rev-cdi-prod.campaign_raw.customer_track_snapshot_v1

- **Logical names:** `customer_track_snapshot@1`, `raw.customer_track_snapshot@1`
- **Layer/status:** raw / migrated_copy_only; BigQuery: **CLONE**.
- **What a row means:** For each customer on each snapshot day of the 52-week journey states (`journey_t52_states`): the activity band now and a year earlier, the track state (new or returning, growing, regular, declining, churned and so on), the persona codes (channel mix, shopping frequency, spend tier and the like), and which snapshot the persona codes came from.
- **Declared grain:** snapshot_end_dt, customer_id. This is not a uniqueness test.
- **Partition / cluster:** snapshot_end_dt / customer_id.
- **Coverage:** 2024-05-03 to 2026-07-31, irregular snapshots (10 dates, median 91 days apart) (partition IDs). Gaps: all dates: 2024-05-03, 2024-08-02, 2024-11-01, 2025-01-31, 2025-05-02, 2025-08-01, 2025-10-31, 2026-01-30, 2026-05-01, 2026-07-31.
- **Known lag:** 1 days per spec; not a measured freshness guarantee.
- **Rows and size:** 2,524,824,218 rows, 396.3 GB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/customer_track_snapshot/spec.yaml` (see sibling README and SQL)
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
| Known lag | 1 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | INFORMATION_SCHEMA.PARTITIONS (job 1fe12f90-0dfb-4494-ab2a-0a59384357ab) |

## Lineage

BigQuery description: "campaign_track_snap_v1: track state + T52 persona codes per customer per T52 snapshot (journey_t52_states). sql/90_campaign/19r"

- Upstream: [wmt-rev-cdi-prod.persona_labeling_campaign.campaign_track_snap_v1](campaign_track_snap_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `snapshot_end_dt` | DATE | Snapshot end date | not profiled | not profiled | — | nullable, partition column |
| `previous_snapshot_date` | DATE | This is the date of the T52 snapshot used for comparison with the current track state. | not profiled | not profiled | — | nullable |
| `customer_id` | INT64 | persona key via campaign_cust_key_v1; NULL when not mapped | not profiled | not profiled | — | nullable, cluster column 1 |
| `week_now` | INT64 | This holds the current week value associated with the customer's campaign track snapshot. | not profiled | not profiled | — | nullable |
| `week_previous` | INT64 | This holds the previous week value associated with the customer's campaign track snapshot. | not profiled | not profiled | — | nullable |
| `band_now` | INT64 | Band now | not profiled | not profiled | — | nullable |
| `previous_activity_band` | INT64 | Activity band from the previous tracking snapshot. | not profiled | not profiled | — | nullable |
| `track_state` | STRING | campaign.targeting.states.track_state rules | not profiled | not profiled | — | nullable |
| `persona_snap` | STRING | now = persona codes at snapshot_end_dt; prev = at snap_prev (no active week now) | not profiled | not profiled | — | nullable |
| `customer_channel_mix_code` | INT64 | This is the code for the customer's shopping channel mix classification. | not profiled | not profiled | — | nullable |
| `customer_shopping_frequency_code` | INT64 | This is the code for the customer's shopping frequency classification. | not profiled | not profiled | — | nullable |
| `customer_spend_tier_code` | INT64 | This is the code for the customer's spend tier classification. | not profiled | not profiled | — | nullable |
| `customer_online_fulfillment_mode_code` | INT64 | This is the code for the customer's online order fulfillment mode classification. | not profiled | not profiled | — | nullable |
| `customer_digital_engagement_code` | INT64 | This is the code for the customer's digital engagement classification. | not profiled | not profiled | — | nullable |
| `customer_basket_mission_code` | INT64 | This is the code for the customer's basket mission classification. | not profiled | not profiled | — | nullable |
| `customer_trip_style_code` | INT64 | This is the code for the customer's trip style classification. | not profiled | not profiled | — | nullable |
| `customer_walmart_plus_membership_code` | INT64 | This is the code for the customer's Walmart Plus membership classification. | not profiled | not profiled | — | nullable |
| `customer_geographic_settlement_code` | INT64 | This is the customer's T52 settlement code used as an exact-match key. | not profiled | not profiled | — | nullable |
| `omnichannel_purchase_recency_days` | INT64 | This is the number of days since the customer's most recent purchase across online and store channels. | not profiled | not profiled | — | nullable |
| `store_order_count` | INT64 | This is the number of orders the customer placed through stores. | not profiled | not profiled | — | nullable |
| `trailing_52_week_online_order_count` | INT64 | This is the customer's count of online orders during the trailing 52-week period. | not profiled | not profiled | — | nullable |
| `gap_days` | INT64 | Gap days | not profiled | not profiled | — | nullable |
| `persona_rule` | STRING | Persona rule | not profiled | not profiled | — | nullable |

## Checked on 2026-12-16: Walmart+ membership code

Column `customer_walmart_plus_membership_code` (INT64). We matched the code on the 2026-07-31 snapshot with the Walmart+ status printed on the same customers' July 2026 online orders (`online_fulfilment_lines_with_health_v1.walmart_plus_status`). Buckets 0-9 only, counts rounded to 100. Job 40818ab1-dccb-4935-9df3-5187f3f83538 (13.0 GB). Results: `profile_data/checks_20261216/walmart_plus_code_vs_order_status.tsv`.

| Code | Customers, 2026-07-31 snapshot | Their July 2026 online orders say | Meaning (our reading) |
| --- | --- | --- | --- |
| 1 | about 94,300 | 70,600 PAID, 500 TRIAL or mixed, 23,200 no online order | paid member (first paid group) |
| 2 | about 88,900 | 54,800 PAID, 700 TRIAL or mixed, 33,400 no online order | paid member (second paid group) |
| 3 | about 6,900 | 4,000 TRIAL, 2,900 no online order | free trial member |
| 4 | about 333,000 | 329,800 no online order, 2,400 PAID, 800 TRIAL | not a member now, but linked to Walmart+ before (lapsed or cancelled), our best reading |
| 5 | about 2,048,600 | 2,047,400 no online order, 1,100 PAID | never a member |
| NULL | about 225,000 | no online order | no persona code (customer not scored on that snapshot) |

- Codes 1 and 2 both mean **paid**. The data does not show how they differ. Annual versus monthly plan is a likely guess, not confirmed. Treat both as paid.
- Code 3 is **trial**. A move from 3, 4, 5 or NULL to 1 or 2 between snapshots is a paid sign-up.
- Code 4 versus 5: both are non-members. Code 4 has more past Walmart+ order traces, so it is most likely "former member". Not confirmed by a code list. No code list was found in our repos or docs.
- The 2025-08-01 snapshot has the same five codes plus NULL (code 5 about 2,096,200; code 4 about 274,900; code 2 about 72,700; code 1 about 71,700; code 3 about 7,500; NULL about 171,400).
- Snapshots are about every 13 weeks, so a sign-up date is only known to within one snapshot gap. For a 30- or 91-day sign-up label, use the order-level `walmart_plus_status` change too (see label_sources.md).

## Quirks and traps

- Switched off (enabled: false) until the runner can load it and the owner settles the known issues; the migrated v1 table is not replaced.
- The track state and persona codes use the old project's rules (`campaign.targeting.states.track_state`): the ladder bands and the state names are copied into the SQL and are also written in a Python module that must stay the same.
- An unpaired snapshot (no snapshot about 52 weeks earlier) has the comparison columns cleared and the persona rule `current_persona_no_comparison`.
- Customer-level rows for every customer in the source; stays in BigQuery.
- The source `journey_t52_states` has no entry in the leak guard date list of this repository; its snapshot days are not checked against the 2026-08-31 cut.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `snapshot_end_dt` | 2026-07-31 | 2026-07-22 | 2026-06-21 |
| `previous_snapshot_date` | 2026-07-31 | 2026-07-22 | 2026-06-21 |
| `customer_id` | SYN-C001 | SYN-C002 | SYN-C003 |
| `week_now` | 1 | 3 | 0 |
| `week_previous` | 1 | 3 | 0 |
| `band_now` | 1 | 3 | 0 |
| `previous_activity_band` | 1 | 3 | 0 |
| `track_state` | syn_track_state_1 | syn_track_state_2 | syn_track_state_3 |
| `persona_snap` | syn_persona_snap_1 | syn_persona_snap_2 | syn_persona_snap_3 |
| `customer_channel_mix_code` | 1 | 3 | 0 |
| `customer_shopping_frequency_code` | 1 | 3 | 0 |
| `customer_spend_tier_code` | 1 | 3 | 0 |
| `customer_online_fulfillment_mode_code` | 1 | 3 | 0 |
| `customer_digital_engagement_code` | 1 | 3 | 0 |
| `customer_basket_mission_code` | 1 | 3 | 0 |
| `customer_trip_style_code` | 1 | 3 | 0 |
| `customer_walmart_plus_membership_code` | 1 | 3 | 0 |
| `customer_geographic_settlement_code` | 1 | 3 | 0 |
| `omnichannel_purchase_recency_days` | 1 | 3 | 0 |
| `store_order_count` | 1 | 3 | 0 |
| `trailing_52_week_online_order_count` | 1 | 3 | 0 |
| `gap_days` | 1 | 3 | 0 |
| `persona_rule` | syn_persona_rule_1 | syn_persona_rule_2 | syn_persona_rule_3 |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
