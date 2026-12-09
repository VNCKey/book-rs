// Leyenda de código: cada fila lleva el mismo color que el resaltado del bloque,
// separada de la siguiente por una línea fina (sin marco)
#import "/src/config/tema.typ": *

#let leyenda(lang: "rust", ..filas) = block(breakable: false, grid(
  columns: (4.2cm, 1fr), column-gutter: 14pt, inset: (y: 9pt), align: horizon,
  stroke: none,
  ..filas.pos().enumerate().map(((i, (color, codigo, texto))) => (
    ..if i > 0 { (grid.hline(y: i, stroke: 0.5pt + luma(215)),) },
    box(fill: color.lighten(90%), stroke: 0.4pt + color.lighten(45%), radius: 4pt, inset: (x: 8pt, y: 5pt),
      raw(codigo, lang: if lang == none { "txt" } else { lang })), // "txt": sin el fondo del código en línea
    {
      set par(justify: false)
      texto
    },
  )).flatten(),
))
