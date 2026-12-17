# Style reference — extracted from the built Grokbot field guide (v2)

Reference PDFs this style was taken from: *"How to Actually Code with AI (ft. Matt Pocock)"*
and *"All Code Is Slop (Except Mine)"* (diagrams edition) — red accent, lavender/pink diagram
boxes, hairline rules, numbered sections, figure captions. Worked example:
`../assets/example-grokbot-field-guide.html` (12 pages, A4).

## Tokens
- Accent red `#b03024` · ink `#222` · muted `#777` · hairline `#ddd`
- Lavender box `#eef0f7` / border `#ccd1e4` · pink box `#fdf0ee` / `#e3b8b0` · white box `#fff`
- Quote ground `#fdf6f3`, left border 3px accent
- Fonts: body/headings **Noto Sans** (fallback Liberation Sans, Arial); annotations **Kalam**;
  mono only for inline code chips
- Page: A4 · `@page margin: 18mm 18mm 16mm 18mm` · footer via `@bottom-left` (short title)
  and `@bottom-right` (`counter(page) " / " counter(pages)`), 8.5pt grey
- Body 10.8pt / 1.62 · H1 25pt tight · H2 16pt · H3 12pt · kicker 9pt letterspaced uppercase red
- Lists: red `::marker`, 6px item spacing · Tables: `#f1f1f4` header, 6px cell padding

## Components
1. **Flow diagram** (`.flow` > `.flow-title` + `.fbox` + `.darrow`): vertical stack, max-width 88%,
   bold label + grey one-line gloss. Pink = human/warning step. Screenshot-derived flows keep
   the source's real wording in the gloss lines.
2. **Screenshot panel** (`.shot`): 1.5px black border, header bar (red/yellow/green dots + title),
   flat dark/light body rebuilt in CSS (sidebar, input, bubbles `.msg`/`.bubble`, `.pill`, `.btn`,
   `.file` rows). **Never include the person/facecam from the source frame** — only the UI.
3. **Architecture panel** (`.arch`): bordered container — title+uptime row, spec tag chips
   (`.tag`, red for the alarming one), supervisor strip, 5-column `.botgrid` of entities,
   second grid row for shared services, bottom row of external boxes.
4. **Contents** (`.toc`): dotted-leader rows, red numbers, **entirely on page 1** with the summary.
5. **Caption system:** `.ts` red timestamp chip + sentence for screenshots;
   `Figure N.` red bold lead + italic grey sentence for diagrams. Kalam `.hand` margin note ≤1 per figure.

## Page plan of the example (one unit per page)
1. Title + summary + complete contents
2. §1 Setup + §2 Skip planning + fleet flow
3. Planning quote + 04:30 voice-prompting panel + §3 Reverse-engineering (asks)
4. Figure 1 — full-page architecture diagram (was the 12:30 whiteboard photo)
5. §4 Deploy early + 15:30 VPS/SSH panel
6. 18:30 Hostinger order panel + localhost→production flow (Figure 2)
7. 31:30 + 56:00 SuperBot GitHub panels
8. §5 Orchestrating the fleet + Room CLI flow (Figure 3)
9. 35:30 Create-bot + 46:30 Technical-Explainer panels
10. §6 Agent loops + Input→Investigate→Fix→You Decide flow (Figure 4)
11. Loops dashboard panel + §7 cheat sheet
12. Tool/skill map table + 7 transferable principles + one-paragraph version

## Picture-conversion rules (the heart of the skill)
- Inventory every picture in the source first: timestamp, subject (UI / diagram / person+UI),
  and the idea it carries. The inventory becomes the figure list.
- Person present → delete the person, keep and enlarge the interface they were showing.
- Diagram photographed/screenshotted → rebuild as boxes; preserve grouping, order, and labels;
  drop handwriting-of-others, watermarks, and player chrome.
- Keep factual payloads verbatim where they matter (VM specs, prices, session counts, file names).
- Everything native HTML/CSS. No embedded source images, no AI-generated fake screenshots/photos.
