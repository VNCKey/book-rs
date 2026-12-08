// Marco de los bloques de código: fondo cálido casi blanco y una barra arriba
// con { } en color Rust, el nombre del archivo (si lo hay) y el lenguaje.
// Hermano claro de `salida`.
#import "/src/config/tema.typ": *

// Archivo del siguiente bloque de código; lo pone `en-archivo`
#let archivo-actual = state("archivo-actual", none)

#let marco-codigo(lang, cuerpo, archivo: auto) = context {
  let archivo = if archivo == auto { archivo-actual.get() } else { archivo }
  let nombre = if lang == none or lang == "" { "código" } else { lang }
  let mono = ("JetBrains Mono", "IBM Plex Mono")
  block(width: 100%, breakable: false, radius: 6pt, clip: true, fill: fondo-codigo,
    stroke: 0.5pt + luma(225), {
      block(width: 100%, fill: fondo-codigo.darken(4%), inset: (x: 12pt, y: 5pt), below: 0pt,
        stroke: (bottom: 1.2pt + rust-orange.lighten(30%)),
        grid(columns: (auto, 1fr, auto), column-gutter: 8pt, align: horizon,
          text(9pt, weight: "bold", fill: rust-orange, font: mono)[{ }],
          if archivo != none { text(9pt, fill: rust-dark, font: mono, archivo) },
          text(8pt, fill: rust-mid, tracking: 1.5pt, weight: "bold", upper(nombre))))
      block(width: 100%, inset: (x: 16pt, y: 10pt), cuerpo)
    })
}

// Pone el nombre del archivo en la barra del bloque de código que contiene:
// #en-archivo("src/main.rs")[```rust ... ```]
#let en-archivo(nombre, cuerpo) = {
  archivo-actual.update(nombre)
  cuerpo
  archivo-actual.update(none)
}
