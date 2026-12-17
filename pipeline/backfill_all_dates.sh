#!/usr/bin/env bash
# Build every table for every date in the window.
#
#   ./pipeline/backfill_all_dates.sh check     # measure and dry-run everything, write nothing
#   ./pipeline/backfill_all_dates.sh build     # do it for real
#   ./pipeline/backfill_all_dates.sh build 6   # do it for real, 6 chunks at a time
#
# `check` costs nothing and writes nothing. Run it first, every time.
#
# `build` writes tables. It is resumable: run it again after a failure or a kill and it
# skips the chunks that finished. It never drops a table and never sets an expiry.
set -u -o pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT="$(dirname "$HERE")"
PY="${PY:-$HOME/vm_envs/unified_model/bin/python}"
COLS="${COLS:-/tmp/verify/columns_live.tsv}"
LOGS="$ROOT/runs/backfill"; mkdir -p "$LOGS"
STAMP="$(date -u +%Y%m%d_%H%M%S)"

what="${1:-}"
jobs="${2:-4}"

if [[ "$what" != "check" && "$what" != "build" ]]; then
  sed -n '2,11p' "${BASH_SOURCE[0]}" | sed 's/^# \{0,1\}//'
  exit 1
fi

if [[ ! -f "$COLS" ]]; then
  echo "No column list at $COLS, so I cannot tell which tables already exist."
  echo "Make it first (it costs nothing):"
  echo "  $PY $ROOT/tools/verify_pack.py --pack $ROOT --out /tmp/verify --only schema"
  exit 1
fi

case "$what" in
  check)
    log="$LOGS/check_$STAMP.log"
    echo "Checking the whole plan over all dates. Nothing is written. Log: $log"
    {
      echo "=== what one chunk of each step really costs"
      "$PY" "$HERE/backfill.py" --measure --from 2026-11-01 --to 2026-11-30 --columns-cache "$COLS"
      echo
      echo "=== the chunks that would run"
      "$PY" "$HERE/backfill.py" --plan --columns-cache "$COLS"
      echo
      echo "=== every step checked against BigQuery, writing nothing"
      "$PY" "$HERE/backfill.py" --dry --columns-cache "$COLS"
    } 2>&1 | tee "$log"
    echo
    echo "Read the log before building. A step marked WAITING is fine: the step that"
    echo "makes its input has not run yet. A step marked FAILED is not fine."
    ;;

  build)
    log="$LOGS/build_$STAMP.log"
    echo "Building for real, $jobs chunk(s) at a time. Log: $log"
    echo "Safe to stop and restart: finished chunks are skipped."
    echo
    "$PY" "$HERE/backfill.py" --run --jobs "$jobs" --columns-cache "$COLS" 2>&1 | tee "$log"
    code=${PIPESTATUS[0]}
    echo
    if [[ $code -ne 0 ]]; then
      echo "Something failed. The log is $log."
      echo "Run the same command again once it is fixed: only the failures are retried."
      echo
      echo "Steps that are still waiting for an input will go when the step that makes"
      echo "it has finished, so a second and third pass is normal, not a problem:"
      echo "  $0 build $jobs"
    else
      echo "Every chunk that could run, ran. If any step said WAITING, run it again now"
      echo "that its input exists:  $0 build $jobs"
    fi
    exit $code
    ;;

  *)
    sed -n '2,11p' "${BASH_SOURCE[0]}" | sed 's/^# \{0,1\}//'
    exit 1
    ;;
esac
