# TODO

当前没有未完成的仓库级 TODO。

## 已完成的收尾项

- 根目录 [AGENTS.md](AGENTS.md) 已压缩为仓库维护指令，不再像全局模板。
- 已补一致性检查脚本：
  - [check-codex-isolation.sh](scripts/check-codex-isolation.sh)
  - [check-claude-isolation.sh](scripts/check-claude-isolation.sh)
- 已补统一安装验证脚本：
  - [validate-install.sh](scripts/validate-install.sh)
- 已补最小 CI：
  - [validate-config.yml](.github/workflows/validate-config.yml)
- 已修复 [install-claude.sh](install-claude.sh) 在全新环境首次安装时未先创建 `~/.claude/` 的问题。
- 已把 [validate-install.sh](scripts/validate-install.sh) 扩成真实安装回归：
  - 覆盖 Claude 首次安装
  - 覆盖 Claude 重复安装不破坏已有本地改动
  - 覆盖 Codex 安装落点
  - 覆盖 Codex 重复安装时的技能目录备份
- 已明确安装覆盖策略，并写入 [README.md](README.md)。
- 已收紧 [install-codex.sh](install-codex.sh) 的替换逻辑：
  - 目标内容不同先备份
  - 再替换托管文件和技能目录
  - 不再无声吃掉现有技能目录里的额外内容
- 已把 [claude/agents](claude/agents) 中缺失的 agent 迁移到 [codex/agents](codex/agents)：
  - 新增 `build-error-resolver`、`code-reviewer`、`cpp-build-resolver`、`cpp-reviewer`
  - 新增 `database-reviewer`、`doc-updater`、`e2e-runner`、`loop-operator`
  - 新增 `go-build-resolver`、`go-reviewer`、`java-build-resolver`、`java-reviewer`
  - 新增 `python-reviewer`、`user-test`
  - 全部统一为 Codex `*.toml` 格式
- 已去掉 [codex/config.toml](codex/config.toml) 里的机器特定项目 trust 模板项，避免把 `/root/claudeconfig` 这种路径写进全局配置。
- 已把 [install-codex.sh](install-codex.sh) 改成对 `config.toml` 做受控合并：
  - 仓库托管键会按模板更新
  - 用户自定义键和未知段会保留
  - 不再因整文件覆盖丢掉本地额外配置
- 已补 [check-codex-agent-manifest.sh](scripts/check-codex-agent-manifest.sh) 检查 `codex/AGENTS.md` 和 `codex/agents/*.toml` 的 agent 清单一致性。
- 已把 [README.md](README.md) 和 [TODO.md](TODO.md) 的仓库内绝对路径链接改成相对路径。

## 当前环境约束

- 根目录 [`.codex`](.codex) 当前是一个单独的只读挂载点，无法在当前环境中删除或改造成目录。逻辑上它已经不再承担仓库级配置语义；如未来切换到可写文件系统，再决定是否彻底移除。
