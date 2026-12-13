// Immagini estratte da Storia dell’informatica, F. Mazzini.
// UNIVAC p. 17, smartphone p. 19, valvola e transistor p. 22, chip p. 23,
// mainframe p. 24, Apple I e PET p. 25, Macintosh p. 26, ARPANET p. 35, Web p. 37.
#import "/styles/slides.typ": grigio

#let figura(nome, didascalia, h: 265pt) = align(center, stack(dir: ttb, spacing: 12pt,
  image("/assets/tecnologie/storia-informatica/" + nome + ".png",
    width: 100%, height: h, fit: "contain", alt: didascalia),
  text(size: 19pt, fill: grigio, didascalia),
))
