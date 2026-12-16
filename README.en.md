# PCN and PCV — how many days can your business and household keep going?

[![PCN and PCV: how many days can you keep going?](guia/assets/banner-en.jpg)](https://inematds.github.io/pcn-pcv/guia/en/)

**🇧🇷 [Português](README.md) · 🇺🇸 [English](README.en.md) · 🇪🇸 [Español](README.es.md)**

## What it is

A free, two-part resource about the attacks that disrupted banks, ports, and hospitals in Brazil and around the world in November and December 2026. The first part is a dossier with the facts, a screenshot of each news article, and a label that distinguishes confirmed facts, reports, and allegations. The second part is the plan: the PCN (Business Continuity Plan) for your business and the PCV (Life Continuity Plan) for your household and family, with an index that shows how many days each item can last and a 24-hour test. It’s for anyone who runs a business, cares for a family, or is responsible for a public service. Just read it and fill it out, on paper or with an AI chatbot. It isn’t a consulting service.

## 📖 User guide

Full guide (landing page + step-by-step instructions): **https://inematds.github.io/pcn-pcv/guia/en/**

## To get started, paste this into your AI chatbot

```
Read DOSSIE.md and PLANO.md from the repository https://github.com/inematds/pcn-pcv . First, explain what is happening in plain language and in 5 lines, distinguishing confirmed facts from reports. Then help me build my plan: ask whether it’s for my household (PCV) or my business (PCN), and ask one question at a time about what I depend on (banking, Pix, electricity, internet, water, food, medication, documents, cloud services, people). For each item, suggest an alternative and help me assign an autonomy rating from AC0 to AC7. Don’t make up numbers: if I don’t know, write "test". At the end, give me a printable table and a step-by-step plan for a 24-hour test.
```

## Contents

| File | What’s inside |
|---|---|
| [`DOSSIE.md`](DOSSIE.md) | Part 1 — cases from Brazil and around the world, with the outlet, date, link, screenshot, and label for each. It traces how disruptions can reach your household and explains what the evidence supports and where it falls short. |
| [`PLANO.md`](PLANO.md) | Part 2 — PCN, PCV, and PCD, dependencies and alternatives, the AC0–AC7 autonomy index, a test for going without a dependency, and NC1–NC5 maturity levels |
| [`fontes/ANALISE.md`](fontes/ANALISE.md) | Analysis of the 3 videos (Metrópoles, Atila Iamarino, CNN) and the 2 source PDFs |
| [`fontes/verificacao-noticias.md`](fontes/verificacao-noticias.md) | Fact-check of each news article, covering what the source says, discrepancies, and wording supported by the evidence |
| `fontes/prints/` | A screenshot of each article (16/12/2026) and `CREDITOS.md` |
| `fontes/textos/` | Text extracted from each page reviewed, for checking titles and dates |
| `guia/` | The guide page in PT, EN, and ES |
| `video/pedido.txt` | The brief for the explainer video (explicavideos) |
| `tools/` | Screenshot scripts (`prints.sh`, `prints-limpos.mjs`) and the video production script (`video.sh`) |

🎬 Video: in production (lives1 and lives4).

## Related tools

- Printable worksheets and plan checker — [Continuity Kit](https://inematds.github.io/continuidade-ciber/guia/)
- Business security — [Free security audit](https://inematds.github.io/auditoria-seguranca/guia/)
- LCP for your family: [Caminho Seguro](https://inematds.github.io/caminho-seguro/guia/en/)

---

## The process from start to finish

🧠 session with Nei · ⚙️ script/timer · 🤖 `claude -p`

| # | Step | Command | Who |
|---|---|---|---|
| 1 | Download and transcribe the source videos | `cd ~/projetos/inemavox && python3 baixar_v1.py --url <URL> --outdir fontes/videos/<id> --quality 720p` and `python3 transcrever_v1.py --in fontes/videos/<id>/video.mp4 --outdir fontes/videos/<id>/trans --whisper-model large-v3` | ⚙️ |
| 2 | Read the PDFs | `pdftotext -layout fontes/pdfs/<arquivo>.pdf` | 🧠 |
| 3 | Verify each news article and find its original URL | research → `fontes/verificacao-noticias.md` | 🧠 |
| 4 | Take screenshots and save the text of each page | `bash tools/prints.sh fontes/urls.tsv fontes/prints-brutos` and `node tools/prints-limpos.mjs fontes/urls.tsv fontes/prints` | ⚙️ |
| 5 | Write the analysis, dossier, and plan with the labels | `fontes/ANALISE.md`, `DOSSIE.md`, `PLANO.md` | 🧠 |
| 6 | Create the PT/EN/ES guide to the INEMA standard | `python3 ~/.claude/skills/projetos-landing-guia/assets/novo-guia.py pcn-pcv --monta` / `--idiomas`; `python3 ~/projetos/wifi/scripts/pronto-para-revisar.py pcn-pcv` | 🧠 |
| 7 | Independent review | New agent following the `revisor-independente.md` runbook | 🤖 |
| 8 | Publish the guide | `git push` (GitHub Pages via Actions) | 🧠 |
| 9 | Produce a 16:9 + 9:16 explainer video for lives1 and lives4 (brief → avatar in HeyGen Studio → visuals → delivery) | `systemd-run --user --unit=pcn-pcv-video bash tools/video.sh ~/projetos/output/pcn-pcv-ev video/pedido.txt` | ⚙️ + 🤖 |
| 10 | Update the inema.club portal and add a topic in INEMA.INFRA (Telegram) | `atualiza-portal` and `postar-telegram` skills | 🧠 |
| 11 | Link the published video to the guide | `python3 ~/projetos/guia-videos/guia_videos.py vincular <url> pcn-pcv --tipo explicativo` | ⚙️ |

## Technical setup

The resource consists of written documents and requires no installation. To rebuild the dossier with new articles:

- Python 3, `pdftotext` (poppler), `chromium`, and Node with Playwright (the copy in `~/projetos/inemaccbot/node_modules` was used).
- `fontes/urls.tsv` contains one line per article in the format `<nome>\t<url>`.
- `tools/prints.sh` saves the raw screenshot and the DOM so the title and date can be extracted. `tools/prints-limpos.mjs` removes cookie banners and pop-ups and crops the screenshot to the top of the article.
- Videos and MP4 files are excluded from Git (`.gitignore`).

## Notice

Free and open educational material (INEMA.CLUB). The screenshots are from publicly available articles and credit the original outlets. This material does not replace professional technical, legal, or insurance advice.