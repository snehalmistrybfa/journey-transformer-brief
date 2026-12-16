-- buckets: 0-9
SELECT 'campaign_sends_v5', MIN(send_date), MAX(send_date) FROM `wmt-rev-cdi-prod.campaign_features_level_1.campaign_sends_v5` WHERE customer_bucket BETWEEN 0 AND 9
