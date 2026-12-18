#!/usr/bin/env bash
# Smart DS Tutor launcher for Linux
cd "$(dirname "$0")" || exit 1
echo "Starting Smart DS Tutor..."
if command -v xdg-open >/dev/null 2>&1 && xdg-open "index.html" >/dev/null 2>&1; then
  echo "Opened index.html in your default browser."
else
  echo "Could not open the browser automatically."
  echo "Starting a local server instead: http://localhost:8000"
  echo "Press Ctrl+C to stop."
  python3 -m http.server 8000
fi
