#import "/styles/slides.typ": *

#copertina(
  [Tecnologie di comunicazione],
  [Il processo comunicativo e~l’evoluzione~dei~media],
  [],
)

// Lezione 1.pdf, p. 4, prime due accezioni della voce «comunicare».
#slide([Il significato di comunicare], centra: true)[
  Il verbo _comunicare_ deriva dal latino _communicare_, da _communis_ («comune»).

  #v(8pt)
  #stack(dir: ttb, spacing: 26pt,
    voce([Rendere comune], [«Rendere comune, far conoscere, far sapere; per lo più di cose non materiali: c. pensieri, idee, sentimenti; c. la propria scienza; […]»]),
    voce([Essere in relazione], [«Essere in relazione verbale o scritta con qualcuno […] istituendo un rapporto di comprensione e partecipazione […]»]),
    align(right, text(size: 18pt, fill: grigio)[_Dizionario Treccani_, voce «comunicare»]),
  )
]

#slide([Comunicare e informare], centra: true)[
  #colonne(
    voce([Informare], [Trasmettere un contenuto da una fonte a un destinatario.]),
    voce([Comunicare], [Condividere significati e costruire una relazione attraverso lo scambio.]),
  )

  Diversamente dal concetto di informazione in senso stretto, la comunicazione umana è normalmente intesa in termini di *«atto comunicativo»*.

  Essa può essere un’attività meramente *funzionale* (impartire ordini, gestire un processo…) oppure un’azione atta a instaurare e mantenere una *relazione*.
]

#slide([Gli elementi del processo comunicativo])[
  #stack(dir: ttb, spacing: 16pt,
    text(size: 24pt)[Il *modello lineare di Shannon e Weaver* nasce negli studi sulle telecomunicazioni per descrivere la trasmissione dell’informazione.],
    align(center, image("/assets/svg/modello.svg", height: 214pt,
      alt: "Dal mittente al destinatario attraverso codifica, canale e decodifica. Il rumore disturba il segnale. La variante di Schramm aggiunge il feedback.")),
    text(size: 24pt)[Il *mittente* codifica il messaggio e lo trasmette attraverso un *canale*. Il *destinatario* lo interpreta nel *contesto* in cui avviene lo scambio. Il *rumore* può disturbare la trasmissione.],
  )
]

#slide([Gli elementi del processo comunicativo], centra: true)[
  #set text(size: 24pt)
  #grid(columns: (1fr, 1fr), column-gutter: 32pt, row-gutter: 24pt,
    voce([Mittente], [È chi invia il messaggio.]),
    voce([Destinatario], [È chi riceve e interpreta il messaggio.]),
    voce([Messaggio], [È il contenuto della comunicazione.]),
    voce([Codice], [È l’insieme dei segni e delle regole che gli interlocutori condividono.]),
    voce([Codifica], [Il mittente traduce ciò che vuole comunicare nei segni del codice scelto.]),
    voce([Decodifica], [Il destinatario interpreta i segni ricevuti per comprendere il significato del messaggio.]),
  )
]

#slide([Gli elementi del processo comunicativo], centra: true)[
  #set text(size: 24pt)
  #grid(columns: (1fr, 1fr), column-gutter: 32pt, row-gutter: 24pt,
    voce([Canale], [È il mezzo attraverso cui viene trasmesso il messaggio.]),
    voce([Rumore], [È qualsiasi elemento che disturba la trasmissione o la ricezione del messaggio.]),
    voce([Contesto], [È la situazione in cui avviene lo scambio. Comprende l’ambiente, le conoscenze condivise e il rapporto tra gli interlocutori.]),
    voce([Feedback], [È la risposta verbale o non verbale del destinatario che permette al mittente di adattare la comunicazione.]),
  )

  #align(center, grid(columns: (auto, 210pt, auto), align: horizon,
    [*Mittente*],
    align(center, text(size: 22pt, fill: rosso)[Messaggio → #linebreak() ← Feedback]),
    [*Destinatario*],
  ))

  Con il feedback la comunicazione passa da *lineare* a *circolare* e i ruoli degli interlocutori possono alternarsi.
]
