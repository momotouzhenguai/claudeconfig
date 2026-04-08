#!/usr/bin/env bash
# ============================================================================
# Codex 全局配置安装脚本
# 用途：将 claudeconfig/codex/ 中的 Codex 专属配置安装到 ~/.codex/
# 使用：bash install-codex.sh [--dry-run]
# 或： bash install.sh codex [--dry-run]
# ============================================================================
set -euo pipefail

DRY_RUN=false
[[ "${1:-}" == "--dry-run" ]] && DRY_RUN=true

SCRIPT_PATH="$0"
while [ -L "$SCRIPT_PATH" ]; do
  SCRIPT_PATH="$(readlink "$SCRIPT_PATH")"
done
CFG_ROOT="$(cd "$(dirname "$SCRIPT_PATH")" && pwd)"

CODEX_DIR="${CODEX_DIR:-$HOME/.codex}"
USER_SKILLS_DIR="${USER_SKILLS_DIR:-$HOME/.agents/skills}"
GLOBAL_AGENTS_SRC="$CFG_ROOT/codex/AGENTS.md"
GLOBAL_AGENTS_DST="$CODEX_DIR/AGENTS.md"
GLOBAL_CONFIG_SRC="$CFG_ROOT/codex/config.toml"
GLOBAL_CONFIG_DST="$CODEX_DIR/config.toml"
RULES_SRC_DIR="$CFG_ROOT/codex/rules"
RULES_DST_DIR="$CODEX_DIR/rules"
SUBAGENTS_SRC_DIR="$CFG_ROOT/codex/agents"
SUBAGENTS_DST_DIR="$CODEX_DIR/agents"
SKILLS_SRC_DIR="$CFG_ROOT/codex/skills"
BACKUP_SUFFIX="$(date +%Y%m%d%H%M%S)"
LEGACY_SKILL_NAMES=(
  linus-api-design
  linus-backend-patterns
  linus-build-fix
  linus-checkpoint
  linus-cpp-build
  linus-cpp-review
  linus-cpp-standards
  linus-cpp-test
  linus-cpp-testing
  linus-database-migrations
  linus-delivery
  linus-docker-patterns
  linus-e2e-testing
  linus-go-build
  linus-go-patterns
  linus-go-review
  linus-go-test
  linus-go-testing
  linus-gradle-build
  linus-java-standards
  linus-jpa-patterns
  linus-learn
  linus-performance
  linus-plan
  linus-python-patterns
  linus-python-review
  linus-python-testing
  linus-refactor-clean
  linus-review
  linus-security
  linus-security-review
  linus-springboot-patterns
  linus-tdd
  linus-verify
  linus-workflow
)

step()  { printf '\n\033[1;34m[%s]\033[0m %s\n' "$1" "$2"; }
ok()    { printf '  \033[32m✓\033[0m %s\n' "$1"; }
warn()  { printf '  \033[33m!\033[0m %s\n' "$1"; }
die()   { printf '\033[31m✗\033[0m %s\n' "$1" >&2; exit 1; }

run() {
  if $DRY_RUN; then
    printf '  [dry-run] %s\n' "$*"
  else
    "$@"
  fi
}

ensure_dir() {
  if $DRY_RUN; then
    printf '  [dry-run] mkdir -p %s\n' "$1"
  else
    mkdir -p "$1"
  fi
}

merge_config_toml() {
  local src="$1"
  local dst="$2"

  if $DRY_RUN; then
    printf '  [dry-run] merge %s -> %s\n' "$src" "$dst"
    return 0
  fi

  python3 - "$src" "$dst" <<'PY'
import re
import sys
from pathlib import Path

src_path = Path(sys.argv[1])
dst_path = Path(sys.argv[2])

managed_scalar_keys = {
    "model",
    "model_reasoning_effort",
    "model_verbosity",
    "review_model",
    "approval_policy",
    "sandbox_mode",
    "service_tier",
    "project_doc_fallback_filenames",
    "project_doc_max_bytes",
    "project_root_markers",
    "model_context_window",
    "model_auto_compact_token_limit",
}
managed_table_headers = {
    "[sandbox_workspace_write]",
    "[agents]",
}

source_text = src_path.read_text(encoding="utf-8").rstrip()
if not dst_path.exists():
    dst_path.write_text(source_text + "\n", encoding="utf-8")
    sys.exit(0)

existing_lines = dst_path.read_text(encoding="utf-8").splitlines()
preserved_lines = []
skip_managed_table = False

for line in existing_lines:
    stripped = line.strip()

    if stripped.startswith("[") and stripped.endswith("]"):
        skip_managed_table = stripped in managed_table_headers
        if skip_managed_table:
            continue

    scalar_match = re.match(r"^([A-Za-z0-9_-]+)\s*=", stripped)
    if not skip_managed_table and scalar_match and scalar_match.group(1) in managed_scalar_keys:
        continue

    if skip_managed_table:
        continue

    preserved_lines.append(line)

while preserved_lines and not preserved_lines[0].strip():
    preserved_lines.pop(0)
while preserved_lines and not preserved_lines[-1].strip():
    preserved_lines.pop()

output = source_text
if preserved_lines:
    output += "\n\n" + "\n".join(preserved_lines)

dst_path.write_text(output + "\n", encoding="utf-8")
PY
}

backup_if_different() {
  local src="$1"
  local dst="$2"
  local backup

  [[ -e "$dst" ]] || return 0

  if [[ -f "$src" && -f "$dst" ]] && cmp -s "$src" "$dst"; then
    return 0
  fi

  if [[ -d "$src" && -d "$dst" ]] && diff -qr "$src" "$dst" >/dev/null 2>&1; then
    return 0
  fi

  backup="$dst.bak.$BACKUP_SUFFIX"
  run mv "$dst" "$backup"
  ok "已备份 $(basename "$dst") -> $backup"
}

install_owned_file() {
  local src="$1"
  local dst="$2"

  backup_if_different "$src" "$dst"
  run cp "$src" "$dst"
  ok "已安装 $dst"
}

install_owned_dir() {
  local src="$1"
  local dst="$2"
  local tmp_dst="${dst}.tmp.$$"

  if [[ -d "$dst" ]] && diff -qr "$src" "$dst" >/dev/null 2>&1; then
    return 0
  fi

  backup_if_different "$src" "$dst"
  run rm -rf "$tmp_dst"
  run cp -r "$src" "$tmp_dst"
  run mv "$tmp_dst" "$dst"
}

backup_file_copy_if_different() {
  local src="$1"
  local dst="$2"
  local backup

  [[ -f "$dst" ]] || return 0
  cmp -s "$src" "$dst" && return 0

  backup="$dst.bak.$BACKUP_SUFFIX"
  run cp "$dst" "$backup"
  ok "已备份 $(basename "$dst") -> $backup"
}

step "0" "前置检查（Codex 全局安装模式）"

[[ -d "$CFG_ROOT" ]] || die "配置目录不存在: $CFG_ROOT"
[[ -f "$GLOBAL_AGENTS_SRC" ]] || die "Codex 全局模板不存在: $GLOBAL_AGENTS_SRC"
[[ -f "$GLOBAL_CONFIG_SRC" ]] || die "Codex 配置模板不存在: $GLOBAL_CONFIG_SRC"

ok "配置源: $CFG_ROOT/codex"
ok "目标目录: $CODEX_DIR"
ok "技能目录: $USER_SKILLS_DIR"
ok "安装内容: AGENTS.md + config.toml + rules + subagents + skills"

step "1" "准备 ~/.codex/"
ensure_dir "$CODEX_DIR"
ensure_dir "$RULES_DST_DIR"
ensure_dir "$SUBAGENTS_DST_DIR"
ensure_dir "$USER_SKILLS_DIR"

step "2" "安装全局 AGENTS.md"
install_owned_file "$GLOBAL_AGENTS_SRC" "$GLOBAL_AGENTS_DST"

step "3" "安装全局 config.toml"
backup_file_copy_if_different "$GLOBAL_CONFIG_SRC" "$GLOBAL_CONFIG_DST"
merge_config_toml "$GLOBAL_CONFIG_SRC" "$GLOBAL_CONFIG_DST"
ok "已安装 $GLOBAL_CONFIG_DST"

step "4" "安装 execpolicy rules"

for f in "$RULES_SRC_DIR"/*.rules; do
  [[ -f "$f" ]] || continue
  install_owned_file "$f" "$RULES_DST_DIR/$(basename "$f")"
done

step "5" "安装自定义 subagents"

for f in "$SUBAGENTS_SRC_DIR"/*.toml; do
  [[ -f "$f" ]] || continue
  install_owned_file "$f" "$SUBAGENTS_DST_DIR/$(basename "$f")"
done

step "6" "安装全局 skills"

for legacy_skill in "${LEGACY_SKILL_NAMES[@]}"; do
  if [[ -e "$USER_SKILLS_DIR/$legacy_skill" ]]; then
    run rm -rf "$USER_SKILLS_DIR/$legacy_skill"
    ok "已清理旧技能 $legacy_skill"
  fi
done

for dir in "$SKILLS_SRC_DIR"/*/; do
  [[ -d "$dir" ]] || continue
  skill="$(basename "$dir")"
  install_owned_dir "$dir" "$USER_SKILLS_DIR/$skill"
  ok "已安装技能 $skill"
done

step "7" "说明"
echo "  已按 OpenAI 官方约定安装到："
echo "    - ~/.codex/AGENTS.md"
echo "    - ~/.codex/config.toml"
echo "    - ~/.codex/rules/"
echo "    - ~/.codex/agents/"
echo "    - ~/.agents/skills/"
echo ""
echo "  覆盖策略："
echo "    - Claude: 以保留用户现有文件为主，重复安装不覆盖大多数已有内容"
echo "    - Codex: 以仓库内容为准；目标存在且内容不同，会先备份再替换"
echo ""
echo "  不会安装以下 Claude 专属内容到 Codex："
echo "    - claude/"
echo "    - hooks/"
echo "    - agents/"
echo "    - settings-template.json"
echo "    - .claude/"
echo "    - Claude 专属 claude/rules/*/hooks.md"

echo ""
printf '\033[1;32m========================================\033[0m\n'
printf '\033[1;32m  Codex 全局安装完成！\033[0m\n'
printf '\033[1;32m========================================\033[0m\n'
echo ""
echo "下一步："
echo "  1. 检查 $GLOBAL_AGENTS_DST"
echo "  2. 检查 $GLOBAL_CONFIG_DST 与 $RULES_DST_DIR"
echo "  3. 检查 $USER_SKILLS_DIR"
echo "  4. 在新仓库中验证全局配置是否生效"
echo "统一入口：bash $CFG_ROOT/install.sh codex"
