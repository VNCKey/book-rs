#import "/src/config/global.typ": *
#import "/src/config/libro.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/componentes/logo.typ": logo-vnc
#import "/src/portada/arte.typ": azar, cometa, nodo
#import "@preview/cetz:0.3.4": canvas, draw

// SOBRE EL AUTOR
// Lo que está en gris y cursiva, dentro de un marco discontinuo, es para que lo escribas tú:
// cambia `por-escribir[...]` por tu texto normal.
#let por-escribir(t, color: luma(185)) = box(
  width: 100%, inset: (x: 7pt, y: 5pt), radius: 3pt,
  stroke: (paint: rust-orange.lighten(40%), thickness: 0.7pt, dash: "dashed"),
  text(9.5pt, style: "italic", fill: color, t),
)

// cabecera: el cielo de la portada al revés (fondo blanco, estrellas oscuras), con tu logo, tu nombre y un cometa
#let cabecera = box(width: 100%, height: 4.6cm, radius: 6pt, clip: true, fill: white, {
  for i in range(160) {
    let brillo = calc.pow(azar(i + 91000), 4)
    place(dx: azar(i + 92000) * 17cm, dy: azar(i + 93000) * 4.6cm,
      circle(radius: (0.06 + 0.18 * brillo) * 1mm, stroke: none, fill: rust-dark.transparentize(80% - brillo * 50%)))
  }
  place(dx: 10.5cm - 4cm, dy: -1.5cm, circle(radius: 4cm, stroke: none,
    fill: gradient.radial(rust-orange.transparentize(85%), rust-orange.transparentize(100%))))
  cometa(13.9, 3.5, -22deg, 2.6, semilla: 900, nucleo: rust-orange)
  // el logo dentro de un aro, donde iría tu foto
  place(dx: 0.9cm, dy: 0.85cm, circle(radius: 1.45cm, fill: luma(246), stroke: 1.6pt + rust-orange,
    align(center + horizon, logo-vnc(ancho: 1.55cm, letras: false))))
  place(dx: 4.6cm, dy: 1.15cm, {
    set par(spacing: 0.5em, leading: 0.5em)
    text(21pt, weight: "bold", fill: rust-dark, libro.autor-completo)
    parbreak()
    text(13pt, weight: "bold", fill: rust-dark, marca)
    h(8pt)
    text(10pt, font: "JetBrains Mono", fill: rust-orange, "github.com/VNCKey")
    parbreak()
    text(10.5pt, style: "italic", fill: rust-mid)[Programador, autor de este libro y aprendiz eterno de Rust.]
  })
})

// tu camino, como el de Ferris al final de cada capítulo: cuatro paradas y la meta
#let mi-camino(..paradas) = {
  let ps = paradas.pos()
  let puntos = ps.enumerate().map(((k, _)) => (0.6 + k * 11.6 / (ps.len() - 1), if calc.even(k) { 0.3 } else { 1.0 }))
  align(center, canvas(length: 1cm, {
    import draw: *
    catmull((-0.4, 0.7), ..puntos, (13.2, 0.6), (14.6, 0.6), stroke: (paint: rust-orange.lighten(30%), thickness: 2pt, cap: "round"))
    for (k, (anio, que)) in ps.enumerate() {
      let (x, y) = puntos.at(k)
      circle((x, y), radius: 0.2, fill: if k == ps.len() - 1 { noche } else { rust-orange }, stroke: 1.5pt + rust-orange)
      let arriba = calc.odd(k)
      content((x, if arriba { y + 0.38 } else { y - 0.4 }), anchor: if arriba { "south" } else { "north" },
        align(center, text(8.5pt, fill: white)[#text(weight: "bold", anio) \ #text(fill: luma(175), que)]))
    }
    content((14.0, 1.05), image("/src/assets/ferris-peru.svg", width: 1.2cm))
  }))
}

#page(
  fill: noche,
  header: context { set text(size: 9.5pt, fill: luma(150)); [#libro.nombre · #libro.subtitulo]; h(1fr); [Sobre el autor] },
  footer: context align(right, text(fill: luma(170), counter(page).display())),
)[
  #set text(fill: luma(225))
  #show heading.where(level: 1): it => grid(columns: (6pt, 1fr), column-gutter: 2pt,
    rect(width: 2pt, height: 22pt, fill: rust-orange),
    align(left + horizon, text(22pt, weight: "bold", fill: white, tracking: -0.5pt, it.body)))
  #show heading.where(level: 2): it => block(sticky: true, above: 1.1em, below: 0.7em, {
    text(15pt, weight: "bold", fill: white, it.body)
    v(-8pt)
    line(length: 80%, stroke: 0.6pt + rust-orange.transparentize(30%))
  })
  #heading(numbering: none)[Sobre el autor]

  #cabecera

  #v(0.9em)
  == Quién soy

  #por-escribir[
    Escribe aquí dos o tres frases: quién eres, de dónde eres, a qué te dedicas y cómo llegaste a Rust. Habla como en el libro, de tú a tú. Si quieres, cuenta también por qué te importa que aprender sea más fácil para quien se distrae.
  ]

  == Mi camino

  #mi-camino(
    ([año], [mi primer programa]),
    ([año], [descubro Rust]),
    ([2026], [empiezo este libro]),
    ([año], [lo que viene]),
  )

  #v(0.6em)
  #tarjetas(
    columnas: 3,
    tarjeta("Lo que hago", none, [Hago])[#por-escribir(color: rust-mid)[Tu trabajo o tus proyectos, en una frase.]],
    tarjeta("Lo que me gusta", none, [Me gusta])[#por-escribir(color: rust-mid)[El universo, la física, el diseño… lo que te mueve.]],
    tarjeta("Por qué este libro", none, [Porque])[#por-escribir(color: rust-mid)[El libro que te hubiera gustado tener al empezar.]],
  )

  == Dónde encontrarme

  #grid(columns: (auto, 1fr), column-gutter: 12pt, row-gutter: 8pt, align: (right, left),
    text(weight: "bold", fill: rust-orange)[GitHub], link("https://github.com/VNCKey")[github.com/VNCKey],
    text(weight: "bold", fill: rust-orange)[Este libro], link(libro.repo)[#libro.repo.replace("https://", "")],
    text(weight: "bold", fill: rust-orange)[Otros], por-escribir[Tu web, LinkedIn, correo… solo lo que quieras compartir.],
  )

  #v(1fr)
  #align(center, text(10pt, style: "italic", fill: oro)[
    Si este libro te ayudó, cuéntamelo: cada mensaje me ayuda a mejorarlo.
  ])
]
