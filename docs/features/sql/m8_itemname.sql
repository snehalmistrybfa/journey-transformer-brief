-- buckets: none
SELECT table_schema, table_name, STRING_AGG(column_name, ' ') cols FROM `wmt-rev-cdi-prod`.`region-us`.INFORMATION_SCHEMA.COLUMNS
WHERE REGEXP_CONTAINS(LOWER(column_name), r'(item_name|item_desc|prod_nm|product_name|item_title|title)')
  AND table_schema IN ('campaign_raw','campaign_features_level_1','campaign_features_level_2','persona_labeling_campaign','persona_labeling_scratch')
GROUP BY 1,2 ORDER BY 2
