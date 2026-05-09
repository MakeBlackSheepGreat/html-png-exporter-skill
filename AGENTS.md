# Agent 工作规范

本仓库维护 `html-png-exporter` 技能。任何 Agent 修改本仓库时，先遵守以下规则。

## 核心目标

- `SKILL.md` 保持轻量，只做触发入口和执行导航。
- 详细视觉、模块、Canvas 和制作规范放在 `references/`。
- 不为单一 Agent 污染通用 `SKILL.md` frontmatter。
- 安装脚本只复制技能运行时文件，不把 README 当作运行时依赖。

## 文件边界

- 修改技能行为：优先改 `SKILL.md` 和 `references/`。
- 修改安装体验：改 `install.ps1`、`install.sh` 和 README。
- 修改跨 Agent 策略：改 `MULTI_AGENT_ADAPTERS.md`。
- 修改 Codex UI 展示：改 `agents/openai.yaml`。

## 校验要求

每次改动后至少检查：

- `SKILL.md` frontmatter 只有 `name` 和 `description`。
- `SKILL.md` 中引用的 references 文件都存在。
- 安装脚本复制 `SKILL.md`、`references/`、`agents/`。
- README 的安装命令与脚本参数一致。
- Canvas 导出约束没有退化成截图方案。
