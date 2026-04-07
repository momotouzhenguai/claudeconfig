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

if [[ -f "$GLOBAL_AGENTS_DST" ]] && ! cmp -s "$GLOBAL_AGENTS_SRC" "$GLOBAL_AGENTS_DST"; then
  BACKUP="$GLOBAL_AGENTS_DST.bak.$(date +%Y%m%d%H%M%S)"
  run cp "$GLOBAL_AGENTS_DST" "$BACKUP"
  ok "已备份现有 AGENTS.md -> $BACKUP"
fi

run cp "$GLOBAL_AGENTS_SRC" "$GLOBAL_AGENTS_DST"
ok "已安装 $GLOBAL_AGENTS_DST"

step "3" "安装全局 config.toml"

if [[ -f "$GLOBAL_CONFIG_DST" ]] && ! cmp -s "$GLOBAL_CONFIG_SRC" "$GLOBAL_CONFIG_DST"; then
  BACKUP="$GLOBAL_CONFIG_DST.bak.$(date +%Y%m%d%H%M%S)"
  run cp "$GLOBAL_CONFIG_DST" "$BACKUP"
  ok "已备份现有 config.toml -> $BACKUP"
fi

run cp "$GLOBAL_CONFIG_SRC" "$GLOBAL_CONFIG_DST"
ok "已安装 $GLOBAL_CONFIG_DST"

step "4" "安装 execpolicy rules"

for f in "$RULES_SRC_DIR"/*.rules; do
  [[ -f "$f" ]] || continue
  run cp "$f" "$RULES_DST_DIR/"
  ok "已安装 $(basename "$f")"
done

step "5" "安装自定义 subagents"

for f in "$SUBAGENTS_SRC_DIR"/*.toml; do
  [[ -f "$f" ]] || continue
  run cp "$f" "$SUBAGENTS_DST_DIR/"
  ok "已安装 $(basename "$f")"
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
  run rm -rf "$USER_SKILLS_DIR/$skill"
  run cp -r "$dir" "$USER_SKILLS_DIR/$skill"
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
