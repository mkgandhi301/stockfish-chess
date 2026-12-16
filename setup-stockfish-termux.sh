#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

# Run this script from the folder containing index.html (normally Downloads).
HERE="$(pwd)"
if [ ! -f "$HERE/index.html" ]; then
  echo "ERROR: index.html is not in this folder. Move this script beside index.html and run it there."
  exit 1
fi

pkg update -y
pkg install -y curl tar
TMP="$HERE/.stockfish-download"
mkdir -p "$TMP"
echo "Downloading Stockfish 19.0.2 package (about 2 MB for the selected engine)..."
curl -fL --retry 3 --retry-delay 2 "https://registry.npmjs.org/stockfish/-/stockfish-19.0.2.tgz" -o "$TMP/stockfish.tgz"
tar -xzf "$TMP/stockfish.tgz" -C "$TMP"
SRC="$TMP/package/bin"
JS="$SRC/stockfish-19-lite-single.js"
WASM="$SRC/stockfish-19-lite-single.wasm"
if [ ! -s "$JS" ] || [ ! -s "$WASM" ]; then
  echo "ERROR: Stockfish engine files were not found in the downloaded package."
  exit 1
fi
cp "$JS" "$HERE/stockfish-19-lite-single.js"
cp "$WASM" "$HERE/stockfish-19-lite-single.wasm"
rm -rf "$TMP"
echo
echo "SUCCESS. Files installed in: $HERE"
echo "  index.html"
echo "  stockfish-19-lite-single.js"
echo "  stockfish-19-lite-single.wasm"
echo
echo "Start the local server with:"
echo "  python -m http.server 8000"
echo "Then open http://127.0.0.1:8000/index.html in Chrome."
