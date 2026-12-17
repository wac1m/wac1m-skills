# Source intake — normalising anything into text + outline + visual inventory

The user is big on PDFs: they watch a video (or collect pictures/notes), then
want to **read the PDF instead of re-watching**. Whatever they hand you, end
intake with the same three artifacts, then run the shared workflow in
`../SKILL.md` steps 1–5 unchanged:

1. **Full text** (prose, verbatim where it matters)
2. **Ordered outline** → becomes the Contents and the page units
3. **Visual inventory** — one row per visual worth keeping:
   `order/timestamp · what it shows · the idea it carries · planned figure type`
   (UI panel / flow diagram / architecture panel / table)

Figure-type mapping and the no-person rule live in `../SKILL.md` §2 and
`style-reference.md`. This file is only about *getting* the material.

## Video — YouTube link or downloaded local file

Goal: a timestamped transcript + a timestamped visual inventory, so the PDF
reads like the video felt.

- **YouTube:** fetch the captions/transcript with timestamps (player/API
  captions; tools like `yt-dlp --write-subs` / a caption-track fetch). Chunk
  the transcript into chapters at topic shifts — chapter boundaries become
  section/page breaks, and keep the timestamp of each chapter's first line
  for the figure slots.
- **Local video file:** extract audio and transcribe it chunk-by-chunk
  (e.g. every ~5 minutes, offline tooling such as Superwhisper/Whisper) —
  chunk boundaries give approximate timestamps, good enough for figure
  placement. Mark them approximate.
- **Visual inventory:** note each on-screen moment worth a figure — an app
  being driven, a diagram/slide shown, a terminal, a dashboard — with its
  timestamp and what information is on screen (labels, numbers, structure).
  You are cataloguing *what to redraw*, never harvesting frames: do not embed
  frame grabs, and the on-camera presenter is never depicted (see SKILL.md
  rule 1). If you cannot capture a moment's exact on-screen text, redraw from
  what the narration says is happening + the visible layout.
- Byline: `Creator · duration · video title`. Quotes cleaned for readability;
  names the transcript may have misheard get one brief caveat, no boilerplate box.

## Markdown file (`.md`)

- Headings (`#`/`##`/`###`) → outline → Contents; heading depth decides
  H2/H3 and page units.
- Preserve code fences and tables as-is (restyled to house tables).
- Embedded images and image-linked diagrams → visual inventory rows, in place.
- Frontmatter/links: keep useful URLs in the byline/meta line; drop build junk.

## A folder of pictures (screenshots, slide photos, whiteboard photos, text images)

- Read **every image twice**: (a) transcribe all text in it verbatim,
  (b) describe its visual structure — boxes, arrows, groupings, hierarchy.
  Text-in-image becomes body copy or box labels; structure becomes the diagram.
- Order: filename numbering first, then EXIF/timestamps, then the order the
  user listed them. If the order is unclear, sequence by topic flow and say so.
- A sequence of UI screenshots of one app → neighbouring UI panels (don't
  merge them into one cramped collage — one panel per page unit, as in the
  Grokbot VPS/GitHub pages).
- Illegible handwriting/small text: redraw from context if the meaning is
  recoverable; flag genuinely unreadable items once, briefly — never guess
  numbers (prices, specs, counts) into existence.

## Website / URL

- Fetch the page in reading order: title → headings → prose → tables → images.
- Site sections/map → page units; a long article splits at its H2s.
- Its images/diagrams → visual inventory; rebuild them natively, never embed
  or hotlink. Browsers-chrome (nav, cookie banners, footers of the site) is
  not content — drop it.
- Keep the source URL in the byline/meta line (house style), nothing more.

## Existing PDF

- Extract text layer; where there is none, treat pages as pictures (above).
- Inventory every picture with its page (and timestamp chip if the PDF has one).
- This was the original Grokbot route — identical output, just a different intake.
