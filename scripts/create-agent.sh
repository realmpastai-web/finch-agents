#!/bin/bash
# create-agent.sh — Generate a new Finch agent from templates
# Usage: ./scripts/create-agent.sh <agent-name> "<agent-role>" [org-name]

set -euo pipefail

AGENT_NAME="${1:?Usage: create-agent.sh <agent-name> \"<agent-role>\" [org-name]}"
AGENT_ROLE="${2:?Usage: create-agent.sh <agent-name> \"<agent-role>\" [org-name]}"
ORG_NAME="${3:-MyOrg}"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(dirname "$SCRIPT_DIR")"
TEMPLATES_DIR="$ROOT_DIR/templates"
WORKSPACE_DIR="$ROOT_DIR/workspaces/$AGENT_NAME"

if [ -d "$WORKSPACE_DIR" ]; then
    echo "ERROR: Agent workspace already exists at $WORKSPACE_DIR"
    echo "       Delete it first if you want to recreate: rm -rf $WORKSPACE_DIR"
    exit 1
fi

echo "🐦 Creating Finch agent: $AGENT_NAME"
echo "   Role: $AGENT_ROLE"
echo "   Org: $ORG_NAME"
echo ""

# Create workspace structure
mkdir -p "$WORKSPACE_DIR"/{knowledge,.learnings,state}

# Copy and populate brain templates
for template in "$TEMPLATES_DIR"/brain/*.md; do
    filename=$(basename "$template")
    sed \
        -e "s/{{AGENT_NAME}}/$AGENT_NAME/g" \
        -e "s/{{AGENT_ROLE}}/$AGENT_ROLE/g" \
        -e "s/{{ORG_NAME}}/$ORG_NAME/g" \
        -e "s/{{OWNER_NAME}}/Owner/g" \
        -e "s/{{MODEL_ID}}/anthropic\/claude-4.6/g" \
        -e "s/{{CHANNEL_NAME}}/#$AGENT_NAME/g" \
        "$template" > "$WORKSPACE_DIR/$filename"
    echo "   ✅ Created $filename"
done

# Copy knowledge templates
for template in "$TEMPLATES_DIR"/knowledge/*.md; do
    filename=$(basename "$template")
    sed \
        -e "s/{{AGENT_NAME}}/$AGENT_NAME/g" \
        -e "s/{{OWNER_NAME}}/Owner/g" \
        "$template" > "$WORKSPACE_DIR/knowledge/$filename"
    echo "   ✅ Created knowledge/$filename"
done

# Create .learnings placeholder
echo "# Learnings for $AGENT_NAME" > "$WORKSPACE_DIR/.learnings/.gitkeep"

# Create state placeholder
echo "{}" > "$WORKSPACE_DIR/state/session.json"

echo ""
echo "🎉 Agent '$AGENT_NAME' created at: $WORKSPACE_DIR"
echo ""
echo "Next steps:"
echo "  1. Edit $WORKSPACE_DIR/SOUL.md — Define personality and voice"
echo "  2. Edit $WORKSPACE_DIR/AGENTS.md — Set trust ladder levels"
echo "  3. Edit $WORKSPACE_DIR/MISSION.md — Write your mission statement"
echo "  4. Deploy: ./scripts/deploy.sh $AGENT_NAME /path/to/orchestrator/"
