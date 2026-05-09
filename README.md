# HTML PNG Exporter Skill

![Skill](https://img.shields.io/badge/Codex-Skill-111318?style=for-the-badge)
![Canvas](https://img.shields.io/badge/Export-Canvas%20PNG-7A8CFF?style=for-the-badge)
![Multi Agent](https://img.shields.io/badge/Multi--Agent-Ready-36C5B2?style=for-the-badge)
![Language](https://img.shields.io/badge/README-%E4%B8%AD%E6%96%87-FF6900?style=for-the-badge)

一个专门把内容做成“可预览、可切换视觉风格、可导出完整 PNG”的 HTML 长图技能。

[English README](README-EN.md)

## 它解决什么问题

你给 Agent 一段资料、笔记、报告、数据摘要或社媒内容，它会生成一个单文件 HTML。页面左上角可以切换视觉风格，右上角可以点击“导出图片”，直接下载完整长图 PNG。

它不是截图工具。它要求 Agent 在页面内用 Canvas 原生绘制 PNG，避免视口截图、`foreignObject`、远程渲染或图片加载链路造成的导出失败。

## 适合场景

- 图文总结、课程笔记、知识卡片
- 数据长图、指标解读、对比图
- 社媒分享图、朋友圈/小红书/公众号配图草稿
- 产品复盘、方案摘要、团队内部简报
- 任何“先给 HTML 预览，再由页面导出 PNG”的工作流

## 核心特性

- 单文件 HTML：本地打开即可预览。
- 完整 PNG 导出：按钮触发 Canvas 生成，不截当前视口。
- 多主题色板：暗色科技、小米橙、海雾青、复古印刷、森林铜、海军绿。
- 模块化排版：Header、Section、Card、Quote、Notice、Stats、Compare、Progress、List。
- 多 Agent 适配：Codex、Claude Code、OpenCode 和通用 `.agents/skills` 路径。
- 轻量入口：`SKILL.md` 只保留触发和流程，详细规范拆到 `references/` 按需读取。

## 一键安装

以下命令默认从当前 GitHub 仓库克隆并安装。

### Windows PowerShell

默认安装到 Codex：

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -Command "$repo='https://github.com/MakeBlackSheepGreat/html-png-exporter-skill.git'; $tmp=Join-Path $env:TEMP ('html-png-exporter-skill-' + [guid]::NewGuid()); git clone --depth 1 $repo $tmp; & (Join-Path $tmp 'install.ps1') -Agent codex"
```

安装到全部支持路径：

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -Command "$repo='https://github.com/MakeBlackSheepGreat/html-png-exporter-skill.git'; $tmp=Join-Path $env:TEMP ('html-png-exporter-skill-' + [guid]::NewGuid()); git clone --depth 1 $repo $tmp; & (Join-Path $tmp 'install.ps1') -Agent all"
```

### macOS / Linux

默认安装到 Codex：

```bash
tmp="$(mktemp -d)" && git clone --depth 1 https://github.com/MakeBlackSheepGreat/html-png-exporter-skill.git "$tmp" && bash "$tmp/install.sh" codex
```

安装到全部支持路径：

```bash
tmp="$(mktemp -d)" && git clone --depth 1 https://github.com/MakeBlackSheepGreat/html-png-exporter-skill.git "$tmp" && bash "$tmp/install.sh" all
```

### 已经克隆仓库时

```powershell
.\install.ps1 -Agent codex
.\install.ps1 -Agent claude
.\install.ps1 -Agent opencode
.\install.ps1 -Agent all
```

```bash
bash ./install.sh codex
bash ./install.sh claude
bash ./install.sh opencode
bash ./install.sh all
```

## 安装位置

| Agent | 安装命令参数 | 默认全局路径 |
| --- | --- | --- |
| Codex | `codex` | `~/.codex/skills/html-png-exporter/` |
| Claude Code | `claude` | `~/.claude/skills/html-png-exporter/` |
| OpenCode | `opencode` | `~/.config/opencode/skills/html-png-exporter/` |
| 通用 Agent | `agents` | `~/.agents/skills/html-png-exporter/` |
| 全部 | `all` | 同时复制到以上路径 |

安装后如果 Agent 没有立刻发现技能，重启对应 Agent。

## 使用方式

在支持技能的 Agent 中直接这样说：

```text
使用 $html-png-exporter，把下面内容做成可导出 PNG 的 HTML 长图：

主题：AI Agent 技能设计
要点：入口轻量、references 按需读取、Canvas 原生导出、多 Agent 可迁移
风格：海雾青
```

更自然的说法也可以触发：

```text
把这份会议纪要做成一张信息长图，先给我 HTML 预览，页面里要能导出完整 PNG。
```

## 项目结构

```text
html-png-exporter-skill/
|-- SKILL.md
|-- agents/
|   `-- openai.yaml
|-- references/
|   |-- visual-system.md
|   |-- html-shell.md
|   |-- module-library.md
|   |-- canvas-export.md
|   `-- skill-authoring-spec.md
|-- AGENTS.md
|-- MULTI_AGENT_ADAPTERS.md
|-- install.ps1
|-- install.sh
|-- README.md
`-- README-EN.md
```

## 设计思路

`SKILL.md` 是轻量入口，只告诉 Agent 什么时候用、怎么开始、必须遵守哪些硬约束。真正长的视觉色板、HTML 外壳、模块库和 Canvas 导出规则都放在 `references/`，这样每次触发时不会把全部细节一次性塞进上下文。

多 Agent 适配遵循一个原则：主入口保持通用，专属元数据放在专属文件里。Codex 的 UI 元数据在 `agents/openai.yaml`，Claude Code 和 OpenCode 直接读取同一份 `SKILL.md` 与 references。

完整适配细节见 [MULTI_AGENT_ADAPTERS.md](MULTI_AGENT_ADAPTERS.md)。

## 维护规范

- 修改技能行为时，优先更新 `SKILL.md` 和 `references/`。
- 修改视觉模块时，同时检查 CSS 预览和 Canvas 导出几何。
- 修改安装路径时，同步更新 `install.ps1`、`install.sh` 和 README。
- 不要把截图方案作为默认导出路径。
- 不要把单一 Agent 的专属字段写进通用 `SKILL.md` frontmatter。

基础校验：

```powershell
python C:\Users\876762330\.codex\skills\.system\skill-creator\scripts\quick_validate.py .
```

## 许可证

本项目使用 [MIT License](LICENSE) 开源。
