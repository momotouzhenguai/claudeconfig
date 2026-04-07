# AGENTS.md -- 仓库维护指令

> 根目录 `AGENTS.md` 只约束本仓库维护工作，不是全局模板。Codex 全局模板在 `codex/AGENTS.md`，Claude 全局模板在 `claude/CLAUDE.md`。

## 结构

- `claude/`：Claude 专属配置
- `codex/`：Codex 专属配置
- 根目录：说明、安装入口、维护脚本、仓库级 TODO

## 维护规则

- 不要把平台专属文件放回根目录。
- 不要让 `codex/` 依赖 `claude/` 下的路径或术语。
- 目录结构已经能表达边界时，优先做减法，不要靠重复注释补救。
- 迁移方法论时，优先从 `claude/` 提炼到 `codex/`，不要做等价复制。

## 最低验证

修改安装或目录结构后，至少运行：

- `bash install.sh --help`
- `bash install.sh claude --dry-run`
- `bash install.sh codex --dry-run`
- `bash install.sh all --dry-run`
- `bash scripts/check-codex-isolation.sh`
- `bash scripts/check-claude-isolation.sh`
