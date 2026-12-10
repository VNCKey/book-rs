// Figuras del capítulo 6: Tipos de datos (hechas con el kit)
#import "/src/config/tema.typ": *
#import "kit.typ": *
#import "@preview/cetz:0.3.4": canvas, draw

// El estilo de los casilleros del capítulo de variables: azul muy claro con borde fino,
// y el nombre en una etiqueta blanca con borde naranja
#let _borde-dato = 1pt + kit-dato
#let _fondo-dato = kit-dato.lighten(85%)
#let _nombre-tipo(t) = box(fill: white, radius: 1.5pt, inset: (x: 4pt, y: 3pt), stroke: 0.9pt + kit-importante,
  codigo(t, tam: 9pt, color: kit-importante.darken(10%)))
#let _bytes(n) = stack(dir: ltr, spacing: 3pt, ..range(n).map(_ =>
  box(width: 0.52cm, height: 0.52cm, radius: 2pt, fill: _fondo-dato, stroke: _borde-dato)))

// Un tipo es el tamaño del casillero: u8 = 1 byte … u64 = 8 bytes
#let tamanos = figure(
  supplement: [Tabla],
  caption: [Los enteros de Rust. No hace falta memorizarla: vuelve aquí cuando dudes.],
  table(
    columns: (auto, auto, 1fr, 1fr),
    align: left + horizon,
    [Tipo], [Memoria (#box(baseline: 1pt, width: 0.28cm, height: 0.28cm, radius: 1.5pt, fill: _fondo-dato, stroke: _borde-dato) = 1 byte)],
    [Solo positivos (u)], [Positivos y negativos (i)],
    ..((8, [0 a 255], [−128 a 127]),
       (16, [0 a 65 535], [−32 768 a 32 767]),
       (32, [0 a unos 4 mil millones], [unos ±2 mil millones]),
       (64, [hasta 20 cifras], [hasta 19 cifras])).map(((bits, u, i)) => (
      [#_nombre-tipo("u" + str(bits))#h(4pt)#_nombre-tipo("i" + str(bits))], _bytes(calc.quo(bits, 8)), u, i,
    )).flatten(),
  ))

// Mapa del capítulo: una franja con los simples y los compuestos
#let mapa-tipos = {
  // ejemplo en letra de código con su nombre debajo
  let ficha(ej, nombre) = align(center, stack(spacing: 4pt,
    box(fill: white, radius: 3pt, inset: (x: 5pt, y: 3pt), stroke: 0.5pt + luma(210), codigo(ej, color: kit-dato.darken(20%))),
    etiqueta(nombre, tam: 8.5pt)))
  let titulo(t, sub) = align(center + horizon, stack(spacing: 3pt,
    text(10.5pt, weight: "bold", fill: rust-dark, t), etiqueta(sub, tam: 8pt)))
  figure(kind: image,
    caption: [Los tipos de este capítulo.],
    block(fill: fondo-codigo, radius: 6pt, inset: (x: 10pt, y: 8pt), stroke: 0.5pt + luma(225),
      grid(columns: 9, column-gutter: 9pt, align: horizon,
        titulo([Simples], [un valor]),
        ficha("42", [entero]), ficha("3.14", [decimal]), ficha("true", [booleano]), ficha("'A'", [carácter]),
        line(angle: 90deg, length: 1.1cm, stroke: 0.6pt + luma(200)),
        titulo([Compuestos], [varios]),
        ficha("(25, 'A')", [tupla]), ficha("[1, 2, 3]", [array]),
      )))
}

// u8 e i8: el mismo tamaño, repartido distinto
#let reglas-enteros = {
  let num(t) = codigo(t, tam: 9.5pt, color: kit-dato.darken(25%))
  // una regla: la barra con su borde y, debajo, los números en su sitio
  let barra(inicio, fin, negativos: false) = box(width: 9cm, {
    box(width: 100%, height: 11pt, radius: 5.5pt, clip: true, fill: _fondo-dato, stroke: _borde-dato,
      if negativos { place(left, box(width: 50%, height: 100%, fill: oro.lighten(70%), stroke: (right: _borde-dato))) })
    v(3pt, weak: true)
    box(width: 100%, height: 9pt, {
      place(left, num(inicio))
      place(right, num(fin))
      if negativos { place(center, num("0")) }
    })
  })
  figure(kind: image,
    caption: [`u8` e `i8` ocupan lo mismo y guardan 256 valores. `i8` usa la mitad para los negativos.],
    grid(columns: 2, column-gutter: 12pt, row-gutter: 8pt, align: (right + top, left + top),
      _nombre-tipo("u8"), barra("0", "255"),
      _nombre-tipo("i8"), barra("−128", "127", negativos: true),
    ))
}

// Desbordamiento: la fila de todo lo que cabe en un u8 termina en 255; el 256 queda fuera.
// Dos finales: en rojo, el programa se detiene; en gris discontinuo, el valor vuelve al 0.
#let desborde = {
  let (w, h) = (1.0, 0.75)
  let xs = (0, 1.1, 2.2, 4.0, 5.1, 6.2)    // borde izquierdo de cada casillero
  let x-fuera = 8.0                        // el casillero que no existe
  let cx-fuera = x-fuera + w / 2
  let y-vuelta = -1.05
  let punta(color) = (end: ">", fill: color, size: 0.18)
  figure(kind: image,
    caption: [Todo lo que cabe en un `u8`. Si vale 255 y le sumas 1, el 256 no cabe.],
    canvas(length: 1cm, {
      for (x, v) in xs.zip(("0", "1", "2", "253", "254", "255")) {
        draw.rect((x, -h / 2), (x + w, h / 2), radius: 0.06, fill: _fondo-dato, stroke: _borde-dato)
        draw.content((x + w / 2, 0), text(10pt, font: kit-mono, weight: "bold", v))
      }
      draw.content((3.6, 0), text(12pt, fill: kit-contexto, [· · ·]))
      // el paso que se sale
      draw.line((7.28, 0), (x-fuera - 0.08, 0), stroke: 1.2pt + kit-error, mark: punta(kit-error))
      draw.content((7.6, 0.26), etiqueta([+1], color: kit-error, peso: "bold"))
      draw.rect((x-fuera, -h / 2), (x-fuera + w, h / 2), radius: 0.06, fill: white,
        stroke: (paint: kit-error, thickness: 1pt, dash: "dashed"))
      draw.content((cx-fuera, 0), text(10pt, font: kit-mono, weight: "bold", fill: kit-error, "256"))
      draw.content((x-fuera + w + 0.25, 0), anchor: "west", stack(dir: ltr, spacing: 5pt,
        align(horizon, icono(false)),
        stack(spacing: 4pt, codigo("cargo run", tam: 9pt, color: kit-error),
          etiqueta([se detiene y avisa], color: kit-error))))
      // la vuelta al 0
      draw.line((cx-fuera, -h / 2 - 0.08), (cx-fuera, y-vuelta), (w / 2, y-vuelta), (w / 2, -h / 2 - 0.08),
        stroke: (paint: kit-contexto, thickness: 1.1pt, dash: "dashed"), mark: punta(kit-contexto))
      draw.content(((cx-fuera + w / 2) / 2, y-vuelta), box(fill: white, inset: (x: 6pt, y: 2pt),
        [#codigo("--release", tam: 9pt, color: kit-contexto) #etiqueta([: vuelve a 0])]))
    }))
}

// f32 y f64: la misma cuenta en los dos; con más casilleros caben más cifras
#let tamanos-decimales = figure(kind: image,
  caption: [Lo que da `1.0 / 3.0` en cada tipo. Con más bytes caben más cifras: el 4 final ya no es exacto.],
  grid(columns: 4, column-gutter: 12pt, row-gutter: 7pt, align: left + horizon,
    _nombre-tipo("f32"), _bytes(4), etiqueta([4 bytes]),
    [#codigo("0.3333333", tam: 10.5pt, color: kit-dato.darken(25%))#text(weight: "bold", codigo("4", tam: 10.5pt, color: kit-error))],
    _nombre-tipo("f64"), _bytes(8), etiqueta([8 bytes]),
    codigo("0.3333333333333333", tam: 10.5pt, color: kit-dato.darken(25%)),
  ))

// !, && y || con todos sus resultados: cada fila se lee como código, de izquierda a derecha
#let tablas-verdad = {
  let celda(v) = box(width: 1.25cm, height: 0.55cm, radius: 3pt,
    fill: if v { kit-bien.lighten(80%) } else { kit-error.lighten(85%) },
    align(center + horizon, codigo(if v { "true" } else { "false" }, tam: 9pt,
      color: if v { kit-bien.darken(10%) } else { kit-error })))
  let op(t) = text(weight: "bold", codigo(t, color: kit-importante))
  // título centrado sobre su columna, raya y filas (cuenta, resultado)
  let columna(simbolo, nombre, regla, ..filas) = grid(columns: 1, align: center, row-gutter: 6pt,
    [#text(weight: "bold", codigo(simbolo, tam: 15pt, color: kit-importante)) #h(2pt) #text(11.5pt, weight: "bold", nombre)],
    etiqueta(regla, tam: 9.5pt),
    line(length: 100%, stroke: 0.6pt + luma(200)),
    grid(columns: 3, column-gutter: 5pt, row-gutter: 5pt, align: (right + horizon, center + horizon, left + horizon),
      ..filas.pos().map(((cuenta, v)) => (cuenta, flecha(largo: 0.5cm), celda(v))).flatten()),
  )
  let no(a) = ([#op("!")#codigo(repr(a))], not a)
  let dos(simbolo, a, b, v) = ([#codigo(repr(a)) #op(simbolo) #codigo(repr(b))], v)
  let casos = ((true, true), (true, false), (false, true), (false, false))
  figure(kind: image,
    caption: [Los tres operadores y todos sus resultados.],
    grid(columns: 3, column-gutter: 0.9cm, align: top,
      columna("!", [«no»], [le da la vuelta], no(true), no(false)),
      columna("&&", [«y»], [hacen falta los dos], ..casos.map(((a, b)) => dos("&&", a, b, a and b))),
      columna("||", [«o»], [basta con uno], ..casos.map(((a, b)) => dos("||", a, b, a or b))),
    ))
}

// Cómo se reparte 129 408 (el 🦀) en 4 casilleros: dividir entre 256 y guardar lo que sobra.
// En escalera: lo que sobra en cada división queda justo encima de su casillero,
// y una flecha lo baja a su sitio.
#let char-por-dentro = {
  let (w, h) = (0.95, 0.6)                 // tamaño de cada casillero
  let x(j) = 4.6 + 1.05 * j                // borde izquierdo de la columna j
  let cx(j) = x(j) + w / 2                 // su centro
  let y-final = 0.6
  let filas = (("129 408 ÷ 256 = 505", "128"), ("505 ÷ 256 = 1", "249"), ("1 ÷ 256 = 0", "1"))
  let azul = kit-dato.darken(5%)
  let caja(j, yc, v, fondo, tinta) = {
    draw.rect((x(j), yc - h / 2), (x(j) + w, yc + h / 2), radius: 0.06, fill: fondo, stroke: none)
    draw.content((cx(j), yc), text(10pt, font: kit-mono, weight: "bold", fill: tinta, v))
  }
  figure(kind: image,
    caption: [El 🦀 es el número 129 408. Se divide entre 256, y lo que sobra en cada división baja a su casillero.],
    canvas(length: 1cm, {
      // arriba: el símbolo y su número de Unicode (cajas a la medida del texto)
      let ficha(cuerpo, borde) = box(fill: white, radius: 3pt, inset: (x: 7pt, y: 4pt), stroke: 0.9pt + borde, cuerpo)
      draw.content((2.35, 4.55), anchor: "east", ficha(codigo("'🦀'", tam: 11pt), luma(190)))
      draw.line((2.5, 4.55), (3.4, 4.55), stroke: 1.2pt + kit-importante, mark: (end: ">", fill: kit-importante, size: 0.18))
      draw.content((3.55, 4.55), anchor: "west", stack(dir: ltr, spacing: 6pt,
        ficha(codigo("129 408", tam: 11pt, color: kit-importante), kit-importante),
        align(horizon, etiqueta([su número en _Unicode_], color: kit-importante, tam: 9.5pt))))
      for (k, (cuenta, resto)) in filas.enumerate() {
        let y = 3.4 - 0.8 * k
        let j = 3 - k                      // la primera división llena el último casillero
        // la primera división empieza con el mismo 129 408 de arriba, con el mismo marco naranja
        let cuenta-vista = if k == 0 {
          [#box(fill: white, radius: 3pt, inset: (x: 4pt, y: 2pt), outset: (y: 1pt), stroke: 0.9pt + kit-importante, codigo("129 408", color: kit-importante)) #codigo("÷ 256 = 505")]
        } else { codigo(cuenta) }
        draw.content((4.4, y), anchor: "east", [#cuenta-vista #std.h(4pt) #etiqueta([sobra])])
        draw.line((4.5, y), (x(j) - 0.08, y), stroke: (paint: luma(190), thickness: 0.7pt, dash: "dotted"))
        caja(j, y, resto, azul, white)
        draw.line((cx(j), y - h / 2 - 0.05), (cx(j), y-final + h / 2 + 0.08),
          stroke: 1pt + azul, mark: (end: ">", fill: azul, size: 0.18))
      }
      caja(0, y-final, "0", kit-gris, rust-dark)
      for (j, v) in ((1, "1"), (2, "249"), (3, "128")) { caja(j, y-final, v, azul, white) }
      // abajo: qué son esos cuatro casilleros
      draw.content(((x(0) + x(3) + w) / 2, y-final - h / 2 - 0.3), etiqueta([los 4 bytes del `char` 🦀], tam: 9pt))
    }))
}

// Tupla frente a array: casilleros de tipos distintos (cada uno con su tipo) frente a una fila
// de iguales (un solo tipo para todos)
#let tupla-y-array = {
  let ancho = 1.3cm
  let celda(v, fondo, borde) = box(width: ancho, height: 0.8cm, radius: 3pt, fill: fondo, stroke: 1pt + borde,
    align(center + horizon, text(10.5pt, font: kit-mono, weight: "bold", v)))
  let dato(v) = celda(v, _fondo-dato, kit-dato)
  let lado(titulo, nombre, celdas, tipos) = grid(columns: 1, align: center, row-gutter: 8pt,
    [#text(12pt, weight: "bold", titulo) #h(3pt) #codigo(nombre, color: kit-contexto)],
    stack(dir: ltr, spacing: 4pt, ..celdas),
    tipos)
  let tipo(t) = codigo(t, color: kit-importante.darken(10%))
  figure(kind: image,
    caption: [En una tupla, cada valor puede tener su propio tipo. En un array, todos tienen el mismo.],
    grid(columns: 2, column-gutter: 1.6cm, align: top,
      lado([Tupla], "jugador",
        (dato("25"), celda("'A'", oro.lighten(70%), oro-oscuro), celda("true", kit-gris, kit-contexto)),
        stack(dir: ltr, spacing: 4pt, ..("i32", "char", "bool").map(t => box(width: ancho, align(center, tipo(t)))))),
      lado([Array], "notas",
        ("7", "9", "10", "8").map(dato),
        stack(spacing: 4pt,
          box(width: 4 * ancho + 12pt, height: 5pt, stroke: (left: 1pt + kit-contexto, right: 1pt + kit-contexto, bottom: 1pt + kit-contexto)),
          align(center, tipo("i32")))),
    ))
}

// Desestructurar: cada valor de la tupla baja con una flecha a su variable.
#let desestructurar = {
  let valores = (("25", _fondo-dato, kit-dato, "edad"), ("'A'", oro.lighten(70%), oro-oscuro, "letra"), ("true", kit-gris, kit-contexto, "activo"))
  let (w, h) = (1.4, 0.65)
  let x(j) = 0.4 + 1.8 * j
  figure(kind: image,
    caption: [`let (edad, letra, activo) = jugador;` saca cada valor a su propia variable, en orden.],
    canvas(length: 1cm, {
      draw.content((x(0) - 0.3, 2.0), anchor: "east", codigo("jugador", tam: 10pt, color: kit-contexto))
      for (j, (v, fondo, c, nombre)) in valores.enumerate() {
        draw.rect((x(j), 2.0 - h / 2), (x(j) + w, 2.0 + h / 2), radius: 0.06, fill: fondo, stroke: 1pt + c)
        draw.content((x(j) + w / 2, 2.0), text(10pt, font: kit-mono, weight: "bold", v))
        draw.line((x(j) + w / 2, 2.0 - h / 2 - 0.05), (x(j) + w / 2, 0.75),
          stroke: 1pt + c, mark: (end: ">", fill: c, size: 0.18))
        draw.rect((x(j) - 0.05, 0.55 - h / 2), (x(j) + w + 0.05, 0.55 + h / 2), radius: 0.06, fill: white, stroke: 0.9pt + c)
        draw.content((x(j) + w / 2, 0.55), codigo(nombre, tam: 9pt))
      }
    }))
}

// Cambiar un valor: el array antes y después; solo cambia la casilla [2].
#let cambiar-valor = {
  let nuevo = 2
  let celda(v, fondo, borde) = box(width: 1.3cm, height: 0.8cm, radius: 3pt, fill: fondo, stroke: borde,
    align(center + horizon, text(10.5pt, font: kit-mono, weight: "bold", v)))
  let fila(nombre, valores, resaltar) = (
    align(right, etiqueta(nombre, color: kit-contexto)),
    ..valores.enumerate().map(((i, v)) => if resaltar and i == nuevo {
      celda(v, oro.lighten(70%), 1.6pt + oro-oscuro)
    } else { celda(v, _fondo-dato, 1pt + kit-dato) }),
    [],
  )
  figure(kind: image,
    caption: [`puntos[2]` es el tercer valor, porque se cuenta desde 0. Los demás no cambian.],
    grid(columns: 6, column-gutter: (10pt, 4pt, 4pt, 4pt, 10pt), row-gutter: 5pt, align: center + horizon,
      [], ..range(4).map(i => codigo("[" + str(i) + "]", tam: 8.5pt,
        color: if i == nuevo { oro-oscuro.darken(35%) } else { kit-contexto })), [],
      ..fila([antes], ("1", "2", "3", "4"), false),
      [], [], [], text(13pt, fill: oro-oscuro.darken(35%), weight: "bold", sym.arrow.b),
      grid.cell(colspan: 2, align: left + horizon, codigo("puntos[2] = 99", tam: 9pt, color: oro-oscuro.darken(35%))),
      ..fila([después], ("1", "2", "99", "4"), true),
    ))
}

// Salirse del array: notas tiene las casillas 0 a 3; la [5] no existe.
#let fuera-de-rango = {
  let ancho = 1.3cm
  let columna(i, v, color, trazo, fondo) = stack(spacing: 4pt,
    align(center, codigo("[" + i + "]", tam: 8.5pt, color: color)),
    box(width: ancho, height: 0.8cm, radius: 3pt, fill: fondo, stroke: trazo,
      align(center + horizon, text(10.5pt, font: kit-mono, weight: "bold", fill: if fondo == white { color } else { rust-dark }, v))))
  figure(kind: image,
    caption: [Pedir `notas[5]` es pedir algo que no existe.],
    grid(columns: 3, column-gutter: 16pt, align: bottom,
      stack(dir: ltr, spacing: 4pt, ..("7", "9", "10", "8").enumerate().map(((i, v)) =>
        columna(str(i), v, kit-contexto, 1pt + kit-dato, _fondo-dato))),
      columna("5", "?", kit-error, (paint: kit-error, thickness: 1pt, dash: "dashed"), white),
      box(height: 0.8cm, align(horizon, [#icono(false) #etiqueta([no existe], color: kit-error)])),
    ))
}
