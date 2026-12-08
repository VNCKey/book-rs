// Código con partes resaltadas por línea y columna (sin introspección: siempre converge).
// highlights: ((line: 1, start: 1, end: 9, fill: color), ...), columnas desde 1.
#import "@preview/codly:1.3.0": local
#import "/src/config/tema.typ": *

#let resaltado(texto, highlights, lang: "rust", terminal: false) = local(
  // en la terminal (fondo oscuro) no hay recuadros: se colorea el texto de cada línea
  highlights: if terminal { () } else { highlights },
  // colores suaves: el código se lee mejor que el resaltado
  highlight-fill: c => c.lighten(90%), highlight-stroke: c => 0.4pt + c.lighten(45%),
  radius: 0pt, fill: none, zebra-fill: none, stroke: none,
  inset: (x: 0pt, y: if terminal { .25em } else { .42em }),
  number-placement: "inside",
  number-format: if terminal { none } else { n => box(width: 1.8em, text(8pt, fill: luma(150), str(n))) },
  lang-format: (_, _, _) => [],
  if terminal {
    block(width: 100%, breakable: false, fill: noche.lighten(5%), radius: 4pt, inset: (x: 12pt, y: 5pt), {
      show raw: set text(size: 10.5pt, fill: luma(225))
      let por-linea = (:)
      for h in highlights { por-linea.insert(str(h.line), h.fill.lighten(30%)) }
      show raw.line: it => text(fill: por-linea.at(str(it.number), default: luma(225)), it)
      raw(texto, block: true, lang: "txt")
    })
  } else {
    block(width: 100%, breakable: false, fill: fondo-codigo, radius: 8pt, inset: (x: 16pt, y: 11pt),
      raw(texto, block: true, lang: lang))
  },
)
