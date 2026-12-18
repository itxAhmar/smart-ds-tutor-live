#!/bin/bash
# Smart DS Tutor launcher for Apple macOS
cd "$(dirname "$0")" || exit 1
echo "Starting Smart DS Tutor..."
if ! open "index.html" 2>/dev/null; then
  echo "Could not open the browser automatically."
  echo "Starting a local server instead: http://localhost:8000"
  echo "Press Ctrl+C to stop."
  python3 -m http.server 8000
fi
