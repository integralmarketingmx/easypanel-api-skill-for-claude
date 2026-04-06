#!/bin/bash
# Install EasyPanel API Skill for Claude Code

SKILL_DIR="$HOME/.claude/skills/easypanel-api"

mkdir -p "$SKILL_DIR"
cp "$(dirname "$0")/SKILL.md" "$SKILL_DIR/SKILL.md"

echo "EasyPanel API skill installed to $SKILL_DIR"
echo ""
echo "Next steps:"
echo "  1. Get your API token from EasyPanel > Settings > Users > Generate API Token"
echo "  2. Store your connection details in a Claude Code memory file"
echo "  3. Start using it: 'List all my EasyPanel projects'"
