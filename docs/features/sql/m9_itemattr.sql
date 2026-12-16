-- buckets: none
SELECT c.table_name, ANY_VALUE(t.row_count) n_rows, STRING_AGG(column_name || ':' || data_type, ' ' ORDER BY ordinal_position) cols
FROM `wmt-rev-cdi-prod.persona_labeling_scratch.INFORMATION_SCHEMA.COLUMNS` c
JOIN (SELECT table_id, row_count FROM `wmt-rev-cdi-prod.persona_labeling_scratch.__TABLES__`) t ON t.table_id = c.table_name
WHERE c.table_name IN ('cce_item_attr_v1','cce_vtext_item_names_v1') GROUP BY 1
