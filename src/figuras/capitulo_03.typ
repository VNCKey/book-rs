// Figuras del capítulo 3: Tu primer programa
#import "@preview/fletcher:0.5.8": diagram, node, edge
#import "/src/config/tema.typ": *

#let compilador = {
  let pieza(pos, titulo, idea, fondo: rgb("#F4F2EF"), tinta: rust-dark) = node(
    pos, width: 4.2cm, height: 1.9cm, fill: fondo, inset: 6pt, {
      set par(justify: false, leading: 0.4em, spacing: 0.6em)
      set text(fill: tinta, hyphenate: false)
      par(text(13pt, weight: "bold", titulo))
      text(9.5pt, idea)
    })
  figure(
    caption: [El compilador traduce tu código a algo que la máquina entiende, y antes lo revisa.],
    diagram(
      spacing: (22pt, 16pt),
      node-corner-radius: 7pt,
      edge-stroke: 1.2pt + rust-mid,
      pieza((0, 0), [main.rs], [tu código: texto que entiendes tú]),
      pieza((1, 0), [rustc], [el compilador: revisa y traduce], fondo: rust-orange, tinta: white),
      pieza((2, 0), [main], [el ejecutable: lo entiende la máquina], fondo: noche.lighten(7%), tinta: white),
      edge((0, 0), (1, 0), "-|>"),
      edge((1, 0), (2, 0), "-|>"),
      node((1, 1), inset: 4pt, text(9.5pt, fill: rust-orange, weight: "bold", [Si hay un error, te lo dice])),
      edge((1, 0), (1, 1), "--", stroke: 1pt + rust-orange),
    ),
  )
}
