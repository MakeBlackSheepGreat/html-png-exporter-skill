---
name: html-png-exporter
description: 制作可视化长图 HTML，并在页面右上角提供“导出图片”按钮生成完整 PNG。适用于用户要求做成长图、信息长图、图文总结、数据长图、课程笔记长图、对比图、社媒分享图，或要求先给 HTML 预览再由页面运行导出图片的场景。
---

# HTML 长图制作器

## 任务定位

生成一个可本地打开的单文件 HTML 长图页面，并在页面右上角放置“导出图片”按钮。用户打开 HTML 后点击按钮，应由页面内置 Canvas 导出完整长图 PNG，而不是依赖视口截图、远程服务或浏览器截图快捷键。

默认交付 HTML 文件路径或可点击本地链接。除非用户明确要求，不要额外生成 PNG 文件；PNG 由用户在页面里点击按钮生成。

## 执行流程

1. 分析用户资料，整理信息层级：主题、章节、要点、细节、结论。
2. 选择最少但完整的模块组合：Header、Section Header、Card、Quote、Notice、Stats、Compare、Progress、List、Divider。
3. 读取 [references/visual-system.md](references/visual-system.md)，确定主题色板、tone class、字号和版式约束。
4. 读取 [references/html-shell.md](references/html-shell.md)，复制基础 HTML 外壳、主题切换按钮、导出按钮和全局 CSS 变量。
5. 读取 [references/module-library.md](references/module-library.md)，只复制实际使用到的 CSS 与 HTML 模块。
6. 读取 [references/canvas-export.md](references/canvas-export.md)，实现与页面预览一致的 Canvas 原生绘制和 PNG 下载。
7. 保存 HTML 到当前工作目录或用户指定目录，并实际检查预览和导出链路。

## 生成规则

- 必须保留 `<article id="capture" class="capture">...</article>` 作为长图内容容器。
- 必须把导出按钮和视觉风格按钮放在 `.capture` 外部，避免被导入 PNG。
- 必须使用纯色 HEX token，不要新增渐变、半透明色、阴影色、滤镜色或临时颜色。
- 必须让 CSS 预览和 Canvas 导出使用同一组主题色板。
- 每个章节必须从 Section Header 开始，并带一个 tone class。
- 不要从空白 HTML 临时重写整套结构；按 references 中的外壳、模块和导出器装配。
- 内容不足时，先基于已有信息完成可用版本，不要停在空泛询问。

## 导出策略

优先使用“模块数据 -> Canvas 原生绘制 -> `canvas.toBlob()` 下载 PNG”的方案。不要默认使用 `foreignObject`、`html2canvas`、`dom-to-image`、`getDisplayMedia`、Playwright 截图、浏览器截图或远程渲染服务。

如果用户明确允许引入依赖，也要说明兼容性风险；默认仍按本技能的 Canvas 原生方案实现。

## 验收清单

- 本地打开 HTML，长图可滚动查看。
- 点击“导出图片”，实际下载完整 PNG，而不是当前视口截图。
- PNG 与页面预览在主题、章节头对齐、卡片圆角、文本换行和模块间距上保持一致。
- 页面中使用的 HEX 颜色都来自登记色板。
- 输出中没有文字裁切、模块重叠、资源缺失或无法导出的问题。

## 维护者参考

- 更新本技能本体时，遵守 [references/skill-authoring-spec.md](references/skill-authoring-spec.md)。
- 为 Claude Code、OpenCode、Codex 或通用 Agent 分发时，遵守 [MULTI_AGENT_ADAPTERS.md](MULTI_AGENT_ADAPTERS.md)。
