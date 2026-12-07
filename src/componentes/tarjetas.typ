// Tarjetas y cifras reutilizables en cualquier capítulo
#import "/src/config/tema.typ": *

// cifra destacada con su explicación
#let cifra(numero, texto) = block(
  width: 100%,
  inset: (left: 10pt, y: 2pt),
  stroke: (left: 2.5pt + rust-orange),
)[
  #set par(justify: false, spacing: 0.5em)
  #par(text(26pt, weight: "bold", fill: rust-dark, numero))
  #text(10pt, fill: rust-mid, texto)
]

// tarjeta oscura y sobria; color solo si significa algo (naranja = Rust)
#let tarjeta(nombre, logo, clave, texto, color: white) = grid.cell(
  fill: noche.lighten(7%),
  inset: 14pt,
  {
    set par(justify: false, spacing: 0.8em)
    set text(fill: luma(215))
    show "C++": box // que no se parta al final de la línea
    grid(columns: (1fr, auto), align: horizon,
      text(10pt, weight: "bold", tracking: 2.5pt, upper(nombre)),
      // el logo va sobre blanco para que se lea
      if logo != none { box(fill: white, radius: 6pt, inset: 4pt, box(width: 26pt, height: 18pt, align(center + horizon, logo))) },
    )
    par(text(23pt, weight: "bold", fill: color, clave))
    text(10.5pt, texto)
  },
)

#let tarjetas(columnas: 2, ..celdas) = block(breakable: false, grid(columns: (1fr,) * columnas, gutter: 10pt, ..celdas))
