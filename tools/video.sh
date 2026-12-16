#!/usr/bin/env bash
# Roda pela sessão as 4 fases do /explicavideo (as mesmas do flow.json do explicavideos):
# ficha (claude -p, prompts/bot-ficha.md) → avatar (bot/avatar.sh) → visual (claude -p, prompts/bot-visual.md) → entrega (bot/entrega.sh).
# Uso: tools/video.sh <pasta-da-producao> <arquivo-com-o-pedido> [fase-inicial: ficha|avatar|visual|entrega]
# O pedido do Nei (16/12/2026: "fazer um vídeo explicativo… publique… vídeos lives1 e 4") vale como OK do avatar no
# estúdio HeyGen (regra global: estúdio não precisa de permissão) e da publicação (yt-pubx, exceção permanente).
set -uo pipefail
export PATH="$HOME/.npm-global/bin:$HOME/.local/bin:$PATH"
P=$(realpath -m "${1:?pasta}"); PEDIDO_ARQ=$(realpath "${2:?pedido}"); INI=${3:-ficha}
EV=$HOME/projetos/explicavideos; REF="EV#sessao-pcn-pcv"
mkdir -p "$P"; LOG="$P/video.log"
log(){ echo "$(date '+%F %T') $*" | tee -a "$LOG"; }
agente(){ # $1 prompt, $2 recibo
  local n; n=$(basename "$1" .md)
  python3 - "$EV/$1" "$PEDIDO_ARQ" "$P" "$REF" "$2" > "$P/.prompt-$n.txt" <<'PY'
import sys
t=open(sys.argv[1]).read(); ped=open(sys.argv[2]).read().strip()
for k,v in {"{{input}}":ped,"{{pasta}}":sys.argv[3],"{{ref}}":sys.argv[4],"{{saida}}":sys.argv[5]}.items(): t=t.replace(k,v)
print(t)
PY
  (cd "$EV" && timeout 7200 claude --model claude-opus-5-5 --effort high --permission-mode bypassPermissions \
     -p "$(cat "$P/.prompt-$n.txt")") >> "$P/fase-$n.out" 2>&1
  tail -1 "$P/fase-$n.out" | tee -a "$LOG"
  grep -q "^RESULT:" <(tail -1 "$P/fase-$n.out")
}
passou=0
for fase in ficha avatar visual entrega; do
  [ "$fase" = "$INI" ] && passou=1; [ $passou = 1 ] || continue
  log "fase $fase: início"
  case $fase in
    ficha)   agente prompts/bot-ficha.md  "$P/recibo-ficha.txt"  || { log "falhou: ficha"; exit 1; } ;;
    avatar)  bash "$EV/bot/avatar.sh" "$P" >> "$P/fase-avatar.out" 2>&1; tail -1 "$P/fase-avatar.out" | tee -a "$LOG"
             tail -1 "$P/fase-avatar.out" | grep -q "^pasta:" || { log "falhou: avatar"; exit 1; } ;;
    visual)  agente prompts/bot-visual.md "$P/recibo-visual.txt" || { log "falhou: visual"; exit 1; } ;;
    entrega) bash "$EV/bot/entrega.sh" "$P" >> "$P/fase-entrega.out" 2>&1; tail -1 "$P/fase-entrega.out" | tee -a "$LOG"
             tail -1 "$P/fase-entrega.out" | grep -q "^fim:" || { log "falhou: entrega"; exit 1; } ;;
  esac
  log "fase $fase: ok"
done
log "Terminei: vídeo publicado (ver $P/BOT-FIM.md)"
