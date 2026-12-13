#import "/styles/slides.typ": *
#import "immagini.typ": figura

// Informatica connessa · 45 minuti. Storia dell’informatica, pp. 35–37, 39–40.
// Spillare, fascicolo 3, pp. 18–27 e 32, fascicolo 4, pp. 15–17, fascicolo 5, pp. 3–5.
#slide([La digitalizzazione dell’informazione], centra: true)[
  La *digitalizzazione* consiste nella rappresentazione delle informazioni mediante sequenze di cifre. Nei computer si utilizza il *sistema binario*, basato sulle cifre 0 e 1.

  #v(8pt)
  #colonne(
    voce([Rappresentazione], [L’unità elementare di informazione è il *bit*. Attraverso regole di codifica diverse, sequenze di bit rappresentano testi, immagini, suoni e video.]),
    voce([Elaborazione], [La rappresentazione binaria permette di utilizzare gli stessi dispositivi per memorizzare, elaborare e trasmettere contenuti di natura diversa.]),
  )
]

#slide([Le reti di computer], centra: true)[
  Una *rete informatica* è un insieme di dispositivi collegati tra loro per scambiare dati e condividere risorse.

  #v(12pt)
  #colonne(
    voce([Elaborazione locale], [Il computer esegue operazioni sui dati disponibili nella propria memoria e nei propri archivi.]),
    voce([Comunicazione in rete], [Il collegamento consente di accedere a risorse remote e di trasmettere informazioni ad altri utenti, anche a grande distanza.]),
  )

  Alla funzione di *strumento di calcolo* si affianca quella di *mezzo di comunicazione*.
]

#slide([ARPANET])[
  #grid(columns: (405pt, 1fr), gutter: 28pt, align: horizon,
    figura("arpanet", "L’espansione di ARPANET negli Stati Uniti"),
    [Alla fine degli anni Sessanta l’agenzia statunitense ARPA finanziò una rete per collegare i calcolatori di università e centri di ricerca.

    Nel *1969* ARPANET collegava quattro nodi. Negli anni successivi la rete si estese ad altre sedi, permettendo di condividere risorse di calcolo e dati scientifici.],
  )
]

#slide([I protocolli di comunicazione], centra: true)[
  Un *protocollo di comunicazione* è un insieme di regole che i dispositivi seguono per scambiarsi dati.

  #v(8pt)
  #grid(columns: (185pt, 1fr), column-gutter: 22pt, row-gutter: 22pt,
    etichetta[Formato], [Le regole sul formato stabiliscono come organizzare i dati di un messaggio.],
    etichetta[Scambio], [Le regole di scambio definiscono come inviare e ricevere i messaggi.],
  )

  L’adozione di regole comuni consente a sistemi con caratteristiche tecniche diverse di comunicare tra loro. Questa capacità prende il nome di *interoperabilità*.
]

#slide([La nascita di Internet], centra: true)[
  Internet nasce dall’*interconnessione di reti* sviluppate in modo indipendente. Ciascuna rete può mantenere la propria organizzazione e scambiare dati con le altre.

  #v(8pt)
  #grid(columns: (168pt, 1fr), column-gutter: 22pt, row-gutter: 18pt,
    etichetta[Anni Settanta], [Si sviluppano regole comuni per collegare reti diverse. Su ARPANET si diffonde la posta elettronica.],
    etichetta[1983], [ARPANET adotta i protocolli TCP/IP. È una tappa fondamentale nella formazione di Internet.],
    etichetta[Anni Novanta], [L’offerta commerciale di accesso alla rete ne estende l’uso alle imprese e alle famiglie.],
  )
]

#slide([Il World Wide Web])[
  #grid(columns: (423pt, 1fr), gutter: 28pt, align: horizon,
    figura("web", "La pagina del progetto World Wide Web"),
    text(size: 25pt)[
      Nel *1989* Tim Berners-Lee propose al CERN un sistema per facilitare la condivisione di documenti tra gruppi di ricerca.

      Il *World Wide Web* organizza le informazioni in pagine collegate da rimandi ipertestuali, i *link*.

      Alla fine del 1990 erano operativi il primo server web e il primo *browser*, il programma che consente di consultare le pagine.
    ],
  )
]

#slide([Internet e Web], centra: true)[
  #colonne(
    voce([Internet], [È l’*infrastruttura* che collega reti di computer in tutto il mondo e permette il trasferimento dei dati.

      Su Internet funzionano servizi diversi, tra cui la posta elettronica e il Web.]),
    voce([World Wide Web], [È un *servizio* che utilizza Internet per rendere accessibili pagine e altre risorse collegate tra loro.

      Ogni risorsa può essere individuata attraverso un indirizzo, detto *URL*.]),
  )

  #v(12pt)
  La posta elettronica era già in uso prima della nascita del Web. Il browser è uno degli strumenti attraverso cui oggi si può accedere anche alla posta.
]

#slide([Il Web 1.0], centra: true)[
  L’espressione *Web 1.0* indica la fase iniziale della diffusione del Web, negli anni Novanta. L’attività prevalente degli utenti era la consultazione delle informazioni.

  #v(10pt)
  #colonne(
    voce([Pubblicazione], [Gli autori o i responsabili dei siti preparavano le pagine e ne curavano gli aggiornamenti. La pubblicazione richiedeva in genere competenze tecniche specifiche.]),
    voce([Consultazione], [I lettori seguivano i collegamenti ipertestuali per passare da un documento all’altro. Le possibilità di intervenire direttamente sulle pagine erano limitate.]),
  )
]

#slide([Il Web 2.0], centra: true)[
  L’espressione *Web 2.0* indica l’affermazione, nei primi anni Duemila, di servizi che facilitano la pubblicazione e la collaborazione tra utenti.

  #v(8pt)
  #colonne(
    voce([Gestione dei contenuti], [Interfacce accessibili dal browser permettono di scrivere, modificare e pubblicare contenuti senza intervenire direttamente sul codice delle pagine.]),
    voce([Partecipazione], [Gli utenti possono contribuire alle risorse disponibili sul Web e intervenire sui contenuti pubblicati da altri.]),
  )

  Le denominazioni 1.0 e 2.0 descrivono modalità d’uso che si sono sviluppate gradualmente e continuano a coesistere.
]

#slide([I contenuti generati dagli utenti], centra: true)[
  I *contenuti generati dagli utenti* (_User Generated Content_, UGC) sono testi, immagini, registrazioni audio e video prodotti e resi disponibili dagli utenti dei servizi digitali.

  #v(10pt)
  #colonne(
    voce([Produzione culturale], [Il pubblico partecipa alla creazione e alla diffusione di conoscenze. Acquistano visibilità contributi che in precedenza avevano una circolazione limitata.]),
    voce([Attendibilità], [Le modalità di revisione variano da un servizio all’altro. La valutazione di un contenuto richiede attenzione alla provenienza e alle fonti utilizzate.]),
  )
]
