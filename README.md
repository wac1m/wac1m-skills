# wac1m-skills

Reusable agent skills by wac1m. Each skill is a folder with a `SKILL.md`
(name + description frontmatter) plus its references, assets, and scripts.

## Skills

### [`pdf-redraw-diagrams`](skills/pdf-redraw-diagrams/SKILL.md)

Recreate a source PDF — especially a video-notes/field-guide PDF full of
screenshots and pictured diagrams — as a clean, spacious **diagrams edition**:

- every picture in the reference is analysed first, then converted:
  screenshots become legible redrawn UI panels, pictured diagrams (whiteboard
  sketches, slide figures) become clean flow-diagram boxes;
- **no reproduced video frames and no on-camera person** — redraw only the
  interface/content, the person is simply absent;
- house style: Noto Sans (Apple-like) body/headings, Kalam handwriting for
  margin notes, red `#b03024` accent, lavender/pink diagram boxes;
- hand-planned page breaks — one logical unit per page, the contents/index
  entirely on page 1 — verified mechanically page by page after rendering.

Includes a blank `assets/template.html`, the complete worked example
(`assets/example-grokbot-field-guide.html` — the David Andre / Grokbot field
guide rebuilt in this style), full style tokens in
`references/style-reference.md`, and a `scripts/render.sh` render+page-check
helper.

## Worked example

[`examples/How-David-Andre-Reverse-Engineered-Grokbot-Field-Guide-v2.pdf`](examples/How-David-Andre-Reverse-Engineered-Grokbot-Field-Guide-v2.pdf)
(12 pp.) with its HTML source alongside it.

## Install

Copy a skill folder into your agent's skills directory, e.g.:

```bash
cp -r skills/pdf-redraw-diagrams ~/.claude/skills/   # Claude Code
cp -r skills/pdf-redraw-diagrams ~/.config/opencode/skills/  # OpenCode
```
