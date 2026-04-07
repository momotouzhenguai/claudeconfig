# TODO

当前没有未完成的仓库级 TODO。

## 已完成的收尾项

- 根目录 [AGENTS.md](/root/claudeconfig/AGENTS.md) 已压缩为仓库维护指令，不再像全局模板。
- 已补一致性检查脚本：
  - [check-codex-isolation.sh](/root/claudeconfig/scripts/check-codex-isolation.sh)
  - [check-claude-isolation.sh](/root/claudeconfig/scripts/check-claude-isolation.sh)
- 已补统一安装验证脚本：
  - [validate-install.sh](/root/claudeconfig/scripts/validate-install.sh)
- 已补最小 CI：
  - [validate-config.yml](/root/claudeconfig/.github/workflows/validate-config.yml)

## 当前环境约束

- 根目录 [`.codex`](/root/claudeconfig/.codex) 当前是一个单独的只读挂载点，无法在当前环境中删除或改造成目录。逻辑上它已经不再承担仓库级配置语义；如未来切换到可写文件系统，再决定是否彻底移除。
