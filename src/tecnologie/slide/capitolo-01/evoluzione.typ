#import "/styles/slides.typ": *

// Riferimento per la sintesi storica e sociale: Wikipedia, «Mezzo di comunicazione di massa».
// https://it.wikipedia.org/wiki/Mezzo_di_comunicazione_di_massa
// Lezione 1.pdf, pp. 14–15. Immagini della cronologia estratte da p. 14,
// tranne la foto di scena di La strada, accreditata in evoluzione-dei-media.typ.
// Stampa in Cina: https://courier.unesco.org/en/articles/art-book-china-new-discoveries-ancient-treasures
#import "tappe.typ": tappe

#slide([L’evoluzione dei media])[
  #set text(size: 26pt)
  Per *evoluzione dei media* si intende il cambiamento nel tempo dei mezzi con cui si conservano, si trasmettono e si condividono le informazioni.

  #v(12pt)
  #let tappa(dati, sopra) = {
    let (file, nome, ..date) = dati
    let foto = image("/assets/tecnologie/evoluzione/" + if file == "internet" { "rete-mondiale.png" } else if file == "cinema" { "cinema.jpg" } else { "cronologia/" + file + ".png" }, height: 67pt, width: 106pt, fit: "contain", alt: nome)
    let testo = stack(dir: ttb, spacing: 6pt, etichetta(nome), ..date.map(d => text(size: 17pt, d)))
    box(width: 172pt, height: 143pt, align(center + (if sopra { bottom } else { top }),
      stack(dir: ttb, spacing: 8pt, ..if sopra { (foto, testo) } else { (testo, foto) })))
  }
  #stack(dir: ttb, spacing: 8pt,
    grid(columns: (1fr,) * 5, align: center, ..range(0,9,step:2).map(i => tappa(tappe.at(i), true))),
    grid(columns: (1fr,) * 10, align: center + horizon, ..range(10).map(i => box(width: 100%, height: 10pt, [
      #place(left + horizon, line(length: 100%, stroke: 2pt + rosso))
      #if i > 0 { place(left + horizon, dx: -5pt, circle(radius: 5pt, fill: rosso)) }
    ]))),
    align(center, grid(columns: (172.8pt,) * 4, align: center, ..range(1,9,step:2).map(i => tappa(tappe.at(i), false)))),
  )
]

#slide([La mediatizzazione], centra: true)[
  La *mediatizzazione* è il processo con cui i media trasformano nel tempo il modo in cui le persone comunicano e le loro abitudini quotidiane.

  A seconda del mezzo usato, cambiano i tempi di risposta e il modo di esprimersi. Questo influisce su come le persone si informano, lavorano e mantengono i contatti.

  #block(width: 100%, fill: sfondo, inset: (x: 16pt, y: 12pt), stroke: (left: 3pt + rosso))[
    #set text(size: 21pt)
    Esempi di mediatizzazione oggi sono
    #list(spacing: 17pt,
      [le *relazioni sociali*, sempre più mediate dalle piattaforme digitali e condizionate dalle loro regole,],
      [il *giornalismo online*, in cui le redazioni aggiornano di continuo gli articoli per stare al passo con la rapidità di diffusione delle notizie,],
      [i *video girati in verticale* per adattarsi al formato dei social sullo schermo degli smartphone.],
    )
  ]
]

#slide([Analizziamo la mediatizzazione], centra: true)[
  #set text(size: 21pt)
  #set par(leading: 0.32em, spacing: 0.65em)
  Analizziamo l’impatto dei mezzi di comunicazione sulla società attraverso alcuni estratti del libro _Gli strumenti del comunicare_ (1964) di Marshall McLuhan.

  #enum(numbering: n => text(fill: rosso, weight: "bold")[#n.], spacing: 12pt,
    [Analizzare, anche con il supporto dell’*intelligenza artificiale*, il testo assegnato al proprio gruppo.],
    [Esaminare le *domande guida* riportate nella slide successiva e individuare nel testo gli elementi utili per rispondere.],
    [Rielaborare le informazioni raccolte e formulare una risposta per ciascuna domanda guida.],
  )

  #v(14pt)
  #text(fill: rosso)[*Elaborato richiesto:*] un documento Google contenente il prompt iniziale dato all’intelligenza artificiale e, per ciascuna domanda guida, la relativa risposta rielaborata dal gruppo.

  #text(fill: rosso)[*Prossima lezione:*] ogni gruppo riporterà quanto analizzato al resto della classe.

  #block(width: 100%, fill: sfondo, inset: (x: 14pt, y: 10pt))[
    #set text(size: 19pt)
    #text(fill: rosso)[*Esempio di prompt:*] «Sto studiando Tecnologie della comunicazione e devo analizzare l’evoluzione dei media, in particolare l’avvento del [medium]. Frequento il quarto anno di un istituto tecnico commerciale e mi è stato assegnato questo testo di Marshall McLuhan. Puoi aiutarmi a…»
  ]
]

#slide([Le dimensioni dell’analisi], centra: true)[
  #set text(size: 20pt)
  #set par(leading: 0.32em)
  #show table.cell.where(y: 0): set text(weight: "bold", size: 19pt, fill: white)
  #pad(x: -20pt, table(
    columns: (120pt, 140pt, 130pt, 132pt, 131pt, 129pt, 1fr),
    rows: (72pt, 205pt),
    stroke: 0.65pt + rgb("#bcb5b5"),
    inset: (x: 6pt, y: 10pt),
    align: center + horizon,
    fill: (x, y) => if y == 0 { rosso } else { sfondo },
    table.header([Dimensione], [Comunicativa], [Sociale e relazionale], [Culturale],
      [Economica e aziendale], [Politica e informativa], [Etica]),
    [*Aspetti da analizzare*],
    [Che cosa permette di fare questo mezzo che prima non era possibile?],
    [Come cambia la vita quotidiana e le relazioni tra le persone?],
    [Come cambia il modo di conoscere, imparare e diffondere le idee?],
    [Quali nuove attività economiche nascono? Come cambia il lavoro?],
    [Chi può diffondere le informazioni? Chi può riceverle?],
    [Quali problemi o conseguenze negative emergono?],
  ))
]
