// Figuras del capítulo 16: Traits (hechas con el kit)
#import "/src/config/tema.typ": *
#import "kit.typ": *
#import "@preview/cetz:0.3.4": canvas, draw

// El trait pide area; cada tipo la responde con su propia cuenta
#let contrato = figure(kind: image,
  caption: [Los dos cumplen `Area`: la misma pregunta, y cada uno la responde con su propia cuenta.],
  canvas({
    import draw: *
    let trazo = (paint: kit-dato, thickness: 1.4pt)
    // el trait, arriba
    rect((-2.6, 1.9), (2.6, 3.3), radius: 0.12, fill: kit-importante.lighten(92%), stroke: 1.4pt + kit-importante)
    content((0, 2.9), text(weight: "bold", codigo("trait Area", tam: 11pt)))
    content((0, 2.3), codigo("fn area(&self) -> f64;", tam: 10pt))
    for (x, nombre, cuenta) in ((-3.4, "Circulo", "3.14 * radio * radio"), (3.4, "Rectangulo", "ancho * alto")) {
      rect((x - 2.3, -2.4), (x + 2.3, 0.9), radius: 0.12, fill: kit-dato.lighten(94%), stroke: 1.2pt + kit-dato)
      content((x, 0.5), text(weight: "bold", codigo(nombre, tam: 11pt)))
      line((x * 0.35, 1.9), (x * 0.75, 0.95), stroke: 1.4pt + kit-importante, mark: (start: "stealth", fill: kit-importante))
      if nombre == "Circulo" {
        circle((x, -0.55), radius: 0.7, fill: kit-dato.lighten(80%), stroke: trazo)
        line((x, -0.55), (x + 0.7, -0.55), stroke: 1pt + rust-dark)
        content((x + 0.8, -0.55), anchor: "west", text(8.5pt, fill: rust-dark, font: kit-mono)[radio])
      } else {
        rect((x - 1.1, -1.2), (x + 1.1, 0.1), fill: kit-dato.lighten(80%), stroke: trazo)
        content((x, -1.5), text(8.5pt, fill: rust-dark, font: kit-mono)[ancho])
        content((x + 1.2, -0.55), anchor: "west", text(8.5pt, fill: rust-dark, font: kit-mono)[alto])
      }
      content((x, -2.0), codigo(cuenta, tam: 9.5pt, color: kit-importante))
    }
  }))

// La función solo deja entrar tipos que cumplen Area; se comprueba al compilar
#let puerta = figure(kind: image,
  caption: [`informe` acepta cualquier tipo que cumpla `Area`. `Triangulo` no lo cumple, y el programa no compila.],
  canvas({
    import draw: *
    rect((4.2, -2.1), (8.4, 1.1), radius: 0.12, fill: luma(247), stroke: 1.2pt + kit-contexto)
    content((6.3, -0.5), align(center, codigo("fn informe(\nfigura: &impl Area)", tam: 10pt)))
    for (y, nombre, si) in ((0.6, "Circulo", true), (-0.5, "Rectangulo", true), (-1.6, "Triangulo", false)) {
      let c = if si { kit-dato } else { kit-error }
      content((0, y), anchor: "east", box(inset: (x: 7pt, y: 5pt), radius: 3pt, fill: c.lighten(92%),
        stroke: (paint: c, thickness: 1.2pt, dash: if si { none } else { "dashed" }), codigo(nombre, tam: 10pt)))
      line((0.15, y), (4.1, y), stroke: (paint: c, thickness: 1.4pt, dash: if si { none } else { "dashed" }),
        mark: (end: "stealth", fill: c, stroke: (dash: none)))
      content((2.15, y + 0.22), icono(si, tam: 10pt))
    }
  }))
