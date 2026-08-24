#!/usr/bin/env bash
# Standalone cron runner for research-scout.
# Add to crontab with:   0 22,2,6 * * * /path/to/.claude/hooks/research-scout-cron.sh
#
# Requires the Claude Code CLI (`claude`) to be on PATH and authenticated.

set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "$0")/../.." && pwd)"
LOG_DIR="$PROJECT_DIR/.claude/logs"
LOG_FILE="$LOG_DIR/research-scout-$(date -u +%Y%m%d-%H%M%S).log"

mkdir -p "$LOG_DIR"

echo "[$(date -u '+%Y-%m-%d %H:%M UTC')] Research Scout cron starting" | tee -a "$LOG_FILE"

cd "$PROJECT_DIR"

# Run the skill non-interactively via Claude Code CLI
claude --print "/research-scout" 2>&1 | tee -a "$LOG_FILE"

# Commit any changes made to long-term-memory.md
if ! git diff --quiet .claude/long-term-memory.md 2>/dev/null; then
  git add .claude/long-term-memory.md
  git commit -m "chore: research-scout nightly run $(date -u '+%Y-%m-%d %H:%M UTC')"
  echo "[$(date -u '+%Y-%m-%d %H:%M UTC')] Committed new insights" | tee -a "$LOG_FILE"
fi

echo "[$(date -u '+%Y-%m-%d %H:%M UTC')] Research Scout cron complete" | tee -a "$LOG_FILE"

# Prune logs older than 30 days
find "$LOG_DIR" -name "research-scout-*.log" -mtime +30 -delete 2>/dev/null || true
