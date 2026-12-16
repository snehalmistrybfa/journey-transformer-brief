# How often customers change level

Across sampled customer days, **10.51% moved up within 30 days and 8.45% moved up within 91 days**. Weighting the days for their chance of being sampled barely changed those results (10.55% and 8.49%). The longer window did not produce more recorded moves: **49.86% of 30-day outcomes and 55.82% of 91-day outcomes were unknown**. An unknown outcome is not a stay. These are end-of-window labels, not a count of every change along the way.

We used the existing global labels in `campaign_labels.customer_day_outcomes_v3`, one observation per sampled customer day, not one vote per distinct customer. The same customer can appear on more than one day. The sampled days in `customer_day_rows_v2` ran from June 4, 2024 through December 26, 2026. We kept unknown outcomes and unknown starting levels. The outcomes table already carries the sample weight and both endpoint levels, so no join to the day or cutoff table was needed.

Each percentage pair below is **unweighted / weighted**. The first gives each day one vote; the second uses `inverse_probability_weight`. Outcome shares use all days in the indicated group. **2+ of all** counts known changes of at least two levels in either direction, divided by all days. **2+ of moves** uses only grow, decline, or go-inactive days with both levels known. A dash means no releasable value: the cell is empty, has fewer than 50 distinct customers, or has no denominator. It should not be read as a measured zero.

## 30-day outcomes (%)

| Group | grow | stay | decline | go_inactive | NULL | 2+ of all | 2+ of moves |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Overall | 10.51 / 10.55 | 14.06 / 14.12 | 5.58 / 5.59 | 19.99 / 20.13 | 49.86 / 49.60 | 3.33 / 3.33 | 9.22 / 9.18 |
| Start 0 | 25.96 / 25.91 | — | — | 74.04 / 74.09 | — | 4.91 / 4.89 | 4.91 / 4.89 |
| Start 1 | 22.00 / 21.98 | 43.21 / 43.24 | — | 34.79 / 34.78 | — | 4.02 / 4.00 | 7.07 / 7.05 |
| Start 2 | 19.84 / 19.82 | 39.48 / 39.53 | 30.51 / 30.51 | 10.17 / 10.14 | — | 11.63 / 11.60 | 19.23 / 19.19 |
| Start 3 | 12.47 / 12.46 | 48.71 / 48.76 | 36.51 / 36.47 | 2.32 / 2.31 | — | 11.54 / 11.50 | 22.49 / 22.45 |
| Start 4 | — | 65.00 / 65.06 | 34.59 / 34.53 | 0.41 / 0.41 | — | 6.25 / 6.22 | 17.85 / 17.81 |
| Start unknown | — | — | — | — | 100.00 / 100.00 | — | — |
| 2024-06 | — | — | — | — | 100.00 / 100.00 | — | — |
| 2024-07 | 7.60 / 7.66 | 15.89 / 15.90 | 6.43 / 6.43 | 8.72 / 8.80 | 61.36 / 61.21 | 2.95 / 2.96 | 12.97 / 12.95 |
| 2024-08 | 9.77 / 9.78 | 15.84 / 15.84 | 6.15 / 6.16 | 11.84 / 11.91 | 56.41 / 56.31 | 3.23 / 3.24 | 11.64 / 11.63 |
| 2024-09 | 10.24 / 10.28 | 15.85 / 15.86 | 6.23 / 6.22 | 14.33 / 14.36 | 53.34 / 53.28 | 3.26 / 3.25 | 10.57 / 10.55 |
| 2024-10 | 11.85 / 11.83 | 16.00 / 16.01 | 5.74 / 5.75 | 16.06 / 16.06 | 50.34 / 50.34 | 3.40 / 3.39 | 10.09 / 10.07 |
| 2024-11 | 14.05 / 14.06 | 16.02 / 16.03 | 5.39 / 5.38 | 16.31 / 16.31 | 48.23 / 48.23 | 4.04 / 4.04 | 11.30 / 11.30 |
| 2024-12 | 11.53 / 11.53 | 16.00 / 16.02 | 7.29 / 7.30 | 18.72 / 18.70 | 46.46 / 46.45 | 4.23 / 4.22 | 11.26 / 11.25 |
| 2025-01 | 10.23 / 10.34 | 15.47 / 15.49 | 7.35 / 7.24 | 22.34 / 22.36 | 44.61 / 44.57 | 3.89 / 3.85 | 9.75 / 9.65 |
| 2025-02 | 12.01 / 11.99 | 15.62 / 15.62 | 5.75 / 5.77 | 23.03 / 23.02 | 43.60 / 43.60 | 3.35 / 3.35 | 8.22 / 8.22 |
| 2025-03 | 12.30 / 12.31 | 15.83 / 15.84 | 5.80 / 5.79 | 23.36 / 23.35 | 42.72 / 42.71 | 3.36 / 3.36 | 8.11 / 8.11 |
| 2025-04 | 12.68 / 12.62 | 16.12 / 16.13 | 5.81 / 5.85 | 23.70 / 23.72 | 41.69 / 41.69 | 3.47 / 3.47 | 8.22 / 8.22 |
| 2025-05 | 12.12 / 12.15 | 16.25 / 16.24 | 6.30 / 6.28 | 24.56 / 24.54 | 40.78 / 40.80 | 3.50 / 3.50 | 8.15 / 8.15 |
| 2025-06 | 12.38 / 12.40 | 16.24 / 16.25 | 6.31 / 6.30 | 24.81 / 24.81 | 40.25 / 40.24 | 3.60 / 3.60 | 8.28 / 8.29 |
| 2025-07 | 12.19 / 12.20 | 16.23 / 16.23 | 6.50 / 6.49 | 24.93 / 24.92 | 40.16 / 40.16 | 3.68 / 3.68 | 8.43 / 8.44 |
| 2025-08 | 12.12 / 12.08 | 16.18 / 16.18 | 6.45 / 6.46 | 25.21 / 25.24 | 40.04 / 40.03 | 3.66 / 3.65 | 8.35 / 8.34 |
| 2025-09 | 11.86 / 11.91 | 16.25 / 16.26 | 6.37 / 6.33 | 25.64 / 25.63 | 39.87 / 39.87 | 3.50 / 3.50 | 7.99 / 7.97 |
| 2025-10 | 13.35 / 13.34 | 16.31 / 16.31 | 5.66 / 5.67 | 24.72 / 24.74 | 39.96 / 39.94 | 3.61 / 3.60 | 8.25 / 8.23 |
| 2025-11 | 14.88 / 14.87 | 16.35 / 16.34 | 5.59 / 5.57 | 23.23 / 23.26 | 39.96 / 39.96 | 4.30 / 4.29 | 9.84 / 9.82 |
| 2025-12 | 11.29 / 11.25 | 16.19 / 16.19 | 7.83 / 7.85 | 24.71 / 24.71 | 39.99 / 39.99 | 4.50 / 4.50 | 10.27 / 10.26 |
| 2026-01 | 10.53 / 10.62 | 15.50 / 15.50 | 7.45 / 7.35 | 26.48 / 26.47 | 40.05 / 40.05 | 4.08 / 4.03 | 9.17 / 9.08 |
| 2026-02 | 12.12 / 12.15 | 15.50 / 15.50 | 5.89 / 5.88 | 26.40 / 26.39 | 40.09 / 40.09 | 3.58 / 3.59 | 8.07 / 8.07 |
| 2026-03 | 12.68 / 12.68 | 15.70 / 15.70 | 5.84 / 5.83 | 25.55 / 25.55 | 40.24 / 40.24 | 3.70 / 3.70 | 8.40 / 8.40 |
| 2026-04 | 11.72 / 11.69 | 15.67 / 15.67 | 6.28 / 6.30 | 25.95 / 25.96 | 40.38 / 40.38 | 3.70 / 3.70 | 8.42 / 8.43 |
| 2026-05 | 12.41 / 12.44 | 15.50 / 15.50 | 5.97 / 5.95 | 25.69 / 25.67 | 40.42 / 40.43 | 3.89 / 3.89 | 8.83 / 8.83 |
| 2026-06 | 11.97 / 12.01 | 15.55 / 15.53 | 6.17 / 6.15 | 25.67 / 25.66 | 40.65 / 40.65 | 3.82 / 3.82 | 8.71 / 8.72 |
| 2026-07 | 11.69 / 11.71 | 15.46 / 15.45 | 6.46 / 6.45 | 25.67 / 25.67 | 40.72 / 40.72 | 3.93 / 3.93 | 8.96 / 8.98 |
| 2026-08 | 12.06 / 12.03 | 15.33 / 15.33 | 6.15 / 6.15 | 25.59 / 25.61 | 40.88 / 40.88 | 4.01 / 4.01 | 9.16 / 9.15 |
| 2026-09 | 10.42 / 10.43 | 14.93 / 14.91 | 6.48 / 6.46 | 27.05 / 27.06 | 41.12 / 41.14 | 3.82 / 3.83 | 8.70 / 8.70 |
| 2026-10 | 11.66 / 11.63 | 14.32 / 14.33 | 5.49 / 5.50 | 27.19 / 27.20 | 41.34 / 41.33 | 3.90 / 3.88 | 8.79 / 8.76 |
| 2026-11 | — | — | — | — | 100.00 / 100.00 | — | — |
| 2026-12 | — | — | — | — | 100.00 / 100.00 | — | — |

## 91-day outcomes (%)

| Group | grow | stay | decline | go_inactive | NULL | 2+ of all | 2+ of moves |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Overall | 8.45 / 8.49 | 19.10 / 19.19 | 5.45 / 5.47 | 11.19 / 11.24 | 55.82 / 55.60 | 1.75 / 1.76 | 6.99 / 7.00 |
| Start 0 | 31.84 / 31.83 | — | — | 68.16 / 68.17 | — | 4.14 / 4.14 | 4.14 / 4.14 |
| Start 1 | 19.63 / 19.65 | 50.35 / 50.36 | — | 30.01 / 30.00 | — | 2.41 / 2.42 | 4.86 / 4.87 |
| Start 2 | 18.69 / 18.70 | 49.06 / 49.05 | 27.44 / 27.43 | 4.82 / 4.82 | — | 5.64 / 5.64 | 11.07 / 11.08 |
| Start 3 | 11.20 / 11.20 | 59.83 / 59.82 | 27.93 / 27.92 | 1.05 / 1.05 | — | 5.38 / 5.39 | 13.40 / 13.41 |
| Start 4 | — | 74.94 / 74.94 | 24.72 / 24.72 | 0.34 / 0.34 | — | 2.65 / 2.65 | 10.56 / 10.58 |
| Start unknown | — | — | — | — | 100.00 / 100.00 | — | — |
| 2024-06 | — | — | — | — | 100.00 / 100.00 | — | — |
| 2024-07 | — | — | — | — | 100.00 / 100.00 | — | — |
| 2024-08 | — | — | — | — | 100.00 / 100.00 | — | — |
| 2024-09 | 8.40 / 8.46 | 25.08 / 25.08 | 6.58 / 6.56 | 6.60 / 6.62 | 53.34 / 53.28 | 1.65 / 1.66 | 7.65 / 7.65 |
| 2024-10 | 10.79 / 10.80 | 25.09 / 25.09 | 5.87 / 5.86 | 7.91 / 7.90 | 50.34 / 50.34 | 1.87 / 1.87 | 7.62 / 7.63 |
| 2024-11 | 10.85 / 10.84 | 25.30 / 25.32 | 6.20 / 6.20 | 9.41 / 9.42 | 48.23 / 48.23 | 1.87 / 1.88 | 7.09 / 7.09 |
| 2024-12 | 9.20 / 9.21 | 25.23 / 25.24 | 7.75 / 7.74 | 11.37 / 11.36 | 46.46 / 46.45 | 1.98 / 1.98 | 6.99 / 6.98 |
| 2025-01 | 8.31 / 8.34 | 24.77 / 24.78 | 9.02 / 8.99 | 13.30 / 13.32 | 44.61 / 44.57 | 2.23 / 2.23 | 7.28 / 7.27 |
| 2025-02 | 9.39 / 9.40 | 25.11 / 25.12 | 8.23 / 8.22 | 13.67 / 13.66 | 43.60 / 43.60 | 2.14 / 2.13 | 6.83 / 6.82 |
| 2025-03 | 11.13 / 11.14 | 25.27 / 25.27 | 6.77 / 6.77 | 14.10 / 14.11 | 42.72 / 42.71 | 1.97 / 1.97 | 6.14 / 6.14 |
| 2025-04 | 12.54 / 12.51 | 25.01 / 25.02 | 6.08 / 6.09 | 14.68 / 14.69 | 41.69 / 41.69 | 2.05 / 2.05 | 6.15 / 6.15 |
| 2025-05 | 12.12 / 12.13 | 25.20 / 25.20 | 6.56 / 6.55 | 15.33 / 15.32 | 40.78 / 40.80 | 2.07 / 2.07 | 6.09 / 6.09 |
| 2025-06 | 11.69 / 11.70 | 25.47 / 25.48 | 6.92 / 6.92 | 15.66 / 15.66 | 40.25 / 40.24 | 2.04 / 2.04 | 5.95 / 5.95 |
| 2025-07 | 11.00 / 11.00 | 25.59 / 25.59 | 7.33 / 7.33 | 15.93 / 15.93 | 40.16 / 40.16 | 2.04 / 2.04 | 5.95 / 5.96 |
| 2025-08 | 11.17 / 11.19 | 25.57 / 25.58 | 7.23 / 7.22 | 15.98 / 15.97 | 40.04 / 40.03 | 2.11 / 2.11 | 6.13 / 6.13 |
| 2025-09 | 12.68 / 12.76 | 25.60 / 25.60 | 6.46 / 6.42 | 15.38 / 15.35 | 39.87 / 39.87 | 2.25 / 2.26 | 6.52 / 6.54 |
| 2025-10 | 13.76 / 13.78 | 25.30 / 25.31 | 5.84 / 5.84 | 15.14 / 15.13 | 39.96 / 39.94 | 2.35 / 2.36 | 6.77 / 6.78 |
| 2025-11 | 12.74 / 12.77 | 25.42 / 25.41 | 6.25 / 6.23 | 15.63 / 15.63 | 39.96 / 39.96 | 2.22 / 2.22 | 6.41 / 6.41 |
| 2025-12 | 10.01 / 10.01 | 25.26 / 25.27 | 8.13 / 8.13 | 16.61 / 16.61 | 39.99 / 39.99 | 2.24 / 2.24 | 6.45 / 6.45 |
| 2026-01 | 9.04 / 9.06 | 24.85 / 24.86 | 9.06 / 9.05 | 17.00 / 16.98 | 40.05 / 40.05 | 2.44 / 2.44 | 6.95 / 6.95 |
| 2026-02 | 9.73 / 9.73 | 24.68 / 24.68 | 8.57 / 8.57 | 16.94 / 16.94 | 40.09 / 40.09 | 2.46 / 2.46 | 6.99 / 6.98 |
| 2026-03 | 11.52 / 11.48 | 24.44 / 24.45 | 7.18 / 7.21 | 16.62 / 16.62 | 40.24 / 40.24 | 2.51 / 2.51 | 7.11 / 7.10 |
| 2026-04 | 12.13 / 12.12 | 24.10 / 24.10 | 6.77 / 6.78 | 16.62 / 16.63 | 40.38 / 40.38 | 2.71 / 2.72 | 7.62 / 7.65 |
| 2026-05 | 12.25 / 12.24 | 23.98 / 23.98 | 6.74 / 6.74 | 16.62 / 16.60 | 40.42 / 40.43 | 2.97 / 2.97 | 8.34 / 8.33 |
| 2026-06 | 11.69 / 11.71 | 24.10 / 24.10 | 6.90 / 6.90 | 16.65 / 16.65 | 40.65 / 40.65 | 2.94 / 2.94 | 8.33 / 8.34 |
| 2026-07 | 11.00 / 11.01 | 23.83 / 23.82 | 7.36 / 7.36 | 17.08 / 17.09 | 40.72 / 40.72 | 2.94 / 2.95 | 8.31 / 8.32 |
| 2026-08 | 10.58 / 10.57 | 23.30 / 23.30 | 7.68 / 7.68 | 17.56 / 17.57 | 40.88 / 40.88 | 3.08 / 3.08 | 8.59 / 8.60 |
| 2026-09 | — | — | — | — | 100.00 / 100.00 | — | — |
| 2026-10 | — | — | — | — | 100.00 / 100.00 | — | — |
| 2026-11 | — | — | — | — | 100.00 / 100.00 | — | — |
| 2026-12 | — | — | — | — | 100.00 / 100.00 | — | — |

## Starting level

| Level | 30-day anchor rows | 30-day mix (%) | 91-day anchor rows | 91-day mix (%) |
| --- | --- | --- | --- | --- |
| 0 | 10,064,900 | 18.80 / 18.95 | 4,750,400 | 8.87 / 8.92 |
| 1 | 7,774,500 | 14.52 / 14.58 | 8,181,600 | 15.28 / 15.36 |
| 2 | 4,625,100 | 8.64 / 8.67 | 5,212,500 | 9.74 / 9.78 |
| 3 | 3,085,300 | 5.76 / 5.78 | 3,837,800 | 7.17 / 7.20 |
| 4 | 1,293,000 | 2.42 / 2.42 | 1,671,800 | 3.12 / 3.14 |
| unknown | 26,694,400 | 49.86 / 49.60 | 29,882,900 | 55.82 / 55.60 |

Counts are customer days, rounded to the nearest 100.

## Default class weights

Use the row-based weights when each labeled day gets one vote. If training already uses inverse-probability weights, use the sample-weighted column as the class multiplier. Unknown labels are not a training class. For each class, take the square root of the stay share divided by that class’s share, cap it at 10, and give grow a 1.5× multiplier. Then divide all four weights by their average over labeled days so the mean stays 1 after the grow boost. The cap did not bind.

| Days | Class | Row-based | Sample-weighted |
| --- | --- | --- | --- |
| 30 | grow | 1.5022 | 1.5031 |
| 30 | stay | 0.8657 | 0.8662 |
| 30 | decline | 1.3748 | 1.3771 |
| 30 | go_inactive | 0.7260 | 0.7255 |
| 91 | grow | 1.5826 | 1.5822 |
| 91 | stay | 0.7016 | 0.7016 |
| 91 | decline | 1.3141 | 1.3142 |
| 91 | go_inactive | 0.9167 | 0.9167 |

## Queries and billing

| SQL file | Job ID | Bytes billed |
| --- | --- | --- |
| scope_schema.sql | f05ced50-99ad-479a-b0ef-73003235bc33 | 2,052,063,232 |
| levels.sql | 620ff5a0-af31-4ae8-9ece-624539b5bfa0 | 1,503,657,984 |
| shares.sql | 7b16ae6d-1fc1-4e37-af94-d3423fef8573 | 3,394,240,512 |
| Total |  | 6,949,961,728 |

An initial metadata-only query (`schema.sql`) was rejected before submission because it declared buckets without a customer filter. It billed zero bytes. The three queries below ran through the required read-only workflow; none changed a table.

### `scope_schema.sql`

```sql
-- buckets: 0-9
WITH sample AS (
  SELECT anchor_date, customer_id,
         MOD(ABS(FARM_FINGERPRINT(CAST(customer_id AS STRING))),1000) AS bucket
  FROM `wmt-rev-cdi-prod.campaign_features_level_1.customer_day_rows_v2`
  WHERE customer_bucket BETWEEN 0 AND 9
), coverage AS (
  SELECT MIN(anchor_date) AS first_anchor, MAX(anchor_date) AS last_anchor
  FROM sample WHERE bucket BETWEEN 0 AND 9
  HAVING COUNT(DISTINCT customer_id) >= 50
), definitions AS (
  SELECT table_name, column_name FROM `wmt-rev-cdi-prod.campaign_labels.INFORMATION_SCHEMA.COLUMNS`
  WHERE STARTS_WITH(table_name, 'customer_day_outcomes')
  UNION ALL
  SELECT table_name, column_name FROM `wmt-rev-cdi-prod.campaign_features_level_1.INFORMATION_SCHEMA.COLUMNS`
  WHERE table_name IN ('customer_day_rows_v2','customer_level_cutoffs_v2')
)
SELECT first_anchor, last_anchor, table_name, STRING_AGG(column_name, ', ' ORDER BY column_name) AS columns
FROM coverage CROSS JOIN definitions
GROUP BY first_anchor, last_anchor, table_name
ORDER BY table_name;
```

### `levels.sql`

```sql
-- buckets: 0-9
WITH sample AS (
  SELECT customer_id, scope_type, label_level_start_within_30d AS level,
         MOD(ABS(FARM_FINGERPRINT(CAST(customer_id AS STRING))),1000) AS bucket
  FROM `wmt-rev-cdi-prod.campaign_labels.customer_day_outcomes_v3`
  WHERE customer_bucket BETWEEN 0 AND 9
)
SELECT scope_type, level, ROUND(COUNT(*) / 100) * 100 AS anchor_scope_rows
FROM sample WHERE bucket BETWEEN 0 AND 9
GROUP BY scope_type, level HAVING COUNT(DISTINCT customer_id) >= 50
ORDER BY scope_type, level;
```

### `shares.sql`

```sql
-- buckets: 0-9
WITH sample AS (
  SELECT customer_id, send_date, inverse_probability_weight AS ipw,
         MOD(ABS(FARM_FINGERPRINT(CAST(customer_id AS STRING))),1000) AS bucket,
         [STRUCT(30 AS days, label_level_start_within_30d AS lo,
                 label_level_end_within_30d AS hi, label_stage_move_within_30d AS move),
          STRUCT(91, label_level_start_within_91d,
                 label_level_end_within_91d, label_stage_move_within_91d)] AS windows
  FROM `wmt-rev-cdi-prod.campaign_labels.customer_day_outcomes_v3`
  WHERE customer_bucket BETWEEN 0 AND 9 AND scope_type = 'global'
), observations AS (
  SELECT customer_id, ipw, days, COALESCE(CAST(lo AS STRING), 'unknown') AS start_level,
         FORMAT_DATE('%Y-%m', send_date) AS month, COALESCE(LOWER(move), 'NULL') AS label,
         ABS(hi - lo) >= 2 AS jump
  FROM sample CROSS JOIN UNNEST(windows)
  WHERE bucket BETWEEN 0 AND 9
), cells AS (
  SELECT days, slice, metric, value, COUNT(*) AS n, SUM(ipw) AS mass,
         COUNT(DISTINCT customer_id) AS customers
  FROM observations
  CROSS JOIN UNNEST(['Overall', CONCAT('Start ', start_level), month]) AS slice
  CROSS JOIN UNNEST([STRUCT('Outcome' AS metric, label AS value),
    STRUCT('Start mix', start_level),
    STRUCT('2+ / all', IF(jump, 'yes', 'other')),
    STRUCT('2+ / moves', IF(jump, 'yes', 'other'))])
  WHERE (metric != 'Start mix' OR slice = 'Overall')
    AND (metric != '2+ / moves' OR (label IN ('grow','decline','go_inactive') AND jump IS NOT NULL))
  GROUP BY days, slice, metric, value
), shares AS (
  SELECT days, slice, metric, value, customers, ROUND(n / 100) * 100 AS rows_rounded,
         SAFE_DIVIDE(n, SUM(n) OVER grp) AS raw_share,
         SAFE_DIVIDE(mass, SUM(mass) OVER grp) AS weighted_share
  FROM cells
  WINDOW grp AS (PARTITION BY days, slice, metric)
)
SELECT days, TO_JSON_STRING(ARRAY_AGG(STRUCT(slice, metric, value, rows_rounded, raw_share, weighted_share)
                             ORDER BY slice, metric, value)) AS released
FROM shares
WHERE customers >= 50 AND (NOT STARTS_WITH(metric, '2+') OR value = 'yes')
GROUP BY days ORDER BY days;
```

DONE
