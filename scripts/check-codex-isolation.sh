#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

patterns=(
  "~/.claude"
  "agents/.*\\.md"
  "PreToolUse|PostToolUse|SessionStart"
  "settings\\.json|allowedTools"
)

failed=0

for pattern in "${patterns[@]}"; do
  if rg -n "$pattern" codex >/tmp/codex-isolation-match.$$ 2>/dev/null; then
    echo "FAIL: codex/ contains forbidden pattern: $pattern"
    cat /tmp/codex-isolation-match.$$
    failed=1
  fi
done

rm -f /tmp/codex-isolation-match.$$

if [[ "$failed" -ne 0 ]]; then
  exit 1
fi

echo "PASS: codex/ isolation checks passed"
