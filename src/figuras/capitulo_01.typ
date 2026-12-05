// Figuras del capítulo 1
#import "@preview/fletcher:0.5.8": diagram, node, edge
#import "/src/config/tema.typ": *
#import "/src/componentes/tarjetas.typ": tarjeta, tarjetas

#let linea-del-tiempo = figure(
  caption: [De mover cables a cuidar la memoria.],
  diagram(
    spacing: (0pt, 11pt),
    node-corner-radius: 4pt,
    edge-stroke: 1pt + rust-mid,
    ..(
      ([ENIAC], [cables e interruptores]),
      ([Ensamblador], [palabras legibles]),
      ([Fortran (1957)], [más cercano a las personas]),
      ([C (1972)], [potente, memoria a mano]),
      ([Rust], [el compilador cuida la memoria]),
    ).enumerate().map(((i, (nombre, idea))) => {
      // grises cada vez más oscuros = avance; naranja = Rust
      let ultimo = i == 4
      let fondo = (luma(244), luma(228), luma(209), noche.lighten(18%), rust-orange).at(i)
      let tinta = if i < 3 { rust-dark } else { white }
      node((0, i), width: 6.4cm, inset: 6pt, fill: fondo, {
        set par(justify: false, leading: 0.4em)
        set text(11pt, fill: tinta)
        text(weight: "bold", nombre)
        linebreak()
        text(10pt, idea)
      })
    }),
    ..range(4).map(i => edge((0, i), (0, i + 1), "-|>")),
  ),
)

#let quien-cuida = figure(
  caption: [Quién cuida la memoria: en Java o Python, un recolector; en C o C++, tú; en Rust, el compilador antes de ejecutar.],
  tarjetas(
    columnas: 3,
    tarjeta("Java y Python", none, [Recolector])[Limpia la memoria por ti. Cómodo, pero con pausas.],
    tarjeta("C y C++", none, [A mano])[Tú limpias la memoria. Rápido, pero arriesgado.],
    tarjeta(color: rust-orange.lighten(15%), "Rust", none, [Compilador])[Revisa las reglas antes de ejecutar. Rápido y seguro.],
  ),
)

// árbol: rustup arriba y cuatro piezas del mismo tamaño debajo
#let herramientas = {
  let pieza(pos, nombre, idea, fondo: rgb("#F4F2EF"), tinta: rust-dark, ancho: 3.7cm) = node(
    pos, width: ancho, height: 1.9cm, fill: fondo, inset: 6pt, {
      set par(justify: false, leading: 0.4em, spacing: 0.6em)
      set text(fill: tinta, hyphenate: false)
      par(text(13pt, weight: "bold", nombre))
      text(9.5pt, idea)
    })
  figure(
    caption: [`rustup` instala todo lo demás. Tú hablarás casi siempre con `cargo`.],
    diagram(
      spacing: (8pt, 14pt),
      node-corner-radius: 7pt,
      edge-stroke: 1.2pt + luma(190),
      edge-corner-radius: 6pt,
      pieza((1.5, 0), [rustup], [instala y actualiza], fondo: rust-orange, tinta: white, ancho: 5cm),
      pieza((0, 2), [cargo], [crea, compila y descarga librerías], fondo: noche.lighten(7%), tinta: white),
      pieza((1, 2), [rustc], [el compilador; cargo lo llama]),
      pieza((2, 2), [clippy y rustfmt], [revisan y ordenan tu código]),
      pieza((3, 2), [rust-docs], [documentación sin internet]),
      ..range(4).map(x => edge((1.5, 0), (1.5, 1), (x, 1), (x, 2), "-")),
    ),
  )
}
