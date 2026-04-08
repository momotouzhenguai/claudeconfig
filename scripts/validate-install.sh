#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

tmp_root="$(mktemp -d /tmp/claudeconfig-validate.XXXXXX)"
cleanup() {
  rm -rf "$tmp_root"
}
trap cleanup EXIT

echo "[1/9] shell syntax"
bash -n install.sh
bash -n install-claude.sh
bash -n install-codex.sh

echo "[2/9] metadata checks"
bash scripts/check-codex-agent-manifest.sh >/dev/null

echo "[3/9] help output"
bash install.sh --help >/dev/null

echo "[4/9] dry-run claude"
bash install.sh claude --dry-run >/dev/null

echo "[5/9] dry-run codex"
bash install.sh codex --dry-run >/dev/null

echo "[6/9] dry-run all"
bash install.sh all --dry-run >/dev/null

echo "[7/9] real install claude"
claude_home="$tmp_root/claude-home"
HOME="$claude_home" bash install.sh claude >/dev/null
test -f "$claude_home/.claude/CLAUDE.md"
test -f "$claude_home/.claude/rules/common/testing.md"
test -f "$claude_home/.claude/skills/plan/SKILL.md"
test -f "$claude_home/.claude/agents/planner.md"

if command -v node >/dev/null 2>&1; then
  test -f "$claude_home/.claude/settings.json"
  test -f "$claude_home/.claude/hooks/scripts/run-with-flags.js"
fi

printf '\n# local customization\n' >> "$claude_home/.claude/CLAUDE.md"
printf 'custom\n' > "$claude_home/.claude/skills/plan/local.txt"
HOME="$claude_home" bash install.sh claude >/dev/null
grep -q "local customization" "$claude_home/.claude/CLAUDE.md"
test -f "$claude_home/.claude/skills/plan/local.txt"

if command -v node >/dev/null 2>&1; then
  set -- "$claude_home/.claude"/settings.json.bak.*
  test -e "$1"
fi

echo "[8/9] real install codex"
codex_home="$tmp_root/codex-home"
user_skills="$tmp_root/user-skills"
CODEX_DIR="$codex_home" USER_SKILLS_DIR="$user_skills" bash install.sh codex >/dev/null
test -f "$codex_home/AGENTS.md"
test -f "$codex_home/config.toml"
test -f "$codex_home/rules/default.rules"
test -f "$user_skills/plan/SKILL.md"
grep -q '^model_context_window = 1000000$' "$codex_home/config.toml"
grep -q '^model_auto_compact_token_limit = 900000$' "$codex_home/config.toml"
if grep -q '^custom_only = true$' "$codex_home/config.toml"; then
  echo "FAIL: config merge unexpectedly preserved replaced managed key in clean install" >&2
  exit 1
fi

for agent_file in codex/agents/*.toml; do
  test -f "$codex_home/agents/$(basename "$agent_file")"
done

printf 'custom_only = true\n' > "$codex_home/config.toml"
CODEX_DIR="$codex_home" USER_SKILLS_DIR="$user_skills" bash install.sh codex >/dev/null
grep -q '^custom_only = true$' "$codex_home/config.toml"
grep -q '^model_context_window = 1000000$' "$codex_home/config.toml"

printf 'custom\n' > "$user_skills/plan/local.txt"
CODEX_DIR="$codex_home" USER_SKILLS_DIR="$user_skills" bash install.sh codex >/dev/null
set -- "$user_skills"/plan.bak.*
test -d "$1"
test -f "$1/local.txt"
test -f "$user_skills/plan/SKILL.md"

echo "[9/9] isolation checks"
bash scripts/check-codex-isolation.sh >/dev/null
bash scripts/check-claude-isolation.sh >/dev/null

echo "PASS: install validation checks passed"
