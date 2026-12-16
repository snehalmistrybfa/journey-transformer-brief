# wmt-rev-cdi-prod.cdi_anallytics_ms.acc_page_clickstream

- **Logical names:** none (outside the pipeline).
- **Layer/status:** outside source, one-off extract made by another team; BigQuery: **BASE TABLE**.
- **What a row means:** one page or click event from the site clickstream (one row per event), for a small test slice.
- **Declared grain:** none. Event rows; `PAGEVIEW_ID` plus `EVENT_TS` look like an event key (not checked).
- **Partition / cluster:** none / none.
- **Coverage:** 2025-07-28 to 2025-08-03, 7 days, daily. Gaps: none inside the range.
- **Known lag:** not applicable (frozen extract).
- **Rows and size:** 42,286 rows (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755).
- **Spec:** none.
- **Profile:** aggregate job 336755e9-2dd7-42d6-bd57-7ac759c0ebb4 (dates, row count, share of rows with an item id and with a customer id).

## Dates

| Item | Value |
| --- | --- |
| First date | 2025-07-28 (column `EVENT_DT`) |
| Last date | 2025-08-03 |
| Cadence | daily events, 7 distinct days |
| Gaps | none inside the range |
| Known lag | not applicable (frozen extract) |
| known_from | not applicable; never usable for model features (too short, no item id) |
| Created in BigQuery | 2025-08-07 |
| Last changed in BigQuery | 2025-08-07 |
| Evidence | aggregate job 336755e9-2dd7-42d6-bd57-7ac759c0ebb4; `__TABLES__` job 444dc815-651e-41f1-899a-a6c7cd493755 |

## What it tells us

- It is the only item-level clickstream we found in our own project, and it is tiny: 42,286 rows over 7 days.
- 99.9 in 100 rows have `PG_CUST_ID`.
- No item id is filled, so it cannot show which items a customer looked at.

## Lineage

- Upstream: the site clickstream (the CSD event tables in `wmt-edw-prod.WW_CSD_DL_VM`), copied by another team. Not read by any pipeline table.

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Column names are the source system's upper-case short names.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `EVENT_DT` | DATE | From the name: event dt. | not profiled | not profiled | — | nullable |
| `EVENT_HR` | INT64 | From the name: event hr. | not profiled | not profiled | — | nullable |
| `TENANT_STE_CD` | STRING | From the name: tenant ste cd. | not profiled | not profiled | — | nullable |
| `EVENT_TYPE_NM` | STRING | From the name: event type nm. | not profiled | not profiled | — | nullable |
| `PLTF_ID` | STRING | From the name: pltf id. | not profiled | not profiled | — | nullable |
| `ACTN_CATG_NM` | STRING | From the name: actn catg nm. | not profiled | not profiled | — | nullable |
| `ACTN_SUB_CATG_NM` | STRING | From the name: actn sub catg nm. | not profiled | not profiled | — | nullable |
| `IP_ADDR_ID` | STRING | From the name: ip addr id. | not profiled | not profiled | — | nullable |
| `EVENT_TS` | TIMESTAMP | From the name: event ts. | not profiled | not profiled | — | nullable |
| `EVENT_TS_EPOCH_VAL` | INT64 | From the name: event ts epoch val. | not profiled | not profiled | — | nullable |
| `CNTXT_NM` | STRING | From the name: cntxt nm. | not profiled | not profiled | — | nullable |
| `VISITOR_COOKE_VAL` | STRING | From the name: visitor cooke val. | not profiled | not profiled | — | nullable |
| `BRWSR_SESSN_COOKE_VAL` | STRING | From the name: brwsr sessn cooke val. | not profiled | not profiled | — | nullable |
| `PAGEVIEW_ID` | STRING | From the name: pageview id. | not profiled | not profiled | — | nullable |
| `PAGE_NM` | STRING | From the name: page nm. | not profiled | not profiled | — | nullable |
| `SRCH_KW_NM` | STRING | From the name: srch kw nm. | not profiled | not profiled | — | nullable |
| `SRCH_TYPE_DESC` | STRING | From the name: srch type desc. | not profiled | not profiled | — | nullable |
| `GRANULAR_PAGE_NM` | STRING | From the name: granular page nm. | not profiled | not profiled | — | nullable |
| `PREV_PAGE_NM` | STRING | From the name: prev page nm. | not profiled | not profiled | — | nullable |
| `SITE_CATG_DESC` | STRING | From the name: site catg desc. | not profiled | not profiled | — | nullable |
| `SITE_SUBCATG_DESC` | STRING | From the name: site subcatg desc. | not profiled | not profiled | — | nullable |
| `SITE_SHELF_DESC` | STRING | From the name: site shelf desc. | not profiled | not profiled | — | nullable |
| `SITE_DEPT_DESC` | STRING | From the name: site dept desc. | not profiled | not profiled | — | nullable |
| `PROD_NM` | STRING | From the name: prod nm. | not profiled | not profiled | — | nullable |
| `FULFMT_MTHD_NM` | STRING | From the name: fulfmt mthd nm. | not profiled | not profiled | — | nullable |
| `FULFMT_SPD_DESC` | STRING | From the name: fulfmt spd desc. | not profiled | not profiled | — | nullable |
| `LOGIN_STATUS_DESC` | STRING | From the name: login status desc. | not profiled | not profiled | — | nullable |
| `SUB_DOMAIN_NM` | STRING | From the name: sub domain nm. | not profiled | not profiled | — | nullable |
| `ATHENA_TAG_DESC` | STRING | From the name: athena tag desc. | not profiled | not profiled | — | nullable |
| `IMP_DESC` | STRING | From the name: imp desc. | not profiled | not profiled | — | nullable |
| `MODL_ID` | STRING | From the name: modl id. | not profiled | not profiled | — | nullable |
| `MODL_NM` | STRING | From the name: modl nm. | not profiled | not profiled | — | nullable |
| `MODL_TYPE_NM` | STRING | From the name: modl type nm. | not profiled | not profiled | — | nullable |
| `PROD_LST_TXT` | STRING | From the name: prod lst txt. | not profiled | not profiled | — | nullable |
| `CATLG_ITEM_ID` | STRING | From the name: catlg item id. | not profiled | not profiled | — | nullable |
| `SUCC_EVENT_CD` | STRING | From the name: succ event cd. | not profiled | not profiled | — | nullable |
| `SLR_TYPE_CD` | STRING | From the name: slr type cd. | not profiled | not profiled | — | nullable |
| `PAGE_URL_TXT` | STRING | From the name: page url txt. | not profiled | not profiled | — | nullable |
| `QRY_PARM_TXT` | STRING | From the name: qry parm txt. | not profiled | not profiled | — | nullable |
| `REFERRAL_URL_TXT` | STRING | From the name: referral url txt. | not profiled | not profiled | — | nullable |
| `SALES_ORDER_NBR` | STRING | From the name: sales order nbr. | not profiled | not profiled | — | nullable |
| `DISP_PRICE_AMT` | STRING | From the name: disp price amt. | not profiled | not profiled | — | nullable |
| `PLCD_QTY` | STRING | From the name: plcd qty. | not profiled | not profiled | — | nullable |
| `PLCD_TOT_AMT` | STRING | From the name: plcd tot amt. | not profiled | not profiled | — | nullable |
| `PLCD_TOT_SUB_AMT` | STRING | From the name: plcd tot sub amt. | not profiled | not profiled | — | nullable |
| `TAX_AMT` | STRING | From the name: tax amt. | not profiled | not profiled | — | nullable |
| `ERR_MSG` | STRING | From the name: err msg. | not profiled | not profiled | — | nullable |
| `ERR_TYPE` | STRING | From the name: err type. | not profiled | not profiled | — | nullable |
| `POV_ID` | STRING | From the name: pov id. | not profiled | not profiled | — | nullable |
| `REFL_ID` | STRING | From the name: refl id. | not profiled | not profiled | — | nullable |
| `EXPO_ID` | STRING | From the name: expo id. | not profiled | not profiled | — | nullable |
| `MODL_ZONE_NM` | STRING | From the name: modl zone nm. | not profiled | not profiled | — | nullable |
| `ASSET_ID` | STRING | From the name: asset id. | not profiled | not profiled | — | nullable |
| `ASSET_NM` | STRING | From the name: asset nm. | not profiled | not profiled | — | nullable |
| `PG_CUST_ID` | STRING | From the name: pg cust id. | not profiled | not profiled | — | nullable |
| `DEV_INFO_TXT` | STRING | From the name: dev info txt. | not profiled | not profiled | — | nullable |
| `USER_AGNT_ID` | STRING | From the name: user agnt id. | not profiled | not profiled | — | nullable |
| `SLCTD_STORE_NBR` | STRING | From the name: slctd store nbr. | not profiled | not profiled | — | nullable |
| `INSTORE_NBR` | STRING | From the name: instore nbr. | not profiled | not profiled | — | nullable |
| `ASORT_STORE_NBR` | STRING | From the name: asort store nbr. | not profiled | not profiled | — | nullable |
| `SLR_ID` | STRING | From the name: slr id. | not profiled | not profiled | — | nullable |
| `PRDC_BADG_DESC` | STRING | From the name: prdc badg desc. | not profiled | not profiled | — | nullable |
| `SPONED_FLAG_IND` | INT64 | From the name: sponed flag ind. | not profiled | not profiled | — | nullable |
| `CLRENCE_IND` | INT64 | From the name: clrence ind. | not profiled | not profiled | — | nullable |
| `ROLLBK_IND` | INT64 | From the name: rollbk ind. | not profiled | not profiled | — | nullable |
| `REDUCD_PRICE_IND` | INT64 | From the name: reducd price ind. | not profiled | not profiled | — | nullable |
| `BEST_SLR_IND` | INT64 | From the name: best slr ind. | not profiled | not profiled | — | nullable |
| `POPULAR_PICK_IND` | INT64 | From the name: popular pick ind. | not profiled | not profiled | — | nullable |
| `BOT_IND` | INT64 | From the name: bot ind. | not profiled | not profiled | — | nullable |
| `BOT_DETCT_INFO_ID` | STRING | From the name: bot detct info id. | not profiled | not profiled | — | nullable |
| `BOT_RUL_NM` | STRING | From the name: bot rul nm. | not profiled | not profiled | — | nullable |
| `REFERRAL_PAGEVIEW_ID` | STRING | From the name: referral pageview id. | not profiled | not profiled | — | nullable |
| `MKTG_SESS_CHNL_TXT` | STRING | From the name: mktg sess chnl txt. | not profiled | not profiled | — | nullable |
| `MKTG_CHNL_SESS_ATTR_TXT` | STRING | From the name: mktg chnl sess attr txt. | not profiled | not profiled | — | nullable |
| `MKTG_CHNL_TXT` | STRING | From the name: mktg chnl txt. | not profiled | not profiled | — | nullable |
| `MKTG_CHNL_ATTR_TXT` | STRING | From the name: mktg chnl attr txt. | not profiled | not profiled | — | nullable |
| `MKTG_CHNL_NM_NON_ATTR` | STRING | From the name: mktg chnl nm non attr. | not profiled | not profiled | — | nullable |
| `MKTG_CHNL_NM` | STRING | From the name: mktg chnl nm. | not profiled | not profiled | — | nullable |
| `INVT_STATUS_DESC` | STRING | From the name: invt status desc. | not profiled | not profiled | — | nullable |
| `OOS_IND` | INT64 | From the name: oos ind. | not profiled | not profiled | — | nullable |
| `A2C_ADDTN_IND` | INT64 | From the name: a2c addtn ind. | not profiled | not profiled | — | nullable |
| `A2C_RMOVL_IND` | INT64 | From the name: a2c rmovl ind. | not profiled | not profiled | — | nullable |
| `ITEM_CLICK_IND` | INT64 | From the name: item click ind. | not profiled | not profiled | — | nullable |
| `APP_INSTL_IND` | INT64 | From the name: app instl ind. | not profiled | not profiled | — | nullable |
| `ITEM_POSTN_NBR` | INT64 | From the name: item postn nbr. | not profiled | not profiled | — | nullable |
| `LANG_CD` | STRING | From the name: lang cd. | not profiled | not profiled | — | nullable |
| `APPLN_ID` | STRING | From the name: appln id. | not profiled | not profiled | — | nullable |
| `MBRSHP_DESC` | STRING | From the name: mbrshp desc. | not profiled | not profiled | — | nullable |
| `MBRSHP_STATUS_DESC` | STRING | From the name: mbrshp status desc. | not profiled | not profiled | — | nullable |
| `APPLN_VER_NM` | STRING | From the name: appln ver nm. | not profiled | not profiled | — | nullable |
| `INSTL_DT` | STRING | From the name: instl dt. | not profiled | not profiled | — | nullable |
| `NET_NM` | STRING | From the name: net nm. | not profiled | not profiled | — | nullable |
| `ASSOC_IND` | STRING | From the name: assoc ind. | not profiled | not profiled | — | nullable |
| `EXPO_PREV_TXT` | STRING | From the name: expo prev txt. | not profiled | not profiled | — | nullable |
| `BUTN_NM` | STRING | From the name: butn nm. | not profiled | not profiled | — | nullable |
| `MSG_TYPE_DESC` | STRING | From the name: msg type desc. | not profiled | not profiled | — | nullable |
| `MSG_TXT` | STRING | From the name: msg txt. | not profiled | not profiled | — | nullable |
| `AD_ID` | STRING | From the name: ad id. | not profiled | not profiled | — | nullable |
| `REF_DEST_TYPE` | STRING | From the name: ref dest type. | not profiled | not profiled | — | nullable |
| `REF_SRC_FULL` | STRING | From the name: ref src full. | not profiled | not profiled | — | nullable |
| `BUYNOW_FLOW_IND` | STRING | From the name: buynow flow ind. | not profiled | not profiled | — | nullable |
| `LOC_ENABLED_DESC` | STRING | From the name: loc enabled desc. | not profiled | not profiled | — | nullable |
| `LOC_PERMSSN_TXT` | STRING | From the name: loc permssn txt. | not profiled | not profiled | — | nullable |
| `PRECISE_LOC_DGR` | STRING | From the name: precise loc dgr. | not profiled | not profiled | — | nullable |
| `PUSH_AUTH_STATUS_DESC` | STRING | From the name: push auth status desc. | not profiled | not profiled | — | nullable |
| `PUSH_ENABLED_DESC` | STRING | From the name: push enabled desc. | not profiled | not profiled | — | nullable |
| `BUTN_TYPE_NM` | STRING | From the name: butn type nm. | not profiled | not profiled | — | nullable |
| `PARTL_CHKOUT_ATTR_DESC` | STRING | From the name: partl chkout attr desc. | not profiled | not profiled | — | nullable |
| `BUNDLE_ID` | STRING | From the name: bundle id. | not profiled | not profiled | — | nullable |
| `ATTR_STATUS_DESC` | STRING | From the name: attr status desc. | not profiled | not profiled | — | nullable |
| `SCR_DIM_ID` | STRING | From the name: scr dim id. | not profiled | not profiled | — | nullable |
| `PYMT_MTHD_DESC` | STRING | From the name: pymt mthd desc. | not profiled | not profiled | — | nullable |
| `COOKE_INFO_TXT` | STRING | From the name: cooke info txt. | not profiled | not profiled | — | nullable |
| `RAW_JSON_PR_TAG_TXT` | STRING | From the name: raw json pr tag txt. | not profiled | not profiled | — | nullable |
| `EVENT_SRC_TOPIC_NM` | STRING | From the name: event src topic nm. | not profiled | not profiled | — | nullable |
| `SRCH_RSLT_DSPLY_CNT` | STRING | From the name: srch rslt dsply cnt. | not profiled | not profiled | — | nullable |
| `SRCH_RSLT_CNT` | STRING | From the name: srch rslt cnt. | not profiled | not profiled | — | nullable |
| `SRCH_AFFINITY_NM` | STRING | From the name: srch affinity nm. | not profiled | not profiled | — | nullable |
| `SRCH_AUTO_CORR_TERM_TXT` | STRING | From the name: srch auto corr term txt. | not profiled | not profiled | — | nullable |
| `SRCH_TYPE_AHD_QRY_TERM_TXT` | STRING | From the name: srch type ahd qry term txt. | not profiled | not profiled | — | nullable |
| `OVLAY_NM` | STRING | From the name: ovlay nm. | not profiled | not profiled | — | nullable |
| `ONE_DEBIT_STATUS_DESC` | STRING | From the name: one debit status desc. | not profiled | not profiled | — | nullable |
| `ONE_DEBIT_TRANS_ID` | STRING | From the name: one debit trans id. | not profiled | not profiled | — | nullable |
| `APPLN_COLD_START_TM_VAL` | STRING | From the name: appln cold start tm val. | not profiled | not profiled | — | nullable |
| `ITEM_PAGE_NBR` | STRING | From the name: item page nbr. | not profiled | not profiled | — | nullable |
| `CATG_ID` | STRING | From the name: catg id. | not profiled | not profiled | — | nullable |
| `DEPT_ID` | STRING | From the name: dept id. | not profiled | not profiled | — | nullable |
| `SHELF_ID` | STRING | From the name: shelf id. | not profiled | not profiled | — | nullable |
| `GPC_IND` | STRING | From the name: gpc ind. | not profiled | not profiled | — | nullable |
| `BUTN_LOC_NM` | STRING | From the name: butn loc nm. | not profiled | not profiled | — | nullable |
| `BUTN_TXT` | STRING | From the name: butn txt. | not profiled | not profiled | — | nullable |
| `CART_TOT_QTY` | STRING | From the name: cart tot qty. | not profiled | not profiled | — | nullable |
| `CART_TOT_PRICE` | STRING | From the name: cart tot price. | not profiled | not profiled | — | nullable |
| `ACC_FITMENT_TXT` | STRING | From the name: acc fitment txt. | not profiled | not profiled | — | nullable |
| `SUBSCRIBE_NOW_IND` | STRING | From the name: subscribe now ind. | not profiled | not profiled | — | nullable |
| `CNCL_SUBSCR_IND` | STRING | From the name: cncl subscr ind. | not profiled | not profiled | — | nullable |
| `SUBSCR_FREQ_NBR` | STRING | From the name: subscr freq nbr. | not profiled | not profiled | — | nullable |
| `SHPG_PRICE_AMT` | STRING | From the name: shpg price amt. | not profiled | not profiled | — | nullable |
| `SUBSCR_ELIG_IND` | STRING | From the name: subscr elig ind. | not profiled | not profiled | — | nullable |
| `SESSN_START_TS` | STRING | From the name: sessn start ts. | not profiled | not profiled | — | nullable |
| `CNSLD_SHPMNT_RAW_TXT` | STRING | From the name: cnsld shpmnt raw txt. | not profiled | not profiled | — | nullable |
| `CART_ITEM_RAW_TXT` | STRING | From the name: cart item raw txt. | not profiled | not profiled | — | nullable |
| `TXT` | STRING | From the name: txt. | not profiled | not profiled | — | nullable |
| `STATE` | STRING | From the name: state. | not profiled | not profiled | — | nullable |
| `CRTX_INTNT` | STRING | From the name: crtx intnt. | not profiled | not profiled | — | nullable |
| `ZIP_CD` | STRING | From the name: zip cd. | not profiled | not profiled | — | nullable |
| `FLTR_APPLD` | STRING | From the name: fltr appld. | not profiled | not profiled | — | nullable |
| `SRVR_RQST_END_TS` | STRING | From the name: srvr rqst end ts. | not profiled | not profiled | — | nullable |
| `SEQ_NBR` | STRING | From the name: seq nbr. | not profiled | not profiled | — | nullable |
| `GEN_AI_QUAL` | INT64 | From the name: gen ai qual. | not profiled | not profiled | — | nullable |
| `SRCH_ALGO` | STRING | From the name: srch algo. | not profiled | not profiled | — | nullable |
| `REFINE_TYPE` | STRING | From the name: refine type. | not profiled | not profiled | — | nullable |
| `REFINE_VAL` | STRING | From the name: refine val. | not profiled | not profiled | — | nullable |
| `GEN_AI_UNAVAIL_REASON` | STRING | From the name: gen ai unavail reason. | not profiled | not profiled | — | nullable |
| `PROD_GRP_DTL_VAL` | STRING | From the name: prod grp dtl val. | not profiled | not profiled | — | nullable |
| `PROD_GRP_DTL_DISP_TYPE` | STRING | From the name: prod grp dtl disp type. | not profiled | not profiled | — | nullable |
| `PROD_GRP_SELECT` | STRING | From the name: prod grp select. | not profiled | not profiled | — | nullable |
| `SORT_APPLD` | STRING | From the name: sort appld. | not profiled | not profiled | — | nullable |
| `KAFKA_KEY` | STRING | From the name: kafka key. | not profiled | not profiled | — | nullable |
| `KAFKA_OFFSET` | STRING | From the name: kafka offset. | not profiled | not profiled | — | nullable |
| `APP_DEST_URL` | STRING | From the name: app dest url. | not profiled | not profiled | — | nullable |
| `STATUS` | STRING | From the name: status. | not profiled | not profiled | — | nullable |
| `MODL_VW_TS` | STRING | From the name: modl vw ts. | not profiled | not profiled | — | nullable |
| `MODL_LD_TS` | STRING | From the name: modl ld ts. | not profiled | not profiled | — | nullable |
| `ITEM_TOT_RATINGS` | STRING | From the name: item tot ratings. | not profiled | not profiled | — | nullable |
| `ITEM_RATING` | STRING | From the name: item rating. | not profiled | not profiled | — | nullable |
| `AVAIL_LINKS` | STRING | From the name: avail links. | not profiled | not profiled | — | nullable |
| `SENTIMENT_DESC` | STRING | From the name: sentiment desc. | not profiled | not profiled | — | nullable |
| `ATH_ASSET_NM` | STRING | From the name: ath asset nm. | not profiled | not profiled | — | nullable |
| `ATH_ASSET_MODL_NM` | STRING | From the name: ath asset modl nm. | not profiled | not profiled | — | nullable |
| `GRANULAR_CLICK_NM` | STRING | From the name: granular click nm. | not profiled | not profiled | — | nullable |
| `MODL_TXT` | STRING | From the name: modl txt. | not profiled | not profiled | — | nullable |
| `EVNT_ATTR` | STRING | From the name: evnt attr. | not profiled | not profiled | — | nullable |
| `BNFT_TYPE` | STRING | From the name: bnft type. | not profiled | not profiled | — | nullable |
| `LINK_NM` | STRING | From the name: link nm. | not profiled | not profiled | — | nullable |
| `REVIEW_KW_NM` | STRING | From the name: review kw nm. | not profiled | not profiled | — | nullable |
| `FREQUENT_MENTIONS_TXT` | STRING | From the name: frequent mentions txt. | not profiled | not profiled | — | nullable |
| `QUERY_TYPE_NM` | STRING | From the name: query type nm. | not profiled | not profiled | — | nullable |
| `INTERNAL_SESS` | STRING | From the name: internal sess. | not profiled | not profiled | — | nullable |
| `SPS_BOT` | STRING | From the name: sps bot. | not profiled | not profiled | — | nullable |
| `LST_ATTR` | STRING | From the name: lst attr. | not profiled | not profiled | — | nullable |
| `CMP_ELIG_IND` | INT64 | From the name: cmp elig ind. | not profiled | not profiled | — | nullable |
| `CMP_AVAIL_IND` | INT64 | From the name: cmp avail ind. | not profiled | not profiled | — | nullable |
| `CMP_POST_NBR` | STRING | From the name: cmp post nbr. | not profiled | not profiled | — | nullable |
| `PROD_TYPE_NM` | STRING | From the name: prod type nm. | not profiled | not profiled | — | nullable |
| `OFFR_ID` | STRING | From the name: offr id. | not profiled | not profiled | — | nullable |
| `FULFMT_DTL_TXT` | STRING | From the name: fulfmt dtl txt. | not profiled | not profiled | — | nullable |
| `CMP_ITM_CNT` | INT64 | From the name: cmp itm cnt. | not profiled | not profiled | — | nullable |
| `CMP_DIRECT_NM` | STRING | From the name: cmp direct nm. | not profiled | not profiled | — | nullable |
| `TILE_ARR_TXT` | STRING | From the name: tile arr txt. | not profiled | not profiled | — | nullable |
| `IS_VIEWED_IND` | STRING | From the name: is viewed ind. | not profiled | not profiled | — | nullable |
| `REVIEW_MENTION_TXT` | STRING | From the name: review mention txt. | not profiled | not profiled | — | nullable |
| `HIGHLIGHT_HEADING_TXT` | STRING | From the name: highlight heading txt. | not profiled | not profiled | — | nullable |
| `SCRL_DEPTH` | STRING | From the name: scrl depth. | not profiled | not profiled | — | nullable |
| `ERR_FEATURE_NM` | STRING | From the name: err feature nm. | not profiled | not profiled | — | nullable |
| `VAL_ARR_TXT` | STRING | From the name: val arr txt. | not profiled | not profiled | — | nullable |
| `TOT_REVIEWS_CNT` | STRING | From the name: tot reviews cnt. | not profiled | not profiled | — | nullable |
| `MSG_NM` | STRING | From the name: msg nm. | not profiled | not profiled | — | nullable |
| `GENAI_CMP_IND` | INT64 | From the name: genai cmp ind. | not profiled | not profiled | — | nullable |
| `STCK_ID` | STRING | From the name: stck id. | not profiled | not profiled | — | nullable |
| `STCK_NM` | STRING | From the name: stck nm. | not profiled | not profiled | — | nullable |
| `CLNT_TS_EPOCH_VAL` | STRING | From the name: clnt ts epoch val. | not profiled | not profiled | — | nullable |
| `REFRMLATED_QRY` | STRING | From the name: refrmlated qry. | not profiled | not profiled | — | nullable |
| `ITEM_LBL` | STRING | From the name: item lbl. | not profiled | not profiled | — | nullable |
| `MODL_DISP_ORDER` | STRING | From the name: modl disp order. | not profiled | not profiled | — | nullable |
| `ONE_PL_IND` | INT64 | From the name: one pl ind. | not profiled | not profiled | — | nullable |
| `ONE_PL_TXN_ID` | STRING | From the name: one pl txn id. | not profiled | not profiled | — | nullable |
| `ONE_PL_TYPE` | STRING | From the name: one pl type. | not profiled | not profiled | — | nullable |
| `ONE_PL_BUTTN` | STRING | From the name: one pl buttn. | not profiled | not profiled | — | nullable |
| `ONE_PL_STATUS` | STRING | From the name: one pl status. | not profiled | not profiled | — | nullable |
| `ONE_PL_APR` | STRING | From the name: one pl apr. | not profiled | not profiled | — | nullable |
| `ONE_PL_ELIGIBLE` | STRING | From the name: one pl eligible. | not profiled | not profiled | — | nullable |
| `TRACEPARENT` | STRING | From the name: traceparent. | not profiled | not profiled | — | nullable |
| `LST_QSTN_ID` | STRING | From the name: lst qstn id. | not profiled | not profiled | — | nullable |
| `ITEM_QNA_QUESTION` | STRING | From the name: item qna question. | not profiled | not profiled | — | nullable |
| `QNA_ANSWR_RQST_ID` | STRING | From the name: qna answr rqst id. | not profiled | not profiled | — | nullable |
| `QNA_SRC_PG_TYPE` | STRING | From the name: qna src pg type. | not profiled | not profiled | — | nullable |
| `ANSWR_SRC_TYPE` | STRING | From the name: answr src type. | not profiled | not profiled | — | nullable |
| `ANSWR_REVIEW_ID` | STRING | From the name: answr review id. | not profiled | not profiled | — | nullable |
| `ORDER_STATUS` | STRING | From the name: order status. | not profiled | not profiled | — | nullable |
| `RTRN_ID` | STRING | From the name: rtrn id. | not profiled | not profiled | — | nullable |
| `LINK_LOC` | STRING | From the name: link loc. | not profiled | not profiled | — | nullable |
| `RTRN_JSON` | STRING | From the name: rtrn json. | not profiled | not profiled | — | nullable |
| `PAGE_NM_ATTR` | STRING | From the name: page nm attr. | not profiled | not profiled | — | nullable |
| `ORIG_PAGEVIEW_ID` | STRING | From the name: orig pageview id. | not profiled | not profiled | — | nullable |
| `SCHEMA_VRSN` | STRING | From the name: schema vrsn. | not profiled | not profiled | — | nullable |
| `QUERY_STR` | STRING | From the name: query str. | not profiled | not profiled | — | nullable |
| `PRCH_CNTRT_ID` | STRING | From the name: prch cntrt id. | not profiled | not profiled | — | nullable |
| `ORIENTATION` | STRING | From the name: orientation. | not profiled | not profiled | — | nullable |
| `SUBSCR_QTY` | STRING | From the name: subscr qty. | not profiled | not profiled | — | nullable |
| `PARTIAL_XO_FLOW_TXT` | STRING | From the name: partial xo flow txt. | not profiled | not profiled | — | nullable |
| `BUYNOW_ELIG_IND` | STRING | From the name: buynow elig ind. | not profiled | not profiled | — | nullable |
| `VOICE_ENABLED_IND` | INT64 | From the name: voice enabled ind. | not profiled | not profiled | — | nullable |
| `ITEM_PAGE_IND` | INT64 | From the name: item page ind. | not profiled | not profiled | — | nullable |
| `EMPTY_CART_IND` | INT64 | From the name: empty cart ind. | not profiled | not profiled | — | nullable |
| `ORDER_MIN_FEE` | STRING | From the name: order min fee. | not profiled | not profiled | — | nullable |
| `SCAN_N_GO_IND` | INT64 | From the name: scan n go ind. | not profiled | not profiled | — | nullable |
| `WMT_PROD_ID` | STRING | From the name: wmt prod id. | not profiled | not profiled | — | nullable |
| `SLR_NM` | STRING | From the name: slr nm. | not profiled | not profiled | — | nullable |
| `ITEM_VAR_DTL_TXT` | STRING | From the name: item var dtl txt. | not profiled | not profiled | — | nullable |
| `CART_ID` | STRING | From the name: cart id. | not profiled | not profiled | — | nullable |
| `REWARD_ELIG_IND` | INT64 | From the name: reward elig ind. | not profiled | not profiled | — | nullable |
| `REWARD_ADDTN_IND` | INT64 | From the name: reward addtn ind. | not profiled | not profiled | — | nullable |
| `CART_SERVICES_IND` | INT64 | From the name: cart services ind. | not profiled | not profiled | — | nullable |
| `AFFIRM_IND` | INT64 | From the name: affirm ind. | not profiled | not profiled | — | nullable |
| `SUBSCR_ORDER_IND` | INT64 | From the name: subscr order ind. | not profiled | not profiled | — | nullable |
| `AFFIRM_ELIG_IND` | STRING | From the name: affirm elig ind. | not profiled | not profiled | — | nullable |
| `CART_ADD_LOC` | STRING | From the name: cart add loc. | not profiled | not profiled | — | nullable |
| `ITEM_PROMO_CD` | STRING | From the name: item promo cd. | not profiled | not profiled | — | nullable |
| `ITEM_GIFT_ELIG_IND` | STRING | From the name: item gift elig ind. | not profiled | not profiled | — | nullable |
| `CART_GIFT_ELIG_IND` | STRING | From the name: cart gift elig ind. | not profiled | not profiled | — | nullable |
| `AFFILIATE_NAME` | STRING | From the name: affiliate name. | not profiled | not profiled | — | nullable |
| `AVAIL_SERVICES_TXT` | STRING | From the name: avail services txt. | not profiled | not profiled | — | nullable |
| `SELECTED_SERVICES_TXT` | STRING | From the name: selected services txt. | not profiled | not profiled | — | nullable |
| `ORDER_FEE_ARR_TXT` | STRING | From the name: order fee arr txt. | not profiled | not profiled | — | nullable |
| `SLOT_INFO_TXT` | STRING | From the name: slot info txt. | not profiled | not profiled | — | nullable |
| `ASSET_URL` | STRING | From the name: asset url. | not profiled | not profiled | — | nullable |
| `ITEM_POSTN_NBR_CALC` | STRING | From the name: item postn nbr calc. | not profiled | not profiled | — | nullable |
| `TAXONOMY` | STRING | From the name: taxonomy. | not profiled | not profiled | — | nullable |
| `IS_ORIG_PG_VW` | STRING | From the name: is orig pg vw. | not profiled | not profiled | — | nullable |
| `EVENT_TS_ATTR` | STRING | From the name: event ts attr. | not profiled | not profiled | — | nullable |
| `TENANT_ID` | STRING | From the name: tenant id. | not profiled | not profiled | — | nullable |
| `SRCH_KW_CATG` | STRING | From the name: srch kw catg. | not profiled | not profiled | — | nullable |
| `UNQ_ROW_FLAG` | INT64 | From the name: unq row flag. | not profiled | not profiled | — | nullable |
| `QSTN_TYPE` | STRING | From the name: qstn type. | not profiled | not profiled | — | nullable |
| `SPECIFICITY` | STRING | From the name: specificity. | not profiled | not profiled | — | nullable |
| `IS_VISIBLE_IND` | STRING | From the name: is visible ind. | not profiled | not profiled | — | nullable |
| `ITEM_VW_TS` | STRING | From the name: item vw ts. | not profiled | not profiled | — | nullable |
| `ORDER_IND` | INT64 | From the name: order ind. | not profiled | not profiled | — | nullable |
| `DUP_PRCH_IND` | INT64 | From the name: dup prch ind. | not profiled | not profiled | — | nullable |
| `RCNT_QRY` | STRING | From the name: rcnt qry. | not profiled | not profiled | — | nullable |
| `TYP_AHD_TYP` | STRING | From the name: typ ahd typ. | not profiled | not profiled | — | nullable |
| `TYP_AHD_MDL` | STRING | From the name: typ ahd mdl. | not profiled | not profiled | — | nullable |
| `TYP_AHD_MDL_TYP` | STRING | From the name: typ ahd mdl typ. | not profiled | not profiled | — | nullable |
| `IS_GEN_AI_TYP_AHD` | STRING | From the name: is gen ai typ ahd. | not profiled | not profiled | — | nullable |
| `AUTO_CMPLT_ENGD` | STRING | From the name: auto cmplt engd. | not profiled | not profiled | — | nullable |
| `PRFX_TYP_AHD` | STRING | From the name: prfx typ ahd. | not profiled | not profiled | — | nullable |
| `QRY_TRM` | STRING | From the name: qry trm. | not profiled | not profiled | — | nullable |
| `DOM_PRD_TYP` | STRING | From the name: dom prd typ. | not profiled | not profiled | — | nullable |
| `SELCTN` | STRING | From the name: selctn. | not profiled | not profiled | — | nullable |
| `ROW_NBR` | STRING | From the name: row nbr. | not profiled | not profiled | — | nullable |
| `TYP_AHD_SUGST` | STRING | From the name: typ ahd sugst. | not profiled | not profiled | — | nullable |
| `TYP_AHD_SUGST_DET` | STRING | From the name: typ ahd sugst det. | not profiled | not profiled | — | nullable |
| `DISABLE_ASSET_PERS_TYPE_NM` | STRING | From the name: disable asset pers type nm. | not profiled | not profiled | — | nullable |
| `ASSET_PRICE_DESC` | STRING | From the name: asset price desc. | not profiled | not profiled | — | nullable |
| `MSG_ID` | STRING | From the name: msg id. | not profiled | not profiled | — | nullable |
| `PERSONALISED_ASSET` | STRING | From the name: personalised asset. | not profiled | not profiled | — | nullable |
| `HORIZANTAL_ALGN_DIRN_NM` | STRING | From the name: horizantal algn dirn nm. | not profiled | not profiled | — | nullable |
| `VERTICAL_ALGN_DIRN_NM` | STRING | From the name: vertical algn dirn nm. | not profiled | not profiled | — | nullable |
| `ASSET_LCL_ID` | STRING | From the name: asset lcl id. | not profiled | not profiled | — | nullable |
| `CNTNR_ID` | STRING | From the name: cntnr id. | not profiled | not profiled | — | nullable |
| `MODL_PRSNLIZED_LOC_IND` | STRING | From the name: modl prsnlized loc ind. | not profiled | not profiled | — | nullable |
| `MODL_SUB_TYPE_NM` | STRING | From the name: modl sub type nm. | not profiled | not profiled | — | nullable |
| `MODL_PINNED_LOC_IND` | STRING | From the name: modl pinned loc ind. | not profiled | not profiled | — | nullable |
| `ADVERT_CONSENT_STATUS` | STRING | From the name: advert consent status. | not profiled | not profiled | — | nullable |
| `DOM_DIV_NM` | STRING | From the name: dom div nm. | not profiled | not profiled | — | nullable |
| `CATG_SLCT_MTHD` | STRING | From the name: catg slct mthd. | not profiled | not profiled | — | nullable |
| `SRCH_MODL_DTL_TXT` | STRING | From the name: srch modl dtl txt. | not profiled | not profiled | — | nullable |
| `INTENT_STRENGTH` | STRING | From the name: intent strength. | not profiled | not profiled | — | nullable |
| `ERR_JSON` | STRING | From the name: err json. | not profiled | not profiled | — | nullable |
| `ERR_TELEMETRY_HOST` | STRING | From the name: err telemetry host. | not profiled | not profiled | — | nullable |
| `RECALL_SOURCE` | STRING | From the name: recall source. | not profiled | not profiled | — | nullable |
| `BOOK_SLOT` | STRING | From the name: book slot. | not profiled | not profiled | — | nullable |
| `DEFAULT_SELECTION` | STRING | From the name: default selection. | not profiled | not profiled | — | nullable |
| `ASYNC_NAME` | STRING | From the name: async name. | not profiled | not profiled | — | nullable |
| `ONEPAY_CARD_LINKED` | STRING | From the name: onepay card linked. | not profiled | not profiled | — | nullable |
| `NOTIF_SER_OPT_IN` | STRING | From the name: notif ser opt in. | not profiled | not profiled | — | nullable |
| `LOC_SER_OPT_IN` | STRING | From the name: loc ser opt in. | not profiled | not profiled | — | nullable |
| `OFFL_ORD_TYP` | STRING | From the name: offl ord typ. | not profiled | not profiled | — | nullable |
| `OP_CMPNY_CD` | STRING | From the name: op cmpny cd. | not profiled | not profiled | — | nullable |
| `CRT_TS` | TIMESTAMP | From the name: crt ts. | not profiled | not profiled | — | nullable |
| `UPD_TS` | TIMESTAMP | From the name: upd ts. | not profiled | not profiled | — | nullable |
| `AMND_IND` | STRING | From the name: amnd ind. | not profiled | not profiled | — | nullable |
| `OOS_VAL` | STRING | From the name: oos val. | not profiled | not profiled | — | nullable |
| `CRT_ITMS` | STRING | From the name: crt itms. | not profiled | not profiled | — | nullable |
| `FULFMT_TXT` | STRING | From the name: fulfmt txt. | not profiled | not profiled | — | nullable |
| `EKO_FLAG` | INT64 | From the name: eko flag. | not profiled | not profiled | — | nullable |
| `ORIG_REFERRER` | STRING | From the name: orig referrer. | not profiled | not profiled | — | nullable |
| `M_COOKIE` | STRING | From the name: m cookie. | not profiled | not profiled | — | nullable |
| `REF_MDL_ID` | STRING | From the name: ref mdl id. | not profiled | not profiled | — | nullable |
| `EKO_ID` | STRING | From the name: eko id. | not profiled | not profiled | — | nullable |
| `SHLF_LOC` | STRING | From the name: shlf loc. | not profiled | not profiled | — | nullable |
| `ERR_TYP_MSG` | STRING | From the name: err typ msg. | not profiled | not profiled | — | nullable |
| `ERR_SUB_TYP` | STRING | From the name: err sub typ. | not profiled | not profiled | — | nullable |
| `ERR_TYP_EVNT` | STRING | From the name: err typ evnt. | not profiled | not profiled | — | nullable |
| `FUEL_STORE_ID` | STRING | From the name: fuel store id. | not profiled | not profiled | — | nullable |
| `FUEL_PUMP_NBR` | STRING | From the name: fuel pump nbr. | not profiled | not profiled | — | nullable |
| `DISTN_TO_FUEL_STORE_QTY` | STRING | From the name: distn to fuel store qty. | not profiled | not profiled | — | nullable |
| `FUEL_ORDER_DTL_TXT` | STRING | From the name: fuel order dtl txt. | not profiled | not profiled | — | nullable |

## Quirks and traps

- This is a one-off analyst extract, not a feed. It is not refreshed. Do not build features on it.
- It has 329 columns, almost all STRING (amounts and quantities are text too).
- `CATLG_ITEM_ID` is NULL on every row (aggregate job 336755e9-2dd7-42d6-bd57-7ac759c0ebb4). So it does **not** give item-level browsing, even though the column exists.
- The customer key is `PG_CUST_ID` (a PCID, the site login id). It is not our `customer_id`. Linking needs the dated PCID map, and the table has no bucket column, so it cannot be cut to buckets 0-9.
- Free-text columns (URLs, search words, IP, cookies, device text) are present. Never copy their values.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.**

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `EVENT_DT` | 2025-07-28 | 2025-08-03 | 2025-08-03 |
| `EVENT_HR` | 9 | 14 | 21 |
| `EVENT_TYPE_NM` | syn_event_a | syn_event_a | syn_event_b |
| `PG_CUST_ID` | SYN-PCID-1 | SYN-PCID-2 | NULL |
| `CATLG_ITEM_ID` | NULL | NULL | NULL |

## Evidence

- Columns: job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410. Rows: job 444dc815-651e-41f1-899a-a6c7cd493755. Dates and shares: job 336755e9-2dd7-42d6-bd57-7ac759c0ebb4.
