STOCKFISH CHESS — ANDROID / TERMUX SETUP

1. Put index.html and setup-stockfish-termux.sh in the same folder (e.g. Downloads).
2. Open Termux and run:

   termux-setup-storage
   cd ~/storage/downloads
   bash setup-stockfish-termux.sh

3. When the script says SUCCESS, start the local web server:

   python -m http.server 8000

4. Open Chrome:

   http://127.0.0.1:8000/index.html

Keep these three files together:
- index.html
- stockfish-19-lite-single.js
- stockfish-19-lite-single.wasm

The engine is Stockfish 19 Lite, single-threaded WebAssembly. It runs as a
same-origin local Web Worker and does not require Blob workers, CDN worker
loading, or cross-origin isolation. It is a real Stockfish engine, not the
heuristic move-picker from the previous version.

If you previously started the server, stop it with Ctrl+C before restarting.
