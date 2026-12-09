// Figuras del capítulo «Variables y alcances» (hechas con el kit)
// Una variable es un casillero de memoria con un nombre (los casilleros de «Cómo funciona tu computadora»).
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

// ── 3. alcance: tres fotos del programa de los bloques ───────────────────────
#let alcance = figure(
  kind: image,
  caption: [El alcance (_scope_) en tres fotos. El `numero` de dentro tapa al de fuera solo entre las llaves; al cerrarlas, desaparece y vuelve a verse el original.],
  canvas(length: 1cm, {
    import draw: *
    let w = 4.5   // ancho de cada foto
    let foto(x, titulo, pie, cuerpo) = {
      rect((x, -0.95), (x + w, 2.95), radius: 0.12, fill: luma(250), stroke: 0.6pt + luma(220))
      content((x + w / 2, 2.6), text(9pt, weight: "bold", fill: rust-dark, titulo))
      content((x + w / 2, -0.55), text(8.5pt, fill: rust-mid, pie))
      cuerpo
    }
    // 1. antes del bloque
    foto(0, [antes de `{`], [se ve el 5], {
      _casillero(w / 2 - 0.85, 0.2, "numero", "5")
    })
    // 2. dentro del bloque: el 20 delante y el 5 detrás, tapado
    let x2 = w + 0.5
    foto(x2, [dentro de `{ }`], [se ve el 20; el 5, tapado], {
      _casillero(x2 + 0.25, 0.2, "numero", "5", apagado: true, ancho: 1.5)
      // el bloque: un marco naranja discontinuo alrededor del casillero nuevo
      rect((x2 + 2.0, -0.1), (x2 + 4.25, 1.85), radius: 0.1, stroke: (paint: kit-importante, thickness: 0.8pt, dash: "dashed"))
      content((x2 + 3.12, 2.12), codigo("{ }", tam: 8pt, color: kit-importante))
      _casillero(x2 + 2.25, 0.2, "numero", "20", ancho: 1.75)
    })
    // 3. después del bloque: el 20 ya no existe
    let x3 = 2 * (w + 0.5)
    foto(x3, [después de `}`], [el 20 desapareció], {
      _casillero(x3 + w / 2 - 0.85, 0.2, "numero", "5")
    })
  }),
)
