#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

echo "=== Lumen: Install ==="

# --------------------------------------------------
# 1. Download self-hosted fonts (Google Fonts → woff2)
# --------------------------------------------------
FONTS_DIR="public/fonts"
mkdir -p "$FONTS_DIR"

download_font() {
  local name="$1"
  local url="$2"
  local dest="$FONTS_DIR/$name.woff2"
  if [ ! -f "$dest" ]; then
    echo "  Downloading $name ..."
    curl -sSfL -o "$dest" "$url" || echo "  (skipped $name — will use system fallback)"
  else
    echo "  $name already present"
  fi
}

# Fraunces — regular weight range (400–700)
download_font "Fraunces" \
  "https://fonts.gstatic.com/s/fraunces/v32/6NUu8FyLNQOQZAnv9bYEvDiIdE9Ea92uemAk_WBq8U_9v0c2Wa0K7iN7hzFUPJH58nib1603gg7S2nfgRYId5w7Z.woff2"

# Fraunces italic
download_font "Fraunces-Italic" \
  "https://fonts.gstatic.com/s/fraunces/v32/6NVf8FyLNQOQZAnv9bYEvDiIdE9Ea92uemAk_WBq8U_9v0c2Wa0K7iN7hzFUPJH58nib1603gg7S2nfgRYId5w7Z.woff2"

# Source Serif 4 — regular (400–600)
download_font "SourceSerif4" \
  "https://fonts.gstatic.com/s/sourceserif4/v9/vEFF2_tTDB4M7-auWDN0ahZJW0IXQY09iJQ.woff2"

# Source Serif 4 italic
download_font "SourceSerif4-Italic" \
  "https://fonts.gstatic.com/s/sourceserif4/v9/vEFK2_tTDB4M7-auWDN0ahZJW0IWQY09iJQ.woff2"

echo ""

# --------------------------------------------------
# 2. Compile Play application (pre-warms target/)
# --------------------------------------------------
echo "=== Compiling (sbt compile) ==="
sbt -Dsbt.log.noformat=true -batch compile

echo ""
echo "=== Install complete ==="
echo "Run the app: sbt run"
echo "Then open:    http://localhost:9000"
