// Figuras del capítulo 14: Iteradores (hechas con el kit)
#import "/src/config/tema.typ": *
#import "kit.typ": *
#import "@preview/cetz:0.3.4": canvas, draw

#let _apagado = luma(165)
#let _va(color) = (stroke: 1.4pt + color, mark: (end: "stealth", fill: color))

// Una casilla con un valor, centrada en (x, y). si = false: gris y discontinua
#let _celda(x, y, t, si: true, ancho: 0.95, tam: 11pt) = {
  import draw: *
  rect((x - ancho / 2, y - 0.38), (x + ancho / 2, y + 0.38), radius: 0.08,
    fill: if si { kit-dato.lighten(85%) } else { white },
    stroke: if si { 1pt + kit-dato } else { (paint: _apagado, thickness: 0.9pt, dash: "dashed") })
  content((x, y), text(weight: "bold", codigo(t, tam: tam, color: if si { rust-dark } else { luma(130) })))
}

// next(): cada llamada da la casilla siguiente; después de la última, None
#let siguiente = figure(kind: image,
  caption: [Cada `next()` da el valor siguiente. Al pasar el último, `None`.],
  canvas({
    import draw: *
    content((-1.3, 0), anchor: "east", codigo("notas", tam: 11pt))
    content((-1.3, -1.7), anchor: "east", codigo("next()", tam: 11pt))
    for (k, (v, r)) in (("7", "Some(7)"), ("4", "Some(4)"), ("9", "Some(9)"), ("", "None")).enumerate() {
      let x = k * 2.3
      let si = v != ""
      if si { _celda(x, 0, v) } else { content((x, 0), text(10.5pt, fill: luma(130), style: "italic")[fin]) }
      line((x, -0.45), (x, -1.25), .._va(if si { kit-dato } else { _apagado }))
      content((x, -1.7), box(inset: (x: 7pt, y: 5pt), radius: 3pt, fill: if si { white } else { luma(247) },
        stroke: if si { 1pt + kit-dato } else { (paint: _apagado, thickness: 0.9pt, dash: "dashed") },
        codigo(r, tam: 10.5pt, color: if si { rust-dark } else { luma(110) })))
    }
  }))

// filter y map: cada nota baja por la cadena; el 4 se queda en filter
#let cadena = figure(kind: image,
  caption: [Cada nota baja por la cadena, una detrás de otra. El 4 no pasa el `filter`, y el resultado es un vector nuevo, sin huecos.],
  canvas({
    import draw: *
    let xs = (0, 1.5, 3, 4.5, 6)
    let notas = (7, 4, 9, 5, 10)
    let huecos = (1.425, 2.475, 3.525, 4.575)
    content((-0.9, 0), anchor: "east", codigo("notas", tam: 10.5pt))
    content((-0.9, -4), anchor: "east", codigo("resultado", tam: 10.5pt))
    for (y, t) in ((-1.2, "filter(|n| *n >= 5)"), (-2.4, "map(|n| n + 1)")) {
      rect((-5.4, y - 0.32), (6.75, y + 0.32), radius: 0.1, fill: luma(246), stroke: 0.9pt + kit-contexto)
      content((-5.2, y), anchor: "west", codigo(t, tam: 10.5pt))
    }
    let k = 0
    for (x, n) in xs.zip(notas) {
      let pasa = n >= 5
      _celda(x, 0, str(n), si: pasa)
      line((x, -0.4), (x, -0.88), .._va(if pasa { kit-dato } else { _apagado }))
      if pasa {
        line((x, -1.52), (x, -2.08), .._va(kit-dato))
        line((x, -2.72), (huecos.at(k), -3.6), .._va(kit-dato))
        _celda(huecos.at(k), -4, str(n + 1))
        k += 1
      }
    }
  }))
