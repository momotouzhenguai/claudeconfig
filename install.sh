#!/usr/bin/env bash
# ============================================================================
# 通用配置安装入口
# 用途：按参数安装 Claude / Codex / 全部配置
# 使用：
#   bash install.sh claude [--dry-run]
#   bash install.sh codex [--dry-run]
#   bash install.sh all [--dry-run]
#   bash install.sh --help
# 兼容：
#   bash install.sh            -> 等价于 claude
# ============================================================================
set -euo pipefail

SCRIPT_PATH="$0"
while [ -L "$SCRIPT_PATH" ]; do
  SCRIPT_PATH="$(readlink "$SCRIPT_PATH")"
done
CFG_ROOT="$(cd "$(dirname "$SCRIPT_PATH")" && pwd)"

usage() {
  cat <<'EOF'
用法:
  bash install.sh [target] [--dry-run]

target:
  claude   安装 Claude 全局配置
  codex    安装 Codex 全局配置
  all      安装 Claude 和 Codex 全局配置

选项:
  --dry-run  仅显示将执行的操作
  -h, --help 显示帮助

兼容说明:
  不提供 target 时，默认安装 claude
EOF
}

TARGET="claude"
EXTRA_ARGS=()

for arg in "$@"; do
  case "$arg" in
    claude|codex|all)
      TARGET="$arg"
      ;;
    --dry-run)
      EXTRA_ARGS+=("$arg")
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      printf '未知参数: %s\n\n' "$arg" >&2
      usage >&2
      exit 1
      ;;
  esac
done

run_target() {
  local target="$1"
  case "$target" in
    claude)
      exec_target="$CFG_ROOT/install-claude.sh"
      ;;
    codex)
      exec_target="$CFG_ROOT/install-codex.sh"
      ;;
    *)
      printf '不支持的 target: %s\n' "$target" >&2
      exit 1
      ;;
  esac

  printf '>>> 安装 %s 配置\n' "$target"
  bash "$exec_target" "${EXTRA_ARGS[@]}"
}

case "$TARGET" in
  claude|codex)
    run_target "$TARGET"
    ;;
  all)
    run_target claude
    run_target codex
    ;;
esac
