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
