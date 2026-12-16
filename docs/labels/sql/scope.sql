-- buckets: 0-9
SELECT scope_type, ROUND(COUNT(*),-2) n_r, COUNT(DISTINCT scope_id) ids, ROUND(COUNT(*)/COUNT(DISTINCT event_or_anchor_id),2) rows_per_anchor FROM `wmt-rev-cdi-prod.campaign_labels.customer_day_stage_outcomes_v3` WHERE customer_bucket BETWEEN 0 AND 9 GROUP BY 1
