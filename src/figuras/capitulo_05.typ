// Figuras del capítulo «Variables y alcances» (hechas con el kit)
// Una variable es un casillero de memoria con un nombre (los casilleros de «Antes de Rust: tu computadora por dentro»).
// Azul = el valor; naranja = el nombre; gris y discontinuo = lo que ya no se ve o ya no existe.
#import "/src/config/tema.typ": *
#import "kit.typ": *
#import "@preview/cetz:0.3.4": canvas, draw

// un casillero: el nombre en una pestaña encima y el valor dentro.
// apagado: tapado o liberado (gris y discontinuo)
#let _casillero(x, y, nombre, valor, apagado: false, ancho: 1.7) = {
  import draw: *
  let c = if apagado { luma(170) } else { kit-importante }
  // pestaña con el nombre, apoyada encima
  rect((x + 0.15, y + 1.0), (x + 0.15 + 0.2 + nombre.len() * 0.17, y + 1.36), fill: white,
    stroke: (paint: c, thickness: 0.9pt, dash: if apagado { "dashed" } else { none }), radius: 0.05)
  content((x + 0.25, y + 1.18), anchor: "west", codigo(nombre, tam: 8pt, color: c.darken(10%)))
  // el casillero
  rect((x, y), (x + ancho, y + 1.0), radius: 0.08,
    fill: if apagado { luma(246) } else { kit-dato.lighten(85%) },
    stroke: (paint: if apagado { luma(185) } else { kit-dato }, thickness: 1pt, dash: if apagado { "dashed" } else { none }))
  content((x + ancho / 2, y + 0.5), text(15pt, font: kit-mono, weight: "bold",
    fill: if apagado { luma(170) } else { kit-dato.darken(15%) }, valor))
}

// un candado pequeño: cerrado (no cambia) o abierto (puede cambiar)
#let _candado(x, y, abierto: false) = {
  import draw: *
  let c = if abierto { kit-bien } else { rust-mid }
  // el arco
  let dx = if abierto { 0.13 } else { 0 }
  arc((x - 0.13 + dx, y + 0.2), start: 180deg, stop: 0deg, radius: 0.13, stroke: 1.4pt + c)
  if not abierto { line((x + 0.13, y + 0.2), (x + 0.13, y + 0.2)) }
  // el cuerpo
  rect((x - 0.2, y - 0.12), (x + 0.2, y + 0.2), radius: 0.04, fill: c, stroke: none)
  circle((x, y + 0.05), radius: 0.035, fill: white, stroke: none)
}

#let _flecha(a, b, c: rust-mid) = draw.line(a, b, stroke: 1.1pt + c, mark: (end: ">", fill: c, size: 0.15))

// ── 1. let mut frente a let: el mismo casillero, con el candado abierto o cerrado ─────
// Dos columnas, alineadas con los dos bloques de código de encima (FUNCIONA | NO COMPILA):
// el código ya está arriba, así que la figura no lo repite.
#let inmutable-mutable = figure(
  kind: image,
  caption: [Una variable es un casillero de la memoria con un nombre. Con `mut`, el valor puede cambiar; sin `mut`, queda fijo.],
  grid(columns: (1fr, 1fr), column-gutter: 12pt,
    // con mut: 25 → 26 en el mismo casillero, candado abierto
    canvas(length: 1cm, {
      import draw: *
      _casillero(0, 0, "edad", "25", apagado: true, ancho: 1.5)
      _flecha((1.65, 0.5), (2.45, 0.5))
      _casillero(2.6, 0, "edad", "26", ancho: 1.5)
      _candado(4.45, 0.45, abierto: true)
      content((2.2, -0.45), text(8.5pt, fill: rust-mid, [con `mut`: el mismo casillero, otro valor]))
    }),
    // sin mut: 25 con el candado cerrado
    canvas(length: 1cm, {
      import draw: *
      _casillero(0, 0, "edad", "25")
      _candado(2.1, 0.45)
      content((1.0, -0.45), text(8.5pt, fill: rust-mid, [sin `mut`: el valor queda fijo]))
    }),
  ),
)

// ── 2. sombreado: cada let crea un casillero nuevo que tapa al anterior ─────────
// El código ya está encima; en las flechas, solo la cuenta que hace cada `let`.
#let sombreado = figure(
  kind: image,
  caption: [_Shadowing_: cada `let` crea un casillero nuevo con el mismo nombre. Los anteriores quedan tapados: ya no se pueden usar.],
  canvas(length: 1cm, {
    import draw: *
    let valores = ("10", "20", "25")
    let cuentas = ("* 2", "+ 5")
    let paso-x = 4.0
    for (k, v) in valores.enumerate() {
      let x = k * paso-x
      _casillero(x, 0, "puntos", v, apagado: k < 2)
      if k < 2 {
        _flecha((x + 1.85, 0.5), (x + paso-x - 0.15, 0.5))
        content((x + 1.7 + (paso-x - 1.7) / 2, 0.8), codigo(cuentas.at(k), tam: 9pt, color: rust-mid))
        content((x + 0.85, -0.45), text(8.5pt, fill: luma(150), [tapado]))
      } else {
        content((x + 0.85, -0.45), text(8.5pt, weight: "bold", fill: rust-dark, [el que se usa]))
      }
    }
  }),
)

// unas llaves { } como paredes, con su fondo: de x0 a x1, centradas en ym
#let _llaves(x0, x1, ym, mitad, fondo, color) = {
  import draw: *
  let (y0, y1) = (ym - mitad, ym + mitad)
  rect((x0 + 0.28, y0), (x1 - 0.28, y1), radius: 0.25, fill: fondo, stroke: none)
  for (x, s) in ((x0, 1), (x1, -1)) {
    let xp = x + s * 0.28
    merge-path(stroke: (paint: color, thickness: 1.3pt, cap: "round"), {
      bezier((x + s * 0.6, y1), (xp, y1 - 0.4), (xp, y1))
      line((xp, y1 - 0.4), (xp, ym + 0.35))
      bezier((xp, ym + 0.35), (x, ym), (xp, ym))
      bezier((x, ym), (xp, ym - 0.35), (xp, ym))
      line((xp, ym - 0.35), (xp, y0 + 0.4))
      bezier((xp, y0 + 0.4), (x + s * 0.6, y0), (xp, y0))
    })
  }
}

// ── 3. alcance: un casillero largo y otro corto que lo tapa ─────────────────
// De izquierda a derecha pasa el programa. El `numero` de main es UN solo casillero, que dura
// de llave a llave; el del bloque es corto: solo existe entre las llaves de dentro y lo tapa
// (la parte tapada, gris y discontinua, como en el shadowing).
#let alcance = figure(
  kind: image,
  caption: [El primer `numero` dura de llave a llave. El del bloque solo existe entre las suyas, y mientras tanto tapa al otro (_shadowing_).],
  scale(78%, reflow: true, canvas(length: 1cm, {
    import draw: *
    let ym = 0.6
    // el programa (main)
    _llaves(0, 13, ym, 1.35, luma(248), rust-mid)
    _casillero(0.9, 0.1, "numero", "", ancho: 11.2)
    for x in (2.5, 10.5) {
      content((x, ym), text(15pt, font: kit-mono, weight: "bold", fill: kit-dato.darken(15%), "5"))
    }
    // el bloque de dentro
    _llaves(4.1, 8.9, ym, 1.02, oro.lighten(82%), kit-importante)
    rect((4.5, 0.1), (8.5, 1.1), fill: luma(238), stroke: none)
    for y in (0.1, 1.1) {
      line((4.5, y), (8.5, y), stroke: (paint: luma(185), thickness: 1pt, dash: "dashed"))
    }
    // el 5 tapado, en gris, y el 20 delante con su sombra
    content((5.1, ym), text(15pt, font: kit-mono, weight: "bold", fill: luma(165), "5"))
    rect((5.66, -0.12), (8.0, 1.0), radius: 0.08, fill: luma(205), stroke: none)
    _casillero(5.8, 0, "numero", "20", ancho: 2.3)
  })),
)

// Quién escribe el mensaje de error, y por dónde te llega
#let quien-avisa = figure(kind: image,
  caption: [El mensaje de `rustc` te llega por dos caminos: Cargo lo enseña en la terminal y rust-analyzer, en el editor.],
  canvas(length: 1cm, {
    import draw: *
    let flecha(..p) = line(..p, stroke: 1pt + luma(120), mark: (end: ">", fill: luma(120), scale: 0.8))
    let caja(x, y, ancho, titulo, nota, color: none) = {
      rect((x, y - 0.6), (x + ancho, y + 0.6), radius: 0.12,
        fill: if color == none { kit-gris } else { white }, stroke: if color == none { none } else { 1.2pt + color })
      content((x + ancho / 2, y + 0.22), codigo(titulo, tam: 9.5pt))
      content((x + ancho / 2, y - 0.24), nota)
    }
    caja(0, 0, 2.1, "main.rs", etiqueta[tu código])
    flecha((2.15, 0), (2.95, 0))
    caja(3.0, 0, 3.5, "rustc", etiqueta[escribe el mensaje], color: kit-error)
    // dos caminos
    line((6.55, 0), (7.1, 0), stroke: 1pt + luma(120))
    flecha((7.1, 0), (7.1, 0.85), (7.75, 0.85))
    flecha((7.1, 0), (7.1, -0.85), (7.75, -0.85))
    caja(7.8, 0.85, 3.0, "Cargo", etiqueta[lo muestra], color: kit-dato)
    caja(7.8, -0.85, 3.0, "rust-analyzer", etiqueta[lo muestra], color: kit-dato)
    flecha((10.85, 0.85), (11.65, 0.85))
    flecha((10.85, -0.85), (11.65, -0.85))
    caja(11.7, 0.85, 2.7, "error[…]", etiqueta[en la terminal])
    // en el editor: el código subrayado
    rect((11.7, -1.45), (14.4, -0.25), radius: 0.12, fill: kit-gris, stroke: none)
    content((13.05, -0.6), codigo("edad = 26", tam: 9.5pt))
    line(..range(0, 17).map(i => (12.2 + i * 0.106, -0.83 + if calc.odd(i) { 0.05 } else { 0 })), stroke: 1pt + kit-error)
    content((13.05, -1.15), etiqueta[en el editor])
  }))
