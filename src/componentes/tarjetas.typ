// Tarjetas y cifras reutilizables en cualquier capítulo
#import "/src/config/tema.typ": *

// cifra destacada con su explicación
#let cifra(numero, texto) = block(
  width: 100%,
  inset: (left: 10pt, y: 2pt),
  stroke: (left: 2pt + rust-orange),
)[
  #set par(justify: false, spacing: 0.45em, leading: 0.5em)
  #par(text(19pt, weight: "bold", fill: rust-dark, numero))
  #text(9pt, fill: rust-mid, texto)
]

// tarjeta clara, como las cajas de las figuras: nombre y logo pequeños, la clave en grande y el texto contenido
#let tarjeta(nombre, logo, clave, texto, color: rust-dark) = grid.cell(
  fill: fondo-codigo,
  stroke: 0.7pt + luma(215),
  inset: (x: 12pt, y: 11pt),
  {
    set par(justify: false, spacing: 0.6em, leading: 0.5em)
    show "C++": box // que no se parta al final de la línea
    grid(columns: (1fr, auto), align: horizon,
      text(9pt, weight: "bold", fill: rust-mid, tracking: 1pt, upper(nombre)),
      if logo != none { box(width: 20pt, height: 14pt, align(center + horizon, logo)) },
    )
    v(2pt)
    par(text(15pt, weight: "bold", fill: color, clave))
    text(9.5pt, fill: rust-dark, texto)
  },
)

#let tarjetas(columnas: 2, ..celdas) = block(breakable: false, grid(columns: (1fr,) * columnas, gutter: 8pt, ..celdas))
