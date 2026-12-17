#!/usr/bin/env bash
# Render guide.html -> guide.pdf and report the first line of every page,
# so page-break overflow is caught mechanically instead of by eyeballing.
# Usage: ./render.sh input.html output.pdf
set -euo pipefail
HTML="$(cd "$(dirname "$1")" && pwd)/$(basename "$1")"
PDF="$2"
chromium --headless --disable-gpu --no-sandbox --no-pdf-header-footer \
  --print-to-pdf="$PDF" "file://$HTML"
pdfinfo "$PDF" | grep -E 'Pages|File size'
N=$(pdfinfo "$PDF" | awk '/^Pages:/{print $2}')
for i in $(seq 1 "$N"); do
  echo "p$i: $(pdftotext -f "$i" -l "$i" "$PDF" - 2>/dev/null | grep -v '^$' | head -1)"
done
echo "Check: each page above should start with its intended unit's heading,"
echo "and the Contents page numbers in the HTML must match these page numbers."
