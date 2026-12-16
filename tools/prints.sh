#!/usr/bin/env bash
# Tira print (1366x1600) e guarda o DOM de cada matéria da lista, para conferir título e data.
# Uso: tools/prints.sh fontes/urls.tsv fontes/prints-brutos
# urls.tsv: <nome>\t<url>
set -u
LISTA="$1"; SAIDA="$2"; mkdir -p "$SAIDA"
UA="Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0 Safari/537.36"
while IFS=$'\t' read -r nome url; do
  [ -z "$nome" ] && continue
  case "$nome" in \#*) continue;; esac
  timeout 60 chromium --headless --disable-gpu --hide-scrollbars --user-agent="$UA" \
    --window-size=1366,1600 --virtual-time-budget=12000 \
    --screenshot="$SAIDA/$nome.png" "$url" >/dev/null 2>&1
  timeout 60 chromium --headless --disable-gpu --user-agent="$UA" --virtual-time-budget=12000 \
    --dump-dom "$url" 2>/dev/null > "$SAIDA/$nome.html"
  echo "$nome $(stat -c %s "$SAIDA/$nome.png" 2>/dev/null || echo 0) $(stat -c %s "$SAIDA/$nome.html")"
done < "$LISTA"
