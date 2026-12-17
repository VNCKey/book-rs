// Figuras del capítulo 17: Módulos (hechas con el kit)
#import "/src/config/tema.typ": *
#import "kit.typ": *
#import "@preview/cetz:0.3.4": canvas, draw

#let _caja(a, b, nombre, color, grueso: 1.2pt, fondo: 94%) = {
  import draw: *
  rect(a, b, radius: 0.12, fill: color.lighten(fondo), stroke: grueso + color)
  content((a.at(0) + 0.2, b.at(1) - 0.2), anchor: "north-west", nombre)
}

// Package ⊃ crates ⊃ módulos ⊃ funciones
#let niveles = figure(kind: image,
  caption: [Un _package_ tiene uno o dos _crates_ (un programa, una librería), y cada _crate_, sus módulos: cajones dentro de cajones.],
  canvas({
    import draw: *
    _caja((0, 0), (12.4, 5.2), [#text(10.5pt, weight: "bold", fill: rust-dark)[package] #h(4pt) #codigo("tienda", tam: 10pt) #h(4pt) #text(9.5pt, fill: rust-mid, style: "italic")[(con su `Cargo.toml`)]], kit-contexto, fondo: 97%)
    _caja((0.4, 0.4), (4.4, 4.4), [#text(10pt, weight: "bold", fill: rust-dark)[crate: programa] \ #codigo("src/main.rs", tam: 9pt, color: rust-mid)], kit-importante)
    content((2.4, 2), align(center, codigo("fn main()", tam: 10pt)))
    _caja((4.8, 0.4), (12, 4.4), [#text(10pt, weight: "bold", fill: rust-dark)[crate: librería] \ #codigo("src/lib.rs", tam: 9pt, color: rust-mid)], kit-importante)
    _caja((5.2, 0.7), (11.7, 3.3), [#text(9.5pt, fill: rust-dark)[módulo] #codigo("precios", tam: 10pt)], kit-dato)
    content((6.9, 1.9), codigo("con_iva", tam: 9.5pt))
    content((6.9, 1.2), codigo("iva", tam: 9.5pt))
    _caja((8.4, 0.95), (11.45, 2.65), [#text(9.5pt, fill: rust-dark)[módulo] #codigo("ofertas", tam: 10pt)], kit-dato)
    content((9.9, 1.4), codigo("rebajado", tam: 9.5pt))
  }))

// Privado por defecto: desde fuera solo se ve lo que lleva pub
#let privado = figure(kind: image,
  caption: [Desde fuera del módulo solo se puede usar lo que lleva `pub`. Dentro, todo se ve.],
  canvas({
    import draw: *
    let va(c, discontinua: false) = (stroke: (paint: c, thickness: 1.4pt, dash: if discontinua { "dashed" } else { none }), mark: (end: "stealth", fill: c, stroke: (dash: none)))
    // el módulo: una pared
    rect((4, -1.9), (9.4, 1.1), radius: 0.12, fill: kit-dato.lighten(94%), stroke: 2pt + kit-dato)
    content((4.2, 0.85), anchor: "north-west", [#text(9.5pt, fill: rust-dark)[módulo] #codigo("precios", tam: 10pt)])
    // con_iva, en la pared: es la puerta
    content((4, 0), box(inset: (x: 6pt, y: 4pt), radius: 3pt, fill: white, stroke: 1.2pt + kit-bien, [#codigo("pub", tam: 9pt, color: kit-bien) #codigo("con_iva", tam: 10pt)]))
    content((7.9, -1.2), box(inset: (x: 6pt, y: 4pt), radius: 3pt, fill: white, stroke: 1pt + kit-contexto, codigo("iva", tam: 10pt)))
    // main, fuera
    content((-0.6, -0.6), box(inset: (x: 7pt, y: 5pt), radius: 3pt, fill: luma(246), stroke: 1pt + kit-contexto, codigo("main", tam: 10pt)))
    line((0, -0.35), (2.75, 0), ..va(kit-bien))
    content((1.4, 0.3), icono(true, tam: 10pt))
    line((0, -0.85), (3.85, -1.2), ..va(kit-error, discontinua: true))
    content((1.9, -1.4), icono(false, tam: 10pt))
    line((5.15, -0.3), (7.45, -1.0), ..va(kit-dato))
  }))

// Qué versiones acepta Cargo: una regla por línea de Cargo.toml.
// La franja verde es lo que acepta; la versión que podría romper tu código, con ✗.
#let _version(x, y, t, bien) = {
  import draw: *
  let c = if bien { kit-bien } else { kit-error }
  circle((x, y), radius: 0.09, fill: c, stroke: none)
  content((x, y - 0.25), anchor: "north", codigo(t, tam: 8pt, color: c.darken(10%)))
}
#let versiones = figure(kind: image,
  caption: [Lo que acepta cada línea. Cargo sube solo dentro de la franja verde y nunca salta a la versión que puede romper tu código, la roja. En las versiones `0.x`, el segundo número ya cuenta como «grande».],
  canvas({
    import draw: *
    let fila(y, nombre, ini, fin, puntos) = {
      content((-0.4, y), anchor: "east", codigo(nombre, tam: 9.5pt))
      line((0, y), (10, y), stroke: 1pt + luma(200))
      rect((ini, y - 0.13), (fin, y + 0.13), fill: kit-bien.lighten(75%), stroke: none, radius: 0.13)
      for (x, t, bien) in puntos { _version(x, y, t, bien) }
    }
    fila(0, "rand = \"0.10.5\"", 0.5, 4.1, ((0.5, "0.10.5", true), (2.4, "0.10.8", true), (4.6, "0.11.0", false)))
    fila(-1.4, "serde = \"1.0.230\"", 0.5, 8.6, ((0.5, "1.0.230", true), (3.6, "1.0.250", true), (6.6, "1.4.0", true), (9.1, "2.0.0", false)))
    content((4.6, 0.3), anchor: "south", box(icono(false, tam: 9pt)))
    content((9.1, -1.1), anchor: "south", box(icono(false, tam: 9pt)))
  }))
