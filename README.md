# claudeconfig

这个仓库维护两套**全局配置**：

- [claude/](/root/claudeconfig/claude)：Claude 专属配置
- [codex/](/root/claudeconfig/codex)：Codex 专属配置

根目录只保留仓库级内容：说明、安装入口、维护脚本和 [TODO.md](/root/claudeconfig/TODO.md)。

## 安装

统一入口：

```bash
bash install.sh --help
bash install.sh claude
bash install.sh codex
bash install.sh all
```

也保留兼容入口：

```bash
bash install-claude.sh
bash install-codex.sh
```

支持 `--dry-run`。

## 目录语义

### Claude

- 安装源目录：`claude/`
- 安装目标：`~/.claude/`
- 主要内容：
  - `CLAUDE.md`
  - `rules/`
  - `skills/`
  - `agents/`
  - `hooks/`
  - `settings-template.json`

### Codex

- 安装源目录：`codex/`
- 安装目标：
  - `~/.codex/`
  - `$HOME/.agents/skills/`
- 主要内容：
  - `AGENTS.md`
  - `config.toml`
  - `rules/default.rules`
  - `agents/*.toml`
  - `skills/*/SKILL.md`

## 维护脚本

- [check-codex-isolation.sh](/root/claudeconfig/scripts/check-codex-isolation.sh)
  检查 `codex/` 下是否误出现 Claude 术语或路径
- [check-claude-isolation.sh](/root/claudeconfig/scripts/check-claude-isolation.sh)
  检查 `claude/` 下是否误依赖 Codex 专属结构
- [validate-install.sh](/root/claudeconfig/scripts/validate-install.sh)
  统一验证安装入口和隔离检查

## CI

- [validate-config.yml](/root/claudeconfig/.github/workflows/validate-config.yml)
  在 `push` 和 `pull_request` 时自动运行隔离检查与安装验证

## 迁移状态

高价值、可复用的方法论文档已经基本迁移为 Codex 技能。`claude/` 下原始文档保留为：

- Claude 侧运行时配置
- 迁移参考
- 历史来源

现在只有少数真正容易误解的文件仍保留显式提示：

- [claude/rules/common/agents.md](/root/claudeconfig/claude/rules/common/agents.md)
- [claude/rules/common/hooks.md](/root/claudeconfig/claude/rules/common/hooks.md)

## 规则

- 平台专属内容只放在对应目录下
- 根目录不承担平台配置语义
- 新增方法论时，优先从 `claude/` 提炼到 `codex/`
- 不做等价复制，不靠重复注释维持边界
