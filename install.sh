#!/usr/bin/env bash
# Install agent-kit globally for OpenCode and Antigravity.
# Each installed agent is frontmatter (agents/<tool>/<role>.md) + body (roles/<role>.md).
set -euo pipefail

KIT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

install_tool() {
  local src="$KIT/agents/$1" target="$2" f role
  mkdir -p "$target"
  for f in "$src"/*.md; do
    [ -f "$f" ] || { echo "no agent files in $src" >&2; exit 1; }
    role="$(basename "$f" .md)"
    [ -f "$KIT/roles/$role.md" ] || { echo "missing role body: $role" >&2; exit 1; }
    { cat "$f"; echo; cat "$KIT/roles/$role.md"; } > "$target/$role.md"
    echo "  $target/$role.md"
  done
}

mkdir -p ~/.config/opencode ~/.gemini/config
ln -sfn "$KIT/rules/team.md" ~/.config/opencode/AGENTS.md
ln -sfn "$KIT/rules/team.md" ~/.gemini/AGENTS.md
echo "  ~/.config/opencode/AGENTS.md -> rules/team.md"
echo "  ~/.gemini/AGENTS.md -> rules/team.md"

install_tool opencode ~/.config/opencode/agents
install_tool antigravity ~/.gemini/config/agents
