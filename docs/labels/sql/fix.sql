-- buckets: 0-9
WITH r AS (
  SELECT label_level_start_within_30d AS s30, label_level_start_within_91d AS s91,
    CASE WHEN label_stage_move_within_30d = 'go_inactive' AND label_level_start_within_30d = 0 THEN 'stay_inactive' ELSE label_stage_move_within_30d END AS m30,
    CASE WHEN label_stage_move_within_91d = 'go_inactive' AND label_level_start_within_91d = 0 THEN 'stay_inactive' ELSE label_stage_move_within_91d END AS m91,
    customer_id
  FROM `wmt-rev-cdi-prod.campaign_labels.customer_day_stage_outcomes_v3`
  WHERE customer_bucket BETWEEN 0 AND 9 
)
SELECT '30d' w, IFNULL(m30,'NULL') cls, ROUND(COUNT(*),-2) n_r, ROUND(COUNT(*)/SUM(COUNT(*)) OVER (),4) share, ROUND(COUNT(*)/SUM(COUNTIF(m30 IS NOT NULL)) OVER (),4) share_of_known FROM r GROUP BY 1,2 HAVING COUNT(DISTINCT customer_id)>=50
UNION ALL
SELECT '91d', IFNULL(m91,'NULL'), ROUND(COUNT(*),-2), ROUND(COUNT(*)/SUM(COUNT(*)) OVER (),4), ROUND(COUNT(*)/SUM(COUNTIF(m91 IS NOT NULL)) OVER (),4) FROM r GROUP BY 1,2 HAVING COUNT(DISTINCT customer_id)>=50
ORDER BY 1,2
