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
      ([ENIAC], [se programaba moviendo cables]),
      ([Ensamblador], [palabras cortas en vez de cables]),
      ([Fortran (1957)], [casi como fórmulas de matemáticas]),
      ([C (1972)], [rápido, pero la memoria la cuidas tú]),
      ([Rust], [rápido, y el compilador cuida la memoria]),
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

// ── ¿Cómo funciona una computadora? ───────────────────────────
// Todas caben en media página (una columna, unos 8 cm).

// casilla cuadrada reutilizable
#let _casilla(contenido, fondo: luma(238), tinta: rust-dark, borde: none, ancho: 0.78cm) = box(
  width: ancho, height: ancho, radius: 3pt, fill: fondo, stroke: borde,
  align(center + horizon, text(11pt, weight: "bold", fill: tinta, contenido)),
)

// corchete horizontal con una etiqueta debajo
#let _corchete(etiqueta, color: rust-mid) = {
  box(width: 100%, height: 5pt, stroke: (left: 1pt + color, right: 1pt + color, bottom: 1pt + color))
  v(-2pt)
  align(center, text(9.5pt, fill: color, etiqueta))
}

// 1. ocho bits forman un byte: la letra A
#let bits-a-letra = figure(
  kind: image,
  caption: [Ocho interruptores forman un byte. Con este, la computadora guarda la letra A.],
  {
    let bits = (0, 1, 0, 0, 0, 0, 0, 1)
    grid(
      columns: (0.78cm,) * 8,
      column-gutter: 3pt,
      row-gutter: 4pt,
      ..bits.map(b => _casilla(
        str(b),
        fondo: if b == 1 { rust-orange } else { luma(238) },
        tinta: if b == 1 { white } else { rust-mid },
      )),
      grid.cell(colspan: 8, _corchete[1 byte = 8 bits = la letra *A*]),
      grid.cell(colspan: 8, align(center, text(8.5pt, fill: rust-mid)[
        #box(width: 7pt, height: 7pt, radius: 1.5pt, fill: rust-orange) encendido (1)
        #h(10pt)
        #box(width: 7pt, height: 7pt, radius: 1.5pt, fill: luma(225)) apagado (0)
      ])),
    )
  },
)

// 2. procesador, memoria y disco
#let tres-piezas = {
  let pieza(pos, nombre, papel, idea, fondo: luma(244), tinta: rust-dark) = node(
    pos, width: 5.2cm, inset: 7pt, fill: fondo, {
      set par(justify: false, leading: 0.4em, spacing: 0.5em)
      set text(fill: tinta, hyphenate: false)
      par[#text(12pt, weight: "bold", nombre) #h(4pt) #text(9pt, style: "italic", papel)]
      text(9.5pt, idea)
    })
  figure(
    kind: image,
    caption: [Las tres piezas. Cuanto más cerca del procesador, más rápido; cuanto más lejos, más espacio.],
    diagram(
      spacing: (14pt, 16pt),
      node-corner-radius: 6pt,
      edge-stroke: 1pt + rust-mid,
      pieza((0, 0), [Procesador], [el cocinero], [Hace los cálculos. Rapidísimo, pero con muy poco espacio.], fondo: rust-orange, tinta: white),
      pieza((0, 1), [Memoria RAM], [la mesa], [Lo que se usa ahora. Rápida, pero se borra al apagar.], fondo: noche.lighten(12%), tinta: white),
      pieza((0, 2), [Disco], [la despensa], [Todo lo demás. Enorme y no olvida, pero lento.]),
      edge((0, 0), (0, 1), "<|-|>"),
      edge((0, 1), (0, 2), "<|-|>"),
      edge((-1, 2), (-1, 0), "-|>", label: text(8.5pt)[más rápido], label-side: left, label-angle: auto),
      edge((1, 0), (1, 2), "-|>", label: text(8.5pt)[más espacio], label-side: left, label-angle: auto),
    ),
  )
}

// 3. la memoria: casilleros con dirección
#let casilleros = figure(
  kind: image,
  caption: [Cada casillero guarda un byte y tiene una dirección. El dato `edad` vive en el casillero 1002.],
  {
    let datos = (72, 105, 30, 0, 7, 255)
    grid(
      columns: (1.1cm,) * 6,
      column-gutter: 3pt,
      row-gutter: 4pt,
      ..range(6).map(i => align(center, text(8.5pt, fill: rust-mid, str(1000 + i)))),
      ..datos.enumerate().map(((i, d)) => _casilla(
        str(d),
        ancho: 1.1cm,
        fondo: if i == 2 { rust-orange } else { luma(238) },
        tinta: if i == 2 { white } else { rust-mid },
      )),
      [], [], align(center, text(9.5pt, fill: rust-orange, weight: "bold")[↑ `edad`]), [], [], [],
    )
  },
)

// 4. desbordamiento de búfer: 10 letras en 8 casilleros pisan la nota «¿puede entrar?»
#let desbordamiento = figure(
  kind: image,
  caption: [Las 8 primeras letras llenan la contraseña; las 2 que sobran caen encima de la nota y cambian NO por SÍ.],
  {
    let rojo = rgb("#B3261E")
    let verde = rgb("#2E7D5B")
    let c(l, fondo: luma(238), tinta: rust-dark) = _casilla(l, ancho: 0.62cm, fondo: fondo, tinta: tinta)
    let paso(t) = grid.cell(colspan: 10, align(left, text(9pt, weight: "bold", fill: rust-mid, t)))
    grid(
      columns: (0.62cm,) * 10,
      column-gutter: 2pt,
      row-gutter: 5pt,
      grid.cell(colspan: 8, _corchete(color: rust-orange)[contraseña (8 casilleros)]),
      grid.cell(colspan: 2, _corchete(color: verde)[¿entra?]),
      paso[1. Así empieza la memoria],
      ..range(8).map(_ => c("", fondo: rust-orange.lighten(85%))),
      c("N", fondo: verde, tinta: white), c("O", fondo: verde, tinta: white),
      paso[2. El atacante escribe 10 letras: AAAAAAAASÍ],
      ..range(8).map(_ => c("A", fondo: rust-orange.lighten(70%))),
      c("S", fondo: rojo, tinta: white), c("Í", fondo: rojo, tinta: white),
      grid.cell(colspan: 10, align(center, text(9.5pt, weight: "bold", fill: rojo)[El programa ahora cree que puede entrar.])),
    )
  },
)
