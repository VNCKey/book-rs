// Figuras del capítulo 23: Unsafe (hechas con el kit)
#import "/src/config/tema.typ": *
#import "kit.typ": *
#import "@preview/cetz:0.3.4": canvas, draw

#let _flecha(..p, color: luma(120)) = draw.line(..p, stroke: 1.1pt + color, mark: (end: ">", fill: color, scale: 0.8))

// split_at_mut: una lista, dos trozos que no se pisan
#let dos-trozos = figure(kind: image,
  caption: [Dos trozos de la misma lista. Como no comparten ninguna casilla, los dos se pueden cambiar a la vez.],
  canvas(length: 1cm, {
    import draw: *
    for (i, n) in ("7", "4", "9", "5").enumerate() {
      let c = if i < 2 { kit-importante } else { kit-dato }
      let x = i * 1.0 + if i >= 2 { 0.5 } else { 0 }
      rect((x, 0), (x + 0.9, 0.8), radius: 0.06, fill: c.lighten(82%), stroke: (paint: c, thickness: 1.1pt, dash: if i < 2 { none } else { "dashed" }))
      content((x + 0.45, 0.4), codigo(n, tam: 11pt))
    }
    line((2.2, -0.25), (2.2, 1.05), stroke: (paint: rust-mid, thickness: 1pt, dash: "dotted"))
    content((2.2, 1.3), etiqueta[corte: 2])
    content((0.95, -0.35), codigo("primeras", tam: 9pt, color: kit-importante))
    content((3.45, -0.35), codigo("ultimas", tam: 9pt, color: kit-dato))
  }))

// Un bloque unsafe pequeño, encerrado en una función segura
#let encerrado = figure(kind: image,
  caption: [Lo peligroso queda encerrado. Solo se llega al bloque `unsafe` después de pasar la comprobación.],
  canvas(length: 1cm, {
    import draw: *
    rect((0, 0.55), (2.6, 1.65), radius: 0.12, fill: kit-gris, stroke: none)
    content((1.3, 1.1), [#set text(10pt); tu código])
    _flecha((2.7, 1.1), (3.9, 1.1))
    // la función segura
    rect((3.5, -0.35), (10.9, 2.75), radius: 0.18, fill: none, stroke: 1.6pt + kit-bien)
    content((3.75, 2.4), anchor: "west", codigo("fn partir", tam: 10pt, color: kit-bien))
    content((10.65, 2.4), anchor: "east", etiqueta(color: kit-bien)[segura por fuera])
    // la comprobación
    rect((4.0, 0.55), (6.7, 1.65), radius: 0.1, fill: white, stroke: 1.1pt + rust-mid)
    content((5.35, 1.3), codigo("assert!", tam: 9.5pt))
    content((5.35, 0.87), etiqueta[comprueba])
    _flecha((6.8, 1.1), (7.6, 1.1))
    // el bloque unsafe
    rect((7.7, 0.55), (10.4, 1.65), radius: 0.1, fill: kit-importante.lighten(88%), stroke: (paint: kit-importante, thickness: 1.4pt, dash: "dashed"))
    content((9.05, 1.3), codigo("unsafe", tam: 9.5pt, color: kit-importante.darken(10%)))
    content((9.05, 0.87), etiqueta[tú respondes])
    // si no pasa: pánico
    _flecha((5.35, 0.5), (5.35, -0.85), color: kit-error)
    content((5.35, -1.2), pildora(false, [pánico]))
  }))
