// Árbol de carpetas: cada entrada es (nivel, nombre); termina en "/" si es carpeta
#import "/src/config/tema.typ": *

#let icono(carpeta) = box(width: 13pt, height: 11pt, baseline: 1.5pt,
  if carpeta {
    place(dy: 0pt, rect(width: 6pt, height: 3pt, radius: 1pt, fill: rust-orange))
    place(dy: 2pt, rect(width: 13pt, height: 9pt, radius: 1.5pt, fill: rust-orange))
  } else {
    place(dx: 2pt, rect(width: 9pt, height: 11pt, radius: 1.5pt, stroke: 0.9pt + rust-mid))
    for y in (4pt, 6.5pt) { place(dx: 4pt, dy: y, line(length: 5pt, stroke: 0.7pt + rust-mid)) }
  })

#let arbol(..entradas) = block(
  fill: rgb("#F4F2EF"), radius: 8pt, inset: (x: 16pt, y: 12pt), breakable: false,
  align(left, stack(spacing: 7pt, ..entradas.pos().map(((nivel, nombre)) => {
    h(nivel * 18pt)
    if nivel > 0 { text(fill: luma(170))[└ ] }
    icono(nombre.ends-with("/"))
    h(5pt)
    text(10pt, font: "JetBrains Mono", fill: rust-dark, nombre)
  }))),
)
