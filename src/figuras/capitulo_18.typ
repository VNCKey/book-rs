// Figuras del capítulo 18: Lifetimes (hechas con el kit)
#import "/src/config/tema.typ": *
#import "kit.typ": *
#import "@preview/cetz:0.3.4": canvas, draw

#let _alto = 0.62
#let _y(i) = -i * _alto

// Código a la izquierda y, a la derecha, una barra por variable: cuánto vive.
// barras: (nombre, primera línea, última línea, dueño?). error: (línea, texto). marco: (nombre, desde, hasta) en naranja
#let _vidas(lineas, barras, error: none, marco: none, ancho: 7.6) = canvas({
  import draw: *
  for (i, l) in lineas.enumerate() {
    content((0, _y(i)), anchor: "west", codigo(l, tam: 10pt))
  }
  for (k, (nombre, desde, hasta, duenio)) in barras.enumerate() {
    let x = ancho + k * 1.5
    let c = if duenio { kit-dato } else { kit-importante }
    content((x, _y(desde) + 0.5), anchor: "base", codigo(nombre, tam: 9.5pt))
    line((x, _y(desde) + 0.2), (x, _y(hasta) - 0.2), stroke: (paint: c, thickness: 2.4pt, dash: if duenio { none } else { "dashed" }, cap: "round"))
  }
  if marco != none {
    let (nombre, desde, hasta) = marco
    let x = ancho - 0.75
    line((x + 0.15, _y(desde) + 0.2), (x, _y(desde) + 0.2), (x, _y(hasta) - 0.2), (x + 0.15, _y(hasta) - 0.2), stroke: 1.4pt + kit-bien)
    content((x + 0.08, _y(desde) + 0.5), anchor: "base", text(weight: "bold", codigo(nombre, tam: 10pt, color: kit-bien)))
  }
  if error != none {
    let (linea, texto) = error
    let x = ancho + (barras.len() - 1) * 1.5
    content((x, _y(linea)), icono(false, tam: 13pt))
    content((x, _y(linea) - 0.35), anchor: "north", text(9.5pt, fill: kit-error, style: "italic", texto))
  }
})

// Un préstamo que dura más que su dueño
#let colgante = figure(kind: image,
  caption: [Cada barra es la vida de una variable: continua la del dueño, discontinua la del préstamo. `r` sigue viva cuando `x` ya se borró.],
  _vidas(
    ("let r;", "{", "    let x = 10;", "    r = &x;", "}   // aquí se borra x", "println!(\"{}\", r);"),
    (("x", 2, 4, true), ("r", 3, 5, false)),
    error: (5, [`x` ya no existe]),
  ))

// mas_largo: 'a es la vida más corta de las dos
#let vida-a = figure(kind: image,
  caption: [`'a` (en verde) es lo que viven *los dos* textos a la vez: la vida de `corto`. `resultado` no puede usarse fuera de ella.],
  _vidas(
    ("let largo = String::from(\"ferrocarril\");", "let resultado;", "{", "    let corto = String::from(\"sol\");", "    resultado = mas_largo(&largo, &corto);", "}   // aquí se borra corto", "println!(\"{}\", resultado);"),
    (("largo", 0, 6, true), ("corto", 3, 5, true), ("resultado", 4, 6, false)),
    error: (6, [fuera de `'a`]),
    marco: ("'a", 3, 5),
    ancho: 10.8,
  ))
