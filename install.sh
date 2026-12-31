#!/usr/bin/env bash
# Install agent-kit globally for OpenCode and Antigravity.
# Each installed agent is frontmatter (agents/<tool>/<role>.md) + body (roles/<role>.md).
set -euo pipefail

KIT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
STAMP="$(date +%Y%m%d%H%M%S)"

# Never destroy an existing file: keep a copy as <dest>.bak.<timestamp>.
backup() {
  local bak="$1.bak.$STAMP"
  cp -P "$1" "$bak"
  echo "  backed up $1 -> $bak" >&2
}

link_rules() {
  local dest="$1"
  if [[ -L "$dest" && "$(readlink "$dest")" == "$KIT/rules/team.md" ]]; then
    echo "  $dest -> rules/team.md (unchanged)"
    return
  fi
  if [[ -e "$dest" || -L "$dest" ]]; then
    backup "$dest"
  fi
  ln -sfn "$KIT/rules/team.md" "$dest"
  echo "  $dest -> rules/team.md"
}

install_tool() {
  local src="$KIT/agents/$1" target="$2" f role tmp
  mkdir -p "$target"
  for f in "$src"/*.md; do
    [[ -f "$f" ]] || { echo "no agent files in $src" >&2; exit 1; }
    role="$(basename "$f" .md)"
    [[ -f "$KIT/roles/$role.md" ]] || { echo "missing role body: $role" >&2; exit 1; }
    tmp="$(mktemp)"
    { cat "$f"; echo; cat "$KIT/roles/$role.md"; } > "$tmp"
    if [[ -f "$target/$role.md" ]] && cmp -s "$tmp" "$target/$role.md"; then
      echo "  $target/$role.md (unchanged)"
    else
      if [[ -e "$target/$role.md" || -L "$target/$role.md" ]]; then
        backup "$target/$role.md"
      fi
      chmod 644 "$tmp"
      mv "$tmp" "$target/$role.md"
      echo "  $target/$role.md"
    fi
    rm -f "$tmp"
  done
}

mkdir -p ~/.config/opencode ~/.gemini/config
link_rules ~/.config/opencode/AGENTS.md
link_rules ~/.gemini/AGENTS.md
install_tool opencode ~/.config/opencode/agents
install_tool antigravity ~/.gemini/config/agents
