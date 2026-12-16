# Journey input build plan: November 2024–October 2025

## Purchase-only `svd@1` fit schedule

The broader Journey build below is not the fit schedule. Only purchases, category affinity,
prices and deals, season, last year, and purchase behavior go in `svd@1`.
Leave campaign, CRM, push, membership, payment, browsing, and sign-in out. The combined
matrix also reads plain features, so do not use it as the target for this input plan.

Preview the buyer roster, the six purchase families, and their declared inputs. Use the exact 12 cutoffs,
not a day range. Keep `--plan`: this command is an offline preview, not a backfill approval.

```sh
cutoffs=2024-12-01,2025-01-01,2025-02-01,2025-03-01,2025-04-01,2025-05-01,2025-06-01,2025-07-01,2025-08-01,2025-09-01,2025-10-01,2025-11-01
python -m pipeline backfill \
  features.level_1.customer_journey_pool_membership@1 \
  features.level_2.customer_journey_purchase_history@1 \
  features.level_2.customer_journey_category_affinity@1 \
  features.level_2.customer_journey_deals@1 \
  features.level_2.customer_journey_calendar_season@1 \
  features.level_2.customer_journey_last_year@1 \
  features.level_2.customer_journey_journey_behavior@1 \
  --dates "$cutoffs" --with-inputs --test --run-tag journeyfit --plan
```

The roster uses the prior 365 days of health-free purchase lines and includes only buyers
in buckets 120–159. Each fit month joins its own roster on cutoff, bucket and customer ID.
The roster itself does not read the late-pin universe. It does not replace the general
vector's all-customer spine. The preview schedules fit inputs, not the basis computation:
there is no live purchase-only matrix or aggregate fit target yet. Do not add the combined
matrix or the current basis spec to this preview; that would pull in plain-feature inputs.

The health-free, older-health, and recent store/online raw reads stop at each calendar
month boundary in the backfill plan. A smaller window limit can split a month further.
Price each chunk through `bq_build.py dry` with `-- buckets: 120-159` as the first SQL
line and a byte cap. A scan estimate does not prove that its source was available at the
cutoff. Recent raw reads still use a late identity pin, and some historical input ranges
are still missing or clipped. Do not run a live backfill until those gaps are resolved.

## Broader Journey build (not the fit schedule)

**Decision: hold the live fit.** The named copies do not prove complete history for the fit population. The general all-customer spine is unbound, several required versions are absent, and the live basis builder is not ready. This is a planning inventory at `a3f7737b`, not permission to backfill or to use a later source cut.

## What dates and customers we need

Fit on 12 finished months, **2024-11-01 through 2025-10-31**, stored at month-start `as_of_date` values **2024-12-01 through 2025-11-01**. That date is the first day *after* the month being described. Facts must be available before the cutoff. The first proposed training send is 2025-11-13; its day-relative features are separate from the monthly fit. The 365-day send feature alone would need 2024-11-13 through 2025-11-12. Do not change the fit calendar to hide a coverage gap.

The monthly buyer roster for the fit is in buckets **120–159**. All 11 current customer-family builds use **0–9**. Ten are disabled; membership can load but is still a 0–9 build. A same-date comparison result or an old-reproduction receipt does not establish pool coverage. A pooled weekly price reference uses 120–159; that does not make the other inputs pool-scoped. Never read locked buckets 10–19 or 160–179.

| Window used by a family | Fit-wide dates needed before source-specific rules |
|---|---|
| 31 days | Event months 2024-11-01–2025-10-31 (365 days); the declared scan can start 2024-10-31 (366 days). |
| 37 days, weekly reference | 53 Saturday keys 2024-10-26–2025-10-25 including the scan envelope. Their 84-day warm-up and six-day closing window need lines 2024-08-03–2025-10-31. For November line matches alone the first necessary week is 2024-11-02. Do not count these as daily partitions. |
| 1 day, month-end opt-in | 12 snapshots, 2024-11-30 through 2025-10-31, rather than 365 daily loads. |
| 90 days | 2024-09-02–2025-10-31. |
| 365 days | 2023-12-02–2025-10-31. |
| 396 days | Current purchase scan 2024-10-31–2025-10-31 and shifted scan 2023-11-01–2024-12-01 before clipping. The measures use a fixed 365-day shift, so the actual shifted dates needed run 2023-11-02–2024-11-30, including the 14-/30-day extensions. |

The runner can also ask for the cutoff day itself and clips its checks to explicit read bounds. A coverage check on a clipped interval cannot prove a full feature window.

## All eleven declared family inputs

Each row is `features.level_2.customer_journey_<folder>@1`; its producer is `tables/features/level_2/customer_journey/<folder>/spec.yaml` and sibling SQL. The physical output is `L2.customer_journey_<folder>_v1`, not listed for any row. Brackets show declared lookback days. The wider design adds candidates that are not declared inputs of these versions.

| Family folder | Declared inputs | What the current family does not establish |
|---|---|---|
| `purchase_history` | WH [31] | Only purchase history for active customers; no service, session or long trends. |
| `category_affinity` | CAT [31] | Category IDs from lines; no dated richer taxonomy, browsing, or business-unit spend. |
| `deals` | HF [31], PRICE [37] | Weekly reduction proxy only, not actual deals. |
| `past_response` | SEND [31], OD [31], ENG [31] | Not a clean Segment R/send-level response history. Close 14-day order and two-day open/click windows before use; no later facts. |
| `send_fatigue` | SEND [31], OD [31], ENG [31], PUSH [1] | No fit-era opt-in or unsubscribe evidence; no dated kind. |
| `campaign_context` | SEND [31], OD [31] | Monthly counts and push mix only; attached send creative and audience belong at send time. |
| `calendar_season` | HF [31] | Fixed calendar rules only plus purchases; no published SNAP/payday/Deals calendar or scoped baseline. |
| `membership` | ACT [365], FUL [365] | Trailing buyers are not pool membership. No complete fit-year fulfilment window or dated lifecycle history. |
| `payment_household` | ACT [365], FUL [365], OL2 [90], WH [90] | Online evidence only for limited measures; OL2 cannot cover even the final full 90-day window. Household, store tender and store pharmacy are not bound. |
| `last_year` | HF [396] | Before June 2025, no full same-period prior-year window. No bound historical deals or closed response. |
| `journey_behavior` | WH [31], CAT [31] | No popularity/reference join or longer trend and drift history. |

## Physical objects, source dates, and what builds them

Name keys: `R`, `L1`, `L2`, `S`, `C` mean `wmt-rev-cdi-prod.campaign_raw`, `wmt-rev-cdi-prod.campaign_features_level_1`, `wmt-rev-cdi-prod.campaign_features_level_2`, `wmt-rev-cdi-prod.persona_labeling_scratch`, and `wmt-rev-cdi-prod.persona_labeling_campaign`. Dates are observed partition endpoints, **not** proof of continuity, availability as of the cutoff, or fit-pool population. `not listed` is the result at the resolved name, not proof that no copy exists anywhere. An existing unpartitioned table or view is different from an absent table.

| Exact logical input | Resolved physical object and observed dates | Producer and recursive input rules |
|---|---|---|
| WH `raw.purchase_lines_with_health@1` | `R.purchase_lines_with_health_v1`, view, no own dated partitions | `tables/raw/purchase_lines_with_health/spec.yaml`. Zero extra days. Through 2025-08-31: HF plus the older with-health input. From 2025-09-01: store and online with-health v1. Apply the 31-/90-day demand from the family before splitting by date. |
| HF `raw.purchase_lines_health_free@1` | `R.purchase_lines_health_free_v1`, clone, 2024-06–2026-08 | `tables/raw/purchase_lines_health_free/spec.yaml`; both CSOL leaves below, zero extra days. Needed for monthly facts, prior-year history, and weekly price warm-up. The clone cannot supply the early prior-year months. Existing SQL is 0–9. |
| `raw.purchase_lines_older_with_health@1` | `R.purchase_lines_older_with_health_v1`, clone, 2024-06–2025-08 | Same-name spec folder under `tables/raw/`; both CSOL leaves, zero extra days. For the fit, the older arm needs the 90-day floor of 2024-09-02 through its August 2025 boundary, or 2024-10-31 onward when only 31 days are needed. |
| `raw.store_order_lines_with_health@1`, `raw.online_order_lines_with_health@1` | `R.store_order_lines_with_health_v1`, `R.online_order_lines_with_health_v1`, clones, 2025-09–2026-11 | Corresponding same-name spec folders under `tables/raw/`; each reads its matching `raw.*_order_lines_full_universe@1`, zero extra days. Needed from 2025-09-01 through October in the WH view. |
| `raw.store_order_lines_full_universe@1`, `raw.online_order_lines_full_universe@1` | `R.store_order_lines_full_universe_v1`, `R.online_order_lines_full_universe_v1`, not listed at these names; the migrated view bases named `R.*_order_lines_universe_v0` are clones, 2025-09–2026-11 | Corresponding same-name spec folders under `tables/raw/`; matching CSOL plus `legacy.cce_u_universe_v0` at zero extra days. A test-only raw-to-raw build is not a normal pin. Do not swap in universe-v0 clones just because their dates match. |
| OL2 `raw.online_order_lines_with_health@2` | `R.online_order_lines_with_health_v2`, view over online with-health v1; `R.store_order_lines_with_health_v2` is likewise a view but not a declared family input | `tables/raw/online_order_lines_with_health_v2/spec.yaml`. Zero extra days on its v1 edge; the 90-day demand starts 2024-09-02, while the SQL clamps this input to 2025-09-01 onward. |
| FUL `raw.online_fulfilment_lines_with_health@1` | `R.online_fulfilment_lines_with_health_v1`, clone, 2025-09–2026-11 | `tables/raw/online_fulfilment_lines_with_health/spec.yaml` is copy-only. No bound older producer or raw leaf. SQL clamps to 2025-09 onward, short of 2023-12-02. Health-free order and fulfilment views point to 2025-09–2026-11 universe-v0 clones; neither replaces FUL. |
| `legacy.csol_v4_store`, `legacy.csol_v4_online` | `wmt-marketing-gcia-prod.cai_core_tables.csol_v4_store` and `csol_v4_online`, base tables from 2023-08-01 to 2026-12-13/14 respectively | External leaves in `settings/legacy_tables.yaml`, same fact dates as downstream raw edges. Physical dates alone do not prove an eligible historical identity or guarantee the old purchase scopes can be rebuilt. |
| `legacy.cce_u_universe_v0` | `S.cce_u_universe_v0`, base table, no dated partition evidence | Fixed identity leaf, known 2026-08-31. Needed at each recent-arm date; not known during fit. No Journey exception on this edge. |
| CAT `features.level_1.daily_customer_category_activity@2` | `L1.daily_customer_category_activity_v2`, not listed; v1 clone 2024-06-01–2026-11-30 | `tables/features/level_1/daily_customer_category_activity_v2/spec.yaml` → WH, no extra days. v1 does not substitute. |
| OD `features.level_1.daily_customer_order_days@4` | `L1.daily_customer_order_days_v4`, not listed; v3 clone 2024-12-01–2026-11-15 | `tables/features/level_1/daily_customer_order_days_v4/spec.yaml` → WH, no extra days. v3 has Oct 2025 but misses Nov 2024. |
| PRICE `features.level_1.item_price_state_weekly@1` | `L1.item_price_state_weekly_v1`, not listed | `tables/features/level_1/item_price_state_weekly/spec.yaml` → HF, 84 prior days plus six days after the Saturday. Only a closed week's state is usable. Saturday cadence needs approval; the old item-week copy (2025-08–2026-11) is not this reference. |
| ACT `features.level_1.daily_customer_activity_with_health@1` | `L1.daily_customer_activity_with_health_v1`, clone, 2025-03–2026-11 | `tables/features/level_1/daily_customer_activity_with_health/spec.yaml` → `legacy.cce_p5_daily_wh_v1` (`C.cce_p5_daily_wh_v1`, base table, same dates), no extra days. Current wrapper is 0–9, legacy scope was 0–9 and 20–64. Not an eligible 365-day fit history. |
| SEND `raw.campaign_send_history@4` | `R.campaign_send_history_v4`, not listed; v1/v2 clones 2024-12-01–2026-10-18; v3 has exactly 2026-05-31 and 2026-08-31 | `tables/raw/campaign_send_history_v4/spec.yaml` → ID MAP, WINDOWS, SLIM, DAILY, zero extra days. Daily fallback only for missing slim days inside the program window. Earliest physical slim partition is December 2024; November 2024 is not backed by either copy. Old send spine is a comparator, not a v4 input. |
| ENG `raw.crm_engagement_daily@1` | `R.crm_engagement_daily_v1`, clone, 2025-08-03–2026-10-31 | `tables/raw/crm_engagement_daily/spec.yaml` → ID MAP, WINDOWS, DAILY through 2026-05-15, SLIM starting 2026-05-16. Zero extra days. The physical August 2025 dates in the copy do not make new rebuild routing, or its later map, historically available. |
| ID MAP `legacy.cce_idmap_precut_c0831_v1` | `S.cce_idmap_precut_c0831_v1`, base table, no dated partitions | Fixed identity leaf, known 2026-08-31. Needed at the applicable send/engagement dates. Six family edges use the documented flag exception; it does not waive an upstream map check, change `known_from`, supply missing dates, or admit future facts. |
| WINDOWS `raw.crm_program_windows@1` | `R.crm_program_windows_v1`, clone, no dated partitions | Copy-only timeless lookup. Producer declaration under `tables/raw/`; no dated fill. Keep its window rules. |
| SLIM `raw.crm_activity_slim@1` | `R.crm_activity_slim_v1`, clone, 2024-12-01–2026-11-17 physically | Copy-only Hive export. The specs/documentation use the 2026-05-16 routing boundary for engagement. Metadata cannot prove any earlier partition's known date, scope, or full contents for send v4. |
| DAILY `raw.crm_activity_daily@1` | `R.crm_activity_daily_v1`, clone, 2025-12-01–2026-05-15 | `tables/raw/crm_activity_daily/spec.yaml` → `legacy.crm_activity` (`wmt-mnm-core-intel.cds_core.crm_activity`, base table, same dates) plus ID MAP. Zero extra days. No fit-month coverage. |
| PUSH `features.level_1.daily_customer_push_optin@1` | `L1.daily_customer_push_optin_v1`, clone, 2026-07-30–2026-08-31 | `tables/features/level_1/daily_customer_push_optin/spec.yaml` → `legacy.cce_push_optin_daily_c0831_v1` (`C.cce_push_optin_daily_c0831_v1`, base table, 2026-07-30–2026-08-31, known 2026-08-31), no extra days. No fit snapshots to rebuild from this leaf. |

The metadata files in the job folder are the detailed check record: `logical_inventory.tsv` has exact names/spec paths and declared edges including reviewed candidate inputs; `physical_inventory.tsv` has observed partition IDs; `view_lineage.tsv` and `followup_physical_inventory.tsv` trace the views. `wmt-ecomm-analytics.ecomm_traffic` returned 403 for both table and partition metadata, so the session candidate is unverified. `R.order_line_price_delivery_v2` is a clone with no dated partitions, not a view. Browsing v4 starts 2025-08-01 physically and ends 2026-08-31; the pinned ID map is not available for the fit. Category v1, order-days v3 or sends v1/v2 having October 2025 does not fill in a missing requested version.

## No-data rules

- **Push opt-in:** unknown for all fit months; do not infer opted out before 2026-07-30. Unsubscribe v1 starts 2025-12-01, outside fit, and is not a customer-level history.
- **Deals:** the documented native online deal window is June 2025–August 2026, but the named older native source was not verified in live metadata. Leave actuals unknown outside verified coverage, including after August 2026. Keep the weekly proxy, its covered days, and actuals separate; do not call the proxy a promotion or assume a store deal flag. `item_deal_share@1` is not listed and is not a v1 family dependency.
- **Other optional gaps:** mask unpublished SNAP/payday dates and unbound household, membership lifecycle, service, and store-tender fields. Sparse `customer_track_snapshot` dates (ten snapshots total, five in the fit months) do not establish non-membership on missing days. Keep incomplete prior-year, browsing, fulfilment and payment windows marked short or unknown. Do not use a later ID map silently, copied `campaign_response_history@2`, or held `crm_campaign_daily@1` as fallbacks.
- Use `coverage_status`, reason, covered days and source/proxy flags from [DESIGN.md](DESIGN.md). An observed additive zero is valid only when a covered sparse feed has no matching event. An absent source, denominator, or trustworthy join is not zero. Keep the full approved customer-month grid; use a dated measure-level allowlist for optional gaps. Missing required data fails the build.

## Estimates and build sequence

All sizes are decimal GB read, not billed GB. These dry runs validate read SQL only; none ran a data query or wrote a table. Exact source pins and guards still apply. Do not use the comparison estimates to budget 120–159.

| Piece and cadence | Evidence and multiplier | Budget decision |
|---|---|---|
| CAT and OD, one day each, `2025-10-31` | CAT **3.89 GB**; OD **2.20 GB**, using existing WH view and unchanged **0–9** SQL. For scale only: ×366 declared scan days gives **1,423.74** and **805.20 GB** if run as separate daily scans at those rates. These are not monthly/batch estimates. | True pool estimates blocked: both specs disabled, inputs and scope not approved. |
| PRICE, one Saturday, existing HF clone, 120–159 | **36.36**, **37.40**, **28.53 GB** for 2024-10-26, 2025-06-07 and 2025-10-25; ×53 at the sample mean is roughly **1,807 GB** if each week rescans its warm-up. A single read-only full batch for all 53 starts estimated **139.57 GB**. | Wrapper refused these estimates over the 5 GB ceiling; zero billed. Use the batched estimate as sizing evidence only. It does not prove input coverage. Prefer one bounded pass if later approved. |
| SEND, ENG, WH/HF history, recent/raw identity arms, ACT, FUL, OL2; daily facts or monthly raw cut as listed | **Unestimated for the fit pool.** SEND and ENG need the approved historical Segment R/engagement routes. WH/HF need admissible history and date/scope pins. ACT/FUL need the 365-day interval above; OL2/WH need the 90-day interval. No producer or eligible history is bound for several gaps. | Do not multiply by dates that cannot be built. Reprice actual missing partitions after pins and authorizations; copy-backed sources need proof before counting a rebuild as unnecessary. |
| Dated pool; optional design inputs without producers | One approved pool snapshot no later than 2024-12-01; no bound spec. Optional gaps follow the allowlist above, not fabricated day/week/month jobs. | **Unestimated**, not free. |
| All 11 families, 12 monthly partitions each | 132 family-month partitions; current SQL reads 0–9, ten are disabled, and several fit dependencies are absent. | **Unestimated**: after pins, dry run actual scoped month/batch sizes including lookbacks. |
| M1, B1 and M2 | 12 M1 months, one full B1 fit/publication, and 12 M2 projections for this sizing plan. B1 is a Python fixture path plus unregistered aggregate-fit SQL, not a live cost model. | **Unestimated**: dry run M1/M2 with valid source tables; separately estimate B1 aggregate read and backend/artifact costs. No early-send serving with a later fitted basis. |

Earlier [INPUT_STARTS.md](INPUT_STARTS.md) estimates of 7.57 and 159.61 GB are partial 0–9 source scans for August 2026 and 24 months respectively. They are neither this fit-window budget nor an extra line to add to it. Spec `expected_gb_per_day` fields are caps/hints, not dry runs. For each actual job, record named inputs, projected columns, partitions, lookback, and read bytes; sum separately billed reads once each and include validation. Use actual batch dry runs where possible. Independently size external bytes that dry runs cannot see rather than counting them as zero.

**Totals:** (a) fit inputs **unknown** (PRICE's 139.57 GB candidate batch is the measured partial estimate for a pool-scoped read); (b) all 11 families for 12 months **unknown**; (c) M1 + B1 + M2 **unknown**. None is a production spend approval.

- [ ] Bind the separate all-customer spine `features.level_1.customer_journey_all_customer_pool_membership@1` for the general vector. The monthly buyer roster is already specified for the fit; it does not replace this spine.
- [ ] Bind historical raw purchase/fulfilment, strictly closed Segment R/engagement, and valid identity sources. Then build or reuse the eligible raw arms and L1 daily inputs in dependency order; build the weekly price reference with warm-up only from proven pool inputs. Approve Saturday/monthly cadence and check installed sparse-source rules. Use append-only versions; no repairs in place. Get an approved scoped read-only estimate before any build.
- [ ] Build the 11 monthly families after a bounded comparison and a clean scoped smoke. Approve the full estimate separately before backfill. Do not move the cutoff or promote comparison rows to fit rows.
- [ ] Build M1 (`monthly_matrix/spec.yaml`, `L2.customer_journey_monthly_matrix_v1`, stage 20) from all 11 family months plus the fixed dated pool. Fail for absent required partitions, invalid or duplicate keys, late facts, or a late pool snapshot.
- [ ] Fit and publish B1 (`svd_basis/spec.yaml`, `L2.customer_journey_svd_basis_v1`, stage 30) once at 2025-11-01. Its 335-day lookback selects the 12 M1 cutoffs. Approve the real manifest, aggregate backend and immutable coefficient-only artifact sink; prove support and rank ≥64. Do not export customer rows.
- [ ] Build M2 (`monthly/spec.yaml`, `L2.customer_journey_monthly_v1`, stage 40) from M1 and the single B1 partition pinned to 2025-11-01. Verify the frozen hash, matching slots and retained masks; do not refit for projection.
