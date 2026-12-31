#!/usr/bin/env bash
# Local Browser AI - model downloader (Mac / Linux). Run: ./download-models.sh
cd "$(dirname "$0")"
if ! command -v ollama >/dev/null 2>&1; then
  echo "Ollama isn't installed yet. Get it free at https://ollama.com/download, then run this again."
  exit 1
fi
mapfile -t ROWS < <(grep -v '^#' models.txt | grep -v '^$')
CATS=(); for r in "${ROWS[@]}"; do c="${r%%|*}"; [[ " ${CATS[*]} " == *" $c "* ]] || CATS+=("$c"); done
pull() { for t in "$@"; do echo; echo "Downloading $t ..."; ollama pull "$t"; done; }
while true; do
  echo; echo "=== Free Local AI Models ==="
  echo "Light = 8 GB RAM   Medium = 16 GB RAM   Heavy = 32 GB+ RAM"; echo
  for i in "${!CATS[@]}"; do echo "  $((i+1)). ${CATS[$i]}"; done
  echo "  D. Just the defaults the app uses (about 10 GB)"; echo "  Q. Quit"
  read -rp $'\nPick a category: ' c
  case "$c" in [qQ]) break;; [dD]) pull huihui_ai/dolphin3-abliterated:8b qwen3:8b; continue;; esac
  [[ "$c" =~ ^[0-9]+$ ]] && (( c>=1 && c<=${#CATS[@]} )) || continue
  cat="${CATS[$((c-1))]}"; LIST=()
  for r in "${ROWS[@]}"; do [[ "${r%%|*}" == "$cat" ]] && LIST+=("$r"); done
  echo
  for i in "${!LIST[@]}"; do IFS='|' read -r _ n t s g <<<"${LIST[$i]}"; echo "  $((i+1)). $n  [$t, $s]"; done
  echo "  A. All of these"
  read -rp $'\nNumbers to download (like 1 3), A for all, or Enter to go back: ' pick
  [[ -z "$pick" ]] && continue
  TAGS=()
  if [[ "$pick" =~ ^[aA]$ ]]; then for r in "${LIST[@]}"; do TAGS+=("${r##*|}"); done
  else for n in ${pick//,/ }; do [[ "$n" =~ ^[0-9]+$ ]] && (( n>=1 && n<=${#LIST[@]} )) && TAGS+=("${LIST[$((n-1))]##*|}"); done; fi
  pull "${TAGS[@]}"
  echo; echo "Done. Type the model name into the app's Ollama tag box to use it."
done
