> **Superseded in part by `BROWSING_VERIFIED_20261216.md`.** That page was measured
> against live BigQuery and corrects three claims made here. Read it first.

# Browsing is solved: the Annie session view works (2026-12-16)

**Checked against live BigQuery. This section wins over any other line in the brief.**

The 403 that blocked us since 2026-12-08 was on the base table. A view over the same data
has a different grant path and **we can read it**:

    wmt-ecommerce-operations.annie.genai_ecomm_session_daily_summary_v_vw

Found by the Mac monitoring session's data skill
(~/smart_seg_latest/customer-clustering-eval/external_inputs/ANSWERS_FROM_MAC_DATA_SKILL_20261216.md),
confirmed here by a real read.

## Proof

One day (2026-08-15), joined to our id map and filtered to buckets 0-9:

    sessions            431,460
    customers           205,153
    sessions with an add-to-cart  98,327  (23%)
    billed              20.71 GB  (job 6244fbdd-f184-4582-aac6-3333b4d7786d)

Query: /tmp/.../scratchpad/annie3.sql. The join key is `cust_id` (a PCID) to
`persona_labeling_scratch.idmap_pcid_all_v1.pg_cust_id`, which carries `cust_uniq_id`,
so our bucket rule applies as usual. `wplus_causal_framework.pcid_cbbid_mapping` is the
alternative map (99.1% agreement per the skill notes).

## What this gives the model that we did not have

One row per session per day, from 2023-03 (per the skill notes; verify the earliest date
before relying on it). A date filter is required. Columns we can use as journey inputs:

- **Add to cart**: `a2c_cnt`, `a2c_1p_cnt`, `a2c_3p_cnt`, `a2c_rmovl_cnt`, `a2c_ind`,
  `cart_remove_cnt`, `oos_cnt` (out of stock seen).
- **Browse intent by page type**: `search_pv_cnt`, `deals_pv_cnt`, `category_pv_cnt`,
  `item_pv_cnt`, `browse_pv_cnt`, `homepage_pv_cnt`, `myitems_pv_cnt`, `stockup_pv_cnt`.
- **Funnel**: `cart_pv_cnt`, `checkout_attempt_cnt`, `chkout_review_pv_cnt`,
  `place_order_buttontap_cnt`, `thankyou_pv_cnt`, `buynow_*`, `bookslot_pv_cnt`,
  `bookslot_confirm_pv_cnt`, `check_in_cnt`.
- **Item exposure**: `item_imp_tot_cnt`, `item_imp_uniq_cnt`, 1P and 3P splits,
  `item_click_cnt`.
- **Orders in session**: `sessn_plcd_order_cnt`, `sessn_plcd_order_tot_amt`, qty, 1P/3P.
- **App vs web**: `device_type`, `experience_device_type`, `experience_lvl1/2`,
  `app_downloads`.
- **Channel that brought the session**: `first_mrkt_chnl_vhcl`, `last_mrkt_chnl_vhcl`
  (+ normalised versions and `list_of_mrkt_chnl_vhcl`), `traffic_source_lvl1-3`,
  `ref_domain`. **This is the campaign-click input we wanted** - an email or push click
  that started a session, without needing the CRM click table.
- **Hygiene flags**: `bot_excl_ind`, `sps_bot_ind`, `internal_sess_ind`,
  `exclude_session`. Filter these four out, and say so in the recipe.
  (`bstc_dup_ind` was listed here and was wrong: it holds dates, not a flag.)

## What changes in the brief and the design

1. The **app proxy** is no longer a proxy. `device_type` and `experience_device_type`
   give app vs web per session, so first app use is a real event, not an inference from
   order lines.
2. The **browse-session token** can carry real content: page-type counts, add-to-cart,
   funnel depth and device. The placeholder design does not change shape; the adapter now
   has a real source, as planned.
3. The **category-browse feature can come back**, at page-type level (`category_pv_cnt`,
   `search_pv_cnt`, `deals_pv_cnt`). Item-level browse is still not here; that would need
   `wmt-edw-prod.WW_CSD_DL_VM.CSD_EVENT_ITEM_SESSN_DTL`, unchecked.
4. Coverage differs a lot by customer type (the skill notes 1 to 57 in 100 in one week
   sample). **Keep the missing-data flag and never zero-fill.**

## Cost note for the build

The base is an external table, so a dry run shows 0 and the bucket filter does not reduce
what is scanned: one day costs about 21 GB whatever the sample. A year is roughly 7.5 TB.
Read each day once into our own partitioned table, then build features from that copy.
Do not scan the view twice per feature.

## Coverage, measured (2026-12-16)

Probe days through the view, buckets 0-9, all columns populated:

    2023-03-15   192,943 sessions   101,261 customers   23% with add-to-cart
    2023-09-15   222,788            113,073
    2024-06-15   272,303            140,446
    2025-03-15   317,669            158,629
    2026-11-15   636,785            274,516

2023-01-15 returns nothing and 2023-03-15 returns rows, so coverage starts between those
two dates. Data runs to at least 2026-12-10.

**The number that changes the design: identification is uneven by surface.** Sessions with
a customer id are about 93-96 in 100 on iOS and Android, but only 22-28 in 100 on the
website. Most web browsing is anonymous. Tenants are `US_GLASS_CORESITE` (website),
`US_GLASS_IOS`, `US_GLASS_ANDROID`, plus B2B and PHOTOS. `tenant_ste_cd` is a partition
column: filter it when you want one surface.

Marketing channel is thin early on: `last_mrkt_chnl_vhcl` was set on 38% of sessions on
2023-03-15 against about 89% from late 2023, so treat early channel values as partly
missing rather than as "direct".

## Still unknown

- Whether anything earlier than 2023-03-15 exists at all (2023-01-15 is empty).
- Who owns the base table, and whether the direct grant will be restored.
- Whether search terms exist anywhere at customer level. `search_pv_cnt` is a count only.
  Candidates: `wmt-ecommerce-operations.ecomm_ops_tables.search_engagement_ty` and
  `CSD_EVENT_SRCH_SESSN_DTL`.
