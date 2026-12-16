-- buckets: 0-9
WITH t AS (SELECT snapshot_end_dt, customer_walmart_plus_membership_code AS code, customer_id, MOD(ABS(FARM_FINGERPRINT(CAST(customer_id AS STRING))),1000) AS bucket
  FROM `wmt-rev-cdi-prod.campaign_raw.customer_track_snapshot_v1`)
SELECT snapshot_end_dt, code, ROUND(COUNT(DISTINCT customer_id),-2) customers FROM t WHERE bucket BETWEEN 0 AND 9
GROUP BY 1,2 HAVING COUNT(DISTINCT customer_id) >= 50 ORDER BY 1,2
