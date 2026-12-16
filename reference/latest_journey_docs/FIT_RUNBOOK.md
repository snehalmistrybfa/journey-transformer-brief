# Purchase-only Journey fit

This builds tagged test inputs and one B1 aggregate. It does not publish the 32-axis purchase basis, upload an artifact, or enable M2 or the general all-customer matrix.

## Command

Run from the repository root. This is the offline plan command, including the proposed run budget in decimal GB:

```sh
python -m pipeline backfill features.level_2.customer_journey_fit_statistics@1 \
  --dates 2025-11-01 --test --run-tag journeyfit --with-inputs \
  --budget-gb 20000 --plan
```

The plan reports the supplied cap as `budget_bytes` (20,000,000,000,000 bytes in this example).
An offline plan may omit the cap. An approved live backfill must pass `--budget-gb`; use the
same command without `--plan`. The fit rejects `--inputs migrated`. Do not run it as part of the offline check. The 20,000 GB cap is a proposed ceiling, not permission to spend or a measured cost. Confirm approval and dry-run the stages through the guarded route first. Stop on a refusal, missing table, scan above the approved limit, or scope mismatch. Do not switch to a different pool, a migrated copy, or a different tag to get around a refusal. Never read buckets 10–19 or 160–179. Keep customer rows in BigQuery.

## Run order and checks

1. **Health-free raw lines.** Expect 24 chunks covering November 1, 2023 through October 31, 2025. Check for gaps and confirm buckets 120–159. Verify that the old lines exist. Neither current-state CSOL source exposes a documented load timestamp, so late-loaded or revised older visits cannot be excluded. A previous dry run found that the tagged raw test table did not exist.
2. **Roster, daily category, and Saturday price state.** Check that the buyer roster has one row per buyer and cutoff, with a purchase in the preceding 365 days and none needed from the cutoff day. Check that both helper tables read the same tagged health-free lines. Only use price weeks that ended before the family cutoff. Expect 53 single-Saturday fills, capped at 42 GB per Saturday based on the prior 28.53–37.40 GB spot dry runs. These were not dry runs of the exact new stage.
3. **Six purchase families.** Check purchase history, category affinity, deals, calendar season, last year, and journey behavior at all 12 month-starts from December 1, 2024 to November 1, 2025. Check for duplicate keys, missing partitions, and late inputs. Check last-year coverage back into November 2023. No with-health or full-universe input belongs in this run.
4. **M1 matrix.** Check that each monthly partition has exactly the keys from that month's buyer roster and all six family partitions. Missing evidence must stay masked; an observed zero must stay observed. Check the order of `svd_input_values` against `settings/journey_fit_inputs.yaml`. The aggregate does not read the plain or display arrays.
5. **B1 fit statistics.** Expect one row dated November 1, 2025. Check `month_count = 12`, `min_contributors >= 50`, and a non-null `input_hash`. The returned name array must match the pinned order. Check for 44 sums, 44 observed counts and 1,936 ordered cross-products. The build fails without publishing the partition if the support gate rejects the fit. A released aggregate alone does not prove numerical rank 32 or approve publication.

Before narrowing the manifest, the scan estimates were 134.61 GB for M1 and 256.43 GB for one logical B1 read, about 17,150 GB end to end. These are not dry-run results. BigQuery can scan a repeated input more than once, and the cap also covers other jobs and retries.
