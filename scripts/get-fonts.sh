#!/usr/bin/env bash
# Download Jost (SIL OFL) from the Google Fonts repository and write the three
# static weights the theme uses into fonts/:
#   Jost-SemiBold.ttf (600), Jost-Bold.ttf (700), Jost-ExtraBold.ttf (800)
# Needs: curl, Python 3 with fonttools  (pip install fonttools)
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
OUT="$ROOT/fonts"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

if [ -f "$OUT/Jost-Bold.ttf" ] && [ -f "$OUT/Jost-SemiBold.ttf" ] && [ -f "$OUT/Jost-ExtraBold.ttf" ]; then
  echo "Jost is already in fonts/."; exit 0
fi

python3 -c "import fontTools" 2>/dev/null || {
  echo "fonttools is missing: pip install fonttools"; exit 1; }

URL="https://github.com/google/fonts/raw/main/ofl/jost/Jost%5Bwght%5D.ttf"
echo "Downloading Jost (variable) from google/fonts ..."
curl -fsSL -o "$TMP/Jost-VF.ttf" "$URL" || {
  echo "Download failed. Get Jost from https://fonts.google.com/specimen/Jost and copy"
  echo "static/Jost-SemiBold.ttf, Jost-Bold.ttf and Jost-ExtraBold.ttf into fonts/."
  exit 1; }
curl -fsSL -o "$OUT/OFL-Jost.txt" "https://github.com/google/fonts/raw/main/ofl/jost/OFL.txt" || true

for pair in 600:SemiBold 700:Bold 800:ExtraBold; do
  w="${pair%%:*}"; name="${pair##*:}"
  echo "  instancing wght=$w -> fonts/Jost-$name.ttf"
  python3 -m fontTools.varLib.instancer "$TMP/Jost-VF.ttf" "wght=$w" \
      --update-name-table -o "$OUT/Jost-$name.ttf" 2>/dev/null \
    || python3 -m fontTools.varLib.instancer "$TMP/Jost-VF.ttf" "wght=$w" -o "$OUT/Jost-$name.ttf"
done
echo "Done. Rebuild your deck; the log line starting with [abdc] should say 'display: Jost'."
