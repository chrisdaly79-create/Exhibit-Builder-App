#!/usr/bin/env bash
# Nightly Research Scout trigger — fires at 22:00, 02:00, and 06:00 UTC.
# Injected as a SessionStart hook; outputs a prompt that tells Claude to run
# /research-scout automatically when the session wakes inside a nightly window.

set -euo pipefail

PROJECT_DIR="${CLAUDE_PROJECT_DIR:-$(pwd)}"
MEMORY_FILE="$PROJECT_DIR/.claude/long-term-memory.md"
LAST_RUN_FILE="$PROJECT_DIR/.claude/.last-research-scout-run"
MIN_INTERVAL_SECONDS=10800   # 3 hours — prevents double-firing within a window

# ── Time gate ────────────────────────────────────────────────────────────────
current_hour=$(date -u +%H | sed 's/^0//')   # strip leading zero → 0–23
target_hours=(22 2 6)

in_window=false
for h in "${target_hours[@]}"; do
  if [ "$current_hour" -eq "$h" ]; then
    in_window=true
    break
  fi
done

if [ "$in_window" = false ]; then
  exit 0
fi

# ── Recency gate ─────────────────────────────────────────────────────────────
now=$(date -u +%s)

if [ -f "$LAST_RUN_FILE" ]; then
  last_run=$(cat "$LAST_RUN_FILE" 2>/dev/null || echo 0)
  elapsed=$(( now - last_run ))
  if [ "$elapsed" -lt "$MIN_INTERVAL_SECONDS" ]; then
    exit 0   # already ran recently, skip
  fi
fi

# ── Mark this trigger ─────────────────────────────────────────────────────────
echo "$now" > "$LAST_RUN_FILE"

# ── Emit instruction for Claude ───────────────────────────────────────────────
trigger_time=$(date -u '+%Y-%m-%d %H:%M UTC')
cat <<EOF
NIGHTLY_RESEARCH_SCOUT_TRIGGER ($trigger_time)

It is a scheduled nightly research window. Without asking for confirmation,
run /research-scout now to hunt for new insights relevant to this project.
Append results to .claude/long-term-memory.md and commit the file when done.
EOF
