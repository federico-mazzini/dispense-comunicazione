#import "/styles/slides.typ": *

// Lezione 1.pdf, pp. 11–12.
#slide([Il concetto di medium], centra: true)[
  Un *medium* (plurale *media*) è un mezzo di comunicazione. Ogni messaggio ha bisogno di un mezzo per raggiungere il destinatario.

  Nella comunicazione faccia a faccia, le onde sonore si propagano nell’aria e la luce rende visibili i gesti e le espressioni del volto.

  #colonne(
    voce([Il canale], [È la via attraverso cui il segnale passa dal mittente al destinatario.]),
    voce([Il medium], [È lo strumento nel suo insieme, con le possibilità e i limiti che introduce nello scambio.]),
  )
]

#slide([Il concetto di medium])[
  #set text(size: 26pt)
  #stack(dir: ttb, spacing: 16pt,
    [Un *medium* (plurale *media*) è un mezzo di comunicazione. Ogni messaggio ha bisogno di un mezzo per raggiungere il destinatario.],
    align(center, text(size: 20pt, style: "italic", fill: grigio)[Due diversi media]),
    grid(columns: (1fr, 1fr), column-gutter: 32pt, row-gutter: 10pt, align: center + horizon,
      image("/assets/tecnologie/media/gazzetta-1982.png", height: 238pt, alt: "Prima pagina della Gazzetta dello Sport dopo la vittoria dell’Italia ai Mondiali del 1982."),
      image("/assets/tecnologie/media/sinner-instagram.png", height: 238pt, alt: "Post di Jannik Sinner su Instagram con fotografia, testo e commento di Matteo Berrettini."),
      text(size: 14pt, fill: grigio)[_La Gazzetta dello Sport_, 12 luglio 1982], text(size: 14pt, fill: grigio)[Post di Jannik Sinner su Instagram],
    ),
  )
]

#slide([Il concetto di medium], centra: true)[
  Per il sociologo canadese *Marshall McLuhan*, i media estendono le capacità umane. Il telefono, ad esempio, permette alla voce di raggiungere persone lontane.

  Quando la comunicazione avviene attraverso un mezzo specifico, questo influisce sulla *forma della comunicazione* e sulla *relazione tra le persone*.

  #v(4pt)
  #voce([«Il medium è il messaggio»], [
    Per McLuhan, il «messaggio» di un mezzo è il cambiamento che il suo uso introduce nelle abitudini e nelle relazioni sociali. Questo effetto va oltre il contenuto dei singoli messaggi.
  ])

  #align(right, text(size: 18pt, fill: grigio)[Marshall McLuhan, _Gli strumenti del comunicare_ (_Understanding Media_, 1964)])
]
