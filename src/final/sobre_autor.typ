#import "/src/config/global.typ": *
#import "/src/config/libro.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/componentes/logo.typ": logo-vnc
#import "/src/portada/arte.typ": azar, cometa, nodo
#import "@preview/cetz:0.3.4": canvas, draw

// SOBRE EL AUTOR
// Lo que está en gris tenue, dentro de un marco discontinuo, es para que lo escribas tú:
// cambia `por-escribir[...]` por tu texto normal.

// paleta de la página: pocos colores, cada uno con un papel
#let fondo = rgb("#0B0F1A")   // azul noche, un poco más claro que la portada
#let caja = rgb("#141A2A")    // cabecera y tarjetas
#let borde = rgb("#263049")   // marcos finos
#let claro = rgb("#F2EEE8")   // títulos y tu nombre
#let texto-gris = rgb("#B6BCC9") // texto
#let tenue = rgb("#6F7890")   // lo secundario y los huecos
#let naranja = rgb("#E2623F") // el único acento (el naranja de Rust, algo más vivo sobre oscuro)

#let por-escribir(t) = box(
  width: 100%, inset: (x: 7pt, y: 5pt), radius: 3pt,
  stroke: (paint: tenue.transparentize(30%), thickness: 0.6pt, dash: "dashed"),
  text(9.5pt, style: "italic", fill: tenue, t),
)

// cabecera: un trozo del cielo de la portada, con tu logo, tu nombre y un cometa
#let cabecera = box(width: 100%, height: 4.6cm, radius: 6pt, clip: true, fill: caja, stroke: 0.6pt + borde, {
  for i in range(170) {
    let brillo = calc.pow(azar(i + 91000), 4)
    place(dx: azar(i + 92000) * 17cm, dy: azar(i + 93000) * 4.6cm,
      circle(radius: (0.06 + 0.2 * brillo) * 1mm, stroke: none, fill: white.transparentize(75% - brillo * 55%)))
  }
  place(dx: 10.5cm - 4cm, dy: -1.5cm, circle(radius: 4cm, stroke: none,
    fill: gradient.radial(naranja.transparentize(88%), naranja.transparentize(100%))))
  cometa(13.9, 3.5, -22deg, 2.6, semilla: 900)
  // el logo dentro de un aro, donde iría tu foto
  place(dx: 0.9cm, dy: 0.85cm, circle(radius: 1.45cm, fill: fondo, stroke: 1.4pt + naranja,
    align(center + horizon, logo-vnc(ancho: 1.55cm, letras: false))))
  place(dx: 4.6cm, dy: 1.15cm, {
    set par(spacing: 0.5em, leading: 0.5em)
    text(21pt, weight: "bold", fill: claro, libro.autor-completo)
    parbreak()
    text(13pt, weight: "bold", fill: claro, marca)
    h(8pt)
    text(10pt, font: "JetBrains Mono", fill: naranja, "github.com/VNCKey")
    parbreak()
    text(10.5pt, style: "italic", fill: texto-gris)[Programador, autor de este libro y aprendiz eterno de Rust.]
  })
})

// tu camino, como el de Ferris al final de cada capítulo: cuatro paradas y la meta
#let mi-camino(..paradas) = {
  let ps = paradas.pos()
  let puntos = ps.enumerate().map(((k, _)) => (0.6 + k * 11.6 / (ps.len() - 1), if calc.even(k) { 0.3 } else { 1.0 }))
  align(center, canvas(length: 1cm, {
    import draw: *
    catmull((-0.4, 0.7), ..puntos, (13.2, 0.6), (14.6, 0.6), stroke: (paint: naranja.transparentize(25%), thickness: 2pt, cap: "round"))
    for (k, (anio, que)) in ps.enumerate() {
      let (x, y) = puntos.at(k)
      circle((x, y), radius: 0.2, fill: if k == ps.len() - 1 { fondo } else { naranja }, stroke: 1.5pt + naranja)
      let arriba = calc.odd(k)
      content((x, if arriba { y + 0.38 } else { y - 0.4 }), anchor: if arriba { "south" } else { "north" },
        align(center, text(8.5pt, fill: claro)[#text(weight: "bold", anio) \ #text(fill: tenue, que)]))
    }
    content((14.0, 1.05), image("/src/assets/ferris-peru.svg", width: 1.2cm))
  }))
}

// tarjeta oscura, de la misma familia que la cabecera
#let tarjeta-oscura(nombre, clave, cuerpo) = block(width: 100%, fill: caja, stroke: 0.6pt + borde,
  radius: 4pt, inset: (x: 12pt, y: 11pt), {
    set par(justify: false, spacing: 0.6em, leading: 0.5em)
    text(8.5pt, weight: "bold", fill: tenue, tracking: 1pt, upper(nombre))
    v(2pt)
    par(text(15pt, weight: "bold", fill: claro, clave))
    cuerpo
  })

#let enlace(url, t) = link(url, text(fill: naranja.lighten(25%), t))

#page(
  fill: fondo,
  header: context { set text(size: 9.5pt, fill: tenue); [#libro.nombre · #libro.subtitulo]; h(1fr); [Sobre el autor] },
  footer: context align(right, text(fill: tenue, counter(page).display())),
)[
  #set text(fill: texto-gris)
  #show underline: it => it.body
  #show heading.where(level: 1): it => grid(columns: (6pt, 1fr), column-gutter: 2pt,
    rect(width: 2pt, height: 22pt, fill: naranja),
    align(left + horizon, text(22pt, weight: "bold", fill: claro, tracking: -0.5pt, it.body)))
  #show heading.where(level: 2): it => block(sticky: true, above: 1.1em, below: 0.7em, {
    text(15pt, weight: "bold", fill: claro, it.body)
    v(-8pt)
    line(length: 100%, stroke: 0.5pt + borde)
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
  #grid(columns: (1fr,) * 3, gutter: 8pt,
    tarjeta-oscura("Lo que hago", [Hago], por-escribir[Tu trabajo o tus proyectos, en una frase.]),
    tarjeta-oscura("Lo que me gusta", [Me gusta], por-escribir[El universo, la física, el diseño… lo que te mueve.]),
    tarjeta-oscura("Por qué este libro", [Porque], por-escribir[El libro que te hubiera gustado tener al empezar.]),
  )

  == Dónde encontrarme

  #grid(columns: (auto, 1fr), column-gutter: 12pt, row-gutter: 8pt, align: (right, left),
    text(weight: "bold", fill: claro)[GitHub], enlace("https://github.com/VNCKey")[github.com/VNCKey],
    text(weight: "bold", fill: claro)[Este libro], enlace(libro.repo)[#libro.repo.replace("https://", "")],
    text(weight: "bold", fill: claro)[Otros], por-escribir[Tu web, LinkedIn, correo… solo lo que quieras compartir.],
  )

  #v(1fr)
  #align(center, text(10pt, style: "italic", fill: oro)[
    Si este libro te ayudó, cuéntamelo: cada mensaje me ayuda a mejorarlo.
  ])
]
