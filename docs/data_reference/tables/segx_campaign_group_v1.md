# wmt-rev-cdi-prod.persona_labeling_campaign.segx_campaign_group_v1

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** 2026-11-19 to 2026-11-19, one date only (distinct values of `built_at`). Gaps: not applicable (one date).
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 3,520 rows, 1.2 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | 2026-11-19 (column `built_at`) |
| Last date | 2026-11-19 |
| Cadence | one date only (distinct values of `built_at`) |
| Gaps | not applicable (one date) |
| Size of the date range | 1 distinct dates; about 3,500 rows; NULL dates in 0 rows |
| Other date columns | none |
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-11-19 |
| Last changed in BigQuery | 2026-11-19 |
| Evidence | aggregate query job 407f3d16-8cd1-4dac-8716-cd50f0767e4d |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_raw.segment_r_campaign_groups_v1](segment_r_campaign_groups_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `campaign_id` | INT64 | This identifies the campaign associated with the record. | not profiled | not profiled | — | nullable |
| `campaign_name` | STRING | Campaign name | not profiled | not profiled | — | nullable |
| `group_kind` | STRING | Group kind | not profiled | not profiled | — | nullable |
| `group_version` | STRING | Group version | not profiled | not profiled | — | nullable |
| `group_id` | STRING | Group id | not profiled | not profiled | — | nullable |
| `group_name_draft` | STRING | Group name draft | not profiled | not profiled | — | nullable |
| `name_status` | STRING | Name status | not profiled | not profiled | — | nullable |
| `distance_to_centre` | FLOAT64 | Distance to centre | not profiled | not profiled | — | nullable |
| `centre_campaign_id` | INT64 | Centre campaign id | not profiled | not profiled | — | nullable |
| `method` | STRING | Method | not profiled | not profiled | — | nullable |
| `k` | INT64 | Number of clusters requested for the campaign grouping run. | not profiled | not profiled | — | nullable |
| `family_map_version` | STRING | Family map version | not profiled | not profiled | — | nullable |
| `bindings_version` | STRING | Bindings version | not profiled | not profiled | — | nullable |
| `bp_rules_version` | STRING | Version of the behaviour persona rules (bp_v1, bp_v2) used, when the source supplies one. | not profiled | not profiled | — | nullable |
| `built_at` | TIMESTAMP | Built at | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `campaign_id` | SYN-CAMP-1 | SYN-CAMP-2 | SYN-CAMP-3 |
| `campaign_name` | syn_campaign_nam_1 | syn_campaign_nam_2 | syn_campaign_nam_3 |
| `group_kind` | syn_group_kind_1 | syn_group_kind_2 | syn_group_kind_3 |
| `group_version` | syn_group_versio_1 | syn_group_versio_2 | syn_group_versio_3 |
| `group_id` | syn_group_id_1 | syn_group_id_2 | syn_group_id_3 |
| `group_name_draft` | syn_group_name_d_1 | syn_group_name_d_2 | syn_group_name_d_3 |
| `name_status` | syn_name_status_1 | syn_name_status_2 | syn_name_status_3 |
| `distance_to_centre` | 12.48 | 3.97 | 0.0 |
| `centre_campaign_id` | SYN-CENT-1 | SYN-CENT-2 | SYN-CENT-3 |
| `method` | syn_method_1 | syn_method_2 | syn_method_3 |
| `k` | 1 | 3 | 0 |
| `family_map_version` | syn_family_map_v_1 | syn_family_map_v_2 | syn_family_map_v_3 |
| `bindings_version` | syn_bindings_ver_1 | syn_bindings_ver_2 | syn_bindings_ver_3 |
| `bp_rules_version` | syn_bp_rules_ver_1 | syn_bp_rules_ver_2 | syn_bp_rules_ver_3 |
| `built_at` | 2026-11-19 10:10:00 | 2026-11-19 10:11:00 | 2026-11-19 10:12:00 |

## Evidence

- TABLES: `773b42e7-d16d-4516-8f60-ab1ab2ac089d` (dataset metadata query).
- COLUMNS: `6803b089-5f44-4930-9fc0-9d16f6553e18` (dataset metadata query).
- COLUMN_FIELD_PATHS: `5c8cb28c-f1fd-4a5f-a393-5cb5db1cf073` (dataset metadata query).
- TABLE_OPTIONS: `2ead557b-3918-4f32-8cf4-59276b76599e` (dataset metadata query).
- PARTITIONS: `1fbce3ed-5d49-49c9-be88-5331e9283eb5` (dataset metadata query).
- VIEWS: `73ef7705-e502-461b-858d-0e2dd8c2d81a` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
