// Figuras del capítulo 24: Rust idiomático (hechas con el kit)
#import "/src/config/tema.typ": *
#import "kit.typ": *
#import "@preview/cetz:0.3.4": canvas, draw

#let _flecha(..p, color: luma(120)) = draw.line(..p, stroke: 1.1pt + color, mark: (end: ">", fill: color, scale: 0.8))

// &str acepta un String prestado, un texto fijo y un trozo
#let acepta-mas = figure(kind: image,
  caption: [`&str` acepta cualquier texto prestado: el de un `String`, uno escrito en el código o solo un trozo.],
  canvas(length: 1cm, {
    import draw: *
    for (i, (c, n)) in (("&nombre", [un `String` prestado]), ("\"Luis\"", [un texto del código]), ("&nombre[0..2]", [un trozo])).enumerate() {
      let y = 2.0 - i * 1.0
      rect((0, y - 0.36), (3.1, y + 0.36), radius: 0.1, fill: kit-dato.lighten(88%), stroke: 1pt + kit-dato)
      content((1.55, y), codigo(c, tam: 9.5pt))
      content((-0.2, y), anchor: "east", etiqueta(n))
      line((3.1, y), (4.2, y), (4.2, 1.0), stroke: 1.1pt + luma(120))
    }
    _flecha((4.2, 1.0), (5.2, 1.0))
    rect((5.3, 0.5), (10.1, 1.5), radius: 0.12, fill: white, stroke: 1.4pt + kit-importante)
    content((7.7, 1.0), codigo("saludar(nombre: &str)", tam: 9.5pt))
  }))

// Typestate: cada estado es un tipo; los métodos son las flechas
#let estados-puerta = figure(kind: image,
  caption: [Cada estado es un tipo, y los métodos llevan de uno a otro. `cruzar` solo sale de la puerta abierta.],
  canvas(length: 1cm, {
    import draw: *
    let marco(x) = rect((x, 0), (x + 1.1, 1.9), fill: kit-gris, stroke: 1.2pt + rust-mid)
    // cerrada
    marco(0)
    rect((0.12, 0), (0.98, 1.78), fill: rust-orange.lighten(55%), stroke: 1pt + kit-importante)
    circle((0.82, 0.9), radius: 0.06, fill: rust-dark, stroke: none)
    content((0.55, -0.35), codigo("PuertaCerrada", tam: 9pt))
    // abierta: la hoja girada
    marco(5.2)
    rect((5.32, 0), (6.18, 1.78), fill: white, stroke: none)
    line((5.32, 0), (5.32, 1.78), (4.85, 1.5), (4.85, -0.2), close: true, fill: rust-orange.lighten(55%), stroke: 1pt + kit-importante)
    content((5.75, -0.5), codigo("PuertaAbierta", tam: 9pt))
    // métodos
    _flecha((1.4, 1.3), (4.5, 1.3))
    content((2.95, 1.55), codigo("abrir", tam: 9pt))
    _flecha((4.5, 0.6), (1.4, 0.6))
    content((2.95, 0.35), codigo("cerrar", tam: 9pt))
    _flecha((6.5, 0.95), (8.0, 0.95), color: kit-bien)
    content((7.2, 1.2), codigo("cruzar", tam: 9pt, color: kit-bien))
  }))

// Tabla de patrones: nombre, para qué, cómo se hace en Rust y la página donde se explica
#let tabla-patrones(..filas) = table(
  columns: (auto, 1fr, auto, auto),
  [Patrón], [Para qué], [En Rust], [Página],
  ..filas.pos().map(((nombre, para, como, destino)) => (
    nombre, para, como, link(destino, context counter(page).at(destino).first()),
  )).flatten(),
)
