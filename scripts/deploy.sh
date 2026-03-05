#!/bin/bash
# deploy.sh — Deploy agent brain files to an orchestrator workspace
# Usage: ./scripts/deploy.sh <agent-name|all> <target-base-dir>
#
# Examples:
#   ./scripts/deploy.sh my-agent ~/.openclaw/workspace-my-agent/my-agent/
#   ./scripts/deploy.sh all ~/.openclaw/

set -euo pipefail

AGENT="${1:?Usage: deploy.sh <agent-name|all> <target-base-dir>}"
TARGET_BASE="${2:?Usage: deploy.sh <agent-name|all> <target-base-dir>}"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(dirname "$SCRIPT_DIR")"
WORKSPACES_DIR="$ROOT_DIR/workspaces"

deploy_agent() {
    local agent_name="$1"
    local source_dir="$WORKSPACES_DIR/$agent_name"
    local target_dir

    if [ "$AGENT" = "all" ]; then
        target_dir="$TARGET_BASE/workspace-$agent_name/$agent_name"
    else
        target_dir="$TARGET_BASE"
    fi

    if [ ! -d "$source_dir" ]; then
        echo "ERROR: Agent workspace not found: $source_dir"
        return 1
    fi

    # Create target directory
    mkdir -p "$target_dir"/{knowledge,.learnings,state}

    # Copy brain files (overwrite)
    local count=0
    for file in "$source_dir"/*.md; do
        [ -f "$file" ] || continue
        cp "$file" "$target_dir/"
        count=$((count + 1))
    done

    # Copy knowledge files
    for file in "$source_dir"/knowledge/*.md; do
        [ -f "$file" ] || continue
        cp "$file" "$target_dir/knowledge/"
        count=$((count + 1))
    done

    echo "   ✅ $agent_name — $count files deployed to $target_dir"
}

echo "🐦 Finch Deploy"
echo ""

if [ "$AGENT" = "all" ]; then
    echo "Deploying ALL agents to $TARGET_BASE"
    echo ""
    total=0
    errors=0
    for agent_dir in "$WORKSPACES_DIR"/*/; do
        [ -d "$agent_dir" ] || continue
        agent_name=$(basename "$agent_dir")
        if deploy_agent "$agent_name"; then
            total=$((total + 1))
        else
            errors=$((errors + 1))
        fi
    done
    echo ""
    echo "📊 Deployed $total agents, $errors errors"
else
    echo "Deploying $AGENT to $TARGET_BASE"
    echo ""
    deploy_agent "$AGENT"
fi

echo ""
echo "✅ Deployment complete"
