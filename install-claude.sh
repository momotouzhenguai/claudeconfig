#!/usr/bin/env bash
# ============================================================================
# Claude Code 配置安装脚本
# 用途：将 claudeconfig/claude/ 中的 Claude 专属配置安装到 ~/.claude/
# 使用：bash install-claude.sh [--dry-run]
# 或： bash install.sh claude [--dry-run]
# ============================================================================
set -euo pipefail

DRY_RUN=false
[[ "${1:-}" == "--dry-run" ]] && DRY_RUN=true

# 脚本所在目录（即 claudeconfig/ 本身）
SCRIPT_PATH="$0"
while [ -L "$SCRIPT_PATH" ]; do
  SCRIPT_PATH="$(readlink "$SCRIPT_PATH")"
done
CFG_ROOT="$(cd "$(dirname "$SCRIPT_PATH")" && pwd)"
CLAUDE_SRC_DIR="$CFG_ROOT/claude"

CLAUDE_DIR="$HOME/.claude"

# ---- 工具函数 ----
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
  if ! $DRY_RUN; then
    mkdir -p "$1"
  fi
}

# ---- 前置检查 ----
step "0" "前置检查（Claude 安装模式）"

if [[ ! -d "$CLAUDE_SRC_DIR" ]]; then
  die "Claude 配置目录不存在: $CLAUDE_SRC_DIR"
fi

if ! command -v node &>/dev/null; then
  warn "Node.js 未安装，hooks 将不可用"
  NO_NODE=true
else
  NO_NODE=false
fi

ok "配置源: $CLAUDE_SRC_DIR"
ok "目标目录: $CLAUDE_DIR"
ok "安装范围: Claude 专属入口与运行支持"

ensure_dir "$CLAUDE_DIR"

# ---- 1. CLAUDE.md ----
step "1" "安装 CLAUDE.md（全局指令）"

if [[ -f "$CLAUDE_SRC_DIR/CLAUDE.md" ]]; then
  if [[ -f "$CLAUDE_DIR/CLAUDE.md" ]]; then
    warn "CLAUDE.md 已存在，跳过（不覆盖）"
  else
    run cp "$CLAUDE_SRC_DIR/CLAUDE.md" "$CLAUDE_DIR/CLAUDE.md"
    ok "CLAUDE.md 已安装"
  fi
else
  warn "CLAUDE.md 不存在于配置目录"
fi

# ---- 2. Rules ----
step "2" "安装 Rules（编码规则）"

ensure_dir "$CLAUDE_DIR/rules"
COUNT_RULES=0

for dir in "$CLAUDE_SRC_DIR"/rules/*/; do
  [[ -d "$dir" ]] || continue
  lang=$(basename "$dir")
  ensure_dir "$CLAUDE_DIR/rules/$lang"
  for f in "$dir"*.md; do
    [[ -f "$f" ]] || continue
    base=$(basename "$f")
    # 如果目标已有，跳过（不覆盖用户自定义）
    if [[ -f "$CLAUDE_DIR/rules/$lang/$base" ]]; then
      # 比较内容是否相同
      if diff -q "$f" "$CLAUDE_DIR/rules/$lang/$base" &>/dev/null; then
        : # 相同，跳过
      else
        warn "rules/$lang/$base 已存在且不同，跳过（不覆盖）"
      fi
    else
      run cp "$f" "$CLAUDE_DIR/rules/$lang/"
      ((COUNT_RULES++)) || true
    fi
  done
  ok "rules/$lang/"
done

printf '  已安装 %d 个新规则文件\n' "$COUNT_RULES"

# ---- 3. Skills ----
step "3" "安装 Skills（领域知识 + 斜杠命令）"

ensure_dir "$CLAUDE_DIR/skills"
COUNT_SKILLS=0

for dir in "$CLAUDE_SRC_DIR"/skills/*/; do
  [[ -d "$dir" ]] || continue
  skill=$(basename "$dir")
  if [[ -d "$CLAUDE_DIR/skills/$skill" ]]; then
    # 已存在，跳过
    :
  else
    run cp -r "$dir" "$CLAUDE_DIR/skills/$skill"
    ((COUNT_SKILLS++)) || true
  fi
done

printf '  已安装 %d 个新技能\n' "$COUNT_SKILLS"

# ---- 4. Agents ----
step "4" "安装 Agents（子代理）"

ensure_dir "$CLAUDE_DIR/agents"
COUNT_AGENTS=0

for f in "$CLAUDE_SRC_DIR"/agents/*.md; do
  [[ -f "$f" ]] || continue
  agent=$(basename "$f")
  if [[ -f "$CLAUDE_DIR/agents/$agent" ]]; then
    : # 已存在，跳过
  else
    run cp "$f" "$CLAUDE_DIR/agents/"
    ((COUNT_AGENTS++)) || true
  fi
done

printf '  已安装 %d 个新代理\n' "$COUNT_AGENTS"

# ---- 5. Hooks ----
step "5" "安装 Hooks（生命周期钩子）"

if $NO_NODE; then
  warn "跳过 Hooks（Node.js 未安装）"
else
  # 安装 hook 脚本到 ~/.claude/hooks/
  HOOKS_DIR="$CLAUDE_DIR/hooks"
  ensure_dir "$HOOKS_DIR/scripts/lib"

  for f in "$CLAUDE_SRC_DIR"/hooks/scripts/*.js; do
    [[ -f "$f" ]] || continue
    run cp "$f" "$HOOKS_DIR/scripts/"
  done
  for f in "$CLAUDE_SRC_DIR"/hooks/scripts/lib/*.js; do
    [[ -f "$f" ]] || continue
    run cp "$f" "$HOOKS_DIR/scripts/lib/"
  done
  ok "Hook 脚本已安装"

  # 生成 settings.json 中的 hooks 配置（使用绝对路径）
  _H="$HOOKS_DIR/scripts"
  _R="$_H/run-with-flags.js"

  HOOKS_JSON=$(cat <<HOOKS_EOF
{
  "hooks": {
    "PreToolUse": [
      {
        "matcher": "Bash",
        "hooks": [
          {
            "type": "command",
            "command": "npx block-no-verify@1.1.2"
          }
        ],
        "description": "阻止 --no-verify 等 git hook 绕过标志"
      },
      {
        "matcher": "Bash",
        "hooks": [
          {
            "type": "command",
            "command": "node \"$_R\" \"pre:bash:commit-quality\" \"$_H/pre-bash-commit-quality.js\" \"strict\""
          }
        ],
        "description": "提交前质量检查"
      },
      {
        "matcher": "Bash",
        "hooks": [
          {
            "type": "command",
            "command": "node \"$_R\" \"pre:bash:git-push-reminder\" \"$_H/pre-bash-git-push-reminder.js\" \"strict\""
          }
        ],
        "description": "git push 前提醒检查变更"
      },
      {
        "matcher": "Write|Edit|MultiEdit",
        "hooks": [
          {
            "type": "command",
            "command": "node \"$_R\" \"pre:config-protection\" \"$_H/config-protection.js\" \"standard,strict\"",
            "timeout": 5
          }
        ],
        "description": "保护 linter/formatter 配置文件不被修改"
      }
    ],
    "PostToolUse": [
      {
        "matcher": "Bash",
        "hooks": [
          {
            "type": "command",
            "command": "node \"$_H/post-bash-command-log.js\" audit"
          }
        ],
        "description": "审计日志所有 bash 命令"
      },
      {
        "matcher": "Edit|Write|MultiEdit",
        "hooks": [
          {
            "type": "command",
            "command": "node \"$_R\" \"post:edit:accumulate\" \"$_H/post-edit-accumulator.js\" \"standard,strict\""
          }
        ],
        "description": "记录编辑的文件路径，Stop 时批量格式化"
      }
    ],
    "PreCompact": [
      {
        "matcher": "*",
        "hooks": [
          {
            "type": "command",
            "command": "node \"$_R\" \"pre:compact\" \"$_H/pre-compact.js\" \"standard,strict\""
          }
        ],
        "description": "上下文压缩前保存状态"
      }
    ],
    "SessionStart": [
      {
        "matcher": "*",
        "hooks": [
          {
            "type": "command",
            "command": "node \"$_H/session-start-bootstrap.js\""
          }
        ],
        "description": "新会话启动时加载上次上下文"
      }
    ],
    "Stop": [
      {
        "matcher": "*",
        "hooks": [
          {
            "type": "command",
            "command": "node \"$_R\" \"stop:check-console-log\" \"$_H/check-console-log.js\" \"standard,strict\"",
            "timeout": 30
          }
        ],
        "description": "响应结束后检查 console.log/print 等调试语句"
      },
      {
        "matcher": "*",
        "hooks": [
          {
            "type": "command",
            "command": "node \"$_R\" \"stop:session-end\" \"$_H/session-end.js\" \"minimal,standard,strict\"",
            "timeout": 30
          }
        ],
        "description": "持久化会话状态"
      }
    ]
  }
}
HOOKS_EOF
  )

  SETTINGS="$CLAUDE_DIR/settings.json"
  TEMPLATE="$CLAUDE_SRC_DIR/settings-template.json"

  if $DRY_RUN; then
    printf '  [dry-run] 将写入 hooks 到 %s\n' "$SETTINGS"
  else
    if [[ -f "$SETTINGS" ]]; then
      BACKUP="$SETTINGS.bak.$(date +%Y%m%d%H%M%S)"
      cp "$SETTINGS" "$BACKUP"
      ok "已备份 → $BACKUP"

      # 用 node 合并
      TMP_HOOKS=$(mktemp)
      TMP_PERMS=$(mktemp)
      printf '%s\n' "$HOOKS_JSON" > "$TMP_HOOKS"
      [[ -f "$TEMPLATE" ]] && cp "$TEMPLATE" "$TMP_PERMS" || echo '{}' > "$TMP_PERMS"

      node -e '
        const fs = require("fs");
        const settings = process.argv[1];
        const hooksFile = process.argv[2];
        const permsFile = process.argv[3];

        const existing = JSON.parse(fs.readFileSync(settings, "utf8"));
        const incomingHooks = JSON.parse(fs.readFileSync(hooksFile, "utf8"));
        const incomingPerms = JSON.parse(fs.readFileSync(permsFile, "utf8"));

        // 替换 hooks
        existing.hooks = incomingHooks.hooks;

        // 仅当用户没有自定义 permissions 时注入
        const hasCustomPerms = existing.permissions
          && existing.permissions.allow
          && existing.permissions.allow.length > 10;
        if (!hasCustomPerms && incomingPerms.permissions) {
          existing.permissions = incomingPerms.permissions;
          console.log("  ✓ permissions 已注入");
        } else {
          console.log("  ℹ permissions 已有自定义配置，跳过");
        }

        fs.writeFileSync(settings, JSON.stringify(existing, null, 2) + "\n");
        console.log("  ✓ hooks 已写入 settings.json");
      ' "$SETTINGS" "$TMP_HOOKS" "$TMP_PERMS"

      rm -f "$TMP_HOOKS" "$TMP_PERMS"
    else
      # 无现有 settings.json，从模板创建
      if [[ -f "$TEMPLATE" ]]; then
        # 读取模板，注入 hooks
        node -e '
          const fs = require("fs");
          const template = JSON.parse(fs.readFileSync(process.argv[1], "utf8"));
          const hooks = JSON.parse(fs.readFileSync(process.argv[2], "utf8"));
          template.hooks = hooks.hooks;
          fs.writeFileSync(process.argv[3], JSON.stringify(template, null, 2) + "\n");
        ' "$TEMPLATE" <(printf '%s\n' "$HOOKS_JSON") "$SETTINGS"
      else
        printf '%s\n' "$HOOKS_JSON" > "$SETTINGS"
      fi
      ok "已创建 $SETTINGS"
    fi
  fi
fi

# ---- 完成 ----
echo ""
printf '\033[1;32m========================================\033[0m\n'
printf '\033[1;32m  安装完成！\033[0m\n'
printf '\033[1;32m========================================\033[0m\n'
echo ""
echo "下一步："
echo "  1. 重启 Claude Code"
echo "  2. 检查 ~/.claude/ 下的 CLAUDE.md、rules、skills、agents、hooks"
echo "  3. 试试 /plan 或 /tdd 命令"
echo ""
echo "如需重新安装：bash $CFG_ROOT/install-claude.sh"
echo "统一入口：bash $CFG_ROOT/install.sh claude"
echo "Codex 使用说明：直接使用仓库根目录的 AGENTS.md，不使用本安装脚本"
echo "如需卸载：rm -rf $CLAUDE_DIR/hooks $CLAUDE_DIR/rules/ $CLAUDE_DIR/skills/ $CLAUDE_DIR/agents/"
