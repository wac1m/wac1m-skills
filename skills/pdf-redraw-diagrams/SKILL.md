---
name: pdf-redraw-diagrams
description: Recreate a source PDF (especially a video-notes/field-guide PDF full of screenshots and pictured diagrams) as a clean, spacious diagrams edition — analysing every picture in the reference, turning screenshots into legible redrawn UI panels and pictured diagrams into clean flow boxes, with hand-planned page breaks, Apple-like sans typography, handwritten annotations, and no reproduced video frames or on-camera person. Use when asked to recreate, redesign, restyle, or rebuild a PDF; to convert the screenshots/diagrams inside a PDF into diagrams; or to apply the "Matt Pocock / All Code Is Slop" house style to a source document.
---

# PDF Redraw Diagrams — the diagrams-edition workflow

Rebuild a source PDF as an original, spacious **diagrams edition**: same content and argument, new layout, every picture re-thought instead of copied. Proven on *How David Andre reverse-engineered Grokbot* (source PDF → Pocock-style 12-page field guide, `assets/example-grokbot-field-guide.html` + `examples/`).

## Non-negotiable rules

1. **Never reproduce a video frame or the on-camera person.** No talking-head circle, no webcam inset, no frame grab — ever. If the source picture contains a person, redraw only the *interface/content* the person was showing, as a clean UI panel. The person is simply absent; nobody misses them.
2. **Turn every picture into something legible.** Screenshots → redrawn UI panels (below). Pictured diagrams (whiteboard sketches, slide diagrams, textbook figures) → clean HTML flow boxes. If a picture can't be read at print size in the source, it *must* be redrawn bigger, not shrunk.
3. **Plan page breaks deliberately.** Each logical unit fits on exactly one page. The contents/index lives *entirely* on page 1. A heading never strands at a page bottom, and no orphan line spills alone onto the next page. Verify mechanically (step 4) — never trust eyeballing.
4. **Do not cramp.** Generous line-spacing (1.6), paragraph spacing, and figure margins. If content doesn't fit its page, move the unit to the next page or trim — never squeeze type, margins, or leading to force a fit.
5. **Write from the actual document.** No "Source / Transcript / Prepared" boilerplate boxes. Byline follows the reference house style (creator · duration · title). Product/model names follow the source transcription and may be misheard — say so once, briefly.

## The house style (reference: "How to Actually Code with AI" / "All Code Is Slop" PDFs)

Full tokens in `references/style-reference.md`; starter CSS in `assets/template.html`. Summary:

| Element | Spec |
|---|---|
| Page | A4, margins 18mm sides / 18mm top / 16mm bottom |
| Body font | **Noto Sans** (Apple/SF-like humanist sans), 10.8pt, line-height 1.62 — fallback Liberation Sans/Arial |
| Headings | Same sans, bold, tight tracking (−0.01 to −0.02em); H1 25pt/1.16, H2 16pt |
| Handwriting | **Kalam** for margin notes, one per figure max — the "hand-drawn textbook figure" feel |
| Accent red | `#b03024` — kickers, rules, flow titles, bullets, timestamps, figure numbers |
| Flow boxes | Lavender `#eef0f7` / border `#ccd1e4`; pink `#fdf0ee` / `#e3b8b0` for the human-decision/warning step; white for plain boxes |
| Quotes | Left red border, `#fdf6f3` ground |
| Footer | Hairline-less, grey 8.5pt: short title left, `n / total` right |
| Figures | Red `Figure N.` lead-in, italic grey caption below, timestamp chip (`04:30`) + caption for screenshot panels |

## Workflow

### 1. Read the source like an editor, not a photocopier
- Extract all text. List every section in order — that list becomes the Contents.
- **Inventory every picture** in the reference/source PDF: for each, note timestamp (if any), what it *shows* (UI? architecture? a person?), and the idea it carries. This inventory drives the figure list. Example from the Grokbot build: 12:30 whiteboard architecture → full-page diagram; 04:30 voice-prompting frame → Cloudroom UI panel with the person removed; 15:30/18:30 Hostinger screens → VPS/SSH panels; 31:30/56:00 GitHub → repo panels; 35:30/42:30/46:30 app screens → bot-creation panels; loops dashboard → dashboard panel.
- Note the *reference style* PDF separately if the user supplies one (fonts, colours, box shapes, heading hierarchy, footer). The reference governs look; the source governs content.

### 2. Convert each picture (the core move)
**Screenshot → UI panel.** Recreate only the meaningful chrome in HTML/CSS: window bar with three dots, sidebar, input box, buttons, chat bubbles, file rows, order-summary lines. Keep real labels/numbers from the source (specs, prices, counts) — they are information. Delete: the person's facecam, webcam watermarks, video-player chrome, unrelated desktop clutter. Caption it with its timestamp chip.

**Pictured diagram → flow boxes.** Read the picture's structure (layers, arrows, groupings) and rebuild it as stacked `.fbox` rows with ↓ arrows (vertical flow, Pocock-style) or a bordered `.arch` panel for dense architecture (title row → tag chips → supervisor strip → grid of boxes → shared-services row). One idea per box: bold label line + one grey descriptive line. A grouped/boxed region in the original becomes a grid cell or a bordered container.

**Never** embed the source image itself, and never generate a fake "photo" of a person or screen. Everything is native HTML/CSS — crisp at any zoom, selectable text.

### 3. Lay out with planned page breaks
- Wrap each unit in `<div class="page">` with `break-after: page`. One unit = one page: title+summary+contents · section(s) · full-page diagram · screenshot(s) · reference tables.
- **Page 1 template:** kicker + red rule → H1 → byline meta → "Summary and notes" (thesis bolded) → Contents with page numbers → one Kalam margin note. Budget it to fit: contents rows at 5.5px padding, dotted leaders.
- Flow diagrams read vertically (label, ↓, box, ↓, box…). Horizontal 4-box strips cramp — avoid; use them only for short rows (you → api → vm).
- Section numbering: `1. …`, `2. …` in H2, matching a "Summary and notes" opening and a closing "The one-paragraph version" — the Pocock shape. End references (tool map, principles) as compact tables on the final page.

### 4. Render and verify page breaks mechanically
```bash
chromium --headless --disable-gpu --no-sandbox --no-pdf-header-footer \
  --print-to-pdf="OUT.pdf" "file:///ABS/PATH/guide.html"
pdfinfo OUT.pdf | grep Pages
for i in $(seq 1 N); do pdftotext -f $i -l $i OUT.pdf - | grep -v '^$' | head -1; done
```
Check: page count == planned units; each page's first line is the intended unit's heading; the Contents numbers match reality; no page contains a lone spilled line/note. Fix overflow by, in order: (a) tightening that page's spacing slightly (li/p margins), (b) shortening copy on that page, (c) moving the whole unit to its own page. Re-render after every change. `--no-pdf-header-footer` is essential — otherwise Chromium stamps date/title headers over your footer.

### 5. Visual QA
Render sample pages to PNG (`pdftoppm -png -r 55`) and actually look: index complete on p1? diagram readable without zooming? any panel touching a page edge? any heading orphaned at the bottom? Fix and re-render.

## Assets in this skill
- `assets/template.html` — blank house-style skeleton (CSS + page-1 contents pattern + flow/screenshot/architecture components). Start every build from it.
- `assets/example-grokbot-field-guide.html` — the complete worked example this skill was extracted from (David Andre / Grokbot, 12 pp.).
- `references/style-reference.md` — exact tokens, component specs, and the page-plan of the example.
- `scripts/render.sh` — one-command render + page-boundary report.
