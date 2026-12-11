// Figuras del capítulo 12: Enums (hechas con el kit)
#import "/src/config/tema.typ": *
#import "kit.typ": *
#import "@preview/cetz:0.3.4": canvas, draw

#let _apagado = luma(165)

// Dibujos de los tres estados de un pedido, centrados en (x, y): reloj, camión y casa
#let _dibujo(nombre, x, y, color) = {
  import draw: *
  let trazo = (paint: color, thickness: 1.5pt, cap: "round", join: "round")
  let fondo = color.lighten(82%)
  group({
    translate((x, y))
    if nombre == "Pendiente" {
      circle((0, 0), radius: 0.52, fill: fondo, stroke: trazo)
      line((0, 0.32), (0, 0), (0.22, -0.14), stroke: trazo)
    } else if nombre == "Enviado" {
      rect((-0.8, -0.3), (0.2, 0.45), fill: fondo, stroke: trazo)
      line((0.2, -0.3), (0.2, 0.2), (0.55, 0.2), (0.8, -0.05), (0.8, -0.3), close: true, fill: fondo, stroke: trazo)
      for rueda in (-0.4, 0.5) { circle((rueda, -0.34), radius: 0.16, fill: white, stroke: trazo) }
    } else {
      rect((-0.5, -0.5), (0.5, 0.1), fill: fondo, stroke: trazo)
      line((-0.72, 0.08), (0, 0.6), (0.72, 0.08), close: true, fill: fondo, stroke: trazo)
      rect((-0.13, -0.5), (0.13, -0.08), fill: white, stroke: trazo)
    }
  })
}

#let _nombres = ("Pendiente", "Enviado", "Entregado")

// Un pedido: tres opciones, y solo una es la suya
#let estados = figure(kind: image,
  caption: [Un pedido es una sola de las tres opciones: aquí, `Enviado`.],
  canvas({
    import draw: *
    for (k, n) in _nombres.enumerate() {
      let x = k * 4
      let si = n == "Enviado"
      rect((x - 1.75, -1.1), (x + 1.75, 1.05), radius: 0.12, fill: if si { kit-dato.lighten(93%) } else { white },
        stroke: if si { 1.8pt + kit-dato } else { (paint: _apagado, thickness: 0.9pt, dash: "dashed") })
      _dibujo(n, x, 0.3, if si { kit-dato } else { _apagado })
      content((x, -0.8), anchor: "base", text(weight: if si { "bold" } else { "regular" }, codigo(n, tam: 11pt, color: if si { rust-dark } else { luma(130) })))
    }
  }))

// match: según la variante, sale por un brazo
#let elegir = figure(kind: image,
  caption: [`match` mira qué variante es y entra en su brazo.],
  canvas({
    import draw: *
    let si-va = (stroke: 1.8pt + kit-dato, mark: (end: "stealth", fill: kit-dato))
    let no-va = (stroke: (paint: _apagado, thickness: 1pt, dash: "dashed"), mark: (end: "stealth", fill: _apagado, stroke: (dash: none)))
    content((0, 1.15), anchor: "base", codigo("pedido", tam: 11pt))
    _dibujo("Enviado", 0, 0, kit-dato)
    line((1, 0), (1.75, 0), ..si-va)
    line((1.85, 0), (3.2, 0.85), (4.55, 0), (3.2, -0.85), close: true, fill: white, stroke: 1.2pt + rust-dark)
    content((3.2, 0), text(11pt, fill: rust-dark)[¿cuál es?])
    let frases = ([Lo estamos preparando], [Va de camino], [Ya lo tienes])
    for (k, n) in _nombres.enumerate() {
      let y = 1.3 - k * 1.3
      let si = n == "Enviado"
      line((4.55, 0), (5.1, 0), (5.1, y), (5.8, y), ..(if si { si-va } else { no-va }))
      content((6, y), anchor: "west", box(width: 2.6cm, inset: (y: 5pt), radius: 3pt, fill: if si { kit-dato.lighten(80%) } else { white },
        stroke: if si { 1.6pt + kit-dato } else { (paint: _apagado, thickness: 1pt, dash: "dashed") },
        align(center, text(weight: if si { "bold" } else { "regular" }, codigo(n, tam: 10.5pt, color: if si { rust-dark } else { luma(130) })))))
      content((8.95, y), anchor: "west", text(11pt, fill: if si { rust-dark } else { luma(130) }, style: "italic", frases.at(k)))
    }
  }))

// Cada variante guarda lo suyo
#let con-datos = figure(kind: image,
  caption: [Cada variante guarda lo suyo: nada, un número o dos datos con nombre.],
  canvas({
    import draw: *
    let dato(x, y, t) = content((x, y), box(inset: (x: 8pt, y: 4pt), radius: 3pt, fill: white, stroke: 1pt + kit-dato, codigo(t, tam: 10pt)))
    for (k, n) in _nombres.enumerate() {
      let x = k * 4.4
      rect((x - 2, -1.75), (x + 2, 1.65), radius: 0.12, fill: kit-dato.lighten(93%), stroke: 1pt + kit-dato)
      content((x, 1.2), anchor: "base", text(weight: "bold", codigo(n, tam: 11pt)))
      _dibujo(n, x, 0.35, kit-dato)
    }
    content((0, -1.1), text(10.5pt, fill: rust-dark, style: "italic")[sin datos])
    dato(4.4, -1.1, "1234")
    for (x, nombre, v) in ((7.9, "dia", "5"), (9.7, "mes", "12")) {
      content((x - 0.1, -1.1), anchor: "east", codigo(nombre, tam: 10pt))
      content((x, -1.1), anchor: "west", box(inset: (x: 7pt, y: 4pt), radius: 3pt, fill: white, stroke: 1pt + kit-dato, codigo(v, tam: 10pt)))
    }
  }))

// El patrón se pone encima del valor: lo que cae en el nombre se guarda ahí
#let sacar = figure(kind: image,
  caption: [El dato pasa del valor al nombre del patrón.],
  canvas({
    import draw: *
    let caja(x, y, t) = content((x, y), box(width: 2.1cm, inset: (y: 5pt), radius: 3pt, fill: kit-dato.lighten(85%), stroke: 1.3pt + kit-dato,
      align(center, text(weight: "bold", codigo(t, tam: 12pt)))))
    for (y, rotulo, t) in ((1.5, [el valor], "1234"), (0, [el patrón], "numero")) {
      content((-4, y), anchor: "east", text(11pt, fill: rust-dark, style: "italic", rotulo))
      content((-1.2, y), anchor: "east", codigo("Enviado (", tam: 13pt))
      caja(0, y, t)
      content((1.2, y), anchor: "west", codigo(")", tam: 13pt))
    }
    line((0, 1.1), (0, 0.42), stroke: 1.6pt + kit-dato, mark: (end: "stealth", fill: kit-dato))
  }))

// Option: una caja llena o una vacía
#let cajas-option = figure(kind: image,
  caption: [`Some` lleva un valor dentro; `None` no lleva nada.],
  canvas({
    import draw: *
    for (x, lleno) in ((0, true), (5, false)) {
      rect((x - 1.4, -0.8), (x + 1.4, 0.8), radius: 0.12, fill: if lleno { kit-dato.lighten(93%) } else { white },
        stroke: if lleno { 1.8pt + kit-dato } else { (paint: luma(130), thickness: 1.1pt, dash: "dashed") })
      content((x, 1.05), anchor: "base", text(weight: "bold", codigo(if lleno { "Some" } else { "None" }, tam: 12pt)))
      if lleno {
        content((x, 0), box(inset: (x: 12pt, y: 6pt), radius: 3pt, fill: white, stroke: 1.2pt + kit-dato, codigo("2", tam: 13pt)))
      } else {
        content((x, 0), text(11pt, fill: rust-dark, style: "italic")[vacía])
      }
    }
  }))
