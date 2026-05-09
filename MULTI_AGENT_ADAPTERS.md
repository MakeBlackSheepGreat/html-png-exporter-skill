# 多 Agent 适配规范

本规范用于让 `html-png-exporter` 在 Codex、Claude Code、OpenCode 和通用 Agent 项目中保持同一套行为：触发条件一致、目录结构一致、导出约束一致、维护成本可控。

## 适配目标

- 同一份 `SKILL.md` 可复制到不同 Agent 的技能目录。
- 主入口只使用通用 frontmatter：`name` 和 `description`。
- 详细行为放入 `references/`，由 Agent 在触发后按需读取。
- 安装脚本只复制运行时文件：`SKILL.md`、`references/`、`agents/`。
- 不把单一 Agent 的专属字段写进通用 `SKILL.md`。

## 运行时文件

```text
html-png-exporter/
|-- SKILL.md
|-- agents/
|   `-- openai.yaml
`-- references/
    |-- visual-system.md
    |-- html-shell.md
    |-- module-library.md
    |-- canvas-export.md
    `-- skill-authoring-spec.md
```

`README.md`、`README-EN.md`、安装脚本和适配文档属于 GitHub 仓库说明，不是技能运行时必需文件。

## 发现路径矩阵

| Agent | 推荐全局路径 | 项目级路径 | 说明 |
| --- | --- | --- | --- |
| Codex | `~/.codex/skills/html-png-exporter/` | `.agents/skills/html-png-exporter/` | `agents/openai.yaml` 用于 Codex UI 元数据；核心触发依赖 `SKILL.md` frontmatter。 |
| Claude Code | `~/.claude/skills/html-png-exporter/` | `.claude/skills/html-png-exporter/` | 保持 `SKILL.md` 和 references 同级；不要依赖 Codex 专属 UI 元数据。 |
| OpenCode | `~/.config/opencode/skills/html-png-exporter/` | `.opencode/skills/html-png-exporter/` | OpenCode 也可读取 `.claude/skills` 与 `.agents/skills`，但推荐使用原生路径。 |
| 通用 Agent | `~/.agents/skills/html-png-exporter/` | `.agents/skills/html-png-exporter/` | 作为跨工具共享路径，适合团队仓库。 |

## Frontmatter 策略

统一使用：

```yaml
---
name: html-png-exporter
description: 制作可视化长图 HTML，并在页面右上角提供“导出图片”按钮生成完整 PNG。适用于用户要求做成长图、信息长图、图文总结、数据长图、课程笔记长图、对比图、社媒分享图，或要求先给 HTML 预览再由页面运行导出图片的场景。
---
```

不要在通用入口中加入 `allowed-tools`、`license`、`compatibility`、`version` 等字段。原因是不同 Agent 对扩展字段的解析方式不同；入口越保守，越容易被多平台稳定识别。

如果未来要给某个 Agent 增加专属字段，使用 adapter 文件或生成脚本派生，不直接改主 `SKILL.md`。

## Codex 适配

安装：

```powershell
.\install.ps1 -Agent codex
```

或：

```bash
./install.sh codex
```

行为要求：

- `~/.codex/skills/html-png-exporter/SKILL.md` 是主入口。
- `agents/openai.yaml` 只承载展示名、短描述和默认 prompt。
- 触发后必须读取 references；不要把全部模板重新塞回 `SKILL.md`。
- 修改 `SKILL.md` 后运行基础校验。

## Claude Code 适配

安装：

```powershell
.\install.ps1 -Agent claude
```

或：

```bash
./install.sh claude
```

目录可以放在全局 `~/.claude/skills/html-png-exporter/`，也可以放在项目 `.claude/skills/html-png-exporter/`。Claude Code 项目内还可以使用 `CLAUDE.md` 写仓库协作规则，但不要把长图制作流程重复写进 `CLAUDE.md`，否则会和技能入口冲突。

建议调用方式：

```text
Use the html-png-exporter skill to turn the following notes into a shareable long-image HTML with an export button.
```

## OpenCode 适配

安装：

```powershell
.\install.ps1 -Agent opencode
```

或：

```bash
./install.sh opencode
```

推荐路径是 `~/.config/opencode/skills/html-png-exporter/` 或项目 `.opencode/skills/html-png-exporter/`。如果团队已经统一使用 `.agents/skills` 或 `.claude/skills`，OpenCode 也可以共享同一份技能目录。

建议调用方式：

```text
Use $html-png-exporter to create a local HTML long image. Keep the export button outside the capture area and verify Canvas export.
```

## 通用 `.agents/skills` 适配

当一个仓库被多个 Agent 协作维护时，推荐项目级放置：

```text
.agents/
`-- skills/
    `-- html-png-exporter/
        |-- SKILL.md
        `-- references/
```

这样 Codex、OpenCode 和部分自定义 Agent 可以共享同一份说明。Claude Code 若不读取 `.agents/skills`，则用安装脚本复制到 `.claude/skills`。

## 回归测试 Prompt

用以下请求测试不同 Agent 的行为是否一致：

```text
使用 html-png-exporter，把下面内容做成可导出 PNG 的 HTML 长图：

主题：AI Agent 技能设计
要点：入口轻量、references 按需读取、Canvas 原生导出、多 Agent 可迁移
风格：海雾青
```

验收标准：

- 生成单文件 HTML。
- 右上角存在“导出图片”按钮。
- 左上角存在“视觉风格”按钮。
- `.capture` 宽度为 `390px`。
- 导出逻辑使用 Canvas 原生绘制，不是截图。
- 点击按钮能下载完整 PNG。

## 新 Agent 接入清单

1. 确认该 Agent 是否识别 `SKILL.md` frontmatter。
2. 确认技能目录是否要求固定路径。
3. 保持主入口只使用 `name` 和 `description`。
4. 把专属元数据放在 Agent 自己的 adapter 文件中。
5. 安装后用回归测试 Prompt 跑一次完整生成和导出。
6. 若 Agent 不支持 references 自动读取，在调用 prompt 中明确要求读取 `references/`。
