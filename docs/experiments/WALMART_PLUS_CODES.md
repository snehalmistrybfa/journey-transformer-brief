# What the Walmart+ membership code means

Column: `wmt-rev-cdi-prod.campaign_raw.customer_track_snapshot_v1.customer_walmart_plus_membership_code` (INT64).
Checked 2026-12-16. Buckets 0-9 only (about 1 in 100 customers). Counts rounded to 100; groups under 50 customers dropped.

> **The code is not a guess any more.** We found the rule that makes it. It is the Walmart+ persona label from our own
> persona-labeling code, stored as a number: 1 = paid annual plan, 2 = paid monthly or other plan, 3 = free trial,
> 4 = lapsed (had a trial or paid days before, but not now), 5 = never a member in the data, NULL = customer not scored.
> The data checks below all agree with that rule.

---

## 1. Final code table

| Code | Meaning | Confidence | Main evidence |
|---|---|---|---|
| **1** | Paid member on an **annual** plan at the snapshot | High | Rule `paid_end=1 AND plan_annual_end=1`. On 2026-07-31, about 93,000 of 94,300 code-1 customers have paid=1 and annual=1 in the CDS source. 64% of plan ids are BASE365; most others are 365-day plans (free Joint Plus 365, Assist 365, AARP, Student 365). |
| **2** | Paid member, **monthly or other non-annual** plan | High | Rule `paid_end=1 AND plan_annual_end!=1`. On 2026-07-31, all about 87,800 matched code-2 customers have paid=1 and annual=0; about 75,000 have the monthly flag, about 11,700 have neither flag ("other"). Plan ids: BASE30 57%, ASSOCIATE (staff) 12%, ASSISTANT30 (Assist, the half-price plan for people on government aid) 12%. |
| **3** | On a **free trial**, not paid | High | Rule `paid_end!=1 AND trial_end=1`. Source: about 5,400 of 6,900 have trial=1. Never stays 3 two snapshots running (0.0%). |
| **4** | **Lapsed**: not paid and not in trial now, but had paid days or trial days in the year, or a paid/trial flag before | High for the rule; see warning | Source on 2026-07-31: all 333,000 inactive now. **About 177,400 (53%) only ever had a trial, never paid.** The rest had paid days. 77% have a recorded W+ cancel (ever). |
| **5** | **Never a member** in the 52-week data | High | Rule: everything else that passes the data check. 1,669,700 have all flags 0. **But about 376,600 (18%) had no row at all in the CDS T52 source** and still got 5. So 5 = "no sign of membership", not proven never. |
| **NULL** | **Not scored** on that snapshot (no persona code), not a membership state | High | About 218,600 of 225,000 have no W+ history in the source. They have almost no online orders (500 of 167,500 before 2026-05-01). Most become 5 later (25% per step) or stay NULL. |
| 0 | Would be "unknown" in the rule's integer scheme | n/a | Not seen in the table. NULL takes its place. |

**Warning for code 4:** it is "former trial user or former paid member", not just "former paid member".
For a "former paid member" flag, add a cancel or paid-history check (see section 5).

---

## 2. Where the meaning comes from (the rule, in code)

```
CDS T52 snapshot  -->  persona rule wplus_membership  -->  integer code  -->  customer_track_snapshot_v1
(membership_wplus_*)    (rules_final_4)                   (k-th persona)     (old name c_wplus_membership)
```

- Source table: `wmt-mnm-core-intel.cds_core.t52_snapshots_cust_uniq_id`, columns `membership_wplus_paid_end_ind`,
  `membership_wplus_plan_tenure_annual_end_ind`, `membership_wplus_trial_end_ind`, `membership_wplus_paid_prior_ind`,
  `membership_wplus_trial_prior_ind`, `membership_wplus_paid_days_cnt`, `membership_wplus_trial_days_cnt`.
  - Read in `/home/s0m0ohl/smart_seg_latest/persona-labeling/sql/20_features/12_t52_all.sql:174-180`.
- Rule (first match wins): `/home/s0m0ohl/smart_seg_latest/persona-labeling/sql/30_rules/rules_final_4/wplus_membership.sql:58-66`

  ```
  not covered            -> unknown
  paid_end=1, annual=1   -> paid_annual   (1)
  paid_end=1, annual!=1  -> paid_monthly  (2)
  trial_end=1            -> trial         (3)
  any paid/trial signal  -> lapsed_member (4)
  else                   -> never_member  (5)
  ```
- Integer codes: "0 = unknown, k = k-th persona of taxonomy/PERSONAS_<set>.json"
  (`/home/s0m0ohl/smart_seg_latest/persona-labeling/sql/80_journeys/10_t52_states.sql:4-5`).
  Persona order in `/home/s0m0ohl/smart_seg_latest/persona-labeling/taxonomy/PERSONAS_rules_final_4.json`:
  paid_annual, paid_monthly, trial, lapsed_member, never_member.
- Copied into the track table by `/home/s0m0ohl/smart_seg_latest/persona-labeling/sql/90_campaign/19r_track_snap_insert.sql`
  (now value, or the earlier snapshot's value when the customer had no active week now; see `persona_snap`).
  That fallback explains why about 1,100 code-1 and 2,100 code-2 customers look inactive in the source on the same date.

---

## 3. Data checks

### 3a. Code vs the CDS source flags, 2026-07-31 (job 2389b662, 63.0 GB)

| Code | Customers | Paid now | Annual flag | Monthly flag | Trial now | Inactive now |
|---|---|---|---|---|---|---|
| 1 | about 94,300 | about 93,200 | about 93,200 | 2,900 (also annual) | 300 | about 1,100 |
| 2 | about 88,900 | about 87,000 | 0 | about 75,100 | 300 | about 2,100 |
| 3 | about 6,900 | 0 | 2,400 | 3,000 | about 5,400 | 1,400 |
| 4 | about 333,000 | 0 | 0 | 0 | 0 | all |
| 5 | about 2,048,600 | about 200 | 0 | 200 | 0 | about 1,671,500 + 376,600 with no source row |
| NULL | about 225,000 | about 600 | | | 200 | about 223,700 |

Code 3 also carries the plan the trial will roll into (annual or monthly flag). That fits: a trial is attached to a plan.

### 3b. Plan ids from the CDS unified profile (segx facet piece dated 2026-05-01, job cba62bf8, 10.2 GB)

| Code | Top plan ids (share of customers) |
|---|---|
| 1 | BASE365 65%, FREEJOINTPLUS365 11%, several plans 9%, ASSISTANT365 6%, JOINTPLUS365 3%, AARPPlan 1%, BASE30 0.7%, STUDENT365 0.7% |
| 2 | BASE30 57%, ASSOCIATE 12%, ASSISTANT30 12%, several plans 8%, FREEJOINTPLUS365 3%, BASE365 3%, STUDENT30 0.7% |
| 3 | BASE365 33%, BASE30 33%, TRIAL30FORDOLLAR 9%, TRIAL30 9% |
| 4 | BASE30 37%, TRIAL30 21%, BASE365 17%, no plan id 11%, ASSOCIATE 4%, FREEMEMBERSHIP 1.5% |
| 5 | no plan id 97% |

- This answers **how 1 differs from 2**: 1 = 365-day plans, 2 = 30-day plans plus the staff (ASSOCIATE) plan.
- Assist (government-aid discount) and Student exist in **both** codes: Assist 365 sits in 1, Assist 30 in 2.
- Caveat: this profile is "as of when built" (today-only source), not truly as of 2026-05-01. Some start dates fall after the snapshot (3% of code 1, 8% of code 2).

### 3c. W+ status printed on online orders (fulfilment lines, job c276d507 and 314970a2)

Code at 2026-05-01; orders in the 90 days after (2026-05-02 to 2026-07-30).

| Code | Customers | With any online order | With a PAID order | With a TRIAL order | Orders marked PAID | Orders marked TRIAL | Orders with no W+ status |
|---|---|---|---|---|---|---|---|
| 1 | 86,600 | 74,100 | 73,000 | 600 | 95.9% | 0.2% | 3.9% |
| 2 | 86,800 | 64,100 | 61,400 | 500 | 95.4% | 0.2% | 4.4% |
| 3 | 6,200 | 3,100 | 2,200 | 1,800 | 69.7% | 18.1% | 12.2% |
| 4 | 322,500 | 78,100 | 10,900 | 1,400 | 18.8% | 1.3% | 79.9% |
| 5 | 2,052,000 | 259,200 | 7,200 | 9,200 | 5.7% | 3.3% | 91.0% |
| NULL | 167,500 | 6,200 | 200 | 300 | 5.4% | 9.0% | 85.6% |

- In the 90 days **before** 2026-05-01, code 3 had 3,600 customers with TRIAL orders and only 100 with PAID orders. After, 2,200 had PAID orders: trials turning paid.
- EBT orders (paid with food-stamp cards): code 2 2.2% of orders, code 1 0.8%, code 5 0.6%. Fits Assist 30 sitting in code 2.

### 3d. Delivery fees and fulfilment (order_line_price_delivery_v2, job 57f6b852, 8.2 GB)

| Code | Scheduled delivery share | Scheduled pickup share | Express (fulfilment lines) | Scheduled deliveries with a slot fee | ...under $35 | ...$35 and up |
|---|---|---|---|---|---|---|
| 1 | 64% | 9% | 19% | **0.9%** | 0.3% | 1.2% |
| 2 | 70% | 8% | 27% | **0.7%** | 0.4% | 0.9% |
| 3 | 67% | 7% | 20% | **0.8%** | 0% | 1.0% |
| 4 | 15% | 43% | 9% | **59%** | 67% | 71% |
| 5 | 10% | 38% | 5% | **70%** | 74% | 87% |

- Members (1, 2, 3) almost never pay a delivery slot fee. Non-members (4, 5) pay it on most scheduled deliveries.
- Monthly payers (2) use express delivery more than annual payers (27% vs 19% of orders).

### 3e. W+ cancel history (cce_f_cds_ext_v2, cut 2026-05-31, job 8a251b2d, 6.5 GB)

| Code | Customers | Ever cancelled W+ | Cancelled in last 365 days | Cancelled in last 90 days |
|---|---|---|---|---|
| 1 | 84,900 | 36% | 15% | 3% |
| 2 | 82,800 | 44% | 25% | 11% |
| 3 | 4,800 | 33% | 27% | 23% |
| 4 | 201,000 | **77%** | 35% | 6% |
| 5 | 1,485,000 | 0.5% | 0.2% | 0.0% |

Cancel in this source includes turning off auto-renew, so current payers can have one.

### 3f. Walmart+ messages sent, by LLM message subtype (send history + message_types_v2, job 4d9971a9, 19.4 GB)

Code at 2026-05-01; sends 2026-05-02 to 2026-07-30. Share of customers in each code who got at least one.

| Code | Benefit use | Renew or upgrade | Win-back | Sign-up or trial |
|---|---|---|---|---|
| 1 | 68.6% | 1.5% | 0.5% | 0.3% |
| 2 | 64.9% | 6.0% | 2.8% | 2.3% |
| 3 | 48.4% | 6.5% | 3.2% | 3.2% |
| 4 | 2.9% | 0.9% | 0.7% | 0.5% |
| 5 | 0.5% | 0.0% | 0.0% | 0.2% |

- Paid codes get "use your benefits" mail. Monthly payers get 4 times more renew/upgrade mail than annual payers (upgrade to annual).
- Acquisition mail reaches few customers in any code; it is not a sharp test.

---

## 4. Transitions between snapshots (job df5622b5, 59.8 GB)

Each table: row = code at the first date; cells = % of those customers with each code at the next date.
"absent" = no row on that snapshot. Snapshots are about 91 days apart.


#### 2024-05-03 -> 2024-08-02 (rows: code at first date, share of row going to each code at next date, in %)

| from \ to | 1 | 2 | 3 | 4 | 5 | null | absent | customers |
|---|---|---|---|---|---|---|---|---|
| 1 | 94.7 | 0.7 | 0.0 | 4.6 | 0.0 | 0.0 | 0.0 | 45,700 |
| 2 | 3.2 | 83.0 | 0.2 | 13.6 | 0.0 | 0.0 | 0.0 | 60,100 |
| 3 | 7.3 | 11.0 | 0.0 | 81.7 | 0.0 | 0.0 | 0.0 | 10,900 |
| 4 | 0.9 | 1.8 | 0.4 | 96.9 | 0.0 | 0.0 | 0.0 | 195,400 |
| 5 | 0.2 | 0.2 | 0.2 | 0.4 | 93.5 | 0.0 | 5.6 | 1,902,400 |
| absent | 0.1 | 0.6 | 2.1 | 4.1 | 93.1 | 0.0 | 0.0 | 120,500 |

#### 2024-08-02 -> 2024-11-01 (rows: code at first date, share of row going to each code at next date, in %)

| from \ to | 1 | 2 | 3 | 4 | 5 | null | absent | customers |
|---|---|---|---|---|---|---|---|---|
| 1 | 96.3 | 0.6 | 0.0 | 3.2 | 0.0 | 0.0 | 0.0 | 50,700 |
| 2 | 2.5 | 83.7 | 0.2 | 13.7 | 0.0 | 0.0 | 0.0 | 60,000 |
| 3 | 7.5 | 17.9 | 0.0 | 74.6 | 0.0 | 0.0 | 0.0 | 6,700 |
| 4 | 0.5 | 2.1 | 0.4 | 97.0 | 0.0 | 0.0 | 0.0 | 220,800 |
| 5 | 0.1 | 0.3 | 0.2 | 0.4 | 93.4 | 0.0 | 5.6 | 1,891,100 |
| absent | 0.2 | 0.7 | 2.1 | 4.5 | 92.4 | 0.0 | 0.0 | 121,600 |

#### 2024-11-01 -> 2025-01-31 (rows: code at first date, share of row going to each code at next date, in %)

| from \ to | 1 | 2 | 3 | 4 | 5 | null | absent | customers |
|---|---|---|---|---|---|---|---|---|
| 1 | 92.8 | 0.9 | 0.0 | 6.3 | 0.0 | 0.0 | 0.0 | 54,000 |
| 2 | 4.6 | 82.9 | 0.2 | 12.3 | 0.0 | 0.0 | 0.0 | 62,500 |
| 3 | 11.1 | 18.1 | 0.0 | 70.8 | 0.0 | 0.0 | 0.0 | 7,200 |
| 4 | 1.3 | 2.3 | 0.3 | 96.1 | 0.0 | 0.0 | 0.0 | 241,900 |
| 5 | 0.3 | 0.3 | 0.2 | 0.4 | 92.3 | 0.0 | 6.5 | 1,878,700 |
| absent | 0.1 | 0.6 | 1.2 | 3.0 | 95.0 | 0.0 | 0.0 | 141,100 |

#### 2025-01-31 -> 2025-05-02 (rows: code at first date, share of row going to each code at next date, in %)

| from \ to | 1 | 2 | 3 | 4 | 5 | null | absent | customers |
|---|---|---|---|---|---|---|---|---|
| 1 | 97.1 | 0.5 | 0.0 | 2.2 | 0.0 | 0.2 | 0.0 | 62,800 |
| 2 | 2.2 | 84.1 | 0.2 | 12.2 | 0.3 | 1.1 | 0.0 | 64,700 |
| 3 | 11.9 | 25.4 | 0.0 | 52.2 | 1.5 | 9.0 | 0.0 | 6,700 |
| 4 | 1.0 | 2.8 | 2.6 | 91.1 | 0.5 | 2.1 | 0.0 | 259,800 |
| 5 | 0.1 | 0.2 | 0.2 | 0.2 | 93.6 | 5.6 | 0.0 | 1,868,800 |
| absent | 0.0 | 0.1 | 0.3 | 0.5 | 87.8 | 11.4 | 0.0 | 407,400 |

#### 2025-05-02 -> 2025-08-01 (rows: code at first date, share of row going to each code at next date, in %)

| from \ to | 1 | 2 | 3 | 4 | 5 | null | absent | customers |
|---|---|---|---|---|---|---|---|---|
| 1 | 95.5 | 0.6 | 0.0 | 3.9 | 0.0 | 0.0 | 0.0 | 67,400 |
| 2 | 2.0 | 84.3 | 0.1 | 13.6 | 0.0 | 0.0 | 0.0 | 68,600 |
| 3 | 6.0 | 13.7 | 0.0 | 80.3 | 0.0 | 0.0 | 0.0 | 11,700 |
| 4 | 0.8 | 2.7 | 0.9 | 95.6 | 0.0 | 0.0 | 0.0 | 255,700 |
| 5 | 0.1 | 0.2 | 0.2 | 0.2 | 95.3 | 0.2 | 3.7 | 2,108,000 |
| null | 0.0 | 0.3 | 0.4 | 1.2 | 22.0 | 76.0 | 0.0 | 158,400 |
| absent | 0.1 | 0.4 | 1.0 | 2.1 | 50.6 | 45.8 | 0.0 | 102,500 |

#### 2025-08-01 -> 2025-10-31 (rows: code at first date, share of row going to each code at next date, in %)

| from \ to | 1 | 2 | 3 | 4 | 5 | null | absent | customers |
|---|---|---|---|---|---|---|---|---|
| 1 | 96.7 | 0.7 | 0.0 | 2.6 | 0.0 | 0.0 | 0.0 | 71,800 |
| 2 | 1.2 | 84.3 | 0.1 | 14.3 | 0.0 | 0.0 | 0.0 | 72,700 |
| 3 | 8.1 | 20.3 | 0.0 | 71.6 | 0.0 | 0.0 | 0.0 | 7,400 |
| 4 | 0.5 | 3.4 | 0.9 | 95.1 | 0.1 | 0.0 | 0.0 | 274,900 |
| 5 | 0.1 | 0.5 | 0.2 | 0.2 | 95.0 | 0.2 | 3.8 | 2,096,100 |
| null | 0.0 | 0.3 | 0.4 | 1.8 | 21.8 | 75.8 | 0.0 | 171,300 |
| absent | 0.1 | 0.4 | 0.8 | 1.8 | 54.4 | 42.5 | 0.0 | 92,800 |

#### 2025-10-31 -> 2026-01-30 (rows: code at first date, share of row going to each code at next date, in %)

| from \ to | 1 | 2 | 3 | 4 | 5 | null | absent | customers |
|---|---|---|---|---|---|---|---|---|
| 1 | 93.7 | 1.1 | 0.0 | 5.3 | 0.0 | 0.0 | 0.0 | 74,100 |
| 2 | 3.3 | 77.1 | 0.1 | 19.2 | 0.2 | 0.0 | 0.0 | 84,700 |
| 3 | 13.9 | 20.3 | 0.0 | 65.8 | 0.0 | 0.0 | 0.0 | 7,900 |
| 4 | 1.2 | 3.1 | 0.6 | 95.1 | 0.1 | 0.0 | 0.0 | 288,900 |
| 5 | 0.3 | 0.3 | 0.2 | 0.3 | 94.3 | 0.3 | 4.4 | 2,078,700 |
| null | 0.1 | 0.3 | 0.4 | 1.0 | 27.1 | 71.2 | 0.0 | 174,100 |
| absent | 0.1 | 0.5 | 0.8 | 1.6 | 54.2 | 42.8 | 0.0 | 86,900 |

#### 2026-01-30 -> 2026-05-01 (rows: code at first date, share of row going to each code at next date, in %)

| from \ to | 1 | 2 | 3 | 4 | 5 | null | absent | customers |
|---|---|---|---|---|---|---|---|---|
| 1 | 97.0 | 0.6 | 0.0 | 2.4 | 0.0 | 0.0 | 0.0 | 82,500 |
| 2 | 1.4 | 85.5 | 0.1 | 12.9 | 0.0 | 0.0 | 0.0 | 82,800 |
| 3 | 15.2 | 25.3 | 0.0 | 59.5 | 0.0 | 0.0 | 0.0 | 7,900 |
| 4 | 0.5 | 2.7 | 0.5 | 96.2 | 0.1 | 0.0 | 0.0 | 309,200 |
| 5 | 0.1 | 0.2 | 0.2 | 0.2 | 95.6 | 0.2 | 3.5 | 2,054,100 |
| null | 0.1 | 0.3 | 0.4 | 0.8 | 28.1 | 70.4 | 0.0 | 167,500 |
| absent | 0.1 | 0.2 | 0.6 | 1.6 | 47.0 | 50.5 | 0.0 | 88,700 |

#### 2026-05-01 -> 2026-07-31 (rows: code at first date, share of row going to each code at next date, in %)

| from \ to | 1 | 2 | 3 | 4 | 5 | null | absent | customers |
|---|---|---|---|---|---|---|---|---|
| 1 | 96.3 | 0.7 | 0.0 | 3.0 | 0.0 | 0.0 | 0.0 | 86,500 |
| 2 | 2.5 | 84.8 | 0.1 | 12.5 | 0.0 | 0.0 | 0.0 | 86,900 |
| 3 | 22.6 | 21.0 | 0.0 | 56.5 | 0.0 | 0.0 | 0.0 | 6,200 |
| 4 | 0.9 | 2.6 | 0.5 | 95.9 | 0.1 | 0.0 | 0.0 | 322,700 |
| 5 | 0.2 | 0.2 | 0.2 | 0.2 | 95.6 | 0.3 | 3.3 | 2,052,000 |
| null | 0.1 | 0.2 | 0.4 | 0.8 | 28.6 | 70.0 | 0.0 | 167,500 |
| absent | 0.1 | 0.2 | 0.4 | 0.8 | 27.2 | 71.4 | 0.0 | 143,500 |

#### All 9 pairs pooled

| from \ to | 1 | 2 | 3 | 4 | 5 | null | absent | customer-pairs |
|---|---|---|---|---|---|---|---|---|
| 1 | 95.7 | 0.7 | 0.0 | 3.6 | 0.0 | 0.0 | 0.0 | 595,500 |
| 2 | 2.5 | 83.2 | 0.1 | 13.9 | 0.1 | 0.1 | 0.0 | 643,000 |
| 3 | 10.9 | 18.5 | 0.0 | 69.7 | 0.1 | 0.8 | 0.0 | 72,600 |
| 4 | 0.8 | 2.7 | 0.8 | 95.4 | 0.1 | 0.2 | 0.0 | 2,369,300 |
| 5 | 0.2 | 0.3 | 0.2 | 0.3 | 94.3 | 0.7 | 4.0 | 17,929,900 |
| null | 0.0 | 0.3 | 0.4 | 1.1 | 25.5 | 72.7 | 0.0 | 838,800 |
| absent | 0.1 | 0.4 | 0.9 | 1.9 | 72.5 | 24.3 | 0.0 | 1,305,000 |


### What the transitions say

| Question | Answer |
|---|---|
| Does trial (3) move on fast? | Yes. 0% stay in 3 for two snapshots. About 70% go to 4, 29% go to paid (11% annual, 19% monthly). |
| Does never (5) jump to former (4) without paid? | Rarely: 0.3% per step. These are most likely short trials or months that started and ended between two snapshots. |
| Does paid go to former, not never? | Yes. 1 -> 5 and 2 -> 5 are 0.0-0.3%. Paid customers leave to 4. |
| Annual vs monthly leaving | Annual (1) leaves to 4 at 3.6% per step; monthly (2) at 13.9% per step. Fits annual vs monthly billing. |
| Plan switch | 2 -> 1 (monthly to annual) 2.5% per step; 1 -> 2 0.7% per step. |
| Does 4 come back? | 3.5% per step rejoin paid (0.8% to 1, 2.7% to 2), 0.8% start a new trial. 4 almost never goes to 5 (0.1%), so "lapsed" is close to permanent. |

### Tenure from the transitions (item 6)

Average time a customer keeps a code, from "share that stays" per 91-day step (1 / (1 - stay share)):

| Code | Stays per step | Average stay |
|---|---|---|
| 1 annual | 95.7% | about 23 steps, about 5.8 years (upper bound; the data covers 2 years) |
| 2 monthly | 83.2% | about 6 steps, about 1.5 years |
| 3 trial | 0% | under 1 step (trials are 30 days) |
| 4 lapsed | 95.4% | close to permanent |

The unified profile start dates agree: 51% of code 1 and 40% of code 2 started 1 year or more before 2026-05-01.

---

## 5. Recommended event proxies

| Event | Snapshot rule | Best date to use |
|---|---|---|
| **Trial start** | code becomes 3 at snapshot t, from anything other than 3 | First online order with `walmart_plus_status = 'TRIAL'` in (t_prev, t]. If none, the window (t_prev, t]. Short trials that end between snapshots are missed; the 5 -> 4 move (0.3% per step) partly catches them. |
| **Paid sign-up** | code moves from {3, 4, 5, NULL, absent} to {1, 2} | First order with `walmart_plus_status = 'PAID'` in (t_prev, t]. Mark "from trial" (3 -> paid) vs "direct" (5 -> paid) vs "rejoin" (4 -> paid). |
| **Leave** | code moves from {1, 2, 3} to 4 | `wplus_cancel_source_last_dt` from `persona_labeling_campaign.cce_f_cds_ext_v2` when it falls in (t_prev, t]; else the last PAID or TRIAL order date in the window. For "left after paying" require the from-code to be 1 or 2. |
| **Rejoin** | code moves 4 -> {1, 2} (or 4 -> 3 for a new trial) | Same as paid sign-up. For "former paid" (not just former trial), also require paid days > 0 in the CDS source or an earlier 1/2 in the track table. |
| **Plan switch** | 1 <-> 2 | Window (t_prev, t] only; no better date found. |

Notes:
- Snapshot dates are irregular (median 91 days). Every event has a window of up to about 3 months unless an order or cancel date narrows it.
- For a monthly event series, the CDS T52 table itself (`membership_wplus_*` at other `snapshot_end_dt` values) may give finer dates; we did not check which dates it has.

---

## 6. Other membership sources found

| Source | What it has | Use |
|---|---|---|
| `wmt-mnm-core-intel.cds_core.t52_snapshots_cust_uniq_id` | paid / trial / annual / monthly flags, paid and trial days, prior flags, status strings | The true source of the code. Best for new snapshots. |
| `persona_labeling_campaign.segx_facet_piece_<date>_unified_03` | `walmart_plus_tenure`, `walmart_plus_plan_id` (BASE365, BASE30, ASSISTANT30/365, STUDENT, ASSOCIATE, JOINTPLUS, AARP, TRIAL30...), `walmart_plus_member_start_date` | Plan detail. As of build time, not as of the date in the name. |
| `wmt-customer-profile-prod.WW_CUSTOMER_FACET_DL_RPT_HIGHSECURE.CUST_MBRSHP_UNIFIED_ATTR_SUMM` | `wplus_mbrshp_status_nm` and more (named in facet bindings) | Not read here; the facet pieces above are copies of its fields. |
| `persona_labeling_campaign.cce_f_cds_ext_v1/v2` | W+ cancel counts, last cancel date | Leave dates. |
| `campaign_raw.online_fulfilment_lines_with_health_v1` (and `_health_free_v1`, `_universe_v0`) | `walmart_plus_status` per order (PAID / TRIAL / empty), EBT order type | Order-level dates for sign-up and trial. |
| `campaign_raw.order_line_price_delivery_v1/v2` | slot fee, express fee, has fee flag | Membership check (members pay no slot fee). |
| `campaign_features_level_1.message_types_v2`, `campaign_text_labels_v2/v3` | `walmart_plus_subtype` (benefit_use, renew_upgrade, winback, signup_trial) | Campaign side. |
| `campaign_features_level_1.customer_day_rows_*`, `cce_labels_*` | `walmart_plus_is_eligible`, `lbl_wplus_paid_signup_30d/90d` | Existing sign-up labels; worth checking against the proxies above. |
| `cdi_analytics_dk.*`, `cdi_analytics_rj.*`, `cdi_test.*`, `cdi_dqg_biglake.*` | one-off analyst tables (trial flags, plan tenure, assist/student flags, event logs) | Not used; dated one-off copies. |

---

## 7. What is still uncertain

- Code 4 mixes former trial users (about half) and former payers. The code alone cannot split them.
- Code 5 includes about 18% of customers who had no row in the CDS source. For them "never" means "no data".
- About 1-2% of codes 1 and 2 look inactive in the source on the same date. This comes from the fallback to the earlier snapshot's persona code for customers with no active week now.
- The plan-id check uses a profile built "as of today", not truly as of 2026-05-01.
- We did not read `CUST_MBRSHP_UNIFIED_ATTR_SUMM` directly (not needed after finding the rule).

---

## Files and jobs

- SQL: `sql/` (01-03 schema searches, 10 transitions, 11 source flags, 12-14 orders and fees, 15 plan ids, 16 cancels, 17 campaigns)
- Aggregate outputs: `data/*.out` (rounded counts, groups of 50+ only), `data/transitions_tables.md`
- Billed in total: about 185 GB (59.8 + 63.0 + 19.4 + 10.4 + 10.2 + 8.2 + 7.8 + 6.5, plus under 0.1 GB of schema reads). Step `wpcodes`, worker `wpc01`.
