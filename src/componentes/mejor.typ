// Dos formas de escribir lo mismo, y las dos compilan: la de quien empieza y la idiomática
#import "/src/config/tema.typ": *

#let mejor(antes, despues) = {
  let col(titulo, color, codigo) = block(breakable: false, {
    block(below: 0.5em, text(8.5pt, weight: "bold", fill: color, tracking: 1.5pt, upper(titulo)))
    raw(codigo, lang: "rust", block: true)
  })
  grid(columns: (1fr, 1fr), column-gutter: 12pt,
    col([Al empezar], rust-mid, antes),
    col([Idiomático], rust-orange, despues),
  )
}
