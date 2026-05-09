# Canvas 导出规范

## 核心策略

导出必须在 HTML 页面内运行，使用 Canvas 原生绘制生成完整 PNG。不要用截图方案替代导出。不要默认使用 `foreignObject`、`html2canvas`、`dom-to-image` 或远程渲染服务。

## 导出脚本骨架

生成实际 HTML 时保留这些结构：`THEME_PALETTES`、`downloadBlob`、`setFont`、`wrapText`、`textBlock`、`roundRect`、`render`、`exportImage`、`setTheme`。`render` 内按实际模块调用绘制函数。

```html
<script>
  const SCALE = 3;
  const FILENAME = "long-image.png";
  const EXPORT_WIDTH = 390;
  const PAD_X = 28;
  const PAD_TOP = 40;
  const PAD_BOTTOM = 60;
  const CONTENT_W = EXPORT_WIDTH - PAD_X * 2;
  const THEME_PALETTES = {
    "dark-tech": { page: "#090A0C", shell: "#111318", ink: "#F7F2E8", body: "#B8BEC8", muted: "#6F7785", violet: "#7A8CFF", blue: "#36C5B2", amber: "#E9B44C", cyan: "#3AAFB9", green: "#63B37D", red: "#E06C75", pink: "#C084FC", orange: "#D99058" },
    "xiaomi-orange": { page: "#F5F5F5", shell: "#FFFFFF", ink: "#191919", body: "#4B4B4B", muted: "#8A8A8A", violet: "#FF6900", blue: "#111111", amber: "#FF6900", cyan: "#FF6900", green: "#FF6900", red: "#FF6900", pink: "#FF6900", orange: "#FF6900" },
    "ocean-fog": { page: "#E2E8F0", shell: "#FFFFFF", ink: "#0F172A", body: "#334155", muted: "#94A3B8", violet: "#0EA5A4", blue: "#0F766E", amber: "#F59E0B", cyan: "#0EA5A4", green: "#22C55E", red: "#DC2626", pink: "#8B5CF6", orange: "#F97316" },
    "retro-print": { page: "#FEF3C7", shell: "#FFF7ED", ink: "#1F2937", body: "#374151", muted: "#A3A3A3", violet: "#0891B2", blue: "#F97316", amber: "#F97316", cyan: "#0891B2", green: "#15803D", red: "#B91C1C", pink: "#BE185D", orange: "#F97316" },
    "forest-copper": { page: "#F8FAFC", shell: "#FFFFFF", ink: "#1F2937", body: "#374151", muted: "#64748B", violet: "#14532D", blue: "#0EA5A4", amber: "#B45309", cyan: "#0EA5A4", green: "#16A34A", red: "#B91C1C", pink: "#A21CAF", orange: "#B45309" },
    "navy-citrus": { page: "#F8FAFC", shell: "#FFFFFF", ink: "#0B1F3B", body: "#334155", muted: "#64748B", violet: "#0B1F3B", blue: "#22C55E", amber: "#FDE047", cyan: "#0891B2", green: "#22C55E", red: "#EF4444", pink: "#7C3AED", orange: "#F97316" }
  };
  let activeTheme = document.body.dataset.theme || "dark-tech";
  let COLORS = THEME_PALETTES[activeTheme] || THEME_PALETTES["dark-tech"];

  function downloadBlob(blob, filename) {
    const url = URL.createObjectURL(blob);
    const link = document.createElement("a");
    link.href = url;
    link.download = filename;
    document.body.appendChild(link);
    link.click();
    link.remove();
    setTimeout(() => URL.revokeObjectURL(url), 1000);
  }

  function setFont(ctx, size, weight) {
    ctx.font = `${weight || 500} ${size}px "Microsoft YaHei", "PingFang SC", sans-serif`;
    ctx.textBaseline = "top";
  }

  function wrapText(ctx, text, maxWidth) {
    const lines = [];
    const source = String(text || "").trim();
    const tokens = source.match(/[A-Za-z0-9]+(?:[._:/-][A-Za-z0-9]+)*|\s+|./g) || [];
    let line = "";
    let pendingSpace = "";
    for (const token of tokens) {
      if (/^\s+$/.test(token)) {
        if (line) pendingSpace = " ";
        continue;
      }
      const prefix = pendingSpace && line ? pendingSpace : "";
      const test = line + prefix + token;
      if (ctx.measureText(test).width > maxWidth && line) {
        lines.push(line);
        line = token;
      } else {
        line = test;
      }
      pendingSpace = "";
    }
    if (line) lines.push(line);
    return lines;
  }

  function textBlock(ctx, text, x, y, maxWidth, size, lineHeight, color, weight, draw, align) {
    setFont(ctx, size, weight);
    const lines = wrapText(ctx, text, maxWidth);
    if (draw) {
      ctx.fillStyle = color;
      for (let i = 0; i < lines.length; i += 1) {
        let tx = x;
        if (align === "center") tx = x + maxWidth / 2 - ctx.measureText(lines[i]).width / 2;
        if (align === "right") tx = x + maxWidth - ctx.measureText(lines[i]).width;
        ctx.fillText(lines[i], tx, y + i * lineHeight);
      }
    }
    return lines.length * lineHeight;
  }

  function roundedPath(ctx, x, y, w, h, r) {
    ctx.beginPath();
    ctx.moveTo(x + r, y);
    ctx.lineTo(x + w - r, y);
    ctx.quadraticCurveTo(x + w, y, x + w, y + r);
    ctx.lineTo(x + w, y + h - r);
    ctx.quadraticCurveTo(x + w, y + h, x + w - r, y + h);
    ctx.lineTo(x + r, y + h);
    ctx.quadraticCurveTo(x, y + h, x, y + h - r);
    ctx.lineTo(x, y + r);
    ctx.quadraticCurveTo(x, y, x + r, y);
    ctx.closePath();
  }

  function roundRect(ctx, x, y, w, h, r, fill, stroke) {
    roundedPath(ctx, x, y, w, h, r);
    if (fill) { ctx.fillStyle = fill; ctx.fill(); }
    if (stroke) { ctx.strokeStyle = stroke; ctx.lineWidth = 1; ctx.stroke(); }
  }

  function render(ctx, draw) {
    let y = PAD_TOP;
    if (draw) {
      ctx.fillStyle = COLORS.shell;
      ctx.fillRect(0, 0, EXPORT_WIDTH, 50000);
    }
    // Implement module drawing here.
    return y + PAD_BOTTOM;
  }

  function exportImage() {
    COLORS = THEME_PALETTES[document.body.dataset.theme || "dark-tech"];
    const measureCanvas = document.createElement("canvas");
    measureCanvas.width = EXPORT_WIDTH;
    measureCanvas.height = 10;
    const height = Math.ceil(render(measureCanvas.getContext("2d"), false));
    const canvas = document.createElement("canvas");
    canvas.width = EXPORT_WIDTH * SCALE;
    canvas.height = height * SCALE;
    const ctx = canvas.getContext("2d");
    ctx.setTransform(SCALE, 0, 0, SCALE, 0, 0);
    render(ctx, true);
    canvas.toBlob((pngBlob) => {
      if (pngBlob) downloadBlob(pngBlob, FILENAME);
    }, "image/png");
  }

  function setTheme(themeName) {
    activeTheme = THEME_PALETTES[themeName] ? themeName : "dark-tech";
    COLORS = THEME_PALETTES[activeTheme];
    document.body.dataset.theme = activeTheme;
    document.querySelectorAll("[data-theme-choice]").forEach((button) => {
      button.classList.toggle("active", button.dataset.themeChoice === activeTheme);
    });
  }

  document.getElementById("styleBtn").addEventListener("click", () => {
    const panel = document.getElementById("stylePanel");
    panel.hidden = !panel.hidden;
  });
  document.querySelectorAll("[data-theme-choice]").forEach((button) => {
    button.addEventListener("click", () => {
      setTheme(button.dataset.themeChoice);
      document.getElementById("stylePanel").hidden = true;
    });
  });
  document.getElementById("exportBtn").addEventListener("click", exportImage);
</script>
```

## 几何基准

- 全局：`EXPORT_WIDTH = 390`，`PAD_X = 28`，`CONTENT_W = 334`。
- 文本：统一走 `textBlock()`，默认左对齐，Stats 使用 `center`，Progress 数值使用 `right`。
- 换行：`wrapText()` 必须中文逐字、英文和数字按词组保留，不能把 `Codex`、`OpenAI`、`PR` 这类词拆成两行。
- Section Header：左列宽 `76`、列间距 `14`，右列 `x = PAD_X + 90`，右列宽 `CONTENT_W - 90`。
- Card：内边距 `20px 18px`，标题行高 `22`，正文行高 `25`，顶部强调条必须先 `clip()` 到同一个圆角路径再 `fillRect()`。
- Quote：内边距 `18px 16px`，左边线 `4px`，左边线必须被圆角路径裁切。
- Notice：内边距 `12px 14px`，左边线 `3px`，文字使用 `COLORS.amber`。
- Stats：三列网格，gap `10`，列宽 `(CONTENT_W - 20) / 3`。
- Compare：两列网格，gap `10`，列宽 `(CONTENT_W - 10) / 2`，边框使用当前 section 的 `tone-2`。
- Progress：label 宽 `70`，value 宽 `42`，gap `8`，track 宽 `CONTENT_W - 70 - 42 - 16`。
- Divider：起点 `PAD_X`，长度 `CONTENT_W`。

## 验收重点

实际点击“导出图片”至少一次。检查 PNG 中章节头对齐、卡片顶部条圆角、横线长度、文本换行、模块间距和当前主题色板。页面切换主题后，导出的 PNG 必须使用相同主题。
