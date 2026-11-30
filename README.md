# Elementi di comunicazione e comunicazione aziendale

- [**Apri le dispense**](https://federico-mazzini.github.io/dispense-comunicazione/dispense-comunicazione.pdf)
- [**Slide capitolo 1 — La comunicazione**](https://federico-mazzini.github.io/dispense-comunicazione/slide-comunicazione.pdf)
- [**Slide capitolo 2 — La comunicazione aziendale**](https://federico-mazzini.github.io/dispense-comunicazione/slide-comunicazione-aziendale.pdf)
- [**Slide capitolo 3 — Le modalità della comunicazione aziendale**](https://federico-mazzini.github.io/dispense-comunicazione/modalita-comunicazione.pdf)

I collegamenti ai PDF aprono l’ultima versione pubblicata per la classe. I nuovi collegamenti diventano disponibili dopo la prima pubblicazione riuscita che li include.

## Materiali dei tre capitoli

| Capitolo | Dispense | Slide |
| --- | --- | --- |
| 1 — La comunicazione | [Sorgente](src/dispense/capitoli/01-la-comunicazione.typ) | [PDF pubblicato](https://federico-mazzini.github.io/dispense-comunicazione/slide-comunicazione.pdf) · [Sorgente](src/slide/slide-comunicazione.typ) |
| 2 — La comunicazione aziendale | [Sorgente](src/dispense/capitoli/02-la-comunicazione-aziendale.typ) | [PDF pubblicato](https://federico-mazzini.github.io/dispense-comunicazione/slide-comunicazione-aziendale.pdf) · [Sorgente](src/slide/slide-comunicazione-aziendale.typ) |
| 3 — Le modalità della comunicazione aziendale | [Sorgente](src/dispense/capitoli/03-le-modalita-della-comunicazione-aziendale.typ) | [PDF pubblicato](https://federico-mazzini.github.io/dispense-comunicazione/modalita-comunicazione.pdf) · [Sorgente](src/slide/modalita-comunicazione.typ) |

Le dispense raccolgono tutti e tre i capitoli in un unico PDF. Le slide di tutti e tre i capitoli sono incluse nella build e nella pubblicazione automatica.

## Compilazione locale

È richiesto **Typst 0.15.1**. Dalla radice del progetto:

```bash
bash scripts/build.sh
```

Lo script genera:

- `dist/dispense-comunicazione.pdf` — dispense complete;
- `dist/slide-comunicazione.pdf` — slide del capitolo 1;
- `dist/slide-comunicazione-aziendale.pdf` — slide del capitolo 2;
- `dist/modalita-comunicazione.pdf` — slide del capitolo 3.

I PDF generati in `dist/` non devono essere versionati. La compilazione usa le miniature video locali e non richiede accesso a YouTube.

## Pubblicazione e download

Il workflow **Compila PDF** parte su `main` quando il messaggio dell’ultimo commit del push contiene `[pdf]`. Può essere avviato anche manualmente da **Actions → Compila PDF → Run workflow**.

Quando l’esecuzione riesce, i PDF prodotti dallo script vengono pubblicati su GitHub Pages. Nella pagina dell’esecuzione sono inoltre disponibili per 30 giorni gli artifact:

- `dispense-comunicazione-pdf` — dispense complete;
- `slide-comunicazione-pdf` — slide del capitolo 1;
- `slide-comunicazione-aziendale-pdf` — slide del capitolo 2;
- `modalita-comunicazione-pdf` — slide del capitolo 3.

In caso di errore, controllare i log dell’esecuzione.

## Struttura del progetto

- `src/dispense/main.typ`: documento principale che raccoglie le dispense in un unico PDF.
- `src/dispense/capitoli/`: un sorgente per ciascun capitolo, per aggiornare separatamente teoria ed esempi.
- `src/slide/`: i tre documenti principali delle presentazioni.
- `src/slide/capitolo-01/`, `capitolo-02/` e `capitolo-03/`: contenuti delle slide, suddivisi per capitolo; i casi video sono in `src/slide/capitolo-01/video/`.
- `styles/template.typ` e `styles/slides.typ`: stili delle dispense e delle slide.
- `assets/svg/` e `assets/video/`: illustrazioni e risorse video locali.
- `scripts/build.sh`: compilazione dei PDF.
- `.github/workflows/build-pdf.yml`: compilazione e pubblicazione su GitHub.
