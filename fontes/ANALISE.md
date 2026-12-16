# Análise das fontes (16/12/2026)

Cinco fontes entregues pelo Nei: três vídeos do YouTube e dois PDFs internos da INEMA. Vídeos baixados e transcritos
pelo inemavox (Whisper large-v3, local); transcrições em `fontes/videos/<id>/trans/` (fora do git). Os vídeos servem só
para análise: nenhuma imagem ou áudio deles entra no vídeo ou no guia.

## 1. Metrópoles — "Microsoft alerta para risco de grande ataque cibernético com IA nos próximos 60 dias" (14/12/2026, 5 min 24 s)

- **Tese:** o presidente da Microsoft, Brad Smith, diz que um grande ataque com IA pode atingir água, energia e
  distribuição de alimentos nos próximos 60 dias; ataques "dobraram nos últimos meses".
- **Fatos citados:** ao menos 25 estados dos EUA com ataques em sistemas como seguro-desemprego e pagamentos públicos;
  Maryland em estado de emergência; Trump mandou revisar a segurança das agências civis federais; ataques ao FBI e ao
  Departamento de Agricultura (novembro); pane da própria Microsoft em novembro (não foi ataque, segundo a empresa)
  que fez o Japão voltar ao papel e parou instituições financeiras em Hong Kong.
- **Ideia forte:** "uma única pessoa com mil agentes de IA faz em horas o que há dois anos exigia semanas das maiores
  potências".
- **Cuidado (checagem):** é uma fala de executivo em entrevista (Fortune, 10/12), não relatório nem previsão de ataque
  marcado. O próprio Metrópoles fecha: "não significa que um grande ataque seja inevitável".
- **Para o projeto:** é o melhor gancho de "por que agora" e o elo entre ataque digital e água/energia/comida, que é
  exatamente o PCV.

## 2. Atila Iamarino — "Se prepare para ficar offline" (11/12/2026, 30 min)

- **Tese:** várias quedas em poucas semanas (voos nos EUA, Microsoft dias sem Office/e-mail, Apple, bancos, freezers de
  supermercado e banco de sangue invadidos) não são coincidência, mas também não são "IA consciente atacando". São a
  soma de: IA que acha falhas muito mais rápido, internet sustentada por poucos mantenedores ("fita crepe": o PHP tem
  ~13 pessoas na fundação), cortes de equipes de TI, atualizações urgentes que derrubam sistemas, e "marketing
  apocalíptico" das empresas de IA.
- **Ponto honesto:** até a gravação (4/12), a maioria das quedas não tinha evidência de ciberataque (Microsoft, FAA e
  Apple atribuíram a atualizações e configurações).
- **Conclusão dele:** "se você achou 2026 turbulento, se prepara para 2027"; manter tudo atualizado com urgência e se
  acostumar com um "novo normal caótico".
- **Para o projeto:** sustenta a ideia central do PCN/PCV — não importa se a queda foi ataque ou falha: o serviço some
  do mesmo jeito, e o que vale é quanto tempo você aguenta sem ele.

## 3. CNN — "'All of us are under attack': World leaders call for AI regulation at G20" (15/12/2026, 20 min)

- **Fatos citados:** em uma semana, fábricas paradas na Coreia do Sul, terminais de porto na África do Sul, a maior rede
  de supermercados da Austrália sem compra online, portais de seguro-desemprego dos EUA fora do ar, e clientes da
  Principal Financial 12 dias sem acesso online à previdência (401k).
- **Falas no G20 (Miami):** o primeiro-ministro do Canadá, Mark Carney: "Estamos todos sob ataque, o tempo todo. O
  número de ataques subiu dez vezes." O presidente da Finlândia, Alexander Stubb: uma "catástrofe de IA, de uma forma
  ou de outra" nos próximos seis meses. (Confirmado no texto da ANI, 15/12.)
- **Contraponto:** o CEO da Hugging Face, Clem Delangue, diz que não é para guardar "sacos de dinheiro no quarto" nem
  gerador: até agora nada catastrófico, e a IA também defende (a empresa se defendeu de um ataque de agentes com um
  modelo aberto). Brad Smith (blog) pede testes obrigatórios dos modelos de fronteira e **mais resiliência para a
  infraestrutura crítica**.
- **Cuidado (checagem):** o título diz "pedem regulação de IA", mas a declaração final do G20 fala de riscos e
  soberania, sem regulação global; os EUA rejeitam novas regras.
- **Para o projeto:** dá a escala mundial e o equilíbrio — nem pânico, nem descaso: preparo.

## 4. PDF "Ataques a bancos e serviços essenciais" (INEMA, panorama de 15/12/2026, 3 páginas)

Panorama Brasil + mundo, cascata de impacto (banco → compras recusadas; energia → serviços fora; transporte → atraso;
hospital → ambulância desviada), tabela de impacto por duração (24 h / 7 dias / 30 dias) e o **índice de autonomia
AC0–AC7**. Termina com um exemplo de teste para a operação da própria INEMA.

**Correções feitas na checagem** (detalhe em `verificacao-noticias.md`):
- Einstein: a confirmação do 2º ataque é de **09–10/12**, não 02/12.
- Monadnock: desvio de ambulâncias desde **9/11**, "mais de um mês", não "cinco semanas" cravadas.
- Caixa R$ 140 mi: **relato de coluna com fonte anônima** (Tribuna de Minas, 11/12); a Caixa não confirmou; o "90%
  recuperado" não está na coluna. A operação da PF de 15/12 é outro caso (tokens gerados por funcionários aliciados).
- Porto de Santos: os R$ 100 mi são **estimativa de empresas** ouvidas pela Folha; a autoridade portuária nega
  prejuízo financeiro.
- Singapura: seis organizações de saúde (não sistemas do Ministério).

## 5. PDF "PCN, PCV e Continuidade Digital" (INEMA, proposta de 15/12/2026, 3 páginas)

PCN (negócios), PCV (vida — proposta conceitual, sem padronização) e PCD (digital), comparação em 10 dimensões, cinco
níveis de maturidade NC1–NC5 e o **teste de ausência** (24 h → permanente). Pergunta-chave: "se eu desaparecer amanhã,
por quanto tempo a empresa continua?" e "se eu não puder decidir, como minha família continua vivendo?".
Os dados internos da operação da INEMA citados no PDF ficam fora do material público.

## Síntese: o que o primeiro degrau precisa dizer

1. **Os fatos são reais e próximos:** banco, porto, hospital e polícia no Brasil em seis semanas; banco, hospital,
   bebida e saúde no mundo.
2. **Não é preciso pânico nem certeza de "ataque de IA":** ataque ou falha, o serviço some do mesmo jeito.
3. **A pergunta muda:** não "vão me atacar?", e sim "quantos dias eu aguento sem banco, internet, energia, água,
   remédio?".
4. **Próximo degrau:** o plano (PCN para a empresa, PCV para a casa), começando pelo índice de autonomia e pelo teste.
