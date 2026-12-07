// Dos fragmentos de código lado a lado: el que funciona y el que no compila
#import "/src/config/tema.typ": *

#let comparar(bien, mal) = {
  let col(etiqueta, color, codigo) = block(breakable: false, {
    block(below: 0.5em, text(8.5pt, weight: "bold", fill: color, tracking: 1.5pt, upper(etiqueta)))
    raw(codigo, lang: "rust", block: true)
  })
  grid(columns: (1fr, 1fr), column-gutter: 12pt,
    col("Funciona", rgb("#2E7D5B"), bien),
    col("No compila", rust-orange, mal),
  )
}
