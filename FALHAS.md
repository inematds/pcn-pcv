# Falhas e correções

| data | o que quebrou | menor correção | tipo |
|---|---|---|---|
| 16/12/2026 | QA de apelo reprovou o 16:9 (nota 6): imagens escuras, recortes pequenos e repetidos; o bilhete não deixava refazer imagem, e o vigia parou | `tools/refaz-visual.sh`: refaz só o visual com CORRECAO.md e o mesmo avatar, até 2 rodadas, e entrega | prompt |
| 2026-12-16 | `codex exec` em segundo plano ficou parado em "Reading additional input from stdin" e não gerou as fotos de perfil | rodar `codex exec … < /dev/null` | infra |
| 2026-12-16 | `tools/video.sh` gravava a saída em `fase-prompts/bot-ficha.out` (barra do caminho do prompt) e a fase ficha falhou na hora | usar `basename` do prompt no nome do arquivo | infra |
| 2026-12-16 | 1º texto do guia dizia "ataques pararam o Porto de Santos" e "a PF prendeu um grupo"; as matérias dizem sistemas travados e operação contra grupo suspeito | revisor independente pegou; texto, banners e meta trocados por "travaram"/"atingem"/"grupo suspeito" | prompt |
