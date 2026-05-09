# 视觉系统规范

## 基础风格

默认生成 390px 手机长图，强调清晰层级、强标题、短句正文、模块化卡片和可导出的完整 PNG。视觉应像社媒信息长图，而不是网页落地页。

## 主题色板

每个主题使用 13 个纯色 HEX token。不要使用渐变、`rgba`、`hsla`、透明色、阴影色、滤镜色或混合模式。新增主题时，CSS 变量和 Canvas `THEME_PALETTES` 必须同名同步。

### 暗色科技 `dark-tech`

| Token | HEX | 用途 |
| --- | --- | --- |
| `--c-page` | `#090A0C` | 页面背景、深色卡片底 |
| `--c-shell` | `#111318` | 长图主体背景 |
| `--c-ink` | `#F7F2E8` | 主标题、关键文字 |
| `--c-body` | `#B8BEC8` | 正文 |
| `--c-muted` | `#6F7785` | 辅助文字 |
| `--c-accent` | `#7A8CFF` | 主强调 |
| `--c-accent-2` | `#36C5B2` | 次强调 |
| `--c-warn` | `#E9B44C` | 警示、关键数字 |
| `--c-cyan` | `#3AAFB9` | 信息点 |
| `--c-green` | `#63B37D` | 正向结果 |
| `--c-red` | `#E06C75` | 风险 |
| `--c-pink` | `#C084FC` | 观点 |
| `--c-orange` | `#D99058` | 流程变化 |

### 小米橙 `xiaomi-orange`

| Token | HEX | 用途 |
| --- | --- | --- |
| `--c-page` | `#F5F5F5` | 页面背景 |
| `--c-shell` | `#FFFFFF` | 长图主体背景 |
| `--c-ink` | `#191919` | 主标题、关键文字 |
| `--c-body` | `#4B4B4B` | 正文 |
| `--c-muted` | `#8A8A8A` | 辅助文字 |
| `--c-accent` | `#FF6900` | 主强调 |
| `--c-accent-2` | `#111111` | 次强调 |
| `--c-warn` | `#FF6900` | 警示、关键数字 |
| `--c-cyan` | `#FF6900` | 信息点 |
| `--c-green` | `#FF6900` | 正向结果 |
| `--c-red` | `#FF6900` | 风险 |
| `--c-pink` | `#FF6900` | 观点 |
| `--c-orange` | `#FF6900` | 流程变化 |

小米橙是单色主题，所有 tone class 在 CSS 和 Canvas 中都输出 `#FF6900`。

### 海雾青 `ocean-fog`

| Token | HEX |
| --- | --- |
| `--c-page` | `#E2E8F0` |
| `--c-shell` | `#FFFFFF` |
| `--c-ink` | `#0F172A` |
| `--c-body` | `#334155` |
| `--c-muted` | `#94A3B8` |
| `--c-accent` | `#0EA5A4` |
| `--c-accent-2` | `#0F766E` |
| `--c-warn` | `#F59E0B` |
| `--c-cyan` | `#0EA5A4` |
| `--c-green` | `#22C55E` |
| `--c-red` | `#DC2626` |
| `--c-pink` | `#8B5CF6` |
| `--c-orange` | `#F97316` |

### 复古印刷 `retro-print`

| Token | HEX |
| --- | --- |
| `--c-page` | `#FEF3C7` |
| `--c-shell` | `#FFF7ED` |
| `--c-ink` | `#1F2937` |
| `--c-body` | `#374151` |
| `--c-muted` | `#A3A3A3` |
| `--c-accent` | `#0891B2` |
| `--c-accent-2` | `#F97316` |
| `--c-warn` | `#F97316` |
| `--c-cyan` | `#0891B2` |
| `--c-green` | `#15803D` |
| `--c-red` | `#B91C1C` |
| `--c-pink` | `#BE185D` |
| `--c-orange` | `#F97316` |

### 森林铜 `forest-copper`

| Token | HEX |
| --- | --- |
| `--c-page` | `#F8FAFC` |
| `--c-shell` | `#FFFFFF` |
| `--c-ink` | `#1F2937` |
| `--c-body` | `#374151` |
| `--c-muted` | `#64748B` |
| `--c-accent` | `#14532D` |
| `--c-accent-2` | `#0EA5A4` |
| `--c-warn` | `#B45309` |
| `--c-cyan` | `#0EA5A4` |
| `--c-green` | `#16A34A` |
| `--c-red` | `#B91C1C` |
| `--c-pink` | `#A21CAF` |
| `--c-orange` | `#B45309` |

### 海军绿 `navy-citrus`

| Token | HEX |
| --- | --- |
| `--c-page` | `#F8FAFC` |
| `--c-shell` | `#FFFFFF` |
| `--c-ink` | `#0B1F3B` |
| `--c-body` | `#334155` |
| `--c-muted` | `#64748B` |
| `--c-accent` | `#0B1F3B` |
| `--c-accent-2` | `#22C55E` |
| `--c-warn` | `#FDE047` |
| `--c-cyan` | `#0891B2` |
| `--c-green` | `#22C55E` |
| `--c-red` | `#EF4444` |
| `--c-pink` | `#7C3AED` |
| `--c-orange` | `#F97316` |

## Tone class

使用 `.tone-violet`、`.tone-blue`、`.tone-cyan`、`.tone-green`、`.tone-red`、`.tone-pink`、`.tone-orange`、`.tone-amber`。相邻章节不要重复同一个 tone。Section Header、Card 边框、Card 顶部条、Quote 左边线、Stats 边框、Compare 边框、Progress 填充条都继承当前 section 的 `--tone` 或 `--tone-2`。

## 版式基准

- `.capture` 宽度固定 `390px`，最小高度 `100vh`，内边距 `40px 28px 60px`。
- 主标题 `32px` 到 `40px`，章节标题 `22px` 到 `26px`，正文 `14px` 到 `16px`。
- 字体使用 `"Noto Sans SC", "PingFang SC", "Microsoft YaHei", sans-serif`，不要依赖远程字体。
- 卡片圆角固定 `14px`，小组件圆角 `8px` 到 `12px`。
- 不使用 emoji 作为主要视觉元素；需要符号时使用纯文本、CSS 形状或内联 SVG。
