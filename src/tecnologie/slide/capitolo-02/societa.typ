#import "/styles/slides.typ": *
#import "immagini.typ": figura

// Informatica pervasiva · 30 minuti. Storia dell’informatica, pp. 19–20, 39.
// Spillare, fascicolo 3, pp. 28–31, fascicolo 4, pp. 3–6 e 10–16.
#slide([Lo smartphone], sottotitolo: [L’informatica pervasiva])[
  #grid(columns: (295pt, 1fr), gutter: 36pt, align: horizon,
    figura("smartphone", "Dispositivo mobile con schermo tattile", h: 252pt),
    [Lo *smartphone* è un telefono cellulare dotato di un sistema operativo che consente di eseguire applicazioni e di accedere a Internet.

    La sua diffusione ha reso possibile produrre, consultare e trasmettere informazioni durante gli spostamenti.

    Si parla di *informatica pervasiva* quando l’elaborazione digitale si integra negli oggetti e nelle attività quotidiane.],
  )
]

#slide([La convergenza tecnologica], centra: true)[
  La *convergenza tecnologica* è il processo attraverso cui funzioni in precedenza affidate a strumenti distinti vengono integrate nello stesso sistema digitale.

  #v(12pt)
  #grid(columns: (180pt, 1fr), column-gutter: 22pt, row-gutter: 20pt,
    etichetta[Produzione], [Lo smartphone consente di scrivere testi, registrare suoni e acquisire fotografie e video.],
    etichetta[Elaborazione], [Le applicazioni permettono di modificare e combinare contenuti espressi in linguaggi diversi.],
    etichetta[Trasmissione], [La connessione alla rete consente di distribuire i contenuti dallo stesso dispositivo con cui sono stati prodotti.],
  )
]

#slide([La connettività permanente], centra: true)[
  La diffusione delle reti mobili e dei dispositivi portatili consente di mantenere l’accesso ai servizi digitali in luoghi e momenti diversi, dove la copertura è disponibile.

  #v(10pt)
  #colonne(
    voce([Comunicazione a distanza], [L’accesso alle informazioni durante gli spostamenti facilita il coordinamento del lavoro e la continuità delle relazioni personali.]),
    voce([Reperibilità], [L’aspettativa di risposte immediate può estendere i tempi di lavoro, interrompere le attività in corso e rendere più difficile separare vita privata e professionale.]),
  )
]

#slide([La società dell’informazione], centra: true)[
  Nella *società dell’informazione* la produzione, l’elaborazione e la diffusione delle informazioni assumono un ruolo centrale nell’economia e nella vita sociale.

  #v(10pt)
  #colonne(
    voce([Attività economiche], [La capacità di interpretare i dati orienta le decisioni delle imprese, l’organizzazione del lavoro e la produzione di beni e servizi.]),
    voce([Vita sociale e culturale], [L’accesso agli archivi digitali amplia le possibilità di studio e di ricerca. La raccolta di dati sulle attività personali pone problemi di tutela della riservatezza.]),
  )
]

#slide([La società in rete], sottotitolo: [Manuel Castells · Network society])[
  Con l’espressione *società in rete*, Manuel Castells descrive una forma di organizzazione sociale in cui molte attività si svolgono attraverso reti di relazioni.

  #v(8pt)
  #colonne(
    voce([Nodi], [Persone, imprese e istituzioni che partecipano alla rete e coordinano le proprie attività.]),
    voce([Flussi], [Scambi di informazioni, conoscenze e capitali che collegano i nodi anche a grande distanza.]),
  )

  Le tecnologie digitali permettono di coordinare rapidamente attività distribuite in più paesi e di modificare i rapporti tra le organizzazioni coinvolte.
]

#slide([Il divario digitale], centra: true)[
  Il *divario digitale* è l’insieme delle disuguaglianze tra persone, gruppi sociali e territori nell’accesso alle tecnologie digitali e nella capacità di trarne beneficio.

  #v(10pt)
  #grid(columns: (185pt, 1fr), column-gutter: 22pt, row-gutter: 22pt,
    etichetta[Accesso], [La disponibilità di una connessione affidabile e i costi di accesso incidono sulla possibilità di utilizzare i servizi digitali.],
    etichetta[Competenze], [L’autonomia nell’uso degli strumenti dipende anche dalla capacità di cercare, valutare e produrre informazioni.],
    etichetta[Opportunità], [Le differenze di accesso e di competenze possono tradursi in disuguaglianze nello studio, nel lavoro e nella partecipazione sociale.],
  )
]
