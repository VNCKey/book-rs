// Figuras del capítulo 13: Manejo de errores (hechas con el kit)
#import "/src/config/tema.typ": *
#import "kit.typ": *
#import "@preview/cetz:0.3.4": canvas, draw

#let _apagado = luma(165)
#let _va(color) = (stroke: 1.8pt + color, mark: (end: "stealth", fill: color))
#let _no-va = (stroke: (paint: _apagado, thickness: 1pt, dash: "dashed"), mark: (end: "stealth", fill: _apagado, stroke: (dash: none)))

#let _rombo(x, y, ancho, alto, t) = {
  import draw: *
  line((x - ancho, y), (x, y + alto), (x + ancho, y), (x, y - alto), close: true, fill: white, stroke: 1.2pt + rust-dark)
  content((x, y), align(center, { set par(leading: 0.4em); text(11pt, fill: rust-dark, t) }))
}

// Las dos clases de errores
#let dos-errores = figure(kind: image,
  caption: [Dos clases de errores, y lo que usa Rust en cada una.],
  canvas({
    import draw: *
    content((0, 0), anchor: "east", icono(false, tam: 20pt))
    content((-0.35, 0.65), anchor: "base", text(11pt, fill: rust-dark)[un error])
    line((0.15, 0), (0.85, 0), .._va(rust-dark))
    _rombo(2.7, 0, 1.75, 0.95, [¿el programa \ puede seguir?])
    for (y, resp, color, t, idea) in ((0.8, [sí], kit-dato, "Result", [lo resuelves y sigues]), (-0.8, [no], kit-error, "panic!", [el programa se detiene])) {
      line((4.45, 0), (4.95, 0), (4.95, y), (5.9, y), .._va(color))
      content((5.35, y + 0.22), anchor: "base", text(10.5pt, fill: rust-dark, resp))
      content((6.05, y), anchor: "west", box(width: 2.2cm, inset: (y: 6pt), radius: 3pt, fill: color.lighten(90%), stroke: 1.5pt + color,
        align(center, text(weight: "bold", codigo(t, tam: 11.5pt)))))
      content((8.55, y), anchor: "west", text(11pt, fill: rust-dark, style: "italic", idea))
    }
  }))

// Result<u32, String>: una caja con el resultado o una con el error
#let cajas-result = figure(kind: image,
  caption: [Un `Result<u32, String>` es una de estas dos cajas.],
  canvas({
    import draw: *
    for (x, bien) in ((0, true), (6, false)) {
      let c = if bien { kit-dato } else { kit-error }
      rect((x - 2.2, -0.75), (x + 2.2, 0.75), radius: 0.12, fill: c.lighten(93%), stroke: (paint: c, thickness: 1.6pt, dash: if bien { none } else { "dashed" }))
      content((x, 1), anchor: "base", text(weight: "bold", codigo(if bien { "Ok" } else { "Err" }, tam: 12pt)))
      content((x, 0), box(inset: (x: 10pt, y: 6pt), radius: 3pt, fill: white, stroke: 1.1pt + c, codigo(if bien { "25" } else { "\"no es un número\"" }, tam: if bien { 12pt } else { 8.5pt })))
      content((x, -1.2), anchor: "base", text(11pt, fill: rust-dark, style: "italic", if bien { [un `u32`] } else { [un `String`] }))
    }
  }))

// parse: ¿el texto es un número? "hola" sale por Err
#let convertir = figure(kind: image,
  caption: [`"hola"` sale por `Err`. Con `"25"` saldría por `Ok` (discontinuo).],
  canvas({
    import draw: *
    let caja(x, y, t, color, si, ancho) = content((x, y), anchor: "west", box(width: ancho, inset: (y: 6pt), radius: 3pt,
      fill: if si { color.lighten(90%) } else { white }, stroke: if si { 1.6pt + color } else { (paint: _apagado, thickness: 1pt, dash: "dashed") },
      align(center, text(weight: if si { "bold" } else { "regular" }, codigo(t, tam: 11pt, color: if si { rust-dark } else { luma(130) })))))
    caja(-2, 0, "\"hola\"", kit-dato, true, 2cm)
    line((0, 0), (0.75, 0), .._va(rust-dark))
    _rombo(2.5, 0, 1.65, 0.9, [¿es un \ número?])
    for (y, resp, t, idea, si) in ((0.8, [sí], "Ok(25)", [Tienes 25 años], false), (-0.8, [no], "Err(…)", [Eso no es un número], true)) {
      line((4.15, 0), (4.65, 0), (4.65, y), (5.6, y), ..(if si { _va(kit-error) } else { _no-va }))
      content((5.05, y + 0.22), anchor: "base", text(10.5pt, fill: if si { rust-dark } else { luma(130) }, resp))
      caja(5.75, y, t, kit-error, si, 2.2cm)
      content((8.25, y), anchor: "west", text(11pt, fill: if si { rust-dark } else { luma(130) }, style: "italic", idea))
    }
  }))

// ?: con Ok se sigue hacia abajo; con Err se sale de la función
#let interrogacion = figure(kind: image,
  caption: [Con `Ok`, la función sigue. Con `Err`, sale y devuelve el error.],
  canvas({
    import draw: *
    rect((-3, -3.3), (3, 2.1), radius: 0.12, fill: luma(247), stroke: 1pt + kit-contexto)
    content((-2.8, 1.7), anchor: "west", codigo("con_propina", tam: 10.5pt))
    _rombo(0, 0, 2.1, 0.95, [#codigo("repartir(…)", tam: 9.5pt)#text(weight: "bold", codigo("?", tam: 13pt, color: kit-importante))])
    line((0, 1.7), (0, 1.05), .._va(rust-dark))
    // Ok: hacia abajo, dentro de la función
    line((0, -0.95), (0, -2.1), .._va(kit-dato))
    content((-0.2, -1.5), anchor: "east", text(weight: "bold", codigo("Ok(10)", tam: 11pt)))
    content((0, -2.6), box(inset: (x: 10pt, y: 6pt), radius: 3pt, fill: kit-dato.lighten(90%), stroke: 1.5pt + kit-dato, [#codigo("parte = 10", tam: 10.5pt)#h(6pt)#text(10.5pt, fill: rust-dark, style: "italic")[y sigue]]))
    // Err: fuera de la función
    line((2.1, 0), (5.2, 0), stroke: (paint: kit-error, thickness: 1.8pt, dash: "dashed"), mark: (end: "stealth", fill: kit-error, stroke: (dash: none)))
    content((4.1, 0.2), anchor: "base", text(weight: "bold", codigo("Err(…)", tam: 11pt)))
    content((5.35, 0), anchor: "west", box(inset: (x: 10pt, y: 6pt), radius: 3pt, fill: kit-error.lighten(92%), stroke: 1.5pt + kit-error, text(11pt, fill: rust-dark)[quien la llamó]))
  }))
