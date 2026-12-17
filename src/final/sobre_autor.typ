#import "/src/config/global.typ": *
#import "/src/config/libro.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/componentes/logo.typ": logo-vnc
#import "/src/portada/arte.typ": azar, cometa, nodo
#import "@preview/cetz:0.3.4": canvas, draw

// SOBRE EL AUTOR
// Lo que va dentro de `por-escribir[...]` es texto de ejemplo: cámbialo por el tuyo.

// paleta de la página: pocos colores, cada uno con un papel
#let fondo = rgb("#0B0F1A")   // azul noche, un poco más claro que la portada
#let caja = rgb("#141A2A")    // cabecera
#let borde = rgb("#263049")   // marcos finos
#let claro = rgb("#F2EEE8")   // títulos y tu nombre
#let texto-gris = rgb("#DADDE4") // texto (blanco suave)
#let tenue = rgb("#6F7890")   // lo secundario y los huecos
#let naranja = rgb("#E2623F") // el único acento (el naranja de Rust, algo más vivo sobre oscuro)

// por ahora se ve como texto normal, para ver la página como quedará
#let por-escribir(t) = t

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

// tu camino en vertical: una línea con paradas, de arriba (el principio) abajo (lo que viene), y Ferris al final
#let mi-camino(..paradas) = {
  let ps = paradas.pos()
  let paso = 1.45
  let fin = -(ps.len() - 1) * paso
  canvas(length: 1cm, {
    import draw: *
    line((0, 0.2), (0, fin - 0.55), stroke: (paint: naranja.transparentize(25%), thickness: 2pt, cap: "round"))
    for (k, (anio, que)) in ps.enumerate() {
      let y = -k * paso
      let ultimo = k == ps.len() - 1
      circle((0, y), radius: 0.17, fill: if ultimo { fondo } else { naranja }, stroke: 1.5pt + naranja)
      content((0.45, y), anchor: "west", box(width: 5.6cm, {
        set par(spacing: 0.35em, leading: 0.4em)
        text(10pt, weight: "bold", fill: claro, anio)
        parbreak()
        text(9.5pt, que)
      }))
    }
    content((0, fin - 1.3), image("/src/assets/ferris-peru.svg", width: 1.1cm))
  })
}

// un dato tuyo: etiqueta pequeña en naranja y el texto debajo
#let dato(etiqueta, cuerpo) = block(above: 1.1em, below: 0pt, {
  set par(spacing: 0.45em)
  text(8.5pt, weight: "bold", fill: naranja, tracking: 1pt, upper(etiqueta))
  parbreak()
  cuerpo
})

#let enlace(url, t) = link(url, text(fill: naranja.lighten(25%), t))

#page(
  fill: fondo,
  header: none,
  footer: context align(right, text(fill: tenue, counter(page).display())),
)[
  #set text(fill: texto-gris)
  #show underline: it => it.body
  // el título no se ve (la cabecera ya lo dice), pero sigue en el índice
  #show heading.where(level: 1): none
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

  #grid(columns: (1fr, 1.15fr), column-gutter: 1.2cm,
    [
      == Mi camino
      #v(0.3em)
      #mi-camino(
        ([año], [mi primer programa]),
        ([año], [descubro Rust]),
        ([2026], [empiezo este libro]),
        ([año], [lo que viene]),
      )
    ],
    [
      == Más de mí
      #dato("Lo que hago")[#por-escribir[Tu trabajo o tus proyectos, en una frase.]]
      #dato("Lo que me gusta")[#por-escribir[El universo, la física, el diseño… lo que te mueve.]]
      #dato("Por qué este libro")[#por-escribir[El libro que te hubiera gustado tener al empezar.]]
    ],
  )

  #v(0.4em)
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
