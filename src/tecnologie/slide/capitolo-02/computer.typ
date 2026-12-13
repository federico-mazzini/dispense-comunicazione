#import "/styles/slides.typ": *
#import "immagini.typ": figura

// Informatica personale · 45 minuti. Storia dell’informatica, pp. 17–26.
// Integrazioni da Spillare, fascicolo 3, pp. 6–15.
#copertina(
  [Tecnologie e trasformazione della comunicazione],
  [La rivoluzione digitale],
  [Il computer da strumento di calcolo a mezzo di comunicazione],
)

#slide([L’informatica centralizzata], centra: true)[
  Nei primi decenni dell’informatica commerciale, i costi e le dimensioni dei calcolatori ne limitavano l’impiego soprattutto alle grandi organizzazioni.

  #v(12pt)
  #colonne(
    voce([Centro di elaborazione], [Un unico centro raccoglieva i dati dei diversi uffici. Personale specializzato gestiva le macchine e organizzava il lavoro.]),
    voce([Accesso al calcolo], [Gli uffici trasmettevano al centro i dati da elaborare e ricevevano i risultati secondo i tempi stabiliti dal servizio.]),
  )
]

#slide([UNIVAC I], sottotitolo: [L’elaborazione commerciale dei dati])[
  #grid(columns: (390pt, 1fr), gutter: 32pt, align: horizon,
    figura("univac", "UNIVAC I, 1951"),
    [L’*UNIVAC I* fu uno dei primi computer commerciali. Nel 1951 il primo esemplare fu consegnato all’ufficio del censimento degli Stati Uniti.

    L’elaborazione automatica di grandi quantità di dati permise di estendere l’impiego dei calcolatori alle attività statistiche, amministrative e assicurative.],
  )
]

#slide([I mainframe])[
  Un *mainframe* è un elaboratore centrale progettato per gestire grandi quantità di dati e numerose operazioni per conto di più utenti.

  #align(center, image("/assets/tecnologie/storia-informatica/mainframe.png", height: 183pt, alt: "Unità di elaborazione e periferiche di un mainframe storico"))

  I primi mainframe occupavano interi locali. Con l’introduzione dei *terminali*, più utenti poterono accedere alle risorse dell’elaboratore centrale da postazioni diverse.
]

#slide([Il transistor])[
  Il *transistor* è un componente elettronico a semiconduttore. Nei circuiti digitali può funzionare come un interruttore che controlla il passaggio della corrente.

  #colonne(
    figura("valvola", "Valvola termoionica", h: 133pt),
    figura("transistor", "Transistor", h: 133pt),
  )

  I transistor sostituirono progressivamente le valvole termoioniche. Erano più piccoli, più resistenti e consumavano meno energia.
]

#slide([Il circuito integrato])[
  #grid(columns: (320pt, 1fr), gutter: 35pt, align: horizon,
    figura("chip", "Circuito integrato nel suo involucro"),
    [Il *circuito integrato*, o *microchip*, riunisce numerosi componenti elettronici e i loro collegamenti su un piccolo supporto di materiale semiconduttore, generalmente silicio.

    Il perfezionamento dei processi di produzione ha permesso di integrare nello stesso chip un numero crescente di transistor, fino a diversi miliardi.],
  )
]

#slide([Il microprocessore], centra: true)[
  Il *microprocessore* è un circuito integrato che svolge le funzioni dell’unità centrale di elaborazione (CPU).

  #v(8pt)
  #colonne(
    voce([Funzione], [La CPU esegue le istruzioni dei programmi, effettua operazioni aritmetiche e logiche e coordina le attività del computer.]),
    voce([Evoluzione], [Nel 1971 Intel presentò il 4004, uno dei primi microprocessori commerciali. Al suo sviluppo contribuì l’ingegnere italiano Federico Faggin.]),
  )

  L’integrazione della CPU in un unico chip ridusse lo spazio e il numero di componenti necessari per costruire un calcolatore.
]

#slide([La miniaturizzazione], centra: true)[
  La *miniaturizzazione* consiste nella progressiva riduzione delle dimensioni dei componenti elettronici e dei circuiti.

  #v(8pt)
  #grid(columns: (210pt, 1fr), column-gutter: 22pt, row-gutter: 21pt,
    etichetta[Dimensioni], [Funzioni che richiedevano più schede elettroniche possono essere integrate in pochi chip.],
    etichetta[Prestazioni], [A parità di spazio si possono realizzare circuiti più complessi e memorie più capienti.],
    etichetta[Costi], [L’integrazione e la produzione su larga scala riducono il costo di elaborazione e favoriscono la diffusione dei computer.],
  )
]

#slide([Il personal computer])[
  Il *personal computer* (PC) è un elaboratore destinato all’uso individuale. Può eseguire i programmi e conservare i dati direttamente sulla postazione dell’utente.

  #colonne(
    figura("apple-i", "Apple I in un allestimento in legno, 1976", h: 158pt),
    figura("pet", "Commodore PET, 1977", h: 158pt),
  )

  Dalla seconda metà degli anni Settanta si diffusero computer da scrivania con cui era possibile interagire direttamente tramite tastiera e monitor.
]

#slide([L’interfaccia grafica])[
  #grid(columns: (383pt, 1fr), gutter: 34pt, align: horizon,
    figura("macintosh", "Apple Macintosh, 1984"),
    [L’*interfaccia grafica* (GUI) consente di interagire con il computer attraverso finestre, icone e menu.

    Il mouse permette di spostare il puntatore e selezionare sullo schermo le operazioni da eseguire.

    Nel 1984 il Macintosh contribuì a diffondere questa modalità di interazione, riducendo la necessità di memorizzare comandi testuali.],
  )
]

#slide([La democratizzazione dell’informatica], centra: true)[
  La *democratizzazione dell’informatica* è il processo attraverso cui l’uso del computer si è esteso da una cerchia ristretta di specialisti a fasce più ampie della popolazione.

  #v(12pt)
  #colonne(
    voce([Accessibilità economica], [La riduzione dei costi ha favorito la diffusione dei personal computer negli uffici, nelle scuole e nelle abitazioni.]),
    voce([Facilità d’uso], [Le interfacce grafiche e i programmi applicativi hanno reso più semplice produrre, modificare e conservare documenti in autonomia.]),
  )
]
