// Marco de los bloques de código: fondo cálido casi blanco y una barra arriba
// con { } en color Rust, el nombre del archivo (si lo hay) y el lenguaje.
// Hermano claro de `salida`.
#import "/src/config/tema.typ": *

// Archivo del siguiente bloque de código; lo pone `en-archivo`
#let archivo-actual = state("archivo-actual", none)

// Si el bloque compila (true) o no (false); lo pone `comparar`. none = sin marca
#let estado-actual = state("estado-actual", none)

#let verde-compila = rgb("#2E7D5B")
#let rojo-error = rgb("#B3261E")

// Iconos de la barra: ✓ en un círculo verde si compila, ✗ en un círculo rojo si no
#let icono-compila(tam: 11pt) = box(baseline: 18%, width: tam, height: tam, {
  place(circle(radius: tam / 2, fill: verde-compila, stroke: none))
  place(curve(stroke: (paint: white, thickness: 0.14 * tam, cap: "round", join: "round"),
    curve.move((0.27 * tam, 0.52 * tam)), curve.line((0.44 * tam, 0.69 * tam)), curve.line((0.74 * tam, 0.34 * tam))))
})
#let icono-error(tam: 11pt) = box(baseline: 18%, width: tam, height: tam, {
  place(circle(radius: tam / 2, fill: rojo-error, stroke: none))
  let trazo = (paint: white, thickness: 0.14 * tam, cap: "round")
  place(line(start: (0.33 * tam, 0.33 * tam), end: (0.67 * tam, 0.67 * tam), stroke: trazo))
  place(line(start: (0.67 * tam, 0.33 * tam), end: (0.33 * tam, 0.67 * tam), stroke: trazo))
})

#let marco-codigo(lang, cuerpo, archivo: auto) = context {
  let archivo = if archivo == auto { archivo-actual.get() } else { archivo }
  let estado = estado-actual.get()
  // la línea bajo la barra toma el color del estado: verde si compila, rojo si no
  let linea = if estado == true { verde-compila.lighten(20%) } else if estado == false { rojo-error.lighten(20%) } else { rust-orange.lighten(30%) }
  let marca = if estado == true {
    icono-compila()
  } else if estado == false {
    icono-error()
  }
  let nombre = if lang == none or lang == "" { "código" } else { lang }
  let mono = ("JetBrains Mono", "IBM Plex Mono")
  block(width: 100%, breakable: false, radius: 6pt, clip: true, fill: fondo-codigo,
    stroke: 0.5pt + luma(225), {
      block(width: 100%, fill: fondo-codigo.darken(4%), inset: (x: 12pt, y: 5pt), below: 0pt,
        stroke: (bottom: 1.2pt + linea),
        grid(columns: (auto, 1fr, auto, auto), column-gutter: 8pt, align: horizon,
          text(9pt, weight: "bold", fill: rust-orange, font: mono)[{ }],
          if archivo != none { text(9pt, fill: rust-dark, font: mono, archivo) },
          text(8pt, fill: rust-mid, tracking: 1.5pt, weight: "bold", upper(nombre)),
          marca))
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
