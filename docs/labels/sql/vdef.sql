-- buckets: none
SELECT table_name, SUBSTR(view_definition, 1, 1500) v FROM `wmt-rev-cdi-prod.campaign_features_level_1.INFORMATION_SCHEMA.VIEWS` WHERE table_name = 'campaign_sends_v5'
