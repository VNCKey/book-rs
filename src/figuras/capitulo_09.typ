// Figuras del capítulo 9: Propiedad y préstamos (hechas con el kit)
// Términos de sistemas en inglés en las figuras (Stack, Heap, ptr, len, cap, owner, borrow).
// Convención: el stack en gris claro, el heap en azul claro. Dorado = el dueño (el rojo, solo para errores); azul = un préstamo.
// Direcciones en hexadecimal y cortas (las reales son más largas, como 0x6479d81bcd50).
#import "/src/config/tema.typ": *
#import "kit.typ": *
#import "@preview/cetz:0.3.4": canvas, draw

#let dueno = oro-oscuro.darken(25%)
#let fondo-pila = luma(244)
#let fondo-heap = kit-dato.lighten(90%)
#let flecha-c(a, b, c, ..extra) = draw.line(a, b, ..extra, stroke: 1.1pt + c, mark: (end: ">", fill: c, size: 0.15))

// Dirección donde empiezan las letras en el heap, y la de la ficha en el stack
#let dir-heap = "0x5a10"
#let dir-ficha = "0x7f20"

// Una casilla con texto en letra de código
#let celda(x, y, w, h, t, fondo: white, borde: luma(200), tinta: rust-dark, tam: 9pt) = {
  draw.rect((x, y), (x + w, y + h), fill: fondo, stroke: 0.6pt + borde, radius: 0.04)
  draw.content((x + w / 2, y + h / 2), codigo(t, tam: tam, color: tinta))
}

// Un valor dentro de un casillero azul claro con borde
#let valor(x, y, t, w: 0.55) = {
  draw.rect((x, y), (x + w, y + 0.44), fill: kit-dato.lighten(75%), stroke: 0.9pt + kit-dato, radius: 0.05)
  draw.content((x + w / 2, y + 0.22), text(9.5pt, font: kit-mono, weight: "bold", fill: rust-dark, t))
}

// Zona de memoria: su título centrado arriba, con una línea fina debajo
#let zona(x0, y0, x1, y1, titulo, fondo) = {
  draw.rect((x0, y0), (x1, y1), fill: fondo, stroke: none, radius: 0.12)
  let cx = (x0 + x1) / 2
  draw.content((cx, y1 - 0.28), text(10.5pt, weight: "bold", fill: rust-mid, titulo))
  draw.line((x0 + 0.3, y1 - 0.55), (x1 - 0.3, y1 - 0.55), stroke: 0.6pt + fondo.darken(12%))
}

// Las letras de un texto en el heap, cada una con su dirección debajo.
// La primera dirección lleva el mismo marco dorado que el ptr: es el mismo número.
#let paso-letra = 0.8
#let letras(x, y, texto, paso: paso-letra, base: "0x5a1") = {
  for (i, l) in texto.clusters().enumerate() {
    let x0 = x + i * paso
    valor(x0, y, l, w: 0.5)
    let d = base + str(i)
    if i == 0 {
      draw.rect((x0 + 0.25 - 0.4, y - 0.47), (x0 + 0.25 + 0.4, y - 0.13), fill: white, stroke: 0.8pt + dueno, radius: 0.04)
      draw.content((x0 + 0.25, y - 0.3), text(6.5pt, font: kit-mono, fill: dueno, d))
    } else {
      draw.content((x0 + 0.25, y - 0.3), text(6.5pt, font: kit-mono, fill: kit-contexto, d))
    }
  }
}

// Nombre de una variable con su tipo debajo
#let nombre-y-tipo(x, y, nombre, tipo, color: dueno) = {
  draw.content((x, y + 0.12), anchor: "east", codigo(nombre, tam: 10pt, color: color))
  draw.content((x, y - 0.2), anchor: "east", text(7pt, font: kit-mono, fill: kit-contexto, tipo))
}

// Una llave bajo un tramo (de x0 a x1) con su etiqueta debajo
#let llave(x0, x1, y, etq, color: dueno) = {
  let m = (x0 + x1) / 2
  draw.line((x0, y + 0.12), (x0, y), (m - 0.12, y), (m, y - 0.1), (m + 0.12, y), (x1, y), (x1, y + 0.12),
    stroke: 0.9pt + color)
  draw.content((m, y - 0.35), text(8.5pt, fill: color, etq))
}

// Un String en el stack: una ficha enmarcada con ptr (dirección de sus letras), len y cap.
// Ocupa de x - 0.08 a x + 2.15 y de y + 0.06 a y + 1.66; la fila ptr tiene su centro en y + 1.36.
#let string-en-pila(x, y, nombre, len, color: dueno, apagado: false, ptr: dir-heap, tipo: "String", cap: none) = {
  let marco = if apagado { luma(200) } else { color }
  let tinta-et = if apagado { luma(185) } else { kit-contexto }
  let tinta-v = if apagado { luma(180) } else { rust-dark }
  draw.rect((x - 0.08, y + 0.06), (x + 2.15, y + 1.66), fill: white, stroke: 0.9pt + marco, radius: 0.08)
  nombre-y-tipo(x - 0.2, y + 0.86, nombre, tipo, color: if apagado { luma(170) } else { color })
  let filas = (("ptr", ptr), ("len", str(len)), ("cap", str(if cap == none { len } else { cap })))
  for (k, (et, v)) in filas.enumerate() {
    let yy = y + 1.16 - k * 0.5
    draw.content((x + 0.05, yy + 0.2), anchor: "west", text(8.5pt, font: kit-mono, fill: tinta-et, et))
    let es-ptr = k == 0 and not apagado
    celda(x + 0.8, yy, 1.25, 0.4, v, fondo: if es-ptr { white } else { kit-gris }, borde: if es-ptr { color } else { kit-gris },
      tinta: if es-ptr { color } else { tinta-v }, tam: 9pt)
  }
}

// La idea del capítulo con algo de la vida diaria: un documento compartido
// (la misma analogía que las reglas del préstamo, al final del capítulo)
// dibujos propios (sin emojis): una persona (cabeza y hombros) y una hoja con la esquina doblada.
// `ida: true` dibuja a la persona en discontinuo y gris: ya no está.
#let _persona(pos, color: rust-dark, ida: false, tam: 1) = {
  import draw: *
  let (x, y) = pos
  let c = if ida { luma(170) } else { color }
  let t = (paint: c, thickness: 1.3pt, dash: if ida { "dashed" } else { none })
  let relleno = if ida { none } else { c.lighten(80%) }
  circle((x, y + 0.2 * tam), radius: 0.17 * tam, fill: relleno, stroke: t)
  arc((x + 0.3 * tam, y - 0.38 * tam), start: 0deg, stop: 180deg, radius: 0.3 * tam, fill: relleno, stroke: t, mode: "CLOSE")
}
#let _hoja(pos, tam: 1, borrada: false) = {
  import draw: *
  let (x, y) = pos
  let (w, h, d) = (0.28 * tam, 0.36 * tam, 0.12 * tam)
  let c = if borrada { luma(180) } else { rust-mid }
  let t = (paint: c, thickness: 1.1pt, join: "round", dash: if borrada { "dashed" } else { none })
  line((x - w, y - h), (x - w, y + h), (x + w - d, y + h), (x + w, y + h - d), (x + w, y - h), close: true,
    fill: if borrada { none } else { white }, stroke: t)
  line((x + w - d, y + h), (x + w - d, y + h - d), (x + w, y + h - d), stroke: t)
  if not borrada {
    for k in range(3) { line((x - w + 0.08 * tam, y + 0.12 * tam - k * 0.14 * tam), (x + w - 0.08 * tam, y + 0.12 * tam - k * 0.14 * tam), stroke: 0.7pt + luma(190)) }
  }
}
#let idea-propiedad = figure(kind: image,
  caption: [A la izquierda, Ana es la dueña: si se va, el documento se borra. A la derecha, se lo presta a Luis: él lo lee, pero sigue siendo de Ana.],
  canvas(length: 1cm, {
    // Ownership
    zona(0, -0.3, 6.2, 4.2, [Ownership], fondo-pila)
    _persona((1.0, 2.75), color: dueno)
    draw.content((1.0, 1.95), etiqueta([Ana], color: rust-dark, tam: 8.5pt))
    flecha-c((1.6, 2.75), (4.25, 2.75), dueno)
    draw.content((2.92, 3.02), etiqueta([owner], color: dueno, tam: 8pt))
    _hoja((5.0, 2.75))
    draw.content((5.0, 1.95), codigo("doc", tam: 8.5pt))
    draw.line((0.4, 1.65), (5.8, 1.65), stroke: (paint: luma(205), thickness: 0.6pt, dash: "dashed"))
    _persona((1.0, 0.85), ida: true, tam: 0.85)
    draw.content((1.0, 0), etiqueta([Ana se va], tam: 8pt))
    flecha-c((1.6, 0.85), (4.25, 0.85), kit-contexto)
    // el mismo documento, borroso: ya no está
    _hoja((5.0, 0.85), tam: 0.85, borrada: true)
    draw.circle((5.0, 0.85), radius: 0.48, fill: fondo-pila.transparentize(25%),
      stroke: (paint: luma(160), thickness: 0.7pt, dash: "dashed"))
    draw.content((5.0, 0), etiqueta([el doc se borra], tam: 8pt))
    // Borrowing
    let bx = 6.8
    zona(bx, -0.3, bx + 6.2, 4.2, [Borrowing], kit-dato.lighten(90%))
    _persona((bx + 1.0, 2.75), color: dueno)
    draw.content((bx + 1.0, 1.95), etiqueta([Ana], color: rust-dark, tam: 8.5pt))
    flecha-c((bx + 1.6, 2.75), (bx + 4.25, 2.75), dueno)
    draw.content((bx + 2.92, 3.02), etiqueta([owner], color: dueno, tam: 8pt))
    _hoja((bx + 5.0, 2.75))
    draw.content((bx + 5.0, 1.95), codigo("doc", tam: 8.5pt))
    _persona((bx + 1.0, 0.85), color: kit-dato)
    draw.content((bx + 1.0, 0), etiqueta([Luis lo lee], color: rust-dark, tam: 8.5pt))
    flecha-c((bx + 1.6, 0.95), (bx + 4.4, 2.1), kit-dato)
    draw.content((bx + 3.25, 0.95), codigo("&doc", tam: 8.5pt, color: kit-dato))
    draw.content((bx + 3.25, 0.6), etiqueta([borrow], color: kit-dato, tam: 8pt))
    draw.content((bx + 5.2, 0.85), align(center, etiqueta([sigue siendo\ de Ana], tam: 8pt)))
  }))

// Las dos zonas: el stack en tres fotos (antes, push, pop); el heap guarda donde haya hueco
#let nuevo = oro-oscuro.darken(15%)
#let dos-zonas = figure(kind: image,
  caption: [En el stack todo entra (_push_) y sale (_pop_) por arriba. En el heap, cada dato nuevo busca un hueco libre.],
  canvas(length: 1.1cm, {
    zona(0, 0, 6.5, 4.0, [Stack], fondo-pila)
    // tres fotos de la misma pila
    let plato(x, k, t, color: none) = {
      let y = 0.65 + k * 0.5
      celda(x, y, 1.3, 0.42, t, fondo: white, borde: if color == none { luma(190) } else { color },
        tinta: if color == none { rust-dark } else { color }, tam: 8.5pt)
    }
    let hueco(x, k) = {
      let y = 0.65 + k * 0.5
      draw.rect((x, y), (x + 1.3, y + 0.42), stroke: (paint: luma(185), thickness: 0.6pt, dash: "dashed"), radius: 0.04)
    }
    let base = ("i32", "f64", "bool")
    let xs = (0.4, 2.6, 4.8)
    for x in xs { for (k, t) in base.enumerate() { plato(x, k, t) } }
    plato(xs.at(1), 3, "char", color: nuevo)
    hueco(xs.at(2), 3)
    // flechas entre fotos, con lo que pasa
    for (n, (a, b, t, c)) in ((xs.at(0) + 1.4, xs.at(1) - 0.1, [push], nuevo), (xs.at(1) + 1.4, xs.at(2) - 0.1, [pop], kit-contexto)).enumerate() {
      flecha-c((a, 1.4), (b, 1.4), c)
      draw.content(((a + b) / 2, 1.68), etiqueta(t, color: c, tam: 8pt))
    }
    for (x, t) in xs.zip(([antes], [entra `char`], [sale `char`])) {
      draw.content((x + 0.65, 0.32), etiqueta(t, tam: 8pt))
    }
    // el heap: bloques ocupados y huecos libres
    let hx = 7.1
    zona(hx - 0.35, 0, hx + 4.65, 4.0, [Heap], fondo-heap)
    let filas = (
      (true, true, false, false, false, true),
      (false, true, true, true, true, false),
      (true, true, false, true, true, true),
    )
    for (r, fila) in filas.enumerate() {
      let y = 1.7 - r * 0.65
      for (c, lleno) in fila.enumerate() {
        let x = hx + c * 0.65
        if lleno {
          draw.rect((x, y), (x + 0.55, y + 0.55), fill: kit-dato.lighten(65%), stroke: 0.9pt + kit-dato, radius: 0.05)
        } else {
          draw.rect((x, y), (x + 0.55, y + 0.55), fill: white, stroke: (paint: luma(185), thickness: 0.6pt, dash: "dashed"), radius: 0.05)
        }
      }
    }
    // un dato nuevo busca un hueco de su tamaño
    for c in range(2, 5) {
      let x = hx + c * 0.65
      draw.rect((x, 2.8), (x + 0.55, 3.3), fill: oro.lighten(60%), stroke: 0.9pt + nuevo, radius: 0.05)
    }
    draw.rect((hx + 2 * 0.65 - 0.07, 1.63), (hx + 4 * 0.65 + 0.62, 2.32), stroke: (paint: nuevo, thickness: 0.9pt, dash: "dashed"), radius: 0.08)
    let cx = hx + 2 * 0.65 + (2 * 0.65 + 0.55) / 2
    flecha-c((cx, 2.75), (cx, 2.4), nuevo)
    draw.content((cx + 0.15, 2.58), anchor: "west", etiqueta([busca un hueco], color: rust-dark, tam: 8pt))
  }))

// Stack y heap: un i32 cabe entero en el stack; un String deja allí su ficha y las letras van al heap.
#let pila-y-heap = figure(kind: image,
  caption: [`edad` cabe entera en el stack. De `nombre`, el stack guarda la ficha y el heap, las letras.],
  canvas(length: 1.35cm, {
    zona(0, 0, 4.1, 3.6, [Stack], fondo-pila)
    zona(5.1, 0, 8.4, 3.6, [Heap], fondo-heap)
    // let edad = 25;
    nombre-y-tipo(1.45, 2.5, "edad", "i32")
    valor(1.6, 2.28, "25")
    // separación entre las dos variables
    draw.line((0.3, 2.07), (3.8, 2.07), stroke: (paint: luma(205), thickness: 0.6pt, dash: "dashed"))
    // let nombre = String::from("Ana");
    string-en-pila(1.6, 0.2, "nombre", 3)
    draw.circle((3.65, 1.56), radius: 0.06, fill: dueno, stroke: none)
    flecha-c((3.65, 1.56), (5.65, 1.56), dueno)
    letras(5.7, 1.34, "Ana")
    // len = 3: cuántas letras siguen desde ptr
    llave(5.7, 7.8, 0.68, [`len = 3`])
  }))

// Copiar: un i32 se copia entero; cada variable tiene su propio 25, en su propio sitio
#let copiar = {
  let variable(x, nombre, dir) = {
    nombre-y-tipo(x - 0.15, 1.12, nombre, "i32")
    valor(x, 0.9, "25", w: 0.65)
    draw.content((x + 0.325, 0.55), text(6.5pt, font: kit-mono, fill: kit-contexto, dir))
  }
  figure(kind: image,
    caption: [Cada variable tiene su propio `25`, en su propio sitio del stack. Las dos sirven.],
    grid(columns: 1, row-gutter: 7pt, align: center,
      pildora(true, [Con un `i32`: copiar]),
      canvas(length: 1.2cm, {
        zona(0, 0, 6.6, 2.4, [Stack], fondo-pila)
        variable(1.7, "edad", "0x7f10")
        flecha-c((2.6, 1.12), (3.85, 1.12), kit-contexto)
        draw.content((3.22, 1.4), etiqueta([copia], tam: 8pt))
        variable(5.05, "copia", "0x7f14")
      }),
    ))
}

// Mover: por qué no se copia la ficha (dos dueños) y qué hace Rust (mueve)
#let foto-mover(mueve) = canvas(length: 1.15cm, {
  zona(0, 0, 4.0, 4.6, [Stack], fondo-pila)
  zona(4.6, 0, 8.4, 4.6, [Heap], fondo-heap)
  string-en-pila(1.65, 2.25, "nombre", 3, apagado: mueve)
  string-en-pila(1.65, 0.2, "otro", 3)
  if mueve {
    draw.content((1.5, 2.48), anchor: "east", etiqueta([ya no sirve], color: kit-error, tam: 7.5pt))
  } else {
    draw.circle((3.7, 3.61), radius: 0.06, fill: dueno, stroke: none)
    flecha-c((3.7, 3.61), (5.2, 2.42), dueno)
  }
  draw.circle((3.7, 1.56), radius: 0.06, fill: dueno, stroke: none)
  flecha-c((3.7, 1.56), (5.2, 2.18), dueno)
  letras(5.25, 2.08, "Ana", paso: 1.0)
  if not mueve {
    draw.content((6.5, 0.95), align(center, etiqueta([dos dueños:\ se borraría\ dos veces], color: kit-error, tam: 8pt)))
  } else {
    draw.content((6.5, 0.95), align(center, etiqueta([un solo dueño:\ `otro`], color: kit-bien, tam: 8pt)))
  }
})
#let mover = figure(kind: image,
  caption: [Con dos dueños, las letras se borrarían dos veces. Por eso Rust *mueve*: ahora el dueño es `otro`.],
  grid(columns: 1, row-gutter: 7pt, align: center,
    pildora(false, [Si Rust copiara la ficha]),
    foto-mover(false),
    v(4pt),
    pildora(true, [Lo que hace Rust: mover]),
    foto-mover(true),
  ))

// Clonar: cada ficha apunta a su propia copia de las letras
#let clonar = figure(kind: image,
  caption: [`.clone()` copia también las letras: hay dos `Ana` en el heap, cada una con su dueño.],
  grid(columns: 1, row-gutter: 7pt, align: center,
    pildora(true, [Con `.clone()`: dos copias]),
    canvas(length: 1.15cm, {
      zona(0, 0, 4.0, 4.6, [Stack], fondo-pila)
      zona(4.6, 0, 8.4, 4.6, [Heap], fondo-heap)
      string-en-pila(1.65, 2.25, "nombre", 3)
      string-en-pila(1.65, 0.2, "otro", 3, ptr: "0x6b20")
      for (y, base) in ((3.61, "0x5a1"), (1.56, "0x6b2")) {
        draw.circle((3.7, y), radius: 0.06, fill: dueno, stroke: none)
        flecha-c((3.7, y), (5.2, y), dueno)
        letras(5.25, y - 0.22, "Ana", paso: 1.0, base: base)
      }
      draw.content((6.5, 2.45), etiqueta([cada uno, su copia], color: kit-bien, tam: 8pt))
    }),
  ))

// Pestaña apoyada encima de un cuadro (x0 = borde izquierdo, y = borde de arriba del cuadro):
// fondo blanco, marco del color y texto del color, como la pestaña de la dirección
#let pestana(x0, y, t, c, ancho: 0.95) = {
  draw.rect((x0, y), (x0 + ancho, y + 0.34), fill: white, stroke: 0.8pt + c, radius: 0.05)
  draw.content((x0 + ancho / 2, y + 0.17), text(7pt, font: kit-mono, fill: c.darken(15%), t))
}

// Un préstamo: texto guarda la dirección de la ficha de nombre.
// El mismo marco azul en la etiqueta 0x7f20 de la ficha y en el valor de texto: es el mismo número.
#let prestamo = {
  figure(kind: image,
    caption: [`texto` solo guarda la dirección de `nombre` (`0x7f20`). El dueño de las letras sigue siendo `nombre`.],
    canvas(length: 1.15cm, {
      zona(0, 0, 4.4, 4.6, [Stack], fondo-pila)
      zona(5.0, 0, 8.8, 4.6, [Heap], fondo-heap)
      // nombre: el dueño
      string-en-pila(1.65, 1.9, "nombre", 3)
      // la dirección de la ficha: una pestaña apoyada encima del cuadro (no es un puntero: es su sitio)
      pestana(1.72, 3.56, dir-ficha, kit-dato, ancho: 0.9)
      pestana(2.75, 3.56, [owner], dueno)
      draw.circle((3.7, 3.26), radius: 0.06, fill: dueno, stroke: none)
      flecha-c((3.7, 3.26), (5.6, 3.26), dueno)
      letras(5.65, 3.04, "Ana", paso: 1.0)
      // texto: el préstamo; guarda esa misma dirección
      nombre-y-tipo(1.5, 0.75, "texto", "&String", color: kit-dato)
      celda(1.65, 0.55, 1.25, 0.4, dir-ficha, fondo: white, borde: kit-dato, tinta: kit-dato.darken(15%))
      // el préstamo, enmarcado con línea discontinua (es temporal) y su insignia encima
      draw.rect((0.4, 0.28), (3.05, 1.2), stroke: (paint: kit-dato, thickness: 0.8pt, dash: "dashed"), radius: 0.08)
      pestana(0.5, 1.2, [borrow], kit-dato)
      flecha-c((2.27, 1.2), (2.27, 1.9), kit-dato)
    }))
}

// *n += 1: n guarda la dirección de puntos; *n es lo que hay al final de la flecha.
// Dos fotos: antes y después. n no cambia; cambia el valor al que apunta.
#let desreferencia = {
  let foto(v, despues) = canvas(length: 1.1cm, {
    zona(0, 0, 5.0, 3.8, [Stack], fondo-pila)
    // puntos: el dueño, en un cuadro con su dirección y su pestaña owner
    nombre-y-tipo(1.45, 2.32, "puntos", "i32")
    draw.rect((1.55, 1.95), (3.55, 2.7), fill: white, stroke: 0.9pt + dueno, radius: 0.08)
    valor(2.25, 2.1, v, w: 0.6)
    if despues {
      draw.rect((2.18, 2.03), (2.92, 2.61), stroke: 1pt + dueno, radius: 0.07)
      draw.content((3.68, 2.32), anchor: "west", etiqueta([cambió], color: dueno, tam: 8pt))
    }
    pestana(1.55, 2.7, "0x7f30", kit-dato, ancho: 0.9)
    pestana(2.55, 2.7, [owner], dueno)
    // n: el préstamo &mut, en un cuadro discontinuo; guarda la dirección de puntos
    draw.rect((0.2, 0.25), (3.55, 1.15), stroke: (paint: kit-dato, thickness: 0.8pt, dash: "dashed"), radius: 0.08)
    pestana(0.3, 1.15, [borrow], kit-dato)
    nombre-y-tipo(1.5, 0.7, "n", "&mut i32", color: kit-dato)
    celda(1.65, 0.5, 1.25, 0.4, "0x7f30", fondo: white, borde: kit-dato, tinta: kit-dato.darken(15%))
    flecha-c((3.2, 1.2), (3.2, 1.93), kit-dato)
    if despues {
      draw.content((3.68, 0.7), anchor: "west", etiqueta([igual], tam: 8pt))
    }
  })
  figure(kind: image,
    caption: [`*n += 1` sigue la flecha y cambia lo que hay al final: `puntos` pasa de `10` a `11`. `n` no cambia: sigue guardando `0x7f30`.],
    grid(columns: 2, column-gutter: 0.8cm, row-gutter: 8pt, align: center,
      etiqueta([antes], peso: "bold", tam: 9.5pt), etiqueta([después de `*n += 1`], peso: "bold", tam: 9.5pt),
      foto("10", false), foto("11", true),
    ))
}

// main y una función, cada una en su cuadro de puntos (mismo dibujo que `ida-y-vuelta`, cap. 8)
#let _casilla(t, estado: "dato") = {
  let gris = estado == "fin"
  box(width: 3.3cm, height: 0.8cm, radius: 3pt,
    fill: if estado == "dato" { kit-dato.lighten(85%) } else { white },
    stroke: (paint: if gris { luma(165) } else { kit-dato }, thickness: 1pt, dash: if estado == "dato" { none } else { "dashed" }),
    align(center + horizon, if gris { etiqueta(t, color: luma(120), tam: 9.5pt) } else { t }))
}
#let _camino(a, b, prestado: false) = draw.line(a, b,
  stroke: (paint: kit-dato, thickness: 2pt, dash: if prestado { "dashed" } else { none }), mark: (end: ">", fill: kit-dato, size: 0.2, stroke: (dash: none)))
#let _dos-funciones(otra, pie, dibujo) = figure(kind: image, caption: pie, canvas(length: 1cm, {
  for (x, t) in ((-2, "main"), (5, otra)) {
    draw.rect((x, -0.75), (x + 4, 3.15), radius: 0.12, stroke: (paint: luma(130), thickness: 0.9pt, dash: "dotted"))
    draw.content((x + 2, 2.8), text(weight: "bold", codigo(t, tam: 10.5pt)))
  }
  dibujo
}))
#let _dice(t) = etiqueta(t, color: rust-dark, tam: 9.5pt)

// Pasar un String a una función: el texto se va y no vuelve.
#let mover-a-funcion = _dos-funciones("mostrar",
  [El texto se va a `mostrar` y no vuelve: se borra allí. Por eso `nombre` ya no sirve.], {
  draw.content((0, 1.9), _casilla(codigo("nombre = \"Ana\"")))
  _camino((1.7, 1.9), (5.3, 1.9))
  draw.content((3.5, 2.02), anchor: "south", _dice[se mueve])
  draw.content((7, 1.9), _casilla(codigo("texto = \"Ana\"")))
  _camino((6, 1.45), (6, 0.45))
  draw.content((6.2, 0.97), anchor: "west", _dice[termina])
  draw.content((7, 0), _casilla([se borra], estado: "fin"))
  draw.content((0, 0), _casilla([#codigo("nombre", color: luma(120)) ya no sirve], estado: "fin"))
})

// Prestar un String a una función: va la dirección, no el texto; vuelve el resultado.
#let prestar-a-funcion = _dos-funciones("longitud",
  [A `longitud` solo va un préstamo (línea discontinua). El texto no sale de `main`.], {
  draw.content((0, 1.9), _casilla(codigo("nombre = \"Ana\"")))
  _camino((1.7, 1.9), (5.3, 1.9), prestado: true)
  draw.content((3.5, 2.02), anchor: "south", _dice[lo presta])
  draw.content((7, 1.9), _casilla(codigo("texto = &nombre"), estado: "prestado"))
  _camino((6, 1.45), (6, 0.45))
  draw.content((6.2, 0.97), anchor: "west", codigo("texto.len()"))
  draw.content((7, 0), _casilla(codigo("3")))
  _camino((5.3, 0), (1.7, 0))
  draw.content((3.5, 0.12), anchor: "south", _dice[vuelve el *3*])
  draw.content((0, 0), _casilla(codigo("largo = 3")))
})

// Las reglas del préstamo: muchos para leer, o uno para cambiar, pero no las dos cosas.
// Mismo estilo que la figura del préstamo: el dueño con marco continuo y su pestaña owner;
// cada préstamo en un cuadro discontinuo (es temporal), azul si lee y dorado si cambia.
#let reglas-prestamo = {
  let prestado(x, w, t, c) = {
    draw.rect((x, 0), (x + w, 0.5), fill: white, stroke: (paint: c, thickness: 0.8pt, dash: "dashed"), radius: 0.06)
    draw.content((x + w / 2, 0.25), codigo(t, tam: 8.5pt, color: c.darken(15%)))
  }
  let panel(prestamos) = canvas(length: 1cm, {
    // prestamos: ((x, ancho, texto, color), ...); el dueño queda centrado encima
    let fin = prestamos.last()
    let cx = (prestamos.first().at(0) + fin.at(0) + fin.at(1)) / 2
    draw.rect((cx - 0.6, 1.5), (cx + 0.6, 2.0), fill: white, stroke: 0.9pt + dueno, radius: 0.06)
    draw.content((cx, 1.75), codigo("doc", tam: 9pt, color: dueno))
    pestana(cx - 0.6, 2.0, [owner], dueno)
    for (x, w, t, c) in prestamos {
      prestado(x, w, t, c)
      flecha-c((x + w / 2, 0.55), (cx + (x + w / 2 - cx) * 0.35, 1.45), c)
    }
  })
  figure(kind: image,
    caption: [Muchos préstamos para leer (`&`), o uno solo para cambiar (`&mut`). Nunca las dos cosas a la vez.],
    grid(columns: 3, column-gutter: 0.9cm, row-gutter: 8pt, align: center + bottom,
      pildora(true, [Muchos leen]), pildora(true, [Uno cambia]), pildora(false, [Las dos cosas]),
      panel(((0, 1.0, "&doc", kit-dato), (1.25, 1.0, "&doc", kit-dato), (2.5, 1.0, "&doc", kit-dato))),
      panel(((0, 1.7, "&mut doc", dueno),)),
      panel(((0, 1.0, "&doc", kit-dato), (1.3, 1.7, "&mut doc", dueno))),
    ))
}
