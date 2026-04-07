#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

allowed_files=(
  "claude/rules/common/agents.md"
  "claude/rules/common/hooks.md"
)

patterns=(
  "~/.codex"
  "\\$HOME/.agents/skills"
  "codex/AGENTS\\.md"
  "codex/config\\.toml"
  "codex/rules/"
  "codex/agents/"
)

failed=0

for pattern in "${patterns[@]}"; do
  if rg -n "$pattern" claude >/tmp/claude-isolation-match.$$ 2>/dev/null; then
    grep -v -F "${allowed_files[0]}:" /tmp/claude-isolation-match.$$ | \
      grep -v -F "${allowed_files[1]}:" >/tmp/claude-isolation-filtered.$$ || true

    if [[ ! -s /tmp/claude-isolation-filtered.$$ ]]; then
      continue
    fi

    echo "FAIL: claude/ contains codex-specific pattern: $pattern"
    cat /tmp/claude-isolation-filtered.$$
    failed=1
  fi
done

rm -f /tmp/claude-isolation-match.$$
rm -f /tmp/claude-isolation-filtered.$$

if [[ "$failed" -ne 0 ]]; then
  exit 1
fi

echo "PASS: claude/ isolation checks passed"
