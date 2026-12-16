-- buckets: none
SELECT table_name, STRING_AGG(column_name || ':' || data_type, ' ' ORDER BY ordinal_position) cols
FROM `wmt-rev-cdi-prod.persona_labeling_scratch.INFORMATION_SCHEMA.COLUMNS` WHERE table_name IN ('cce_browse_v3_work_pcid_day','cce_br_browse_event_v1','cce_ep_l6_f24_browse_v1') GROUP BY 1
