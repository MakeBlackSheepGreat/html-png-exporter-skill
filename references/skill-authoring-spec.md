# SKILL.md 制作规范

## 入口原则

`SKILL.md` 是触发入口，不是完整手册。入口只保留任务定位、执行流程、硬约束、验收清单和 references 导航。详细模板、长代码、兼容性说明和维护规范拆到同级文件。

## Frontmatter

只保留跨 Agent 最稳的字段：

```yaml
---
name: html-png-exporter
description: 制作可视化长图 HTML，并在页面右上角提供“导出图片”按钮生成完整 PNG。适用于用户要求做成长图、信息长图、图文总结、数据长图、课程笔记长图、对比图、社媒分享图，或要求先给 HTML 预览再由页面运行导出图片的场景。
---
```

规则：

- `name` 必须与技能目录名一致，使用小写字母、数字和单个连字符。
- `description` 同时写清楚“做什么”和“什么时候用”，不要只写口号。
- 不在主 frontmatter 中加入只被单一 Agent 识别的字段，避免降低通用兼容性。
- 如果某个 Agent 支持扩展字段，用适配文档说明，不直接污染通用入口。

## 正文结构

推荐顺序：

1. 任务定位：一句话定义结果物和边界。
2. 执行流程：从理解内容到验证交付的步骤。
3. 生成规则：必须遵守的结构、视觉和导出约束。
4. 导出策略：明确禁止截图链路，优先 Canvas 原生导出。
5. 验收清单：让 Agent 在交付前自查。
6. 维护者参考：指向 references 和适配文档。

## Progressive disclosure

- `SKILL.md` 尽量控制在 150 行以内，绝不超过 500 行。
- 代码骨架、色板表、模块库和平台适配信息放在 `references/` 或独立文档。
- `SKILL.md` 必须明确说明何时读取哪个 reference。
- Reference 文件一层直达，不做多级跳转。
- 一个 reference 只承载一个主题，避免把视觉、安装、Canvas、Agent 适配混在一起。

## 编写风格

- 使用命令式短句，避免背景叙述和营销语。
- 多写硬约束，少写常识解释。
- 只保留能改变 Agent 行为的信息。
- 示例要完整可复制，不能只给伪代码片段。
- 同一事实只放一个地方，避免 `SKILL.md` 和 reference 内容打架。

## 质量门槛

- YAML frontmatter 可解析。
- 所有 reference 链接存在。
- 技能目录可复制到 Codex、Claude Code、OpenCode 或 `.agents/skills`。
- 入口说明能让 Agent 生成可打开、可导出、可验证的 HTML。
- 修改模块 CSS 时，同步修改 Canvas 几何规则。
