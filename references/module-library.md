# 模块库

只复制最终 HTML 实际使用到的模块。Header、Section Header、Card 默认必备；其他模块按内容选择。

## CSS

```css
.header { margin-bottom: 36px; }
.header-tag { display: inline-block; margin-bottom: 18px; padding: 6px 10px; border: 1px solid var(--c-accent); border-radius: 999px; color: var(--c-warn); font-size: 11px; font-weight: 800; }
h1 { margin: 0; color: var(--c-ink); font-size: 36px; line-height: 1.08; font-weight: 900; }
.header-sub { margin-top: 14px; color: var(--c-body); font-size: 15px; line-height: 1.75; font-weight: 500; }
.header-meta { display: grid; grid-template-columns: 1fr 1fr; gap: 10px; margin-top: 18px; color: var(--c-muted); font-size: 12px; font-weight: 700; }
.meta-item { display: flex; align-items: center; gap: 7px; }
.dot { width: 7px; height: 7px; border-radius: 50%; background: var(--c-accent-2); }
.section { margin-top: 34px; }
.section-header { display: grid; grid-template-columns: 76px 1fr; gap: 14px; align-items: end; margin-bottom: 16px; }
.section-number { color: var(--tone, var(--c-accent)); font-size: 54px; line-height: 0.9; font-weight: 900; }
.section-label { margin-bottom: 4px; color: var(--c-muted); font-size: 10px; font-weight: 800; }
.section-title { color: var(--c-ink); font-size: 24px; line-height: 1.2; font-weight: 900; }
.card { position: relative; overflow: hidden; border: 1px solid var(--tone, var(--c-accent)); border-radius: 14px; padding: 20px 18px; background: var(--c-page); }
.card::before { content: ""; position: absolute; top: 0; left: 0; right: 0; height: 3px; background: var(--tone, var(--c-accent)); }
.card + .card { margin-top: 14px; }
.card-title { margin-bottom: 10px; color: var(--c-ink); font-size: 17px; font-weight: 900; }
.card-body { color: var(--c-body); font-size: 14px; line-height: 1.85; font-weight: 500; }
.quote { margin-top: 14px; border-left: 4px solid var(--tone, var(--c-accent)); border-radius: 12px; padding: 18px 16px; background: var(--c-shell); color: var(--c-body); font-size: 14px; line-height: 1.8; }
.notice { margin-top: 14px; border-left: 3px solid var(--c-warn); border-radius: 8px; padding: 12px 14px; background: var(--c-page); color: var(--c-warn); font-size: 13px; line-height: 1.7; font-weight: 700; }
.divider { height: 1px; margin: 34px 0; background: var(--tone, var(--c-accent)); }
.stats-grid { display: grid; grid-template-columns: 1fr 1fr 1fr; gap: 10px; margin-top: 14px; }
.stat { border: 1px solid var(--tone, var(--c-accent)); border-radius: 14px; padding: 16px 10px; background: var(--c-page); text-align: center; }
.stat-value { margin-bottom: 4px; color: var(--c-warn); font-size: 24px; line-height: 1; font-weight: 900; }
.stat-label { color: var(--c-muted); font-size: 10px; font-weight: 700; }
.compare-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 10px; margin-top: 14px; }
.compare { border: 1px solid var(--tone-2, var(--c-accent-2)); border-radius: 14px; padding: 16px; background: var(--c-page); }
.compare-label { margin-bottom: 8px; color: var(--c-warn); font-size: 13px; font-weight: 800; }
.compare-body { color: var(--c-body); font-size: 13px; line-height: 1.7; }
.progress-row { display: flex; align-items: center; gap: 8px; margin-top: 14px; }
.progress-label { width: 70px; color: var(--c-body); font-size: 12px; font-weight: 700; }
.progress-track { flex: 1; height: 8px; border-radius: 4px; overflow: hidden; background: var(--c-page); }
.progress-fill { width: 70%; height: 100%; border-radius: 4px; background: var(--tone, var(--c-accent)); }
.progress-value { width: 42px; color: var(--c-warn); font-size: 12px; font-weight: 900; text-align: right; }
```

## Header

```html
<header class="header">
  <div class="header-tag">TOPIC · 主题分类</div>
  <h1>主标题</h1>
  <div class="header-sub">一句话概括背景、核心问题或主要结论。</div>
  <div class="header-meta">
    <div class="meta-item"><span class="dot"></span><span>信息 1</span></div>
    <div class="meta-item"><span class="dot"></span><span>信息 2</span></div>
  </div>
</header>
```

主标题不要超过 3 行。没有元信息时删除 `.header-meta`。

## Section Header

```html
<section class="section tone-violet">
  <div class="section-header">
    <div class="section-number">01</div>
    <div>
      <div class="section-label">OVERVIEW</div>
      <div class="section-title">章节标题</div>
    </div>
  </div>
  <!-- Section modules. -->
</section>
```

编号使用两位数；英文标签用一个短词；中文标题不超过 12 个字。

## Card

```html
<div class="card">
  <div class="card-title">内容卡片标题</div>
  <div class="card-body">正文内容放在这里。保持短句、强层级、可扫描。</div>
</div>
```

一个 Card 只表达一个主题。不要在 Card 内再嵌套 Card。

## Quote

```html
<div class="quote">
  引用内容或关键判断放在这里。
</div>
```

引用不超过 3 行，需要来源时在末尾短句标注。

## Notice

```html
<div class="notice">
  重点提示：这里放风险、限制、结论或行动建议。
</div>
```

只放最重要的信息。不要连续堆多个 Notice。

## Stats Grid

```html
<div class="stats-grid">
  <div class="stat">
    <div class="stat-value">8</div>
    <div class="stat-label">指标一</div>
  </div>
  <div class="stat">
    <div class="stat-value">70%</div>
    <div class="stat-label">指标二</div>
  </div>
  <div class="stat">
    <div class="stat-value">3</div>
    <div class="stat-label">指标三</div>
  </div>
</div>
```

展示 2 到 3 个核心指标，标签不超过 6 个字。

## Compare Grid

```html
<div class="compare-grid">
  <div class="compare">
    <div class="compare-label">方案 A</div>
    <div class="compare-body">放置反例、风险或低效方案。</div>
  </div>
  <div class="compare">
    <div class="compare-label">方案 B</div>
    <div class="compare-body">放置推荐方案、收益或更优路径。</div>
  </div>
</div>
```

左右文本长度尽量接近。不要用表格替代 Compare Grid。

## Progress Row

```html
<div class="progress-row">
  <div class="progress-label">进度</div>
  <div class="progress-track"><div class="progress-fill" style="width:70%"></div></div>
  <div class="progress-value">70%</div>
</div>
```

只改 `width` 百分比和右侧数值。

## List

```html
<div class="card">
  <div class="card-title">要点清单</div>
  <div class="card-body">
    <div>1. 第一条要点</div>
    <div>2. 第二条要点</div>
    <div>3. 第三条要点</div>
  </div>
</div>
```

列表保持 3 到 6 条；超过 6 条拆成两个 Card。

## 组合范式

- 图文总结：Header -> Section Header -> Card -> Quote -> Notice -> Divider -> Section Header -> List
- 数据解读：Header -> Section Header -> Stats Grid -> Card -> Progress Row -> Divider -> Section Header -> Compare Grid -> Notice
- 课程笔记：Header -> Section Header -> Card -> List -> Quote，重复章节结构直到内容结束
- 方案对比：Header -> Section Header -> Compare Grid -> Card -> Stats Grid -> Notice
