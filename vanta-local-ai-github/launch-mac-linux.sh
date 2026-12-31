#!/usr/bin/env bash
# Local Browser AI launcher. Run: ./launch-mac-linux.sh
cd "$(dirname "$0")"

PY=$(command -v python3 || command -v python)
if [ -z "$PY" ]; then
  echo "Python 3 isn't installed. Get it free at https://www.python.org/downloads/"
  exit 1
fi

if command -v ollama >/dev/null 2>&1; then
  if ! curl -s http://127.0.0.1:11434/api/tags >/dev/null 2>&1; then
    echo "Starting Ollama..."
    (ollama serve >/dev/null 2>&1 &)
  fi
else
  echo "Ollama isn't installed, so only the Browser WebGPU engine will work."
  echo "Get Ollama free at https://ollama.com/download"
fi

"$PY" -m http.server 8080 >/dev/null 2>&1 &
SERVER=$!
trap 'kill $SERVER 2>/dev/null' EXIT
sleep 1

URL="http://localhost:8080/"
(command -v xdg-open >/dev/null && xdg-open "$URL") || (command -v open >/dev/null && open "$URL") || true
echo "Running at $URL  (press Ctrl+C to stop)"
wait $SERVER
