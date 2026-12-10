// Figuras del capítulo 8: Funciones (hechas con el kit)
#import "/src/config/tema.typ": *
#import "kit.typ": *
#import "capitulo_07.typ": bifurca
#import "@preview/cetz:0.3.4": canvas, draw

// Llamar a una función: main salta a saludar, la ejecuta y vuelve justo después.
#let llamada = {
  let caja(t, si: true) = box(fill: if si { kit-dato.lighten(85%) } else { kit-gris }, radius: 4pt, inset: (x: 7pt, y: 5pt),
    stroke: 1pt + if si { kit-dato } else { kit-contexto }, t)
  let dice(t) = caja(etiqueta(t, color: rust-dark, tam: 9.5pt))
  let camino(..p) = draw.line(..p, stroke: 2pt + kit-dato, mark: (end: ">", fill: kit-dato, size: 0.2))
  let marco(a, b) = draw.rect(a, b, radius: 0.12, stroke: (paint: luma(130), thickness: 0.9pt, dash: "dotted"))
  figure(kind: image,
    caption: [El programa va a `saludar`, la ejecuta entera y vuelve a la línea siguiente.],
    canvas(length: 1cm, {
      marco((-1.4, -0.5), (1.4, 3.9))
      draw.content((0, 3.6), text(weight: "bold", codigo("main")))
      marco((2.65, 0.85), (4.95, 2.95))
      draw.content((3.8, 2.65), text(weight: "bold", codigo("saludar")))
      draw.content((0, 2.9), dice[«Empieza»])
      draw.content((0, 1.6), caja(codigo("saludar()", tam: 9pt), si: false))
      draw.content((0, 0), dice[«Termina»])
      draw.content((3.8, 1.6), dice[«¡Hola!»])
      camino((0, 2.57), (0, 1.95))
      camino((1.12, 1.6), (2.95, 1.6))
      draw.content((2.02, 1.75), anchor: "south", etiqueta([va], color: rust-dark))
      camino((3.8, 1.25), (3.8, 0), (0.95, 0))
      draw.content((2.1, 0.12), anchor: "south", etiqueta([vuelve], color: rust-dark))
    }))
}

// Devolver un valor: el 4 va a la función, allí se hace la cuenta y el 16 vuelve a main.
// Mismo dibujo que `llamada`: dos cuadros de puntos y el recorrido en azul.
#let ida-y-vuelta = {
  // casilla con la cuenta escrita entera; el número que viaja, en negrita
  let casilla(antes, v, despues: "") = box(width: 3.3cm, height: 0.8cm, radius: 3pt, fill: kit-dato.lighten(85%), stroke: 1pt + kit-dato,
    align(center + horizon, [#codigo(antes, tam: 10pt)#text(weight: "bold", codigo(v, tam: 11pt))#codigo(despues, tam: 10pt)]))
  let nombre(t) = text(weight: "bold", codigo(t, tam: 10.5pt))
  let marco(a, b) = draw.rect(a, b, radius: 0.12, stroke: (paint: luma(130), thickness: 0.9pt, dash: "dotted"))
  let camino(..p) = draw.line(..p, stroke: 2pt + kit-dato, mark: (end: ">", fill: kit-dato, size: 0.2))
  let dice(t) = etiqueta(t, color: rust-dark, tam: 9.5pt)
  // el tipo del valor que viaja, en azul, como los datos
  let tipo-i32 = [#dice[es un ]#text(weight: "bold", codigo("i32", color: kit-dato.darken(30%)))]
  figure(kind: image,
    caption: [`x: i32` pide un `i32` al entrar, y `-> i32` promete otro al volver.],
    canvas(length: 1cm, {
      marco((-2, -0.75), (2, 3.15))
      draw.content((0, 2.8), nombre("main"))
      marco((5, -0.75), (9, 3.15))
      draw.content((7, 2.8), nombre("cuadrado"))
      draw.content((0, 1.9), casilla("cuadrado(", "4", despues: ")"))
      camino((1.7, 1.9), (5.3, 1.9))
      draw.content((3.5, 2.02), anchor: "south", dice[entra el *4*])
      draw.content((3.5, 1.78), anchor: "north", tipo-i32)
      draw.content((7, 1.9), casilla("x = ", "4"))
      camino((7, 1.45), (7, 0.45))
      draw.content((7.2, 0.97), anchor: "west", codigo("x * x"))
      draw.content((7, 0), casilla("4 * 4 = ", "16"))
      camino((5.3, 0), (1.7, 0))
      draw.content((3.5, 0.12), anchor: "south", dice[vuelve el *16*])
      draw.content((3.5, -0.12), anchor: "north", tipo-i32)
      draw.content((0, 0), casilla("resultado = ", "16"))
    }))
}

// return: con 12 sale en el if; la última línea ni se mira.
#let salir-antes = bifurca("12 > 10", codigo("return 10", tam: 9pt), codigo("nota", tam: 9pt), [sale de la función],
  [En `limitar(12)`, `return` sale antes de llegar a la última línea.])
