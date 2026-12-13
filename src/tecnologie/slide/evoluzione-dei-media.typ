#import "/styles/slides.typ": *
#import "capitolo-01/tappe.typ": tappe
#show: presentazione.with(titolo: "L’evoluzione dei media")

// Riferimento per la sintesi storica e sociale: Wikipedia, «Mezzo di comunicazione di massa».
// https://it.wikipedia.org/wiki/Mezzo_di_comunicazione_di_massa
#let credito(file, autore, diritti, licenza: none) = {
  let origine = "https://commons.wikimedia.org/wiki/File:" + file
  let termini = if licenza == none { "" } else { " https://creativecommons.org/" + licenza + "/" }
  autore + " · " + diritti + " · " + origine + termini
}

#let cronologia(attiva) = grid(
  columns: (1fr,) * tappe.len(),
  ..tappe.map(dati => {
    let attuale = dati.first() == attiva
    let colore = if attuale { rosso } else { grigio }
    let nome = if dati.first() == "telegrafo" { "Telegrafo" } else { dati.at(1) }
    stack(dir: ttb, spacing: 9pt,
      align(center, text(size: 17pt, fill: colore, weight: if attuale { "bold" } else { "regular" }, nome)),
      block(width: 100%, height: 14pt)[
        #place(left + horizon, line(length: 100%, stroke: 1.4pt + rgb("#cfcbcb")))
        #if attuale { place(left + horizon, line(length: 100%, stroke: 3pt + rosso)) }
        #place(center + horizon, circle(radius: if attuale { 7pt } else { 4pt }, fill: colore))
      ],
    )
  }),
)

#let mezzo(id, nome, immagine, descrizione, fonte, testo) = {
  slide([L’evoluzione dei media], sottotitolo: nome)[
    #set text(size: 25pt)
    #cronologia(id)
    #v(17pt)
    #grid(columns: (330pt, 1fr), gutter: 34pt, align: horizon,
      if id == "scrittura" {
        box(width: 330pt, height: 254pt, clip: true, align(center + horizon,
          image("/assets/tecnologie/evoluzione/" + immagine, width: 450pt, alt: descrizione + ". " + fonte)))
      } else {
        image("/assets/tecnologie/evoluzione/" + immagine, width: 100%, height: 254pt, fit: "contain", alt: descrizione + ". " + fonte)
      },
      testo,
    )
  ]
}

#mezzo("scrittura", [La scrittura], "scrittura.jpg",
  "Tavoletta sumera con registrazioni della distribuzione di orzo e farro, 3100–2900 a.C. circa",
  credito("Cuneiform_tablet-_administrative_account_concerning_the_distribution_of_barley_and_emmer_MET_DP297601.jpg", "The Metropolitan Museum of Art", "CC0", licenza: "publicdomain/zero/1.0"),
  [Con la scrittura, il messaggio resta disponibile anche quando chi lo ha scritto è assente. Chi scrive e chi legge possono comunicare *in luoghi e momenti diversi*.

  Una lettera permette di mantenere un dialogo a distanza. Un testo conservato può trasmettere conoscenze anche alle generazioni successive.],
)

#mezzo("stampa", [La stampa], "stampa.png",
  "Replica del torchio di Gutenberg",
  credito("Gutenberg_press.png", "International Printing Museum", "CC0", licenza: "publicdomain/zero/1.0"),
  [La stampa permette di riprodurre lo stesso testo in molte copie. Un autore può così *raggiungere un pubblico più vasto*.

  Con i giornali, una redazione può informare regolarmente migliaia di lettori. A ogni nuova edizione può aggiornare le notizie e pubblicare commenti sui fatti.],
)

#mezzo("fotografia", [La fotografia], "cronologia/fotografia.png",
  "Macchina fotografica a soffietto",
  "Lezione 1, Stefano Spillare, p. 14",
  [Con la fotografia si può *mostrare ciò che si è visto* anche a chi era lontano o assente.

  Nei giornali, le immagini affiancano il racconto dei fatti. Un reportage fotografico può documentare un evento attraverso i volti delle persone, i loro gesti e i luoghi in cui si trovano.],
)

#mezzo("telegrafo", [Il telegrafo], "telegrafo.jpg",
  "Telegrafista al lavoro a Worthington, Ohio, 1938",
  credito("Telegrapher_at_work,_Worthington,_Ohio_1938.jpg", "Don O’Brien", "CC BY 2.0", licenza: "licenses/by/2.0"),
  [Il telegrafo trasmette il testo di un messaggio attraverso segnali elettrici. La notizia può arrivare *in pochi minuti*, senza che una lettera debba percorrere la stessa distanza.

  Con un telegramma si possono inviare avvisi urgenti. Le agenzie di stampa possono comunicare la stessa notizia a più redazioni lontane.],
)

#mezzo("telefono", [Il telefono], "telefono.jpg",
  "Telefono fisso nero con cornetta e disco combinatore",
  credito("Rotary_dial_Telephone_black.jpg", "Rakoon", "CC0", licenza: "publicdomain/zero/1.0"),
  [Il telefono rende possibile una *conversazione a distanza in tempo reale*. Chi parla può sentire la risposta e chiarire subito un malinteso.

  La voce trasmette anche il tono, le pause e le esitazioni. Chi ascolta può così cogliere un dubbio o riconoscere l’ironia nelle parole dell’interlocutore.],
)

#mezzo("cinema", [Il cinema], "cinema.jpg",
  "Zampanò suona la tromba e Gelsomina lo ascolta. Foto di scena di La strada (1954) di Federico Fellini con Anthony Quinn e Giulietta Masina",
  credito("La_strada_film.jpg", "A. Piatti, Ponti-De Laurentiis", "Pubblico dominio in Italia"),
  [Il cinema permette di *raccontare con immagini in movimento*. Lo spettatore può seguire un’azione mentre si sviluppa.

  Con il montaggio si possono alternare scene girate in luoghi diversi. Un primo piano può mostrare la reazione di un personaggio anche senza parole.],
)

#mezzo("radio", [La radio], "radio.jpg",
  "Ricevitore Aeriola Senior nella custodia aperta, radio a galena e cuffie",
  credito("International_Labour_Day_Edit-a-Thon_-_Aeriola_Sr_Receiver_RCA_Westinghouse_1921-22_Radio,_a_crystal_radio,_and_vintage_headphones.jpg", "Fourandsixty", "CC BY-SA 4.0", licenza: "licenses/by-sa/4.0"),
  [Con la radio una sola voce può raggiungere *molti ascoltatori nello stesso momento*, anche se si trovano in luoghi diversi.

  Nasce la radiocronaca in diretta. Il cronista descrive le azioni mentre si svolgono e i suoni che provengono dal luogo dell’evento aiutano chi ascolta a immaginare la scena.],
)

#mezzo("televisione", [La televisione], "televisione.png",
  "Una famiglia guarda un programma televisivo in salotto. Sullo schermo si vede un cavaliere",
  "Fotografia fornita dal docente",
  [La televisione permette a un pubblico lontano di *vedere e ascoltare un evento in diretta*. Al racconto del cronista si aggiungono le immagini.

  Durante un’intervista, il pubblico può sentire le parole e osservare i gesti e le espressioni del volto. La scelta delle inquadrature guida la sua attenzione.],
)

#mezzo("internet", [Internet], "rete-mondiale.png",
  "Mappa mondiale dei cavi sottomarini per le telecomunicazioni, 2015",
  credito("Submarine_cable_map_umap.png", "Greg Mahlknecht (dati dei cavi, GPLv3), © OpenStreetMap contributors (ODbL)", "CC BY-SA 2.0", licenza: "licenses/by-sa/2.0"),
  [Internet permette di comunicare con una persona, con un gruppo o con un pubblico ampio. In una videochiamata si interagisce in diretta. A un’e-mail si può rispondere anche più tardi.

  Chi riceve un messaggio può *diventare a sua volta autore*. Può commentare una notizia, aggiungere una foto e condividere il proprio racconto con altri lettori.],
)
