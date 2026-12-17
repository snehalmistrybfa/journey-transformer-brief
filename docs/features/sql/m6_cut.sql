-- buckets: none
SELECT `window`, measure, source, includes_health_lines, row_count, percentile_40_cutoff, percentile_70_cutoff, percentile_90_cutoff FROM `wmt-rev-cdi-prod.campaign_features_level_1.customer_level_cutoffs_v2` ORDER BY 1,2,3
