-- buckets: 0-9
-- Future spend per anchor day: overall and per department, gross and net (net = spend + return_amount; returns are <= 0).
-- Params: DATE '2026-03-01', DATE '2026-03-01', DATE '2026-11-29'. Window [d+1, d+N], N = 30, 91. NULL until d+N <= DATE '2026-11-29'.
WITH anchors AS (
  SELECT customer_id, customer_bucket, anchor_date, anchor_id
  FROM `wmt-rev-cdi-prod.campaign_features_level_1.customer_day_rows_v2`
  WHERE customer_bucket BETWEEN 0 AND 9 AND anchor_date BETWEEN DATE '2026-03-01' AND DATE '2026-03-01'
),
act AS (
  SELECT customer_id, event_date, hierarchy_level, hierarchy_node_id, SUM(spend) AS spend,
         SUM(spend + IFNULL(return_amount, 0)) AS net_spend
  FROM `wmt-rev-cdi-prod.campaign_features_level_1.daily_customer_category_activity_v1`
  WHERE customer_bucket BETWEEN 0 AND 9 AND hierarchy_level IN ('all', 'dept')
    AND event_date BETWEEN DATE_ADD(DATE '2026-03-01', INTERVAL 1 DAY) AND LEAST(DATE_ADD(DATE '2026-03-01', INTERVAL 91 DAY), DATE '2026-11-29')
  GROUP BY 1, 2, 3, 4
),
j AS (
  SELECT a.customer_id, a.anchor_date, x.hierarchy_level, x.hierarchy_node_id,
    SUM(IF(DATE_DIFF(x.event_date, a.anchor_date, DAY) <= 30, x.spend, 0)) AS g30, SUM(x.spend) AS g91,
    SUM(IF(DATE_DIFF(x.event_date, a.anchor_date, DAY) <= 30, x.net_spend, 0)) AS n30, SUM(x.net_spend) AS n91
  FROM anchors a JOIN act x
    ON x.customer_id = a.customer_id
   AND x.event_date BETWEEN DATE_ADD(a.anchor_date, INTERVAL 1 DAY) AND DATE_ADD(a.anchor_date, INTERVAL 91 DAY)
  GROUP BY 1, 2, 3, 4
),
per_anchor AS (
  SELECT customer_id, anchor_date,
    SUM(IF(hierarchy_level = 'all', g30, 0)) AS g30, SUM(IF(hierarchy_level = 'all', g91, 0)) AS g91,
    SUM(IF(hierarchy_level = 'all', n30, 0)) AS n30, SUM(IF(hierarchy_level = 'all', n91, 0)) AS n91,
    ARRAY_AGG(IF(hierarchy_level = 'dept', STRUCT(hierarchy_node_id AS dept_id, ROUND(g30, 2) AS gross_30d, ROUND(g91, 2) AS gross_91d,
                                                  ROUND(n30, 2) AS net_30d, ROUND(n91, 2) AS net_91d), NULL) IGNORE NULLS) AS dept
  FROM j GROUP BY 1, 2
)
SELECT a.customer_id, a.customer_bucket, a.anchor_date, a.anchor_id,
  IF(DATE_ADD(a.anchor_date, INTERVAL 30 DAY) <= DATE '2026-11-29', ROUND(IFNULL(p.g30, 0), 2), NULL) AS label_spend_gross_within_30d,
  IF(DATE_ADD(a.anchor_date, INTERVAL 91 DAY) <= DATE '2026-11-29', ROUND(IFNULL(p.g91, 0), 2), NULL) AS label_spend_gross_within_91d,
  IF(DATE_ADD(a.anchor_date, INTERVAL 30 DAY) <= DATE '2026-11-29', ROUND(IFNULL(p.n30, 0), 2), NULL) AS label_spend_net_within_30d,
  IF(DATE_ADD(a.anchor_date, INTERVAL 91 DAY) <= DATE '2026-11-29', ROUND(IFNULL(p.n91, 0), 2), NULL) AS label_spend_net_within_91d,
  -- the department array is complete for 30 days only when closed_30d, for 91 days only when closed_91d
  DATE_ADD(a.anchor_date, INTERVAL 30 DAY) <= DATE '2026-11-29' AS closed_30d,
  DATE_ADD(a.anchor_date, INTERVAL 91 DAY) <= DATE '2026-11-29' AS closed_91d,
  IFNULL(p.dept, []) AS label_spend_by_department
FROM anchors a LEFT JOIN per_anchor p USING (customer_id, anchor_date)
