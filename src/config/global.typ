// ========================================
// Configuración Global del Libro
// Diviértete con Rust 🦀
// ========================================

// ── Imports ────────────────────────────────────────────────────
#import "@preview/codly:2.0.0" as codly
#import "@preview/pinit:0.2.2": *
#import "@preview/glossarium:0.5.10": make-glossary, register-glossary, print-glossary, gls

// ── Datos y tema (los importadores de este archivo también los reciben) ──
#import "libro.typ": *
#import "tema.typ": *
#import "glosario.typ": terminos
#import "/src/componentes/marco.typ": marco-codigo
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

  // ── Bloques de código (codly 2) ──────────────────────────
  // codly pone números de línea y resaltados; el marco (barra, fondo) es nuestro
  // paréntesis de colores y rayas de sangría: se ve qué está dentro de qué
  show: codly.set_(radius: 0pt, lang-position: none, rainbow: true, indent-guides: true)
  show: codly.line-set_(fill: none, stroke: none, inset: (x: 0pt, y: .42em))
  show: codly.number-set_(numbering: n => box(width: 1.8em, text(8pt, fill: luma(150), str(n))))
  // colores suaves: el código se lee mejor que el resaltado
  show: codly.highlight-set_(fill: c => c.lighten(90%), stroke: c => 0.4pt + c.lighten(45%))

  // terminal = oscura y sin colores; código = claro, con colores y números
  show raw.where(block: true): it => {
    if it.lang == "txt" {
      // texto de terminal o salida: sin números y con menos aire entre líneas
      codly.new(it, number-enabled: false, leading: .25em, indent-guides: false)
    } else if it.lang in ("bash", "sh", "console", "shell", "powershell") {
      // comandos para la terminal: una ventana oscura con su barra (tres botones y TERMINAL),
      // hermana de `salida` y del dibujo de la terminal; los comentarios (#) en gris
      block(width: 100%, breakable: false, fill: noche.lighten(5%), radius: 5pt, clip: true, {
        block(width: 100%, fill: noche.lighten(15%), inset: (x: 12pt, y: 5pt), below: 0pt,
          stack(dir: ltr, spacing: 4pt,
            ..(rgb("#E0605A"), rgb("#E7B65A"), rgb("#6FBF6A")).map(c => box(baseline: -1pt, circle(radius: 3pt, fill: c, stroke: none))),
            h(6pt),
            text(8pt, fill: luma(200), tracking: 1.5pt, weight: "bold")[TERMINAL]))
        block(width: 100%, inset: (x: 14pt, y: 9pt), {
          show raw: set text(size: 10.5pt, fill: luma(225)) // mismo tamaño que el código
          // delante de cada orden, el símbolo de la terminal en dorado: `$` en los bloques solo de
          // Linux y macOS (```sh), `PS>` en los de Windows (```powershell); lo pone la terminal, no se
          // escribe. Los que valen en cualquier sistema (```bash) van sin símbolo.
          // Los comentarios (#) van en gris y sin símbolo.
          let marca = (sh: "$", powershell: "PS>").at(it.lang, default: none)
          show raw.line: l => if l.text.starts-with("#") { text(fill: luma(140), l) } else if l.text.trim() == "" or marca == none { l } else {
            text(fill: oro, marca) + h(0.6em) + l
          }
          raw(it.text, block: true, lang: "txt") // "txt" = sin colores de sintaxis
        })
      })
    } else {
      // números solo en código de Rust y TOML
      marco-codigo(it.lang, codly.new(it, number-enabled: it.lang in ("rust", "toml")))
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

  // títulos pegados al texto que les sigue: nunca solos al final de una página
  show heading.where(level: 2): it => block(sticky: true)[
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

  show heading.where(level: 3): it => block(sticky: true)[
    #v(0.6em)
    #text(13pt, weight: "bold", fill: rust-mid)[
      #text(fill: rust-orange)[▸ ]#it.body
    ]
    #v(0.3em)
  ]

  // niveles 4 y 5: subtítulos pequeños sin número (no salen en el índice)
  show heading.where(level: 4): it => block(above: 1.3em, below: 0.7em, sticky: true,
    text(11.5pt, weight: "bold", fill: rust-dark, it.body))
  show heading.where(level: 5): it => block(above: 1.1em, below: 0.6em, sticky: true,
    text(10.5pt, weight: "bold", style: "italic", fill: rust-mid, it.body))

  // en los títulos, el código en línea se ve como las demás palabras: misma letra y tamaño, sin recuadro
  // (va después de los demás `show heading`: si no, esos la anulan)
  show heading: it => {
    show raw.where(block: false): r => text(font: "EB Garamond", size: 1.25em, r.text) // 1.25 deshace el 0.8 que Typst aplica al código
    it
  }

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
  author: (libro.autor-completo,),
  date: datetime(year: libro.anio, month: 7, day: 23, hour: 20, minute: 0, second: 0),
  keywords: ("Rust", "Programación", str(libro.anio), "Tutorial"),
)

  // ── Evitar saltos de página incorrectos ───────────────────
  show heading: set block(breakable: false)
  show figure: set block(breakable: false)
  show quote.where(block: true): set block(breakable: false)


  show raw: it => {
    if it.lang == "bash" and not it.block {
      box(it)
    } else if it.lang in (none, "rs") and not it.block {
      // código en línea (`main.rs`): fondo suave y transparente, para que se lea
      // con colores de Rust: ```rs println!("hola")``` ("rs", no "rust": la leyenda usa "rust")
      // igual sobre la hoja blanca que sobre la cabecera oscura de las tablas
      box(fill: rgb("#7a5a3a").transparentize(88%), radius: 2pt, inset: (x: 2.5pt), outset: (y: 2.5pt), it)
    } else {
      it
    }
  }


  // glosario: va al final, después de las reglas de figuras (lo pide glossarium)
  show: make-glossary

  doc
}

// Palabra del glosario: #termino("compilador")[*compilador*] enlaza con su explicación
// Subrayado de puntitos gris: avisa de que la palabra está en el glosario
#let termino(clave, cuerpo) = gls(clave, display: underline(
  stroke: (paint: luma(150), thickness: 0.7pt, dash: "dotted"), offset: 2.5pt, cuerpo))

// ── Funciones utilitarias ─────────────────────────────────────

// Término destacado en rojo Rust
#let term(content) = {
  text(fill: rust-orange, weight: "semibold", content)
}

// ── Cajas de lectura ─────────────────────────────────────────
#import "/src/componentes/cajas.typ": *

// Enlace a una sección de la Referencia rápida, con su página:
// #ver-referencia(<ref-enteros>) → «Referencia rápida, página 268»
#let ver-referencia(destino) = link(destino, context [Referencia rápida, página #counter(page).at(destino).first()])
