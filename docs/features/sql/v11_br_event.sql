-- buckets: 0-9
SELECT source, surface, event_type, MIN(d) first_d, MAX(d) last_d, ROUND(COUNT(*),-2) n_rows, ROUND(COUNT(DISTINCT cust_uniq_id),-2) customers
FROM `wmt-rev-cdi-prod.persona_labeling_scratch.cce_br_browse_event_v1` WHERE bucket BETWEEN 0 AND 9 GROUP BY 1,2,3 HAVING COUNT(DISTINCT cust_uniq_id) >= 50 ORDER BY n_rows DESC
