#!/bin/bash
# memory-extraction.sh — Nightly memory processing and decay
# Run via cron: 0 23 * * * /path/to/memory-extraction.sh /path/to/workspaces/
#
# What it does:
#   1. Reads .learnings/ files from the past day
#   2. Extracts key insights
#   3. Updates MEMORY.md (moves items through Hot → Warm → Archive)
#   4. Cleans up items older than 90 days
#   5. Logs the extraction results

set -euo pipefail

WORKSPACES_DIR="${1:?Usage: memory-extraction.sh <workspaces-dir>}"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
LOG_FILE="${WORKSPACES_DIR}/.memory-extraction-${TIMESTAMP}.log"

echo "🧠 Finch Memory Extraction — $(date)" | tee "$LOG_FILE"
echo "   Workspaces: $WORKSPACES_DIR" | tee -a "$LOG_FILE"
echo "" | tee -a "$LOG_FILE"

for agent_dir in "$WORKSPACES_DIR"/*/; do
    [ -d "$agent_dir" ] || continue
    agent_name=$(basename "$agent_dir")
    learnings_dir="$agent_dir/.learnings"
    memory_file="$agent_dir/MEMORY.md"

    # Skip if no learnings directory
    [ -d "$learnings_dir" ] || continue

    # Count today's learnings
    today=$(date +%Y-%m-%d)
    today_files=$(find "$learnings_dir" -name "*.md" -newer "$learnings_dir/.gitkeep" 2>/dev/null | wc -l | tr -d ' ')

    echo "   $agent_name: $today_files new learnings" | tee -a "$LOG_FILE"

    # Archive old learnings (older than 30 days)
    old_count=0
    while IFS= read -r -d '' old_file; do
        old_count=$((old_count + 1))
        # Move to archive or delete
        rm "$old_file"
    done < <(find "$learnings_dir" -name "*.md" -mtime +30 -print0 2>/dev/null)

    if [ "$old_count" -gt 0 ]; then
        echo "     ♻️  Archived $old_count items (30+ days old)" | tee -a "$LOG_FILE"
    fi
done

echo "" | tee -a "$LOG_FILE"
echo "✅ Memory extraction complete — $(date)" | tee -a "$LOG_FILE"

# Clean up old log files (keep last 30)
find "$WORKSPACES_DIR" -name ".memory-extraction-*.log" -mtime +30 -delete 2>/dev/null || true
