// Figuras del capítulo 10: Colecciones (hechas con el kit y las piezas del capítulo 9)
// Mismas convenciones: Stack gris, Heap azul claro, términos de sistemas en inglés,
// direcciones en hexadecimal, el dueño con marco naranja.
#import "/src/config/tema.typ": *
#import "kit.typ": *
#import "capitulo_09.typ": zona, valor, celda, flecha-c, nombre-y-tipo, string-en-pila, llave, fondo-pila, fondo-heap, pestana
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
      draw.rect((x0, y), (x0 + 0.55, y + 0.44), fill: if i == nuevo { kit-importante } else { kit-dato }, stroke: none, radius: 0.05)
      draw.content((x0 + 0.275, y + 0.22), text(9.5pt, font: kit-mono, weight: "bold", fill: white, v))
    }
    let d = dirs.at(i)
    if i == 0 and not apagado {
      draw.rect((x0 + 0.275 - 0.4, y - 0.47), (x0 + 0.275 + 0.4, y - 0.13), fill: white, stroke: 0.8pt + kit-importante, radius: 0.04)
      draw.content((x0 + 0.275, y - 0.3), text(6.5pt, font: kit-mono, fill: kit-importante, d))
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
  caption: [`notas` guarda en el stack la misma ficha que un `String`: `ptr`, `len` y `cap`. Los números van al heap, uno detrás de otro. Cada `i32` ocupa 4 bytes, por eso las direcciones saltan de 4 en 4.],
  canvas(length: 1.35cm, {
    zona(0, 0, 4.1, 2.8, [Stack], fondo-pila)
    zona(5.1, 0, 8.6, 2.8, [Heap], fondo-heap)
    string-en-pila(1.6, 0.3, "notas", 3, tipo: "Vec<i32>")
    draw.circle((3.65, 1.66), radius: 0.06, fill: kit-importante, stroke: none)
    flecha-c((3.65, 1.66), (5.6, 1.66), kit-importante)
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
    draw.circle((3.7, 1.96), radius: 0.06, fill: kit-importante, stroke: none)
    flecha-c((3.7, 1.96), (5.05, 1.96), kit-importante)
    if despues {
      // el sitio viejo, ya libre
      elementos(5.1, 2.8, ("7", "9", "5"), ("0x5a10", "0x5a14", "0x5a18"), apagado: true)
      draw.content((7.75, 3.02), anchor: "west", etiqueta([el sitio viejo se libera], tam: 7.5pt))
      elementos(5.1, 1.74, ("7", "9", "5", "8"), ("0x6b20", "0x6b24", "0x6b28", "0x6b2c"), vacios: 2, nuevo: 3)
      draw.content((7.3, 0.75), etiqueta([sitio nuevo: caben 6], color: kit-importante, tam: 8pt))
    } else {
      elementos(5.1, 1.74, ("7", "9", "5"), ("0x5a10", "0x5a14", "0x5a18"))
      draw.content((6.2, 0.75), etiqueta([lleno: `len` = `cap` = 3], tam: 8pt))
    }
  })
  figure(kind: image,
    caption: [Al hacer `push(8)` ya no queda sitio (`len` = `cap`). Rust reserva un sitio más grande en el heap (aquí, para 6), copia los números, añade el 8 y libera el sitio viejo. `ptr` cambia; `cap` crece.],
    grid(columns: 1, row-gutter: 7pt, align: center,
      etiqueta([antes: `let mut notas = vec![7, 9, 5];`], peso: "bold", tam: 9.5pt),
      foto(false),
      v(4pt),
      etiqueta([después de `notas.push(8);`], peso: "bold", tam: 9.5pt),
      foto(true),
    ))
}

// UTF-8: dentro de un texto, cada símbolo ocupa lo justo: de 1 a 4 bytes
#let utf8 = {
  let fila-simbolo(s, bytes) = (
    align(center + horizon, box(width: 0.8cm, height: 0.8cm, radius: 3pt, stroke: 0.8pt + kit-importante,
      align(center + horizon, text(13pt, s)))),
    align(center + horizon, text(10pt, fill: kit-contexto, sym.arrow.r)),
    align(left + horizon, stack(dir: ltr, spacing: 3pt, ..bytes.map(b => casillero(str(b), tono: kit-dato, ancho: 0.85cm)))),
    align(left + horizon, etiqueta([#bytes.len() #if bytes.len() == 1 [byte] else [bytes]], tam: 8.5pt)),
  )
  figure(kind: image,
    caption: [`"Añ字🦀"` en memoria. Cada símbolo ocupa lo justo: de 1 a 4 bytes. Por eso `len()` da 10 (bytes) y `chars().count()` da 4 (símbolos).],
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
    align(right + horizon, box(fill: kit-importante.lighten(88%), stroke: 0.7pt + kit-importante, radius: 3pt,
      inset: (x: 6pt, y: 4pt), codigo(clave, tam: 9pt, color: kit-importante.darken(10%)))),
    align(center + horizon, text(10pt, fill: kit-contexto, sym.arrow.r)),
    align(left + horizon, casillero(v, tono: kit-dato, ancho: 0.75cm)),
  )
  figure(kind: image,
    caption: [Un `HashMap` guarda pares *clave → valor*. Buscas por la clave (`"Ana"`) y obtienes su valor (`30`). Cada clave aparece una sola vez.],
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
    stroke: (paint: kit-importante, thickness: 0.8pt, dash: "dashed"),
    align(center + horizon, text(10pt, weight: "bold", fill: kit-importante, "+")))
  let celdas(vals, tono, crece) = stack(dir: ltr, spacing: 2pt,
    ..vals.map(v => casillero(v, tono: tono, ancho: 0.55cm)), ..if crece { (hueco,) })
  let par(clave, v) = stack(dir: ltr, spacing: 4pt,
    box(fill: kit-importante.lighten(88%), stroke: 0.6pt + kit-importante, radius: 3pt, inset: (x: 4pt, y: 3pt),
      codigo(clave, tam: 8pt, color: kit-importante.darken(10%))),
    box(height: 0.55cm, align(horizon, text(9pt, fill: kit-contexto, sym.arrow.r))),
    casillero(v, tono: kit-dato, ancho: 0.55cm))
  let panel(nombre, dibujo, nota, color: kit-dato) = box(width: 3.7cm, height: 3.4cm, radius: 5pt,
    fill: color.lighten(93%), stroke: 0.6pt + color.lighten(55%), inset: 8pt,
    align(center, stack(spacing: 9pt,
      codigo(nombre, tam: 9.5pt, color: color.darken(20%)),
      box(height: 1.25cm, align(horizon, dibujo)),
      etiqueta(nota, tam: 8pt))))
  figure(kind: image,
    caption: [Un array tiene un tamaño fijo. Las colecciones pueden crecer (el `+` naranja): un `Vec` guarda una lista en orden, un `String` un texto, y un `HashMap` pares clave → valor.],
    grid(columns: 4, column-gutter: 6pt,
      panel("[i32; 3]", celdas(("7", "9", "5"), none, false), [tamaño fijo:\ siempre 3 valores], color: luma(150)),
      panel("Vec<i32>", celdas(("7", "9", "5"), kit-dato, true), [lista en orden:\ las notas de un examen]),
      panel("String", celdas(("H", "o", "l", "a"), kit-dato, true), [texto: un nombre,\ una frase]),
      panel("HashMap", stack(spacing: 4pt, par("\"Ana\"", "30"), par("\"Luis\"", "25")), [clave → valor: la\ edad de cada persona]),
    ))
}

// Posiciones de un Vec: leer notas[0], cambiar notas[1], y len() cuenta cuántos hay
#let posiciones = {
  let paso(titulo, valores, tonos, nota) = (
    align(right + horizon, codigo(titulo, tam: 9pt)),
    align(left + horizon, fila(valores, tonos: tonos, ancho: 0.75cm)),
    align(left + horizon, nota),
  )
  figure(kind: image,
    caption: [Cada valor tiene su posición, desde 0. `notas[0]` lee el primero; `notas[1] = 10` cambia el segundo. `len()` cuenta cuántos hay: 3.],
    grid(columns: 3, column-gutter: 12pt, row-gutter: 12pt,
      ..paso("notas[0]", ("7", "9", "5"), ("0": kit-importante), etiqueta([lee el 7], color: kit-importante)),
      ..paso("notas[1] = 10", ("7", "10", "5"), ("1": kit-importante), etiqueta([el 9 pasa a ser 10], color: kit-importante)),
      [], align(left, box(width: 3 * 0.75cm + 6pt, corchete([`len()` = 3]))), [],
    ))
}

// match con un Option: cada caja va por su camino.
// El camino que sigue el código (get(10)) va marcado; el otro (get(1)), en claro.
#let match-option = figure(kind: image,
  caption: [El código pide `notas.get(10)`: su camino va marcado, con flechas gruesas. No hay posición 10, llega una caja vacía (`None`) y `match` entra por `None`. Con flechas discontinuas, el camino de `notas.get(1)`: llegaría el 9 dentro de `Some`, y `match` entraría por `Some(nota)`.],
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
      [#text(8pt, font: kit-mono, weight: "bold", fill: tenue(kit-importante, activo), ">_") #h(3pt) #codigo(t, tam: 8pt, color: tenue(rust-dark, activo))]))
    for (x, i, lleno) in ((2.2, "1", true), (7.8, "10", false)) {
      let activo = not lleno
      draw.content((x, 5.0), codigo("notas.get(" + i + ")", tam: 9pt, color: tenue(rust-dark, activo)))
      bajar(x, 4.7, 4.15, activo)
      // la caja
      if lleno {
        draw.rect((x - 0.9, 2.95), (x + 0.9, 4.05), fill: kit-bien.lighten(95%), stroke: 0.9pt + tenue(kit-bien, activo), radius: 0.12)
        draw.content((x, 3.78), codigo("Some", tam: 8.5pt, color: tenue(kit-bien, activo)))
        draw.rect((x - 0.28, 3.12), (x + 0.27, 3.56), fill: tenue(kit-dato, activo), stroke: none, radius: 0.05)
        draw.content((x, 3.34), text(9.5pt, font: kit-mono, weight: "bold", fill: white, "9"))
        draw.rect((x - 0.35, 3.05), (x + 0.34, 3.63), stroke: 1pt + tenue(kit-importante, activo), radius: 0.06)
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
    draw.rect((4.83, 6.43), (5.52, 7.01), stroke: 1pt + tenue(kit-importante, false), radius: 0.06)
    // la posición 10 no existe: una casilla fantasma, tachada
    draw.content((6.55, 6.72), text(10pt, fill: kit-contexto, "…"))
    draw.rect((6.9, 6.5), (7.45, 6.94), stroke: (paint: kit-error, thickness: 0.9pt, dash: "dashed"), radius: 0.05)
    draw.line((7.0, 6.58), (7.35, 6.86), stroke: 1.1pt + kit-error)
    draw.line((7.0, 6.86), (7.35, 6.58), stroke: 1.1pt + kit-error)
    draw.content((7.175, 7.2), etiqueta([10], color: kit-error, tam: 7pt))
    draw.content((7.7, 6.72), anchor: "west", codigo("notas", tam: 9pt))
    // camino en claro: el 9 bajaría hasta la caja Some, y la posición 1 es el 1 de get(1)
    draw.line((5.175, 6.38), (5.175, 3.34), (2.6, 3.34), stroke: (paint: tenue(kit-importante, false), thickness: 0.8pt, dash: "dashed"),
      mark: (end: ">", fill: tenue(kit-importante, false), size: 0.13))
    draw.line((5.175, 7.35), (5.175, 7.6), (3.06, 7.6), (3.06, 5.28), stroke: (paint: luma(140), thickness: 0.8pt, dash: "dashed"),
      mark: (end: ">", fill: luma(140), size: 0.12))
    // camino marcado: get(10) busca la posición 10 y no la encuentra
    draw.line((8.7, 5.28), (8.7, 5.95), (7.175, 5.95), (7.175, 6.43), stroke: 1.3pt + kit-error,
      mark: (end: ">", fill: kit-error, size: 0.15))
  }))
