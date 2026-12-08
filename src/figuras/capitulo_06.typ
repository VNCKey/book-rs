// Figuras del capítulo 6: Tipos de datos (hechas con el kit)
#import "/src/config/tema.typ": *
#import "kit.typ": *

// Un tipo es el tamaño del casillero: u8 = 1 byte … u64 = 8 bytes
#let tamanos = figure(kind: image,
  caption: [Cada tipo ocupa un número fijo de casilleros (bytes). Más casilleros, números más grandes.],
  grid(columns: (auto, auto, auto), column-gutter: 12pt, row-gutter: 7pt, align: (right + horizon, left + horizon, left + horizon),
    ..(("u8", 1, [1 byte: hasta 255]),
       ("u16", 2, [2 bytes: hasta 65 535]),
       ("u32", 4, [4 bytes: hasta unos 4 mil millones]),
       ("u64", 8, [8 bytes: un número de 20 cifras])).map(((t, n, idea)) => (
      codigo(t, tam: 10.5pt, color: kit-importante),
      stack(dir: ltr, spacing: 2.5pt, ..range(n).map(_ => casillero("", tono: kit-dato.lighten(35%), ancho: 0.5cm))),
      etiqueta(idea, tam: 9.5pt),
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
#let reglas-enteros = figure(kind: image,
  caption: [`u8` e `i8` ocupan un byte y guardan 256 valores. `i8` usa la mitad para los negativos.],
  grid(columns: (auto, 9.5cm), column-gutter: 10pt, row-gutter: 6pt, align: (right + top, left),
    codigo("u8", tam: 10.5pt, color: kit-importante), regla("0", "255", color: kit-dato),
    codigo("i8", tam: 10.5pt, color: kit-importante), regla("−128", "127", color: kit-dato, marcas: ((0.5, "0"),)),
  ))

// Desbordamiento: un u8 que ya vale 255 no tiene sitio para 256
#let desborde = figure(kind: image,
  caption: [Como un cuentakilómetros: después de 255 no queda sitio. Rust no deja que pase en silencio.],
  grid(columns: (auto, auto, auto, auto, auto), column-gutter: 8pt, align: horizon,
    casillero("254", ancho: 1.1cm), flecha(t: [+1], largo: 1cm),
    casillero("255", ancho: 1.1cm), flecha(t: [+1], largo: 1cm),
    grid(row-gutter: 6pt,
      box(stroke: 0.9pt + kit-error, radius: 4pt, inset: (x: 7pt, y: 5pt),
        [#codigo("cargo run", color: kit-error) #etiqueta([: se detiene y avisa], color: kit-error, tam: 9.5pt)]),
      box(stroke: 0.9pt + kit-contexto, radius: 4pt, inset: (x: 7pt, y: 5pt),
        [#codigo("--release", color: kit-contexto) #etiqueta([: vuelve a 0], tam: 9.5pt)]),
    ),
  ))

// f32 y f64: más casilleros, más cifras exactas
#let tamanos-decimales = figure(kind: image,
  caption: [Los dos tipos de decimales. `f64` ocupa el doble y guarda el doble de cifras exactas.],
  grid(columns: (auto, auto, auto), column-gutter: 12pt, row-gutter: 7pt, align: (right + horizon, left + horizon, left + horizon),
    ..(("f32", 4, [4 bytes: unas 7 cifras exactas]),
       ("f64", 8, [8 bytes: unas 15 cifras exactas (el que Rust elige solo)])).map(((t, n, idea)) => (
      codigo(t, tam: 10.5pt, color: kit-importante),
      stack(dir: ltr, spacing: 2.5pt, ..range(n).map(_ => casillero("", tono: kit-dato.lighten(35%), ancho: 0.5cm))),
      etiqueta(idea, tam: 9.5pt),
    )).flatten(),
  ))

// Tablas de verdad de !, && y ||: verde = true, rojo = false
#let tablas-verdad = {
  let celda(v) = box(width: 1.15cm, height: 0.6cm, radius: 3pt,
    fill: if v { kit-bien.lighten(80%) } else { kit-error.lighten(85%) },
    align(center + horizon, codigo(if v { "true" } else { "false" }, tam: 8.5pt,
      color: if v { kit-bien.darken(10%) } else { kit-error })))
  let cabeza(t) = align(center + horizon, codigo(t, tam: 8.5pt, color: kit-contexto))
  // tabla 2×2: filas = lado izquierdo, columnas = lado derecho
  let tabla(op, nombre, f) = stack(spacing: 5pt,
    align(center, [#codigo(op, tam: 11pt, color: kit-importante) #etiqueta(nombre, tam: 9pt)]),
    grid(columns: (auto, 1.15cm, 1.15cm), gutter: 3pt, align: horizon,
      [], cabeza("true"), cabeza("false"),
      cabeza("true"), celda(f(true, true)), celda(f(true, false)),
      cabeza("false"), celda(f(false, true)), celda(f(false, false)),
    ))
  let no = stack(spacing: 5pt,
    align(center, [#codigo("!", tam: 11pt, color: kit-importante) #etiqueta([«no»], tam: 9pt)]),
    grid(columns: (auto, 1.15cm), gutter: 3pt, align: horizon,
      [], [],
      cabeza("!true"), celda(false),
      cabeza("!false"), celda(true),
    ))
  figure(kind: image,
    caption: [Verde es `true` y rojo es `false`. `&&` solo da verde si los dos lados lo son; `||`, si al menos uno lo es.],
    grid(columns: 3, column-gutter: 1cm, align: bottom,
      no,
      tabla("&&", [«y»], (a, b) => a and b),
      tabla("||", [«o»], (a, b) => a or b),
    ))
}
