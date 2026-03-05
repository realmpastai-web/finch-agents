#!/bin/bash
# setup-memory-cron.sh — Install cron job for nightly memory extraction
# Usage: ./scripts/setup-memory-cron.sh <time> [workspaces-dir]
# Example: ./scripts/setup-memory-cron.sh 23:00 ./workspaces

set -euo pipefail

TIME="${1:?Usage: setup-memory-cron.sh <HH:MM> [workspaces-dir]}"
HOUR=$(echo "$TIME" | cut -d: -f1)
MINUTE=$(echo "$TIME" | cut -d: -f2)

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WORKSPACES_DIR="${2:-$(dirname "$SCRIPT_DIR")/workspaces}"
WORKSPACES_DIR="$(cd "$WORKSPACES_DIR" && pwd)"

EXTRACTION_SCRIPT="$SCRIPT_DIR/memory-extraction.sh"
CRON_ENTRY="$MINUTE $HOUR * * * $EXTRACTION_SCRIPT $WORKSPACES_DIR"

echo "🐦 Setting up Finch memory extraction cron"
echo "   Time: $TIME daily"
echo "   Script: $EXTRACTION_SCRIPT"
echo "   Workspaces: $WORKSPACES_DIR"
echo ""

# Check if cron entry already exists
if crontab -l 2>/dev/null | grep -qF "memory-extraction.sh"; then
    echo "⚠️  A memory extraction cron already exists:"
    crontab -l | grep "memory-extraction.sh"
    echo ""
    read -p "Replace it? (y/N): " confirm
    if [ "$confirm" != "y" ] && [ "$confirm" != "Y" ]; then
        echo "Cancelled."
        exit 0
    fi
    # Remove old entry
    crontab -l | grep -vF "memory-extraction.sh" | crontab -
fi

# Add new cron entry
(crontab -l 2>/dev/null; echo "$CRON_ENTRY") | crontab -

echo "✅ Cron installed: $CRON_ENTRY"
echo ""
echo "Verify with: crontab -l"
