# wmt-rev-cdi-prod.campaign_features_level_2.item_profile_brand_v1

- **Logical names:** `item_profile_brand@1`
- **Layer/status:** features.level_2 / migrated_copy_only; BigQuery: **Not listed in current metadata**.
- **What a row means:** What buyers of one brand do next, per channel: who bought it in the buyer window and what they did in the outcome window (left, spend and trip growth, store and online moves, new categories).
- **Declared grain:** channel, entity_key. This is not a uniqueness test.
- **Partition / cluster:** — / channel, entity_key (spec).
- **Coverage:** not built in BigQuery yet to not built in BigQuery yet, not built. Gaps: not applicable.
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** not in BigQuery yet (checked in `__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, 2026-12-16).
- **Spec:** `tables/features/level_2/item_profile_brand/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | not built in BigQuery yet (column `none`) |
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


## Columns

Schema source: columns of the migrated copy `campaign_features_level_2.item_profile_brand_v0` in BigQuery (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410); this version is not in BigQuery yet. Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `backoff_level` | STRING | Backoff level | not profiled | not profiled | — | nullable |
| `channel` | STRING | This identifies the shopping channel associated with the item transition, such as store, online, or all channels. | not profiled | not profiled | — | nullable |
| `deal_share` | FLOAT64 | Deal share | not profiled | not profiled | — | nullable |
| `entity_key` | STRING | Identifies the profile entity represented by the row. | not profiled | not profiled | — | nullable |
| `new_category_entry_rate` | FLOAT64 | This is the rate at which buyers of the profiled entity entered a new category during the outcome period. | not profiled | not profiled | — | nullable |
| `enter_new_department_rate` | FLOAT64 | Enter new department rate | not profiled | not profiled | — | nullable |
| `gap_interquartile_range` | FLOAT64 | The difference between the 75th and 25th percentiles of the profile's gap measure for the represented entity and channel. | not profiled | not profiled | — | nullable |
| `purchase_gap_median_days` | FLOAT64 | Median days between purchase days | not profiled | not profiled | — | nullable |
| `level` | STRING | Level | not profiled | not profiled | — | nullable |
| `entered_new_category_lift` | FLOAT64 | Lift in entering a new category | not profiled | not profiled | — | nullable |
| `entered_new_category_lift_shrunk` | FLOAT64 | Lift in entering a new category, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `entered_new_department_lift` | FLOAT64 | Lift in entering a new department | not profiled | not profiled | — | nullable |
| `entered_new_department_lift_shrunk` | FLOAT64 | Lift in entering a new department, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `future_online_spend_lift` | FLOAT64 | Lift in online spend in the outcome window | not profiled | not profiled | — | nullable |
| `future_online_spend_lift_shrunk` | FLOAT64 | Lift in online spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `future_spend_lift` | FLOAT64 | Lift in spend in the outcome window | not profiled | not profiled | — | nullable |
| `future_spend_lift_shrunk` | FLOAT64 | Lift in spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `future_store_spend_lift` | FLOAT64 | Lift in store spend in the outcome window | not profiled | not profiled | — | nullable |
| `future_store_spend_lift_shrunk` | FLOAT64 | Lift in store spend in the outcome window, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `stopped_buying_lift` | FLOAT64 | Lift in stopping buying | not profiled | not profiled | — | nullable |
| `stopped_buying_lift_shrunk` | FLOAT64 | Lift in stopping buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `new_department_count_lift` | FLOAT64 | Lift in the number of new departments | not profiled | not profiled | — | nullable |
| `new_department_count_lift_shrunk` | FLOAT64 | Lift in the number of new departments, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `online_growth_lift` | FLOAT64 | Lift in growth in online spend | not profiled | not profiled | — | nullable |
| `online_growth_lift_shrunk` | FLOAT64 | Lift in growth in online spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `premium_shift_up_lift` | FLOAT64 | Lift in a shift up to premium items | not profiled | not profiled | — | nullable |
| `premium_shift_up_lift_shrunk` | FLOAT64 | Lift in a shift up to premium items, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `spend_growth_lift` | FLOAT64 | Lift in growth in spend | not profiled | not profiled | — | nullable |
| `spend_growth_lift_shrunk` | FLOAT64 | Lift in growth in spend, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `moved_to_online_lift` | FLOAT64 | Lift in moving to online buying | not profiled | not profiled | — | nullable |
| `moved_to_online_lift_shrunk` | FLOAT64 | Lift in moving to online buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `moved_to_store_lift` | FLOAT64 | Lift in moving to store buying | not profiled | not profiled | — | nullable |
| `moved_to_store_lift_shrunk` | FLOAT64 | Lift in moving to store buying, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `trip_growth_lift` | FLOAT64 | Lift in growth in trips | not profiled | not profiled | — | nullable |
| `trip_growth_lift_shrunk` | FLOAT64 | Lift in growth in trips, shrunk toward the parent level | not profiled | not profiled | — | nullable |
| `has_fewer_than_50_buyers` | BOOL | This indicates whether the buyer count behind the item profile result is below 50. | not profiled | not profiled | — | nullable |
| `median_unit_price` | FLOAT64 | This gives the median price per unit for the profiled brand or brand type. | not profiled | not profiled | — | nullable |
| `active_pool_customer_count` | INT64 | The number of distinct pool customers who bought anything in this channel during the 91-day buyer window. | not profiled | not profiled | — | nullable |
| `buyer_count` | INT64 | Number of buyers behind this profile | not profiled | not profiled | — | nullable |
| `entered_new_category_buyer_count` | INT64 | Number of buyers behind the rate of entering a new category | not profiled | not profiled | — | nullable |
| `entered_new_department_buyer_count` | INT64 | Number of buyers behind the rate of entering a new department | not profiled | not profiled | — | nullable |
| `future_online_spend_buyer_count` | INT64 | Number of buyers behind the rate of online spend in the outcome window | not profiled | not profiled | — | nullable |
| `future_spend_buyer_count` | INT64 | Number of buyers behind the rate of spend in the outcome window | not profiled | not profiled | — | nullable |
| `future_store_spend_buyer_count` | INT64 | Number of buyers behind the rate of store spend in the outcome window | not profiled | not profiled | — | nullable |
| `purchase_gap_buyer_count` | INT64 | The number of pool buyers who bought this product or product group in the channel on at least two different days in the buyer window and contribute to the purchase gap estimates. | not profiled | not profiled | — | nullable |
| `stopped_buying_buyer_count` | INT64 | Number of buyers behind the rate of stopping buying | not profiled | not profiled | — | nullable |
| `new_department_count_buyer_count` | INT64 | Number of buyers behind the rate of the number of new departments | not profiled | not profiled | — | nullable |
| `online_growth_buyer_count` | INT64 | Number of buyers behind the rate of growth in online spend | not profiled | not profiled | — | nullable |
| `premium_shift_up_buyer_count` | INT64 | Number of buyers behind the rate of a shift up to premium items | not profiled | not profiled | — | nullable |
| `rebuyer_count` | INT64 | This counts profile-pool customers who bought the profiled entity again during the outcome period. | not profiled | not profiled | — | nullable |
| `spend_growth_buyer_count` | INT64 | Number of buyers behind the rate of growth in spend | not profiled | not profiled | — | nullable |
| `switch_base_customer_count` | INT64 | Counts the customers in the base population used to calculate switching outcomes for the profiled entity and channel. | not profiled | not profiled | — | nullable |
| `moved_to_online_buyer_count` | INT64 | Number of buyers behind the rate of moving to online buying | not profiled | not profiled | — | nullable |
| `online_switch_rate_base_customer_count` | INT64 | Counts the base customers used to calculate the rate of switching to online for the profiled entity and channel. | not profiled | not profiled | — | nullable |
| `moved_to_store_buyer_count` | INT64 | Number of buyers behind the rate of moving to store buying | not profiled | not profiled | — | nullable |
| `store_switch_rate_base_customer_count` | INT64 | Counts the base customers used to calculate the rate of switching to store for the profiled entity and channel. | not profiled | not profiled | — | nullable |
| `trip_growth_buyer_count` | INT64 | Number of buyers behind the rate of growth in trips | not profiled | not profiled | — | nullable |
| `online_share` | FLOAT64 | Online share | not profiled | not profiled | — | nullable |
| `penetration` | FLOAT64 | Buyers as a share of customers active in the buyer window | not profiled | not profiled | — | nullable |
| `parent_profile_key` | STRING | The parent profile key, choosing the parent with the highest pool spending during the buyer window when there is more than one. | not profiled | not profiled | — | nullable |
| `popularity_rank_within_parent` | FLOAT64 | This ranks the profile entity’s popularity among entities in its parent group. | not profiled | not profiled | — | nullable |
| `price_index` | FLOAT64 | Paid unit price relative to the parent category | not profiled | not profiled | — | nullable |
| `entered_new_category_raw_mean` | FLOAT64 | Raw buyer mean of entering a new category | not profiled | not profiled | — | nullable |
| `entered_new_department_raw_mean` | FLOAT64 | Raw buyer mean of entering a new department | not profiled | not profiled | — | nullable |
| `future_online_spend_raw_mean` | FLOAT64 | Raw buyer mean of online spend in the outcome window | not profiled | not profiled | — | nullable |
| `future_spend_raw_mean` | FLOAT64 | Raw buyer mean of spend in the outcome window | not profiled | not profiled | — | nullable |
| `future_store_spend_raw_mean` | FLOAT64 | Raw buyer mean of store spend in the outcome window | not profiled | not profiled | — | nullable |
| `stopped_buying_raw_mean` | FLOAT64 | Raw buyer mean of stopping buying | not profiled | not profiled | — | nullable |
| `new_department_count_raw_mean` | FLOAT64 | Raw buyer mean of the number of new departments | not profiled | not profiled | — | nullable |
| `online_growth_raw_mean` | FLOAT64 | Raw buyer mean of growth in online spend | not profiled | not profiled | — | nullable |
| `premium_shift_up_raw_mean` | FLOAT64 | Raw buyer mean of a shift up to premium items | not profiled | not profiled | — | nullable |
| `spend_growth_raw_mean` | FLOAT64 | Raw buyer mean of growth in spend | not profiled | not profiled | — | nullable |
| `moved_to_online_raw_mean` | FLOAT64 | Raw buyer mean of moving to online buying | not profiled | not profiled | — | nullable |
| `moved_to_store_raw_mean` | FLOAT64 | Raw buyer mean of moving to store buying | not profiled | not profiled | — | nullable |
| `trip_growth_raw_mean` | FLOAT64 | Raw buyer mean of growth in trips | not profiled | not profiled | — | nullable |
| `rebuy_share` | FLOAT64 | Share of buyers who buy it again in the outcome window | not profiled | not profiled | — | nullable |
| `repeat_purchase_rate` | FLOAT64 | This measures the rate of repeat purchases of the profiled entity during the outcome period. | not profiled | not profiled | — | nullable |
| `return_amount` | FLOAT64 | This measures the amount of merchandise returns for the profiled entity during the outcome period. | not profiled | not profiled | — | nullable |
| `returned_units` | FLOAT64 | This measures the number of units returned for the profiled entity during the outcome period. | not profiled | not profiled | — | nullable |
| `return_rate` | FLOAT64 | Return rate | not profiled | not profiled | — | nullable |
| `return_rate_units` | FLOAT64 | Return rate units | not profiled | not profiled | — | nullable |
| `buyer_window_spend_total` | FLOAT64 | The total amount pool customers spent on this product or product group in this channel during the 91-day buyer window. | not profiled | not profiled | — | nullable |
| `spend_per_buyer` | FLOAT64 | Spend per buyer | not profiled | not profiled | — | nullable |
| `switch_brand_rate` | FLOAT64 | Switch brand rate | not profiled | not profiled | — | nullable |
| `to_online_rate` | FLOAT64 | To online rate | not profiled | not profiled | — | nullable |
| `to_store_rate` | FLOAT64 | To store rate | not profiled | not profiled | — | nullable |
| `buyer_window_units_total` | FLOAT64 | The total number of units of this product or product group that pool customers bought in this channel during the 91-day buyer window. | not profiled | not profiled | — | nullable |
| `units_per_buyer` | FLOAT64 | Units per buyer | not profiled | not profiled | — | nullable |
| `has_fewer_than_10_buyers` | BOOL | Indicates whether the estimate is based on fewer than 10 buyers. | not profiled | not profiled | — | nullable |
| `cut_date` | DATE | Cut date | not profiled | not profiled | — | nullable, partition column |

## Quirks and traps

- Switched off (enabled: false): a copy-only table; the runner never writes it and the migrated table is not replaced.
- The two cuts (2026-05-31 and 2026-08-31) were merged into one migrated table and the old tables had no column that tells the cuts apart, so the key alone is not unique in it. Not checked in the migrated table. Until a cut column is confirmed, a reader cannot pick the right cut: a send before 2026-08-31 must not use rows learned from facts up to 2026-08-30.
- The old builders learn from the item profile pool (buckets 120-159) and write the cut and the dates into each generated SQL file, so a new cut needs a new file. The pipeline slice reads buckets 0-9 only and cannot rebuild a pool.
- The old tables carried a table expiry of 2027-05-31. The migrated table keeps whatever expiry it has; this folder does not change it.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `backoff_level` | syn_backoff_leve_1 | syn_backoff_leve_2 | syn_backoff_leve_3 |
| `channel` | OG | DOTCOM | STORE |
| `deal_share` | 12.48 | 3.97 | 0.0 |
| `entity_key` | syn_entity_key_1 | syn_entity_key_2 | syn_entity_key_3 |
| `new_category_entry_rate` | 12.48 | 3.97 | 0.0 |
| `enter_new_department_rate` | 12.48 | 3.97 | 0.0 |
| `gap_interquartile_range` | 12.48 | 3.97 | 0.0 |
| `purchase_gap_median_days` | 12.48 | 3.97 | 0.0 |
| `level` | syn_level_1 | syn_level_2 | syn_level_3 |
| `entered_new_category_lift` | 12.48 | 3.97 | 0.0 |
| `entered_new_category_lift_shrunk` | 12.48 | 3.97 | 0.0 |
| `entered_new_department_lift` | 12.48 | 3.97 | 0.0 |
| `entered_new_department_lift_shrunk` | 12.48 | 3.97 | 0.0 |
| `future_online_spend_lift` | 12.48 | 3.97 | 0.0 |
| `future_online_spend_lift_shrunk` | 12.48 | 3.97 | 0.0 |
| `future_spend_lift` | 12.48 | 3.97 | 0.0 |
| `future_spend_lift_shrunk` | 12.48 | 3.97 | 0.0 |
| `future_store_spend_lift` | 12.48 | 3.97 | 0.0 |
| `future_store_spend_lift_shrunk` | 12.48 | 3.97 | 0.0 |
| `stopped_buying_lift` | 12.48 | 3.97 | 0.0 |
| `stopped_buying_lift_shrunk` | 12.48 | 3.97 | 0.0 |
| `new_department_count_lift` | 12.48 | 3.97 | 0.0 |
| `new_department_count_lift_shrunk` | 12.48 | 3.97 | 0.0 |
| `online_growth_lift` | 12.48 | 3.97 | 0.0 |
| `online_growth_lift_shrunk` | 12.48 | 3.97 | 0.0 |
| `premium_shift_up_lift` | 12.48 | 3.97 | 0.0 |
| `premium_shift_up_lift_shrunk` | 12.48 | 3.97 | 0.0 |
| `spend_growth_lift` | 12.48 | 3.97 | 0.0 |
| `spend_growth_lift_shrunk` | 12.48 | 3.97 | 0.0 |
| `moved_to_online_lift` | 12.48 | 3.97 | 0.0 |
| `moved_to_online_lift_shrunk` | 12.48 | 3.97 | 0.0 |
| `moved_to_store_lift` | 12.48 | 3.97 | 0.0 |
| `moved_to_store_lift_shrunk` | 12.48 | 3.97 | 0.0 |
| `trip_growth_lift` | 12.48 | 3.97 | 0.0 |
| `trip_growth_lift_shrunk` | 12.48 | 3.97 | 0.0 |
| `has_fewer_than_50_buyers` | true | false | false |
| `median_unit_price` | 12.48 | 3.97 | 0.0 |
| `active_pool_customer_count` | 1 | 3 | 0 |
| `buyer_count` | 1 | 3 | 0 |
| `entered_new_category_buyer_count` | 1 | 3 | 0 |
| `entered_new_department_buyer_count` | 1 | 3 | 0 |
| `future_online_spend_buyer_count` | 1 | 3 | 0 |
| `future_spend_buyer_count` | 1 | 3 | 0 |
| `future_store_spend_buyer_count` | 1 | 3 | 0 |
| `purchase_gap_buyer_count` | 1 | 3 | 0 |
| `stopped_buying_buyer_count` | 1 | 3 | 0 |
| `new_department_count_buyer_count` | 1 | 3 | 0 |
| `online_growth_buyer_count` | 1 | 3 | 0 |
| `premium_shift_up_buyer_count` | 1 | 3 | 0 |
| `rebuyer_count` | 1 | 3 | 0 |
| `spend_growth_buyer_count` | 1 | 3 | 0 |
| `switch_base_customer_count` | 1 | 3 | 0 |
| `moved_to_online_buyer_count` | 1 | 3 | 0 |
| `online_switch_rate_base_customer_count` | 1 | 3 | 0 |
| `moved_to_store_buyer_count` | 1 | 3 | 0 |
| `store_switch_rate_base_customer_count` | 1 | 3 | 0 |
| `trip_growth_buyer_count` | 1 | 3 | 0 |
| `online_share` | 12.48 | 3.97 | 0.0 |
| `penetration` | 12.48 | 3.97 | 0.0 |
| `parent_profile_key` | syn_parent_profi_1 | syn_parent_profi_2 | syn_parent_profi_3 |
| `popularity_rank_within_parent` | 12.48 | 3.97 | 0.0 |
| `price_index` | 12.48 | 3.97 | 0.0 |
| `entered_new_category_raw_mean` | 12.48 | 3.97 | 0.0 |
| `entered_new_department_raw_mean` | 12.48 | 3.97 | 0.0 |
| `future_online_spend_raw_mean` | 12.48 | 3.97 | 0.0 |
| `future_spend_raw_mean` | 12.48 | 3.97 | 0.0 |
| `future_store_spend_raw_mean` | 12.48 | 3.97 | 0.0 |
| `stopped_buying_raw_mean` | 12.48 | 3.97 | 0.0 |
| `new_department_count_raw_mean` | 12.48 | 3.97 | 0.0 |
| `online_growth_raw_mean` | 12.48 | 3.97 | 0.0 |
| `premium_shift_up_raw_mean` | 12.48 | 3.97 | 0.0 |
| `spend_growth_raw_mean` | 12.48 | 3.97 | 0.0 |
| `moved_to_online_raw_mean` | 12.48 | 3.97 | 0.0 |
| `moved_to_store_raw_mean` | 12.48 | 3.97 | 0.0 |
| `trip_growth_raw_mean` | 12.48 | 3.97 | 0.0 |
| `rebuy_share` | 12.48 | 3.97 | 0.0 |
| `repeat_purchase_rate` | 12.48 | 3.97 | 0.0 |
| `return_amount` | 12.48 | 3.97 | 0.0 |
| `returned_units` | 12.48 | 3.97 | 0.0 |
| `return_rate` | 12.48 | 3.97 | 0.0 |
| `return_rate_units` | 12.48 | 3.97 | 0.0 |
| `buyer_window_spend_total` | 12.48 | 3.97 | 0.0 |
| `spend_per_buyer` | 12.48 | 3.97 | 0.0 |
| `switch_brand_rate` | 12.48 | 3.97 | 0.0 |
| `to_online_rate` | 12.48 | 3.97 | 0.0 |
| `to_store_rate` | 12.48 | 3.97 | 0.0 |
| `buyer_window_units_total` | 12.48 | 3.97 | 0.0 |
| `units_per_buyer` | 12.48 | 3.97 | 0.0 |
| `has_fewer_than_10_buyers` | true | false | false |
| `cut_date` | 2026-08-31 | 2026-08-22 | 2026-07-22 |

## Evidence

- TABLES: `f25fdd9c-3b3e-4055-b627-64772fd82835` (dataset metadata query).
- COLUMNS: `b8ce7dd1-4de6-418b-ba8f-eaafc96ba518` (dataset metadata query).
- COLUMN_FIELD_PATHS: `282a95a4-7d4f-4a9c-bbc8-2c763a21b491` (dataset metadata query).
- TABLE_OPTIONS: `851501d4-2bb7-4a37-9b83-bfa45ce54045` (dataset metadata query).
- PARTITIONS: `cf7ff785-fdee-4fba-b2f2-4a8003399f3c` (dataset metadata query).
- VIEWS: `50bc1010-bb2f-4cb5-b58f-12dace6e5651` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
