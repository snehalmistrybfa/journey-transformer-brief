#!/usr/bin/env bash
# Watch a running backfill and write a short status. Reports only.
#
#   ./pipeline/monitor.sh            # one status now
#   ./pipeline/monitor.sh --watch    # every 10 minutes until the build finishes
#
# It starts nothing, changes nothing and touches no table. It reads the state file and
# the newest build log and writes a few lines to runs/backfill/STATUS.md. A monitor that
# can change the thing it is monitoring is not a monitor.
#
# The summary is written by Haiku, the cheapest model, because the job is to turn counts
# into two plain sentences. If Haiku is not reachable the counts are still written: the
# numbers are the status, the summary is a convenience.
set -u -o pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT="$(dirname "$HERE")"
STATE="$HERE/backfill_state.tsv"
OUT="$ROOT/runs/backfill/STATUS.md"
W="${W:-$HOME/smart_seg_latest/session_guard/workers}"
mkdir -p "$(dirname "$OUT")"

status_once() {
  local now; now="$(date -u +%Y-%m-%dT%H:%M:%SZ)"
  local running="no"; pgrep -f "backfill.py --run" >/dev/null && running="yes"

  {
    echo "# Backfill status"
    echo
    echo "Written $now. Build running: $running."
    echo

    if [[ ! -f "$STATE" ]]; then
      echo "No state file yet, so no chunk has finished. Nothing has been built."
      return
    fi

    echo "## Chunks by step"
    echo
    echo '| Step | done | failed | GB so far |'
    echo '|---|---|---|---|'
    awk -F'\t' '$4=="ok"   {ok[$2]++; gb[$2]+=$5}
                $4=="FAILED"{bad[$2]++}
                {seen[$2]=1}
                END {for (s in seen) printf "| %s | %d | %d | %.1f |\n", s, ok[s], bad[s], gb[s]}' \
      "$STATE" | sort
    echo

    local nok nbad tgb
    nok=$(awk -F'\t' '$4=="ok"' "$STATE" | wc -l)
    nbad=$(awk -F'\t' '$4=="FAILED"' "$STATE" | wc -l)
    tgb=$(awk -F'\t' '$4=="ok" {s+=$5} END {printf "%.1f", s}' "$STATE")
    echo "**$nok chunks done, $nbad failed, ${tgb} GB billed so far.**"
    echo

    if [[ "$nbad" -gt 0 ]]; then
      echo "## What failed"
      echo
      awk -F'\t' '$4=="FAILED" {print "- " $2 " " $3}' "$STATE" | sort -u | head -20
      echo
      echo "Re-run the same build command: finished chunks are skipped, so only these retry."
    fi
  } > "$OUT"

  # Two plain sentences from the cheapest model. Never blocks the status.
  if [[ -x "$W/gh_ask.py" || -f "$W/gh_ask.py" ]]; then
    local task="/tmp/monitor_task_$$.md"
    {
      echo "Below is a build status file. Write at most 3 short lines in plain everyday"
      echo "English saying how it is going and whether anyone needs to do anything."
      echo "No jargon. Do not invent numbers that are not there."
      echo
      cat "$OUT"
    } > "$task"
    if python3 "$W/gh_ask.py" claude-haiku-5.5 "$task" "/tmp/monitor_out_$$.md" \
         --max-tokens 400 >/dev/null 2>&1; then
      { echo; echo "## In short"; echo; cat "/tmp/monitor_out_$$.md"; } >> "$OUT"
    fi
    rm -f "$task" "/tmp/monitor_out_$$.md"
  fi

  echo "$OUT"
  tail -n 6 "$OUT"
}

if [[ "${1:-}" == "--watch" ]]; then
  while true; do
    status_once
    pgrep -f "backfill.py --run" >/dev/null || { echo "Build is not running. Stopping."; break; }
    sleep 600
  done
else
  status_once
fi
