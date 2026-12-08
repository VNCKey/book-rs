// ========================================
// Configuración Global del Libro
// Diviértete con Rust 🦀
// ========================================

// ── Imports ────────────────────────────────────────────────────
#import "@preview/codly:1.3.0": *
#import "@preview/codly-languages:0.1.1": *
#import "@preview/pinit:0.2.2": *

// ── Datos y tema (los importadores de este archivo también los reciben) ──
#import "libro.typ": *
#import "tema.typ": *
#let title = libro.nombre + " · " + libro.subtitulo


#let colorsp(height: 2em, pos: bottom, fill: black, highlight-pins, point-pin) = {
  pinit-highlight(
    ..highlight-pins,
    fill: rgb(..fill.components().slice(0, -1), 40),
    radius: 2pt,
    dx: -0.2em,
    dy: -0.85em,
    extended-width: 0.45em,
    extended-height: 1.15em, // menor que la línea: no se tocan
  )
}

// ── Template principal ────────────────────────────────────────
#let template(doc) = {
  // Configuración de texto y fuentes globales
  set text(font: body-font, size: 12pt, lang: "es")
  show heading: set text(font: "EB Garamond")
  // sin ligaduras: "--" debe verse como dos guiones, tal como se teclea
  show raw: set text(font: ("JetBrains Mono", "IBM Plex Mono"), ligatures: false, features: (calt: 0))

  // Inicializar syntax highlighting
  show: codly-init.with()

  // ── Código inline y bloques ──────────────────────────────
  show raw.where(block: true): it => {
    codly(
      enabled: true,
      radius: 0pt,
      inset: (x: 0pt, y: if it.lang in ("bash", "sh", "console", "shell", "txt") { .25em } else { .42em }), // aire entre líneas
      fill: none,
      zebra-fill: none,
      number-placement: "inside",
      lang-format: (_, _, _) => [],
      // números solo en código; en la terminal confundirían
      number-format: if it.lang in ("rust", "toml") { n => box(width: 1.8em, text(8pt, fill: luma(150), str(n))) } else { none },
      stroke: none,
    )
    // el "padding" del bloque va aquí, como en CSS
    // terminal = oscura y sin colores; código = claro, con colores y números
    if it.lang == "txt" { it } // ya envuelto por la rama de terminal
    else if it.lang in ("bash", "sh", "console", "shell") {
      block(width: 100%, breakable: false, fill: noche.lighten(5%), radius: 4pt, inset: (x: 12pt, y: 5pt), {
        show raw: set text(size: 10.5pt, fill: luma(225)) // mismo tamaño que el código
        raw(it.text, block: true, lang: "txt") // "txt" = sin colores de sintaxis
      })
    } else {
      block(width: 100%, breakable: false, fill: fondo-codigo, radius: 8pt, inset: (x: 16pt, y: 11pt), it)
    }
  }

  // ── Headings ──────────────────────────────────────────────
  // cada capítulo empieza en página nueva
  show heading.where(level: 1): it => [
    #if it.numbering != none { pagebreak(weak: true) } // solo capítulos numerados
    #grid(
      columns: (6pt, 1fr),
      column-gutter: 2pt,
      rect(width: 2pt, height: 22pt, fill: rust-orange),
      align(left + horizon)[
        #text(22pt, weight: "bold", fill: rust-dark, tracking: -0.5pt)[#it.body]
      ],
    )
    #v(-15pt)
    #line(length: 100%, stroke: 0.4pt + rgb("#E0E0E0"))
  ]

  show heading.where(level: 2): it => [
    #v(0.9em)
    #grid(
      columns: (auto, 1fr),
      column-gutter: 5pt,
      align(left + horizon)[
        #text(15pt, weight: "bold", fill: rust-orange)[]
      ],
      align(left + horizon)[
        #text(15pt, weight: "bold", fill: rust-dark)[#it.body]
      ],
    )
    #v(-10pt)
    #line(length: 80%, stroke: 0.6pt + rust-orange.lighten(60%))
    #v(0.4em)
  ]

  show heading.where(level: 3): it => [
    #v(0.6em)
    #text(13pt, weight: "bold", fill: rust-mid)[
      #text(fill: rust-orange)[▸ ]#it.body
    ]
    #v(0.3em)
  ]

  // niveles 4 y 5: subtítulos pequeños sin número (no salen en el índice)
  show heading.where(level: 4): it => block(above: 1.3em, below: 0.7em,
    text(11.5pt, weight: "bold", fill: rust-dark, it.body))
  show heading.where(level: 5): it => block(above: 1.1em, below: 0.6em,
    text(10.5pt, weight: "bold", style: "italic", fill: rust-mid, it.body))

  // ── Párrafos ──────────────────────────────────────────────
  set par(
    justify: true,
    leading: 0.65em,
    spacing: 1.5em,
    first-line-indent: 0em,
  )

  // ── Página ─────────────────────────────────────────────────
  set page(
    margin: (x: 1.8cm, y: 1.5cm),
    // título a la izquierda y capítulo actual a la derecha
    header: context {
      let pagina = here().page()
      let previos = query(heading.where(level: 1)).filter(h => h.location().page() <= pagina)
      set text(size: 9.5pt, fill: rust-mid)
      title
      h(1fr)
      if previos.len() > 0 { previos.last().body }
    },
    numbering: "1",
    number-align: right,
  )

  // ── Headings numbering ─────────────────────────────────────
  set heading(numbering: "1.")

  // ── Links ─────────────────────────────────────────────────
  // solo los enlaces web se marcan; los internos (índice) quedan limpios
  show link: it => if type(it.dest) == str {
    set text(fill: rust-orange)
    underline(it)
  } else { it }

  // ── Tablas ─────────────────────────────────────────────────
  // cabecera oscura, sin marco; solo líneas finas entre filas
  set table(
    stroke: (x, y) => if y > 0 { (top: 0.5pt + luma(215)) } else { none },
    fill: (x, y) => if y == 0 { noche.lighten(7%) } else { none },
    inset: (x: 9pt, y: 7pt),
    align: left + horizon,
  )
  show table: set text(size: 10.5pt)
  show table: set par(justify: false)
  show table.cell.where(y: 0): set text(fill: white, weight: "bold")
  show table.cell: it => if it.body == [] and it.y > 0 { pad(..it.inset)[_N/A_] } else { it }

  // ── Figuras ────────────────────────────────────────────────
  set figure(
    numbering: "1",
    gap: 1em,
  )

  show figure.caption: it => {
    set text(size: 9.5pt, style: "italic")
    it
  }

  // ── Citas en bloque ────────────────────────────────────────
  show quote.where(block: true): it => {
    block(
      width: 100%,
      inset: (left: 1.2em, right: 1em, top: 1.2em, bottom: 0.8em),
      fill: rgb("#fef9f5"),
    )[
      #set par(first-line-indent: 0em)
      #text(style: "italic", fill: rust-dark)[#it.body]
    ]
  }

  // ── Metadatos del PDF ──────────────────────────────────────
  set document(
  title: title,
  author: (libro.autor,),
  date: datetime(year: 2026, month: 7, day: 23, hour: 20, minute: 0, second: 0),
  keywords: ("Rust", "Programación", "2026", "Tutorial"),
)

  // ── Evitar saltos de página incorrectos ───────────────────
  show heading: set block(breakable: false)
  show figure: set block(breakable: false)
  show quote.where(block: true): set block(breakable: false)

  show regex("pin\d+"): it => {
    let n = int(it.text.slice(3))
    pin(n)
  }

  show raw: it => {
    if it.lang == "bash" and not it.block {
      box(it)
    } else if it.lang == none and not it.block {
      // código en línea (`main.rs`): fondo suave, como los bloques de código
      box(fill: rgb("#F4F2EF"), radius: 2pt, inset: (x: 2.5pt), outset: (y: 2.5pt), it)
    } else {
      it
    }
  }


  doc
}

// ── Funciones utilitarias ─────────────────────────────────────

// Término destacado en rojo Rust
#let term(content) = {
  text(fill: rust-orange, weight: "semibold", content)
}

// ── Cajas de lectura ─────────────────────────────────────────
#import "/src/componentes/cajas.typ": *
