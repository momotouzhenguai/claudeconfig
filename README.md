# claudeconfig

这个仓库维护两套**全局配置**：

- [claude/](claude/)：Claude 专属配置
- [codex/](codex/)：Codex 专属配置

根目录只保留仓库级内容：说明、安装入口、维护脚本和 [TODO.md](TODO.md)。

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

## 重复安装与覆盖策略

### Claude

- 首次安装会自动创建 `~/.claude/`
- 重复安装默认尽量不覆盖已有内容：
  - 已有 `CLAUDE.md` 跳过
  - 已有且不同的 `rules/*.md` 跳过
  - 已有 `skills/`、`agents/` 目录跳过
- `hooks` 脚本会按仓库版本刷新
- 如果存在 `settings.json`，会先备份，再只更新 `hooks`，并尽量保留已有 `permissions`

### Codex

- `~/.codex/AGENTS.md`、`config.toml`、`rules/`、`agents/`、`$HOME/.agents/skills/` 视为仓库托管内容
- 重复安装时，如果目标内容不同，会先备份成 `*.bak.<timestamp>`，再替换
- 这意味着：
  - 仓库托管文件会跟随仓库版本更新
  - 用户本地旧内容不会被无声删掉，而是保留在备份里
- 旧版 `linus-*` 技能目录仍会被清理，因为它们属于历史命名残留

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

- [check-codex-isolation.sh](scripts/check-codex-isolation.sh)
  检查 `codex/` 下是否误出现 Claude 术语或路径
- [check-claude-isolation.sh](scripts/check-claude-isolation.sh)
  检查 `claude/` 下是否误依赖 Codex 专属结构
- [validate-install.sh](scripts/validate-install.sh)
  统一验证 shell 语法、`--dry-run`、真实安装到临时目录、重复安装回归和隔离检查

## CI

- [validate-config.yml](.github/workflows/validate-config.yml)
  在 `push` 和 `pull_request` 时自动运行隔离检查与安装验证

## 迁移状态

高价值、可复用的方法论文档已经基本迁移为 Codex 技能。`claude/` 下原始文档保留为：

- Claude 侧运行时配置
- 迁移参考
- 历史来源

现在只有少数真正容易误解的文件仍保留显式提示：

- [claude/rules/common/agents.md](claude/rules/common/agents.md)
- [claude/rules/common/hooks.md](claude/rules/common/hooks.md)

## 规则

- 平台专属内容只放在对应目录下
- 根目录不承担平台配置语义
- 新增方法论时，优先从 `claude/` 提炼到 `codex/`
- 不做等价复制，不靠重复注释维持边界
