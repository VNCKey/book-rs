// Figuras del capítulo 10: Colecciones (hechas con el kit y las piezas del capítulo 9)
// Mismas convenciones: Stack gris, Heap azul claro, términos de sistemas en inglés,
// direcciones en hexadecimal, el dueño con marco dorado.
#import "/src/config/tema.typ": *
#import "kit.typ": *
#import "capitulo_09.typ": zona, valor, celda, flecha-c, nombre-y-tipo, string-en-pila, llave, fondo-pila, fondo-heap, pestana, dueno
#import "@preview/cetz:0.3.4": canvas, draw

// Elementos de un Vec en el heap, cada uno con su dirección debajo.
// `dirs`: direcciones; `vacios`: casillas reservadas sin usar; `nuevo`: índice a resaltar.
#let elementos(x, y, vals, dirs, paso: 0.85, vacios: 0, nuevo: none, apagado: false) = {
  for (i, v) in vals.enumerate() {
    let x0 = x + i * paso
    if apagado {
      draw.rect((x0, y), (x0 + 0.55, y + 0.44), stroke: (paint: luma(185), thickness: 0.6pt, dash: "dashed"), radius: 0.05)
      draw.content((x0 + 0.275, y + 0.22), text(9pt, font: kit-mono, fill: luma(170), v))
    } else {
      draw.rect((x0, y), (x0 + 0.55, y + 0.44), fill: if i == nuevo { oro.lighten(60%) } else { kit-dato.lighten(75%) }, stroke: 0.9pt + if i == nuevo { dueno } else { kit-dato }, radius: 0.05)
      draw.content((x0 + 0.275, y + 0.22), text(9.5pt, font: kit-mono, weight: "bold", fill: rust-dark, v))
    }
    let d = dirs.at(i)
    if i == 0 and not apagado {
      draw.rect((x0 + 0.275 - 0.4, y - 0.47), (x0 + 0.275 + 0.4, y - 0.13), fill: white, stroke: 0.8pt + dueno, radius: 0.04)
      draw.content((x0 + 0.275, y - 0.3), text(6.5pt, font: kit-mono, fill: dueno, d))
    } else {
      draw.content((x0 + 0.275, y - 0.3), text(6.5pt, font: kit-mono, fill: if apagado { luma(175) } else { kit-contexto }, d))
    }
  }
  for k in range(vacios) {
    let x0 = x + (vals.len() + k) * paso
    draw.rect((x0, y), (x0 + 0.55, y + 0.44), fill: white, stroke: (paint: luma(185), thickness: 0.6pt, dash: "dashed"), radius: 0.05)
  }
}

// Un Vec por dentro: la misma ficha que un String; los números van al heap, de 4 en 4 bytes.
#let vec-por-dentro = figure(kind: image,
  caption: [Cada `i32` ocupa 4 bytes: por eso las direcciones van de 4 en 4.],
  canvas(length: 1.35cm, {
    zona(0, 0, 4.1, 2.8, [Stack], fondo-pila)
    zona(5.1, 0, 8.6, 2.8, [Heap], fondo-heap)
    string-en-pila(1.6, 0.3, "notas", 3, tipo: "Vec<i32>")
    draw.circle((3.65, 1.66), radius: 0.06, fill: dueno, stroke: none)
    flecha-c((3.65, 1.66), (5.6, 1.66), dueno)
    elementos(5.65, 1.44, ("7", "9", "5"), ("0x5a10", "0x5a14", "0x5a18"), paso: 1.0)
    llave(5.65, 8.2, 0.75, [`len = 3`])
  }))

// Crecer: cuando no queda sitio, Rust busca uno más grande, copia los elementos y libera el viejo.
#let vec-crece = {
  let foto(despues) = canvas(length: 1.1cm, {
    zona(0, 0, 4.0, 4.0, [Stack], fondo-pila)
    zona(4.6, 0, 10.0, 4.0, [Heap], fondo-heap)
    if despues {
      string-en-pila(1.65, 0.6, "notas", 4, tipo: "Vec<i32>", ptr: "0x6b20", cap: 6)
    } else {
      string-en-pila(1.65, 0.6, "notas", 3, tipo: "Vec<i32>")
    }
    draw.circle((3.7, 1.96), radius: 0.06, fill: dueno, stroke: none)
    flecha-c((3.7, 1.96), (5.05, 1.96), dueno)
    if despues {
      // el sitio viejo, ya libre
      elementos(5.1, 2.8, ("7", "9", "5"), ("0x5a10", "0x5a14", "0x5a18"), apagado: true)
      draw.content((7.75, 3.02), anchor: "west", etiqueta([el sitio viejo se libera], tam: 7.5pt))
      elementos(5.1, 1.74, ("7", "9", "5", "8"), ("0x6b20", "0x6b24", "0x6b28", "0x6b2c"), vacios: 2, nuevo: 3)
      draw.content((7.3, 0.75), etiqueta([sitio nuevo: caben 6], color: dueno, tam: 8pt))
    } else {
      elementos(5.1, 1.74, ("7", "9", "5"), ("0x5a10", "0x5a14", "0x5a18"))
      draw.content((6.2, 0.75), etiqueta([lleno: `len` = `cap` = 3], tam: 8pt))
    }
  })
  figure(kind: image,
    caption: [El 8 no cabe. Rust reserva un sitio más grande, copia los números, añade el 8 y libera el viejo.],
    grid(columns: 1, row-gutter: 7pt, align: center,
      etiqueta([antes: `let mut notas = vec![7, 9, 5];`], peso: "bold", tam: 9.5pt),
      foto(false),
      v(4pt),
      etiqueta([después de `notas.push(8);`], peso: "bold", tam: 9.5pt),
      foto(true),
    ))
}

// Un slice: un préstamo de un trozo del vector. Guarda dónde empieza (ptr) y cuántos son (len), sin cap.
// El ptr del trozo y la dirección del 9 llevan el mismo marco azul: es el mismo número.
#let slice-vec = figure(kind: image,
  caption: [`trozo` no copia nada: apunta al 9 (`0x5a14`) y dice que son 2. Los números siguen siendo de `notas`.],
  canvas(length: 1.2cm, {
    zona(0, 0, 4.3, 4.55, [Stack], fondo-pila)
    zona(4.9, 0, 9.3, 4.55, [Heap], fondo-heap)
    // notas: el dueño
    string-en-pila(1.65, 1.85, "notas", 4, tipo: "Vec<i32>")
    draw.circle((3.7, 3.21), radius: 0.06, fill: dueno, stroke: none)
    flecha-c((3.7, 3.21), (5.28, 3.21), dueno)
    // los números, con su dirección encima
    let (x0, paso) = (5.3, 0.95)
    for (i, (v, d)) in (("7", "0x5a10"), ("9", "0x5a14"), ("5", "0x5a18"), ("8", "0x5a1c")).enumerate() {
      let x = x0 + i * paso
      valor(x, 2.99, v)
      let marco = if i == 0 { dueno } else if i == 1 { kit-dato } else { none }
      if marco != none {
        draw.rect((x + 0.275 - 0.4, 3.5), (x + 0.275 + 0.4, 3.84), fill: white, stroke: 0.8pt + marco, radius: 0.04)
      }
      draw.content((x + 0.275, 3.67), text(6.5pt, font: kit-mono, fill: if marco == none { kit-contexto } else { marco }, d))
    }
    // el trozo prestado: marco discontinuo alrededor del 9 y el 5
    draw.rect((x0 + paso - 0.08, 2.91), (x0 + 2 * paso + 0.63, 3.51), stroke: (paint: kit-dato, thickness: 0.9pt, dash: "dashed"), radius: 0.08)
    draw.content((x0 + paso + 0.45, 2.67), anchor: "west", text(7.5pt, font: kit-mono, fill: kit-dato, "&notas[1..3]"))
    // trozo: un préstamo (cuadro discontinuo) con ptr y len
    draw.rect((1.57, 0.45), (3.8, 1.6), fill: white, stroke: (paint: kit-dato, thickness: 0.9pt, dash: "dashed"), radius: 0.08)
    nombre-y-tipo(1.45, 1.03, "trozo", "&[i32]", color: kit-dato)
    draw.content((1.7, 1.28), anchor: "west", text(8.5pt, font: kit-mono, fill: kit-contexto, "ptr"))
    celda(2.45, 1.08, 1.25, 0.4, "0x5a14", borde: kit-dato, tinta: kit-dato)
    draw.content((1.7, 0.78), anchor: "west", text(8.5pt, font: kit-mono, fill: kit-contexto, "len"))
    celda(2.45, 0.58, 1.25, 0.4, "2", fondo: kit-gris, borde: kit-gris)
    draw.circle((3.7, 1.28), radius: 0.06, fill: kit-dato, stroke: none)
    draw.line((3.7, 1.28), (x0 + paso + 0.275, 1.28), stroke: 1.1pt + kit-dato)
    flecha-c((x0 + paso + 0.275, 1.28), (x0 + paso + 0.275, 2.97), kit-dato)
  }))

// UTF-8: dentro de un texto, cada símbolo ocupa lo justo: de 1 a 4 bytes
#let utf8 = {
  let fila-simbolo(s, bytes) = (
    align(center + horizon, box(width: 0.8cm, height: 0.8cm, radius: 3pt, stroke: 0.8pt + dueno,
      align(center + horizon, text(13pt, s)))),
    align(center + horizon, flecha(largo: 0.5cm)),
    align(left + horizon, stack(dir: ltr, spacing: 3pt, ..bytes.map(b => casillero(str(b), tono: kit-dato, ancho: 0.85cm)))),
    align(left + horizon, etiqueta([#bytes.len() #if bytes.len() == 1 [byte] else [bytes]], tam: 8.5pt)),
  )
  figure(kind: image,
    caption: [El texto `"Añ字🦀"` en memoria: cuatro símbolos, diez bytes.],
    grid(columns: 4, column-gutter: 8pt, row-gutter: 6pt,
      ..fila-simbolo("A", (65,)),
      ..fila-simbolo("ñ", (195, 177)),
      ..fila-simbolo("字", (229, 173, 151)),
      ..fila-simbolo("🦀", (240, 159, 166, 128)),
    ))
}

// HashMap: pares clave → valor
#let mapa-edades = {
  let par(clave, v) = (
    align(right + horizon, box(fill: dueno.lighten(88%), stroke: 0.7pt + dueno, radius: 3pt,
      inset: (x: 6pt, y: 4pt), codigo(clave, tam: 9pt, color: dueno.darken(10%)))),
    align(center + horizon, flecha(largo: 0.5cm)),
    align(left + horizon, casillero(v, tono: kit-dato, ancho: 0.75cm)),
  )
  figure(kind: image,
    caption: [Buscas por la clave (`"Ana"`) y obtienes su valor (`30`).],
    stack(spacing: 8pt,
      align(center, grid(columns: 3, column-gutter: 6pt, align: center,
        etiqueta([clave], tam: 8pt), [], etiqueta([valor], tam: 8pt))),
      align(center, grid(columns: 3, column-gutter: 6pt, row-gutter: 6pt,
        ..par("\"Ana\"", "30"), ..par("\"Luis\"", "25"), ..par("\"Eva\"", "41"))),
    ))
}

// Las colecciones de un vistazo: el array no crece; Vec, String y HashMap sí
#let colecciones-vistazo = {
  let hueco = box(width: 0.55cm, height: 0.55cm, radius: 3pt,
    stroke: (paint: dueno, thickness: 0.8pt, dash: "dashed"),
    align(center + horizon, text(10pt, weight: "bold", fill: dueno, "+")))
  let celdas(vals, tono, crece) = stack(dir: ltr, spacing: 2pt,
    ..vals.map(v => casillero(v, tono: tono, ancho: 0.55cm)), ..if crece { (hueco,) })
  let par(clave, v) = stack(dir: ltr, spacing: 4pt,
    box(fill: dueno.lighten(88%), stroke: 0.6pt + dueno, radius: 3pt, inset: (x: 4pt, y: 3pt),
      codigo(clave, tam: 8pt, color: dueno.darken(10%))),
    box(height: 0.55cm, align(horizon, flecha(largo: 0.45cm))),
    casillero(v, tono: kit-dato, ancho: 0.55cm))
  let panel(nombre, dibujo, nota, color: kit-dato) = box(width: 3.7cm, height: 3.4cm, radius: 5pt,
    fill: color.lighten(93%), stroke: 0.6pt + color.lighten(55%), inset: 8pt,
    align(center, stack(spacing: 9pt,
      codigo(nombre, tam: 9.5pt, color: color.darken(20%)),
      box(height: 1.25cm, align(horizon, dibujo)),
      etiqueta(nota, tam: 8pt))))
  figure(kind: image,
    caption: [El array no crece. Las colecciones sí (el `+` dorado).],
    grid(columns: 4, column-gutter: 6pt,
      panel("[i32; 3]", celdas(("7", "9", "5"), none, false), [tamaño fijo:\ siempre 3 valores], color: luma(150)),
      panel("Vec<i32>", celdas(("7", "9", "5"), kit-dato, true), [lista en orden:\ las notas de un examen]),
      panel("String", celdas(("H", "o", "l", "a"), kit-dato, true), [texto: un nombre,\ una frase]),
      panel("HashMap", stack(spacing: 4pt, par("\"Ana\"", "30"), par("\"Luis\"", "25")), [clave → valor: la\ edad de cada persona]),
    ))
}

// push añade al final y pop quita el último. En dorado, el que entra; discontinuo, el que sale.
#let push-y-pop = {
  let celda(v, estado: "si") = box(width: 0.75cm, height: 0.65cm, radius: 3pt,
    fill: if estado == "entra" { oro.lighten(70%) } else if estado == "si" { kit-dato.lighten(85%) } else { white },
    stroke: if estado == "entra" { 1.6pt + oro-oscuro } else if estado == "si" { 1pt + kit-dato } else { (paint: luma(165), thickness: 0.9pt, dash: "dashed") },
    align(center + horizon, text(10.5pt, font: kit-mono, weight: "bold", fill: if estado == "sale" { luma(140) } else { rust-dark }, v)))
  let foto(..extra) = stack(dir: ltr, spacing: 3pt, celda("7"), celda("9"), celda("5"), ..extra)
  let pasa(t) = stack(spacing: 5pt, align(center, codigo(t, tam: 9.5pt)), flecha(largo: 1.8cm, color: kit-dato))
  figure(kind: image,
    caption: [`push` mete el 8 al final y `pop` lo saca.],
    grid(columns: 5, column-gutter: 8pt, align: horizon,
      foto(), pasa("push(8)"), foto(celda("8", estado: "entra")), pasa("pop()"), foto(celda("8", estado: "sale"))))
}

// Contar palabras: una columna por vuelta, con la palabra que toca y cómo queda el mapa.
// En dorado, lo que cambia en esa vuelta.
#let contar-palabras = {
  let mapas = ((("el", 1),), (("el", 1), ("gato", 1)), (("el", 1), ("gato", 1), ("y", 1)),
    (("el", 2), ("gato", 1), ("y", 1)), (("el", 2), ("gato", 1), ("y", 1), ("perro", 1)))
  let palabras = ("el", "gato", "y", "el", "perro")
  let par(clave, v, cambia) = box(width: 2.35cm, height: 0.6cm, radius: 3pt, inset: (x: 6pt),
    fill: if cambia { oro.lighten(70%) } else { kit-dato.lighten(85%) },
    stroke: if cambia { 1.6pt + oro-oscuro } else { 1pt + kit-dato },
    align(horizon, [#codigo(clave, tam: 9.5pt) #h(1fr) #text(weight: "bold", codigo(str(v), tam: 10.5pt))]))
  figure(kind: image,
    caption: [Así crece el mapa. La segunda vez que llega «el», ya estaba: su número pasa de 1 a 2.],
    grid(columns: 5, column-gutter: 6pt,
      ..palabras.enumerate().map(((k, p)) => box(width: 2.85cm, height: 4.55cm, radius: 4pt, inset: 6pt,
        stroke: (paint: luma(130), thickness: 0.9pt, dash: "dotted"),
        align(center + top, stack(spacing: 5pt,
          etiqueta([vuelta #(k + 1)], color: rust-dark),
          box(height: 0.55cm, align(horizon, text(weight: "bold", codigo("\"" + p + "\"", tam: 10pt)))),
          ..mapas.at(k).map(((c, v)) => par(c, v, c == p))))))))
}

// match con un Option: cada caja va por su camino.
// El camino que sigue el código (get(10)) va marcado; el otro (get(1)), en claro.
#let match-option = figure(kind: image,
  caption: [El código pide la posición 10, que no existe: sale por `None`. Con `get(1)` saldría por `Some` (discontinuo).],
  canvas(length: 1cm, {
    // colores según el camino: marcado (activo) o en claro
    let flecha-col(activo) = if activo { rust-dark } else { luma(140) }
    let grosor(activo) = if activo { 1.3pt } else { 0.8pt }
    let tenue(c, activo) = if activo { c } else { c.lighten(30%) }
    // el camino que no se recorre va con flechas discontinuas: se distingue también en blanco y negro
    let bajar(x, y0, y1, activo) = draw.line((x, y0), (x, y1),
      stroke: (paint: flecha-col(activo), thickness: grosor(activo), dash: if activo { none } else { "dashed" }),
      mark: (end: ">", fill: flecha-col(activo), size: 0.15))
    let chip(x, y, t, c) = draw.content((x, y), box(fill: c.lighten(88%), stroke: 0.7pt + c, radius: 3pt,
      inset: (x: 6pt, y: 4pt), codigo(t, tam: 8.5pt, color: c.darken(15%))))
    // lo que imprime: claro, con el >_ de las salidas del libro
    let salida-txt(x, y, t, activo) = draw.content((x, y), box(fill: luma(248),
      stroke: if activo { 1pt + rust-dark } else { (paint: luma(150), thickness: 0.6pt, dash: "dashed") }, radius: 3pt, inset: (x: 7pt, y: 5pt),
      [#text(8pt, font: kit-mono, weight: "bold", fill: tenue(dueno, activo), ">_") #h(3pt) #codigo(t, tam: 8pt, color: tenue(rust-dark, activo))]))
    for (x, i, lleno) in ((2.2, "1", true), (7.8, "10", false)) {
      let activo = not lleno
      draw.content((x, 5.0), codigo("notas.get(" + i + ")", tam: 9pt, color: tenue(rust-dark, activo)))
      bajar(x, 4.7, 4.15, activo)
      // la caja
      if lleno {
        draw.rect((x - 0.9, 2.95), (x + 0.9, 4.05), fill: kit-bien.lighten(95%), stroke: 0.9pt + tenue(kit-bien, activo), radius: 0.12)
        draw.content((x, 3.78), codigo("Some", tam: 8.5pt, color: tenue(kit-bien, activo)))
        draw.rect((x - 0.28, 3.12), (x + 0.27, 3.56), fill: kit-dato.lighten(80%), stroke: none, radius: 0.05)
        draw.content((x, 3.34), text(9.5pt, font: kit-mono, weight: "bold", fill: rust-dark, "9"))
        draw.rect((x - 0.35, 3.05), (x + 0.34, 3.63), stroke: 1pt + tenue(dueno, activo), radius: 0.06)
      } else {
        draw.rect((x - 0.9, 2.95), (x + 0.9, 4.05), stroke: (paint: luma(120), thickness: 1pt, dash: "dashed"), radius: 0.12)
        draw.content((x, 3.78), codigo("None", tam: 8.5pt, color: luma(90)))
        draw.content((x, 3.3), etiqueta([vacía], tam: 8pt))
      }
      bajar(x, 2.85, 2.25, activo)
      // la rama del match
      chip(x, 1.95, if lleno { "Some(nota) =>" } else { "None =>" }, tenue(kit-dato, activo))
      bajar(x, 1.62, 1.05, activo)
      salida-txt(x, 0.7, if lleno { "La nota es 9" } else { "No hay nota en esa posición" }, activo)
    }
    // el vector
    for (k, v) in ("7", "9", "5").enumerate() {
      let x0 = 4.1 + k * 0.8
      valor(x0, 6.5, v)
      draw.content((x0 + 0.275, 7.2), etiqueta(str(k), tam: 7pt))
    }
    draw.rect((4.83, 6.43), (5.52, 7.01), stroke: 1pt + tenue(dueno, false), radius: 0.06)
    // la posición 10 no existe: una casilla fantasma, tachada
    draw.content((6.55, 6.72), text(10pt, fill: kit-contexto, "…"))
    draw.rect((6.9, 6.5), (7.45, 6.94), stroke: (paint: kit-error, thickness: 0.9pt, dash: "dashed"), radius: 0.05)
    draw.line((7.0, 6.58), (7.35, 6.86), stroke: 1.1pt + kit-error)
    draw.line((7.0, 6.86), (7.35, 6.58), stroke: 1.1pt + kit-error)
    draw.content((7.175, 7.2), etiqueta([10], color: kit-error, tam: 7pt))
    draw.content((7.7, 6.72), anchor: "west", codigo("notas", tam: 9pt))
    // camino en claro: el 9 bajaría hasta la caja Some, y la posición 1 es el 1 de get(1)
    draw.line((5.175, 6.38), (5.175, 3.34), (2.6, 3.34), stroke: (paint: tenue(dueno, false), thickness: 0.8pt, dash: "dashed"),
      mark: (end: ">", fill: tenue(dueno, false), size: 0.13))
    draw.line((5.175, 7.35), (5.175, 7.6), (3.06, 7.6), (3.06, 5.28), stroke: (paint: luma(140), thickness: 0.8pt, dash: "dashed"),
      mark: (end: ">", fill: luma(140), size: 0.12))
    // camino marcado: get(10) busca la posición 10 y no la encuentra
    draw.line((8.7, 5.28), (8.7, 5.95), (7.175, 5.95), (7.175, 6.43), stroke: 1.3pt + kit-error,
      mark: (end: ">", fill: kit-error, size: 0.15))
  }))
