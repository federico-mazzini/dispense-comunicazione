# Istruzioni operative per l’agente

## Struttura del progetto

I sorgenti sono organizzati prima per percorso e poi per tipo di materiale.

```text
src/
├── aziendale/
│   ├── slide/
│   └── dispense/
└── tecnologie/
    ├── slide/
    └── dispense/
```

Le presentazioni di `tecnologie` sono in `src/tecnologie/slide/`. Le slide e le dispense dei due percorsi resteranno indipendenti. Per il percorso `tecnologie` si potranno riprendere e adattare definizioni, immagini ed esempi del percorso `aziendale`, mantenendo coerenza concettuale, terminologica e grafica.

- `src/aziendale/dispense/main.typ`: documento principale che raccoglie le dispense in un unico PDF.
- `src/aziendale/dispense/capitoli/`: un sorgente per ciascun capitolo, per aggiornare separatamente teoria ed esempi.
- `src/aziendale/slide/`: i tre documenti principali delle presentazioni.
- `src/aziendale/slide/capitolo-01/`, `capitolo-02/` e `capitolo-03/`: contenuti delle slide, suddivisi per capitolo; i casi video sono in `src/aziendale/slide/capitolo-01/video/`.
- `styles/template.typ` e `styles/slides.typ`: stili delle dispense e delle slide.
- `assets/svg/` e `assets/video/`: illustrazioni e risorse video locali.
- `scripts/build.sh`: compilazione dei PDF.
- `.github/workflows/build-pdf.yml`: compilazione e pubblicazione su GitHub.

### Materiali dei tre capitoli

| Capitolo | Dispense | Slide |
| --- | --- | --- |
| 1 — La comunicazione | [Sorgente](src/aziendale/dispense/capitoli/01-la-comunicazione.typ) | [PDF pubblicato](https://federico-mazzini.github.io/dispense-comunicazione/slide-comunicazione.pdf) · [Sorgente](src/aziendale/slide/slide-comunicazione.typ) |
| 2 — La comunicazione aziendale | [Sorgente](src/aziendale/dispense/capitoli/02-la-comunicazione-aziendale.typ) | [PDF pubblicato](https://federico-mazzini.github.io/dispense-comunicazione/slide-comunicazione-aziendale.pdf) · [Sorgente](src/aziendale/slide/slide-comunicazione-aziendale.typ) |
| 3 — Le modalità della comunicazione aziendale | [Sorgente](src/aziendale/dispense/capitoli/03-le-modalita-della-comunicazione-aziendale.typ) | [PDF pubblicato](https://federico-mazzini.github.io/dispense-comunicazione/modalita-comunicazione.pdf) · [Sorgente](src/aziendale/slide/modalita-comunicazione.typ) |

Le dispense raccolgono tutti e tre i capitoli in un unico PDF. Le slide di tutti e tre i capitoli sono incluse nella build e nella pubblicazione automatica.

## Modifica dei materiali

- Compila sempre `src/aziendale/dispense/main.typ`; i capitoli sono in `src/aziendale/dispense/capitoli/` e il template comune in `styles/template.typ`.
- Modifica i tre capitoli in `src/aziendale/dispense/capitoli/`, che contengono la teoria e i 18 esempi. Non inventare contenuti, casi o fonti mancanti.
- Per le immagini usa fotografie e schermate autentiche fornite dal docente o reperite online verificando fonte e diritti di utilizzo. Privilegia immagini di qualità e di valore storico che mostrino lo strumento in uso o rendano visibile il fenomeno descritto. Se mancano immagini adatte, chiedile al docente. Evita ricostruzioni e simulazioni grafiche.
- Usa gli SVG in `assets/svg/` con percorsi dalla radice, per esempio `/assets/svg/modello.svg`.
- Aggiungi ogni nuovo capitolo a `src/aziendale/dispense/main.typ` con `#include "capitoli/nome.typ"`. Mantieni gli stili e i componenti nel template.
- Le slide teoriche del capitolo 1 sono in `src/aziendale/slide/capitolo-01/`; le slide 2–6 sul processo comunicativo sono in `processo.typ`. I 9 casi video inclusi (12 slide) sono in `src/aziendale/slide/capitolo-01/video/`. L’ordine delle 25 slide è definito in `src/aziendale/slide/slide-comunicazione.typ`. Il template 16:9 è `styles/slides.typ`, che importa i colori delle dispense.
- I casi 2–4 seguono la slide «Analizziamo una comunicazione» (`14.typ`); il caso 5 segue il primo assioma; il caso 1 segue il secondo assioma; i casi 7–8 seguono i rispettivi assiomi; i casi 9–10 seguono il quinto assioma con una slide di visione congiunta e una di domande comuni. Le slide di soluzione dei casi sugli assiomi sono conservate nei sorgenti. Conserva i file delle 20 slide teoriche originarie. Le miniature locali e i riferimenti YouTube sono in `assets/video/`, con provenienza e metadati in `fonti.json`. La build non richiede accesso a YouTube.

## Compilazione locale

È richiesto **Typst 0.15.1**. Dalla radice del progetto:

```bash
bash scripts/build.sh
```

Lo script genera:

- `dist/aziendale/dispense-comunicazione.pdf` — dispense complete;
- `dist/aziendale/slide-comunicazione.pdf` — slide del capitolo 1;
- `dist/aziendale/slide-comunicazione-aziendale.pdf` — slide del capitolo 2;
- `dist/aziendale/modalita-comunicazione.pdf` — slide del capitolo 3.

In `dist/tecnologie/` vengono generati `comunicazione-media-societa.pdf`, `evoluzione-dei-media.pdf` e `rivoluzione-digitale.pdf`.

I PDF generati in `dist/` non devono essere versionati. La compilazione usa le miniature video locali e non richiede accesso a YouTube.

Prima del commit controlla visivamente tutte le pagine.

Per compilare soltanto le slide: `typst compile --root . src/aziendale/slide/slide-comunicazione.typ dist/aziendale/slide-comunicazione.pdf`.

## Commit `[pdf]` e GitHub Action

Per compilare il PDF su GitHub, inserisci `[pdf]` nel messaggio dell’ultimo commit del push su `main`:

```bash
git add src styles README.md
git commit -m "[pdf] Aggiorna le dispense"
git push origin main
```

Quando l’esecuzione riesce, GitHub Pages pubblica i PDF di `dist/aziendale/` alla radice del sito e quelli di `dist/tecnologie/` in `tecnologie/`. Nella pagina dell’esecuzione sono inoltre disponibili per 30 giorni gli artifact:

- `dispense-comunicazione-pdf` — dispense complete;
- `slide-comunicazione-pdf` — slide del capitolo 1;
- `slide-comunicazione-aziendale-pdf` — slide del capitolo 2;
- `modalita-comunicazione-pdf` — slide del capitolo 3.

Per avviare il workflow manualmente usa **Actions → Compila PDF → Run workflow**. In caso di errore controlla i log. Nessun nuovo PDF viene pubblicato.
