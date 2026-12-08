// Figuras del capítulo 7: Control de flujo (hechas con el kit)
#import "/src/config/tema.typ": *
#import "kit.typ": *
#import "@preview/cetz:0.3.4": canvas, draw

// if / else: una pregunta, dos caminos, y el programa sigue.
#let bifurcacion = {
  let ficha(cuerpo, borde, fondo: white) = box(fill: fondo, radius: 4pt, inset: (x: 8pt, y: 5pt), stroke: 0.9pt + borde, cuerpo)
  let flecha-a(a, b, c) = draw.line(a, b, stroke: 1.1pt + c, mark: (end: ">", fill: c, size: 0.16))
  figure(kind: image,
    caption: [`if` hace una pregunta. Si la respuesta es `true`, va por un camino; si es `false`, por el otro (`else`). Después, el programa sigue.],
    canvas(length: 1cm, {
      draw.content((0, 2.4), ficha([#codigo("if") #codigo("edad >= 18", color: kit-importante)], kit-importante))
      flecha-a((-0.35, 2.05), (-2.0, 1.15), kit-bien)
      flecha-a((0.35, 2.05), (2.0, 1.15), kit-error)
      draw.content((-1.55, 1.75), anchor: "east", codigo("true", tam: 8.5pt, color: kit-bien))
      draw.content((1.55, 1.75), anchor: "west", codigo("false", tam: 8.5pt, color: kit-error))
      draw.content((-2.2, 0.85), ficha(etiqueta([«Puedes votar»], color: rust-dark, tam: 9.5pt), kit-bien, fondo: kit-bien.lighten(88%)))
      draw.content((2.2, 0.85), ficha(etiqueta([«Todavía no»], color: rust-dark, tam: 9.5pt), kit-error, fondo: kit-error.lighten(90%)))
      flecha-a((-2.0, 0.5), (-0.4, -0.25), kit-contexto)
      flecha-a((2.0, 0.5), (0.4, -0.25), kit-contexto)
      draw.content((0, -0.5), etiqueta([sigue el programa], tam: 9pt))
    }))
}

// match con rangos: la línea de edades partida en tramos, con la edad 20 marcada.
// Los tramos no van a escala (13..=17 sería muy estrecho): cada uno tiene su ancho.
#let tramos-edad = {
  let tramos = (("0..=12", [Niño], kit-dato.lighten(50%), 2.3),
                ("13..=17", [Adolescente], kit-dato.lighten(25%), 2.3),
                ("18..=64", [Adulto], kit-dato, 3.4),
                ("_", [Mayor], kit-contexto.lighten(35%), 2.0))
  figure(kind: image,
    caption: [Cada brazo del `match` cubre un tramo de edades. El 20 cae en `18..=64`, así que se imprime «Adulto».],
    canvas(length: 1cm, {
      let x = 0
      for (rango, nombre, color, ancho) in tramos {
        draw.rect((x, 0), (x + ancho - 0.06, 0.5), fill: color, stroke: none, radius: 0.06)
        draw.content((x + ancho / 2, 0.25), text(9.5pt, weight: "bold", fill: if color == kit-dato { white } else { rust-dark }, nombre))
        draw.content((x + ancho / 2, -0.28), codigo(rango, tam: 8.5pt, color: kit-contexto))
        x += ancho
      }
      // edad 20: poco después del inicio del tramo 18..=64
      let xm = 2.3 + 2.3 + 3.4 * (20 - 18) / (65 - 18) + 0.15
      draw.content((xm, 1.15), codigo("edad = 20", tam: 8.5pt, color: kit-importante))
      draw.line((xm, 0.95), (xm, 0.55), stroke: 1.2pt + kit-importante, mark: (end: ">", fill: kit-importante, size: 0.15))
    }))
}

// Los tres bucles en una franja: cuándo para cada uno.
#let tres-bucles = {
  let pieza(nombre, codigo-ej, idea) = align(center, stack(spacing: 5pt,
    codigo(nombre, tam: 12pt, color: kit-importante),
    box(fill: white, radius: 3pt, inset: (x: 6pt, y: 3pt), stroke: 0.5pt + luma(210), codigo(codigo-ej, tam: 8.5pt)),
    box(width: 4.2cm, align(center, etiqueta(idea, tam: 9pt)))))
  figure(kind: image,
    caption: [Los tres bucles de Rust. Lo que cambia es *cuándo paran*.],
    block(fill: fondo-codigo, radius: 6pt, inset: (x: 10pt, y: 9pt), stroke: 0.5pt + luma(225),
      grid(columns: 5, column-gutter: 8pt, align: horizon,
        pieza("loop", "loop { … break; }", [Repite sin fin, hasta que tú digas `break`.]),
        line(angle: 90deg, length: 1.4cm, stroke: 0.6pt + luma(200)),
        pieza("while", "while cuenta > 0 { … }", [Repite *mientras* la condición sea `true`.]),
        line(angle: 90deg, length: 1.4cm, stroke: 0.6pt + luma(200)),
        pieza("for", "for nota in notas { … }", [Da una vuelta por cada valor de una lista o rango.]),
      )))
}

// Rangos: 0..5 no incluye el 5; 1..=5 sí.
#let rangos = {
  let celda(v, dentro) = if dentro { casillero(str(v), tono: kit-dato, ancho: 0.62cm, alto: 0.55cm) }
    else { box(width: 0.62cm, height: 0.55cm, radius: 3pt, stroke: (paint: luma(170), thickness: 0.8pt, dash: "dashed"),
      align(center + horizon, text(10pt, font: kit-mono, fill: luma(160), str(v)))) }
  let fila-rango(r, desde, hasta, incluye, nota) = (
    codigo(r, tam: 10.5pt, color: kit-importante),
    stack(dir: ltr, spacing: 3pt, ..range(desde, hasta + 1).map(v => celda(v, incluye or v < hasta))),
    etiqueta(nota, tam: 9pt),
  )
  figure(kind: image,
    caption: [Con `..` el último número se queda fuera; con `..=` entra.],
    grid(columns: 3, column-gutter: 12pt, row-gutter: 7pt, align: (right + horizon, left + horizon, left + horizon),
      ..fila-rango("0..5", 0, 5, false, [del 0 al 4: el 5 no entra]),
      ..fila-rango("1..=5", 1, 5, true, [del 1 al 5: el 5 sí entra]),
    ))
}

// break y continue sobre las vueltas 1 a 6.
#let saltar-y-parar = {
  let vuelta(v, estado) = {
    if estado == "hecha" { casillero(str(v), tono: kit-dato, ancho: 0.62cm, alto: 0.55cm) }
    else if estado == "salta" { box(width: 0.62cm, height: 0.55cm, radius: 3pt, fill: kit-gris,
      align(center + horizon, text(10pt, font: kit-mono, fill: luma(150), strike(str(v))))) }
    else if estado == "para" { casillero(str(v), tono: kit-error, ancho: 0.62cm, alto: 0.55cm) }
    else { box(width: 0.62cm, height: 0.55cm, radius: 3pt, stroke: (paint: luma(190), thickness: 0.8pt, dash: "dashed"),
      align(center + horizon, text(10pt, font: kit-mono, fill: luma(175), str(v)))) }
  }
  let fila-v(nombre, estados, nota) = (
    codigo(nombre, tam: 10.5pt, color: kit-importante),
    stack(dir: ltr, spacing: 3pt, ..estados.enumerate().map(((i, e)) => vuelta(i + 1, e))),
    etiqueta(nota, tam: 9pt),
  )
  figure(kind: image,
    caption: [`continue` se salta *una* vuelta y sigue con la siguiente; `break` sale del bucle y ya no hay más vueltas.],
    grid(columns: 3, column-gutter: 12pt, row-gutter: 7pt, align: (right + horizon, left + horizon, left + horizon),
      ..fila-v("continue", ("hecha", "salta", "hecha", "salta", "hecha", "salta"), [salta los pares: imprime 1 3 5]),
      ..fila-v("break", ("hecha", "hecha", "hecha", "para", "nada", "nada"), [para en el 4: imprime 1 2 3]),
    ))
}
