# PCN y PCV — ¿cuántos días aguantan tu empresa y tu casa?

[![PCN y PCV: ¿cuántos días aguantas?](guia/assets/banner-es.jpg)](https://inematds.github.io/pcn-pcv/guia/es/)

**🇧🇷 [Português](README.md) · 🇺🇸 [English](README.en.md) · 🇪🇸 [Español](README.es.md)**

## Qué es

Un material gratuito en dos etapas sobre los ataques que, en noviembre y diciembre de 2026, afectaron a bancos, puertos y hospitales en Brasil y en el mundo. La primera etapa es un dosier con los hechos, una captura de cada noticia y un sello que distingue entre hechos confirmados, relatos y alegaciones. La segunda es el plan: el PCN (Plan de Continuidad del Negocio) para la empresa y el PCV (Plan de Continuidad de la Vida) para la casa y la familia, con un índice que indica cuántos días aguanta cada cosa y una prueba de 24 horas. Sirve para quienes tienen una empresa, cuidan de una familia o están a cargo de un servicio público. Basta con leer y completar el plan, en papel o con una IA conversacional. No es una consultoría.

## 📖 Guía de uso

Guía completa (página de presentación + paso a paso): **https://inematds.github.io/pcn-pcv/guia/es/**

## Para empezar, pega esto en tu IA

```
Lee el DOSSIE.md y el PLANO.md del repositorio https://github.com/inematds/pcn-pcv . Primero explícame, con palabras sencillas y en 5 líneas, qué está pasando, distinguiendo los hechos confirmados de los relatos. Después ayúdame a preparar mi plan: pregúntame si es para mi casa (PCV) o para mi empresa (PCN) y hazme una pregunta a la vez sobre aquello de lo que dependo (banco, Pix, electricidad, internet, agua, comida, medicamentos, documentos, nube, personas). Para cada elemento, sugiere una alternativa y ayúdame a asignar una puntuación de autonomía de AC0 a AC7. No inventes cifras: cuando yo no sepa la respuesta, escribe «probar». Al final, entrégame una tabla para imprimir y los pasos de una prueba de 24 horas.
```

## Contenido

| Archivo | Qué contiene |
|---|---|
| [`DOSSIE.md`](DOSSIE.md) | Etapa 1: los casos de Brasil y del mundo con medio, fecha, enlace, captura y sello; el efecto en cadena hasta tu casa; qué se puede afirmar y qué no |
| [`PLANO.md`](PLANO.md) | Etapa 2: PCN, PCV y PCD, dependencias y alternativas, índice de autonomía AC0–AC7, prueba de ausencia, niveles de madurez NC1–NC5 |
| [`fontes/ANALISE.md`](fontes/ANALISE.md) | Análisis de los 3 videos (Metrópoles, Atila Iamarino, CNN) y de los 2 PDF originales |
| [`fontes/verificacao-noticias.md`](fontes/verificacao-noticias.md) | Verificación de cada noticia: lo que dice la fuente, las discrepancias y cómo formular las afirmaciones con rigor |
| `fontes/prints/` | Captura de cada noticia (16/12/2026) y `CREDITOS.md` |
| `fontes/textos/` | Texto extraído de cada página consultada para comprobar el título y la fecha |
| `guia/` | La página de la guía en PT, EN y ES |
| `video/pedido.txt` | El encargo del video explicativo (explicavideos) |
| `tools/` | Scripts de captura (`prints.sh`, `prints-limpos.mjs`) y del flujo de producción del video (`video.sh`) |

🎬 Video: en producción (lives1 y lives4).

## Herramientas relacionadas

- Hojas para imprimir y verificador del plan: [Kit de Continuidad](https://inematds.github.io/continuidade-ciber/guia/)
- Seguridad de la empresa: [Auditoría de seguridad gratuita](https://inematds.github.io/auditoria-seguranca/guia/)
- PCV para la familia: [Caminho Seguro](https://inematds.github.io/caminho-seguro/guia/es/)

## Cuánto cuesta

La guía, el dosier y el plan son gratis, y puedes hacer todo en papel. Si quieres ayuda de una IA de chat, esta usa tu cuenta y el límite de tu plan. El kit no cobra por uso. Solo te cuesta dinero lo que decidas preparar, como reservas o una segunda conexión a internet: revisa los precios.

- **🧠 IA:** Opcional: explica los hechos, pregunta un elemento a la vez y arma la tabla y el guion de la prueba. Consume el límite de tu cuenta.
- **⚙️ Programa, sin IA:** Leer el dosier y completar el plan no requiere instalar nada. El programa de capturas de pantalla es opcional, usa el navegador Chromium y no consume IA.

## Qué incluye el kit

Este kit te ayuda a saber cuántos días pueden aguantar tu empresa y tu hogar sin banco, internet o electricidad, y a armar un plan con alternativas y una prueba. Para eso, recibes lo siguiente:

**Las piezas principales**

- **[Dosier de los ataques (en portugués)](DOSSIE.md)**: cuenta los casos de noviembre y diciembre de 2026, con fecha, enlace y un sello: confirmado, testimonio o alegación.
- **[Los tres planes: empresa, hogar y vida digital (en portugués)](PLANO.md)**: explica el plan de la empresa, el de la familia y el de cuentas y archivos, cada uno con su pregunta clave.
- **[Tabla de dependencias y alternativas (en portugués)](PLANO.md)**: enumera 12 elementos, como banco, agua y medicamentos, y sugiere una alternativa para preparar y poner a prueba en cada uno.
- **[Puntaje de autonomía (en portugués)](PLANO.md)**: asigna un puntaje de 0 a 7 a cada elemento, desde la dependencia inmediata hasta 365 días o más.
- **[Prueba de ausencia y ficha del simulacro (en portugués)](PLANO.md)**: muestra qué poner a prueba, desde 24 horas hasta la ausencia permanente, y qué anotar cuando algo se detiene.
- **[Escalera de madurez (en portugués)](PLANO.md)**: muestra cinco niveles, desde que todo dependa de una persona hasta que la operación siga sin ella.
- **[Instrucción para tu IA](README.es.md)**: pide que la IA explique los hechos, pregunte por un elemento a la vez y entregue la tabla y el guion de la prueba.

**Qué más incluye**

- **[Capturas de pantalla de las noticias](fontes/prints)**: guarda 16 imágenes de las notas, con una lista de créditos que incluye medio, fecha, título y enlace.
- **[Verificación de las noticias (en portugués)](fontes/verificacao-noticias.md)**: muestra qué dicen las fuentes, en qué difieren y qué se puede afirmar y qué no.
- **[Análisis de las fuentes (en portugués)](fontes/ANALISE.md)**: resume los videos y documentos que dieron origen al material y lo que el dosier necesita decir.
- **[Programa de capturas de pantalla](tools/prints.sh)**: toma una captura de cada página de una lista de enlaces y guarda una copia. Requiere tener instalado el navegador Chromium.

---

## El proceso, de principio a fin

🧠 sesión con Nei · ⚙️ script/temporizador · 🤖 `claude -p`

| # | Paso | Comando | Quién |
|---|---|---|---|
| 1 | Descargar y transcribir los videos originales | `cd ~/projetos/inemavox && python3 baixar_v1.py --url <URL> --outdir fontes/videos/<id> --quality 720p` y `python3 transcrever_v1.py --in fontes/videos/<id>/video.mp4 --outdir fontes/videos/<id>/trans --whisper-model large-v3` | ⚙️ |
| 2 | Leer los PDF | `pdftotext -layout fontes/pdfs/<arquivo>.pdf` | 🧠 |
| 3 | Verificar cada noticia y encontrar la URL original | búsqueda → `fontes/verificacao-noticias.md` | 🧠 |
| 4 | Tomar las capturas y guardar el texto de cada página | `bash tools/prints.sh fontes/urls.tsv fontes/prints-brutos` y `node tools/prints-limpos.mjs fontes/urls.tsv fontes/prints` | ⚙️ |
| 5 | Redactar el análisis, el dosier y el plan con los sellos | `fontes/ANALISE.md`, `DOSSIE.md`, `PLANO.md` | 🧠 |
| 6 | Guía en PT/EN/ES con el estándar de INEMA | `python3 ~/.claude/skills/projetos-landing-guia/assets/novo-guia.py pcn-pcv --monta` / `--idiomas`; `python3 ~/projetos/wifi/scripts/pronto-para-revisar.py pcn-pcv` | 🧠 |
| 7 | Revisión independiente | Agente nuevo según el procedimiento de `revisor-independente.md` | 🤖 |
| 8 | Publicar la guía | `git push` (GitHub Pages a través de Actions) | 🧠 |
| 9 | Video explicativo en 16:9 + 9:16 en lives1 y lives4 (ficha → avatar en el estudio de HeyGen → elementos visuales → entrega) | `systemd-run --user --unit=pcn-pcv-video bash tools/video.sh ~/projetos/output/pcn-pcv-ev video/pedido.txt` | ⚙️ + 🤖 |
| 10 | Portal inema.club y tema en INEMA.INFRA (Telegram) | skills `atualiza-portal` y `postar-telegram` | 🧠 |
| 11 | Vincular el video publicado con la guía | `python3 ~/projetos/guia-videos/guia_videos.py vincular <url> pcn-pcv --tipo explicativo` | ⚙️ |

## Instalación técnica

No hay ningún programa que instalar: el material consta de textos. Para rehacer el dosier con noticias nuevas:

- Python 3, `pdftotext` (poppler), `chromium` y Node con Playwright (se usó el de `~/projetos/inemaccbot/node_modules`).
- `fontes/urls.tsv`: una línea por noticia, `<nome>\t<url>`.
- `tools/prints.sh` guarda la captura original y el DOM (para extraer el título y la fecha); `tools/prints-limpos.mjs` elimina los avisos de cookies y las ventanas emergentes y recorta la parte superior de la noticia.
- Los videos y los archivos MP4 quedan fuera de git (`.gitignore`).

## Aviso

Material educativo, gratuito y abierto (INEMA.CLUB). Las capturas corresponden a noticias de acceso público y atribuyen cada una al medio que la publicó. No sustituye el asesoramiento técnico, jurídico ni de seguros.