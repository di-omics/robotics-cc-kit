#!/usr/bin/env bash
# Drop the robotics-kit into a target repo, standalone (no plugin system required).
# Copies the subagents + commands into <repo>/.claude/, installs settings.json (permissions +
# ruff hook), and seeds CLAUDE.md + docs/PLAN.md. An existing settings.json is
# backed up to settings.json.bak, an existing CLAUDE.md or PLAN.md is kept, kit agents/commands are replaced.
#
# Usage:   ./install.sh /path/to/repo
# Plugin:  see the "Plugin path" note printed at the end, or the README.

set -euo pipefail

KIT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PLUGIN="$KIT_DIR/plugins/robotics-kit"
TEMPLATE="$KIT_DIR/template"

TARGET="${1:-}"
if [ -z "$TARGET" ]; then
  echo "usage: $0 /path/to/repo" >&2
  exit 1
fi
if [ ! -d "$TARGET" ]; then
  echo "error: target repo not found: $TARGET" >&2
  exit 1
fi

backup_if_exists() {
  # $1 = path that is about to be written
  if [ -e "$1" ]; then
    cp -p "$1" "$1.bak"
    echo "  backed up existing $(basename "$1") -> $(basename "$1").bak"
  fi
}

mkdir -p "$TARGET/.claude/agents" "$TARGET/.claude/commands" "$TARGET/docs"

echo "Installing robotics-kit into: $TARGET"

# Subagents + commands (safe to overwrite: they are kit-owned).
cp "$PLUGIN"/agents/*.md   "$TARGET/.claude/agents/"
cp "$PLUGIN"/commands/*.md "$TARGET/.claude/commands/"
echo "  copied 3 subagents + 4 commands into .claude/"

# settings.json (permissions + ruff hook). Back up any existing one.
backup_if_exists "$TARGET/.claude/settings.json"
cp "$TEMPLATE/settings.json" "$TARGET/.claude/settings.json"
echo "  installed .claude/settings.json"

# CLAUDE.md and PLAN.md: seed only if absent (these are per-repo, you edit them).
if [ ! -e "$TARGET/.claude/CLAUDE.md" ]; then
  cp "$TEMPLATE/CLAUDE.md" "$TARGET/.claude/CLAUDE.md"
  echo "  seeded .claude/CLAUDE.md  (edit <Repo Name>)"
else
  echo "  kept existing .claude/CLAUDE.md (add the line: @docs/PLAN.md)"
fi

if [ ! -e "$TARGET/docs/PLAN.md" ]; then
  cp "$TEMPLATE/docs/PLAN.md" "$TARGET/docs/PLAN.md"
  echo "  seeded docs/PLAN.md  (replace <EDIT> blocks)"
else
  echo "  kept existing docs/PLAN.md"
fi

cat <<'EOF'

Done. Next:
  - Edit .claude/CLAUDE.md  (set the repo name)
  - Edit docs/PLAN.md  (fill the <EDIT> rungs)
  - Connect MCP once (shared across repos; export GITHUB_PAT, a GitHub personal access token, and HF_TOKEN first):
      claude mcp add --scope user playwright npx @playwright/mcp@latest
      claude mcp add --scope user --transport http github https://api.githubcopilot.com/mcp/ -H "Authorization: Bearer $GITHUB_PAT"
      claude mcp add --scope user --transport http hf https://huggingface.co/mcp -H "Authorization: Bearer $HF_TOKEN"

Plugin path (instead of this standalone copy, for reuse across many repos):
      claude plugin marketplace add di-omics/robotics-devkit
      claude plugin install robotics-kit@robotics-devkit
  Then only CLAUDE.md + docs/PLAN.md are per-repo; agents/commands/hooks/mcp come from the plugin.
  If you use the plugin, delete the "hooks" block from .claude/settings.json to avoid a duplicate run.
EOF
