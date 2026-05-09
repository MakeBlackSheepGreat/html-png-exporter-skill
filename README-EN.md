# HTML PNG Exporter Skill

![Skill](https://img.shields.io/badge/Codex-Skill-111318?style=for-the-badge)
![Canvas](https://img.shields.io/badge/Export-Canvas%20PNG-7A8CFF?style=for-the-badge)
![Multi Agent](https://img.shields.io/badge/Multi--Agent-Ready-36C5B2?style=for-the-badge)
![Language](https://img.shields.io/badge/README-English-FF6900?style=for-the-badge)

A skill for turning notes, summaries, data, and shareable content into a previewable single-file HTML long image with a built-in full PNG export button.

[中文 README](README.md)

## What It Does

Give your agent raw notes, a report, a content outline, or data points. The skill guides the agent to generate a local HTML file with a visual-style switcher in the top-left corner and an "Export Image" button in the top-right corner.

This is not a screenshot workflow. The expected output uses native Canvas rendering inside the page to generate a full-length PNG, avoiding viewport screenshots, `foreignObject`, remote renderers, and fragile image-loading paths.

## Good Fits

- Visual summaries and course notes
- Data long images and metric explainers
- Comparison graphics and share cards
- Product reviews, project recaps, internal briefings
- Any workflow that needs HTML preview first and PNG export from the page

## Highlights

- Single-file HTML preview.
- Full PNG export from an in-page button.
- Native Canvas rendering instead of screenshot capture.
- Six visual themes: dark tech, Xiaomi orange, ocean fog, retro print, forest copper, and navy citrus.
- Modular layout blocks: Header, Section, Card, Quote, Notice, Stats, Compare, Progress, and List.
- Multi-agent ready: Codex, Claude Code, OpenCode, and generic `.agents/skills` layouts.
- Lightweight `SKILL.md` with detailed behavior split into `references/`.

## One-Command Install

The commands below clone and install from this GitHub repository.

### Windows PowerShell

Install for Codex:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -Command "$repo='https://github.com/MakeBlackSheepGreat/html-png-exporter-skill.git'; $tmp=Join-Path $env:TEMP ('html-png-exporter-skill-' + [guid]::NewGuid()); git clone --depth 1 $repo $tmp; & (Join-Path $tmp 'install.ps1') -Agent codex"
```

Install for every supported target:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -Command "$repo='https://github.com/MakeBlackSheepGreat/html-png-exporter-skill.git'; $tmp=Join-Path $env:TEMP ('html-png-exporter-skill-' + [guid]::NewGuid()); git clone --depth 1 $repo $tmp; & (Join-Path $tmp 'install.ps1') -Agent all"
```

### macOS / Linux

Install for Codex:

```bash
tmp="$(mktemp -d)" && git clone --depth 1 https://github.com/MakeBlackSheepGreat/html-png-exporter-skill.git "$tmp" && bash "$tmp/install.sh" codex
```

Install for every supported target:

```bash
tmp="$(mktemp -d)" && git clone --depth 1 https://github.com/MakeBlackSheepGreat/html-png-exporter-skill.git "$tmp" && bash "$tmp/install.sh" all
```

### From a Local Clone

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

## Install Targets

| Agent | Parameter | Default global path |
| --- | --- | --- |
| Codex | `codex` | `~/.codex/skills/html-png-exporter/` |
| Claude Code | `claude` | `~/.claude/skills/html-png-exporter/` |
| OpenCode | `opencode` | `~/.config/opencode/skills/html-png-exporter/` |
| Generic agents | `agents` | `~/.agents/skills/html-png-exporter/` |
| All | `all` | Copies to all targets above |

Restart the target agent if it does not discover the skill immediately.

## Usage

Use a direct prompt:

```text
Use $html-png-exporter to turn the following notes into a PNG-exportable HTML long image:

Topic: AI agent skill design
Points: lightweight entry, references loaded on demand, native Canvas export, multi-agent portability
Style: ocean fog
```

Natural requests also work:

```text
Turn these meeting notes into a shareable information long image. Give me an HTML preview first, and make sure the page can export a full PNG.
```

## Repository Layout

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

## Design Notes

`SKILL.md` is intentionally small. It defines when to use the skill, the execution flow, hard constraints, and validation checks. Longer material such as visual palettes, HTML shell code, module snippets, and Canvas export geometry lives in `references/` and is loaded on demand.

The multi-agent strategy is conservative: keep the main entry portable, and put agent-specific metadata in agent-specific files. Codex UI metadata lives in `agents/openai.yaml`; Claude Code and OpenCode can use the same `SKILL.md` and references.

See [MULTI_AGENT_ADAPTERS.md](MULTI_AGENT_ADAPTERS.md) for the full compatibility spec.

## Maintenance

- Update `SKILL.md` and `references/` for behavior changes.
- When editing visual modules, update both CSS preview and Canvas geometry.
- When editing install targets, update `install.ps1`, `install.sh`, and the README files together.
- Do not make screenshot capture the default export path.
- Do not add single-agent-only fields to the shared `SKILL.md` frontmatter.

Basic validation:

```powershell
python C:\Users\876762330\.codex\skills\.system\skill-creator\scripts\quick_validate.py .
```

## License

This project is released under the [MIT License](LICENSE).
