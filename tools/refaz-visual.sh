#!/usr/bin/env bash
# Refaz só o visual (com CORRECAO.md) e entrega, com o MESMO avatar. Nada vai ao HeyGen.
# Uso: tools/refaz-visual.sh <pasta-da-producao> <arquivo-com-o-pedido> [rodadas, padrão 2]
# Só repete quando quem reprovou foi o QA; qualquer outra falha para. Não refaz formato já aprovado.
set -uo pipefail
P=$(realpath "${1:?pasta}"); PED=$(realpath "${2:?pedido}"); N=${3:-2}
ID=$(python3 -c "import json,sys;print(json.load(open(sys.argv[1]))['id'])" "$P/pedido.json"); E=$HOME/projetos/output/$ID/entrega
[ -s "$P/CORRECAO.md" ] || { echo "falhou: sem CORRECAO.md" | tee -a "$P/video.log"; exit 1; }
TMP="$P/.pedido-correcao.txt"; { cat "$PED"; echo; cat "$P/CORRECAO.md"; } > "$TMP"
guarda(){ local f; for f in "$E/$1.mp4" "$E/$1.mp4.qa.json" "$E/$1-720p.mp4"; do [ -e "$f" ] && mv "$f" "$f.reprovado-$(date +%H%M%S)"; done; return 0; }
guarda "$ID"
for r in $(seq 1 "$N"); do
  echo "$(date '+%F %T') refaz visual: rodada $r de $N" >> "$P/video.log"
  rm -f "$P/VISUAL-OK" "$P/recibo-visual.txt"
  bash "$(dirname "$(realpath "$0")")/video.sh" "$P" "$TMP" visual && exit 0
  U=$(tail -1 "$P/fase-entrega.out")
  tail -1 "$P/video.log" | grep -q 'falhou: entrega' || exit 1
  case "$U" in *"QA reprovou o 16x9"*) F=$ID ;; *"QA reprovou o 9x16"*) F=$ID-916 ;; *) exit 1 ;; esac
  [ "$r" -lt "$N" ] && guarda "$F"
done
exit 1
