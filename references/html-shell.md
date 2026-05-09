# HTML 基础外壳

生成最终 HTML 时，保留以下结构，再把使用到的模块 CSS 和 HTML 填入对应位置。

```html
<!doctype html>
<html lang="zh-CN">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>可导出 PNG 的 HTML 长图</title>
  <style id="export-style">
    :root {
      --c-page: #090A0C;
      --c-shell: #111318;
      --c-ink: #F7F2E8;
      --c-body: #B8BEC8;
      --c-muted: #6F7785;
      --c-accent: #7A8CFF;
      --c-accent-2: #36C5B2;
      --c-warn: #E9B44C;
      --c-cyan: #3AAFB9;
      --c-green: #63B37D;
      --c-red: #E06C75;
      --c-pink: #C084FC;
      --c-orange: #D99058;
    }
    body[data-theme="xiaomi-orange"] { --c-page: #F5F5F5; --c-shell: #FFFFFF; --c-ink: #191919; --c-body: #4B4B4B; --c-muted: #8A8A8A; --c-accent: #FF6900; --c-accent-2: #111111; --c-warn: #FF6900; --c-cyan: #FF6900; --c-green: #FF6900; --c-red: #FF6900; --c-pink: #FF6900; --c-orange: #FF6900; }
    body[data-theme="ocean-fog"] { --c-page: #E2E8F0; --c-shell: #FFFFFF; --c-ink: #0F172A; --c-body: #334155; --c-muted: #94A3B8; --c-accent: #0EA5A4; --c-accent-2: #0F766E; --c-warn: #F59E0B; --c-cyan: #0EA5A4; --c-green: #22C55E; --c-red: #DC2626; --c-pink: #8B5CF6; --c-orange: #F97316; }
    body[data-theme="retro-print"] { --c-page: #FEF3C7; --c-shell: #FFF7ED; --c-ink: #1F2937; --c-body: #374151; --c-muted: #A3A3A3; --c-accent: #0891B2; --c-accent-2: #F97316; --c-warn: #F97316; --c-cyan: #0891B2; --c-green: #15803D; --c-red: #B91C1C; --c-pink: #BE185D; --c-orange: #F97316; }
    body[data-theme="forest-copper"] { --c-page: #F8FAFC; --c-shell: #FFFFFF; --c-ink: #1F2937; --c-body: #374151; --c-muted: #64748B; --c-accent: #14532D; --c-accent-2: #0EA5A4; --c-warn: #B45309; --c-cyan: #0EA5A4; --c-green: #16A34A; --c-red: #B91C1C; --c-pink: #A21CAF; --c-orange: #B45309; }
    body[data-theme="navy-citrus"] { --c-page: #F8FAFC; --c-shell: #FFFFFF; --c-ink: #0B1F3B; --c-body: #334155; --c-muted: #64748B; --c-accent: #0B1F3B; --c-accent-2: #22C55E; --c-warn: #FDE047; --c-cyan: #0891B2; --c-green: #22C55E; --c-red: #EF4444; --c-pink: #7C3AED; --c-orange: #F97316; }
    * { box-sizing: border-box; }
    body { margin: 0; background: var(--c-page); color: var(--c-ink); font-family: "Noto Sans SC", "PingFang SC", "Microsoft YaHei", sans-serif; -webkit-font-smoothing: antialiased; user-select: none; }
    ::selection { background: #090A0C; color: #F7F2E8; }
    .toolbar { position: fixed; top: 20px; right: 20px; z-index: 9999; }
    .style-toolbar { position: fixed; top: 20px; left: 20px; z-index: 9999; }
    .export-btn, .style-btn { border: 1px solid var(--c-accent-2); border-radius: 12px; padding: 10px 18px; background: var(--c-accent); color: #FFFFFF; font-size: 14px; font-weight: 700; cursor: pointer; }
    .style-panel { position: absolute; top: 48px; left: 0; width: 180px; border: 1px solid var(--c-accent-2); border-radius: 12px; padding: 8px; background: var(--c-shell); }
    .style-panel[hidden] { display: none; }
    .style-option { display: block; width: 100%; border: 1px solid var(--c-muted); border-radius: 10px; padding: 10px 12px; background: var(--c-page); color: var(--c-ink); text-align: left; cursor: pointer; }
    .style-option + .style-option { margin-top: 8px; }
    .style-option.active { border-color: var(--c-accent); }
    .style-option span { display: block; font-size: 13px; font-weight: 800; }
    .style-option small { display: block; margin-top: 3px; color: var(--c-muted); font-size: 11px; font-weight: 700; }
    .page { width: 390px; margin: 0 auto; background: var(--c-shell); min-height: 100vh; overflow: hidden; }
    .capture { width: 390px; min-height: 100vh; padding: 40px 28px 60px; background: var(--c-shell); color: var(--c-ink); }
    .tone-violet { --tone: var(--c-accent); --tone-2: var(--c-accent-2); }
    .tone-blue { --tone: var(--c-accent-2); --tone-2: var(--c-cyan); }
    .tone-cyan { --tone: var(--c-cyan); --tone-2: var(--c-accent-2); }
    .tone-green { --tone: var(--c-green); --tone-2: var(--c-cyan); }
    .tone-red { --tone: var(--c-red); --tone-2: var(--c-orange); }
    .tone-pink { --tone: var(--c-pink); --tone-2: var(--c-accent); }
    .tone-orange { --tone: var(--c-orange); --tone-2: var(--c-warn); }
    .tone-amber { --tone: var(--c-warn); --tone-2: var(--c-orange); }
    body[data-theme="xiaomi-orange"] .tone-violet,
    body[data-theme="xiaomi-orange"] .tone-blue,
    body[data-theme="xiaomi-orange"] .tone-cyan,
    body[data-theme="xiaomi-orange"] .tone-green,
    body[data-theme="xiaomi-orange"] .tone-red,
    body[data-theme="xiaomi-orange"] .tone-pink,
    body[data-theme="xiaomi-orange"] .tone-orange,
    body[data-theme="xiaomi-orange"] .tone-amber { --tone: var(--c-accent); --tone-2: var(--c-accent); }
    /* Add module CSS from references/module-library.md here. */
  </style>
</head>
<body data-theme="dark-tech">
  <div class="style-toolbar">
    <button id="styleBtn" class="style-btn" type="button">视觉风格</button>
    <div id="stylePanel" class="style-panel" hidden>
      <button class="style-option active" type="button" data-theme-choice="dark-tech"><span>暗色科技</span><small>克制深底模板</small></button>
      <button class="style-option" type="button" data-theme-choice="xiaomi-orange"><span>小米橙</span><small>统一橙色强调</small></button>
      <button class="style-option" type="button" data-theme-choice="ocean-fog"><span>海雾青</span><small>清爽数据模板</small></button>
      <button class="style-option" type="button" data-theme-choice="retro-print"><span>复古印刷</span><small>杂志图文模板</small></button>
      <button class="style-option" type="button" data-theme-choice="forest-copper"><span>森林铜</span><small>报告分析模板</small></button>
      <button class="style-option" type="button" data-theme-choice="navy-citrus"><span>海军绿</span><small>商务高亮模板</small></button>
    </div>
  </div>
  <div class="toolbar"><button id="exportBtn" class="export-btn" type="button">导出图片</button></div>
  <main class="page">
    <article id="capture" class="capture">
      <!-- Add long-image content modules here. -->
    </article>
  </main>
  <!-- Add canvas export script from references/canvas-export.md here. -->
</body>
</html>
```
