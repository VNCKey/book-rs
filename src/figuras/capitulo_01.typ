// Figuras del capítulo 1
#import "@preview/fletcher:0.5.8": diagram, node, edge
#import "/src/config/tema.typ": *
#import "/src/componentes/tarjetas.typ": tarjeta, tarjetas
#import "kit.typ": pildora, icono
#import "@preview/cetz:0.3.4": canvas, draw

#let linea-del-tiempo = figure(
  caption: [De mover cables a cuidar la memoria.],
  diagram(
    spacing: (0pt, 11pt),
    node-corner-radius: 4pt,
    edge-stroke: 1pt + rust-mid,
    ..(
      ([ENIAC], [se programaba moviendo cables]),
      ([Ensamblador], [palabras cortas en vez de cables]),
      ([Fortran (1957)], [casi como fórmulas de matemáticas]),
      ([C (1972)], [rápido, pero la memoria la cuidas tú]),
      ([Rust], [rápido, y el compilador cuida la memoria]),
    ).enumerate().map(((i, (nombre, idea))) => {
      // grises cada vez más oscuros = avance; naranja = Rust
      let ultimo = i == 4
      let fondo = (luma(244), luma(228), luma(209), noche.lighten(18%), rust-orange).at(i)
      let tinta = if i < 3 { rust-dark } else { white }
      node((0, i), width: 6.4cm, inset: 6pt, fill: fondo, {
        set par(justify: false, leading: 0.4em)
        set text(11pt, fill: tinta)
        text(weight: "bold", nombre)
        linebreak()
        text(10pt, idea)
      })
    }),
    ..range(4).map(i => edge((0, i), (0, i + 1), "-|>")),
  ),
)

// ── ¿Cómo funciona una computadora? ───────────────────────────
// Todas caben en media página (una columna, unos 8 cm).

// casilla cuadrada reutilizable
#let _casilla(contenido, fondo: luma(238), tinta: rust-dark, borde: none, ancho: 0.78cm) = box(
  width: ancho, height: ancho, radius: 3pt, fill: fondo, stroke: borde,
  align(center + horizon, text(11pt, weight: "bold", fill: tinta, contenido)),
)

// corchete horizontal con una etiqueta debajo
#let _corchete(etiqueta, color: rust-mid) = {
  box(width: 100%, height: 5pt, stroke: (left: 1pt + color, right: 1pt + color, bottom: 1pt + color))
  v(-2pt)
  align(center, text(9.5pt, fill: color, etiqueta))
}



// 2. procesador, memoria y disco, como una cocina: despensa → mesa → cocinero.
// Cada pieza con su dibujo (la analogía), su nombre real y lo que la caracteriza.
#let tres-piezas = {
  let alto = 4.4cm
  // dibujos propios, de línea, en el color de cada pieza (sin emojis)
  let trazo(c) = (paint: c, thickness: 1.4pt, cap: "round", join: "round")
  // la despensa: un mueble con dos baldosas y tarros
  let despensa(c) = canvas(length: 1cm, {
    import draw: *
    rect((0, 0), (1.5, 1.2), radius: 0.06, stroke: trazo(c))
    line((0, 0.42), (1.5, 0.42), stroke: trazo(c))
    line((0, 0.82), (1.5, 0.82), stroke: trazo(c))
    for (x, y, w, h) in ((0.15, 0.42, 0.3, 0.32), (0.55, 0.42, 0.25, 0.25), (0.95, 0.42, 0.38, 0.3), (0.2, 0.82, 0.45, 0.3), (0.8, 0.82, 0.25, 0.22)) {
      rect((x, y + 0.02), (x + w, y + h), radius: 0.05, fill: c.lighten(55%), stroke: none)
    }
  })
  // la mesa, vista un poco desde arriba: tablero con grosor, cuatro patas, un plato, un vaso y un tenedor
  let mesa(c) = canvas(length: 1cm, {
    import draw: *
    let t = trazo(c)
    // patas de atrás (más cortas, detrás del tablero)
    line((0.42, 0.62), (0.42, 0.18), stroke: (paint: c.lighten(30%), thickness: 1.2pt, cap: "round"))
    line((1.38, 0.62), (1.38, 0.18), stroke: (paint: c.lighten(30%), thickness: 1.2pt, cap: "round"))
    // tablero: la superficie en perspectiva y su canto
    line((0.0, 0.62), (1.8, 0.62), (1.5, 1.12), (0.3, 1.12), close: true, fill: c.lighten(82%), stroke: t)
    rect((0.0, 0.5), (1.8, 0.62), fill: c.lighten(45%), stroke: t)
    // patas de delante
    line((0.12, 0.5), (0.12, -0.05), stroke: t)
    line((1.68, 0.5), (1.68, -0.05), stroke: t)
    // sobre la mesa: plato, vaso y tenedor
    circle((0.88, 0.86), radius: (0.34, 0.11), fill: white, stroke: (paint: c, thickness: 1pt))
    circle((0.88, 0.87), radius: (0.18, 0.055), fill: none, stroke: (paint: c.lighten(30%), thickness: 0.7pt))
    rect((1.3, 0.8), (1.44, 1.15), radius: 0.02, fill: c.lighten(55%), stroke: (paint: c, thickness: 0.9pt))
    line((0.36, 0.74), (0.44, 1.0), stroke: (paint: c, thickness: 0.9pt, cap: "round"))
  })
  // el cocinero: busto con su gorro, la cara y el pañuelo al cuello
  let cocinero(c) = canvas(length: 1cm, {
    import draw: *
    let t = trazo(c)
    let piel = c.lighten(88%)
    // hombros y chaqueta
    arc((1.55, 0.0), start: 0deg, stop: 180deg, radius: (0.6, 0.42), fill: white, stroke: t, mode: "CLOSE")
    // botones de la chaqueta
    for y in (0.12, 0.26) { circle((0.95, y), radius: 0.035, fill: c, stroke: none) }
    // pañuelo
    line((0.78, 0.4), (1.12, 0.4), (0.95, 0.24), close: true, fill: c, stroke: none)
    // cabeza
    circle((0.95, 0.66), radius: 0.24, fill: piel, stroke: t)
    // ojos y sonrisa
    circle((0.87, 0.69), radius: 0.025, fill: c, stroke: none)
    circle((1.03, 0.69), radius: 0.025, fill: c, stroke: none)
    arc((0.87, 0.6), start: 200deg, stop: 340deg, radius: 0.085, stroke: (paint: c, thickness: 0.9pt, cap: "round"))
    // gorro: tres bollos y la banda
    let bollos = ((0.72, 1.12, 0.17), (1.18, 1.12, 0.17), (0.95, 1.24, 0.21))
    for (x, y, r) in bollos { circle((x, y), radius: r, fill: none, stroke: t) }
    for (x, y, r) in bollos { circle((x, y), radius: r - 0.03, fill: white, stroke: none) }
    rect((0.74, 0.88), (1.16, 1.12), fill: white, stroke: none)
    line((0.72, 1.12), (0.74, 0.88), (1.16, 0.88), (1.18, 1.12), stroke: t)
  })
  // filas fijas: dibujo, nombre, papel y descripción quedan a la misma altura en las tres
  let pieza(dibujo, nombre, papel, idea, color) = box(width: 4.1cm, height: alto, radius: 6pt,
    fill: color.lighten(90%), stroke: 0.8pt + color.lighten(30%), inset: (x: 8pt, y: 10pt),
    grid(columns: 1fr, rows: (1.25cm, auto, auto, auto), row-gutter: 5pt, align: center + horizon,
      dibujo,
      text(12pt, weight: "bold", fill: color.darken(20%), nombre),
      text(9.5pt, style: "italic", fill: rust-mid, papel),
      align(center + top, { set par(justify: false, leading: 0.45em); text(9pt, fill: rust-dark, idea) }),
    ))
  // flecha centrada en la altura de las cajas, con su texto encima
  let paso(t) = box(width: 1.9cm, height: alto, align(center + horizon, stack(spacing: 4pt,
    text(8pt, fill: rust-mid, t),
    canvas(length: 1cm, draw.line((0, 0), (1.3, 0), stroke: 1.2pt + rust-mid, mark: (end: ">", fill: rust-mid, size: 0.2))),
    hide(text(8pt, t)))))
  figure(
    kind: image,
    caption: [La cocina de tu computadora. Un programa espera en la despensa; al abrirlo, pasa a la mesa, y el cocinero lo sigue paso a paso. Cuanto más cerca del cocinero, más rápido; cuanto más lejos, más espacio.],
    stack(spacing: 9pt,
      grid(columns: 5, align: horizon,
        pieza(despensa(luma(110)), [Disco], [la despensa], [Lo guarda todo, aunque apagues. Enorme, pero lento.], luma(110)),
        paso[al abrir\ el programa],
        pieza(mesa(azul), [Memoria RAM], [la mesa], [Lo que se usa ahora. Rápida, pero se borra al apagar.], azul),
        paso[el cocinero\ lo usa],
        pieza(cocinero(rust-orange), [Procesador], [el cocinero], [Hace los cálculos. Rapidísimo, con muy poco espacio.], rust-orange),
      ),
      // una sola regla debajo: hacia la izquierda, más espacio; hacia la derecha, más rápido
      box(width: 3 * 4.1cm + 2 * 1.9cm, grid(columns: (auto, 1fr, auto), column-gutter: 6pt, align: horizon,
        text(8.5pt, fill: rust-mid)[más espacio],
        layout(tam => canvas(length: 1pt, draw.line((0, 0), (tam.width / 1pt, 0), stroke: 1pt + rust-mid.lighten(20%),
          mark: (start: ">", end: ">", fill: rust-mid.lighten(20%), size: 6)))),
        text(8.5pt, fill: rust-mid)[más rápido],
      )),
    ),
  )
}

// 3. la memoria: una fila enorme de casilleros, cada uno con su dirección.
// «Hola» ocupa cuatro casilleros seguidos (azul, sus números de la tabla ASCII); el 30, uno solo (naranja).
// La CPU va directa a una dirección: flecha dibujada en escuadra. Los extremos se difuminan: la fila sigue.
#let casilleros = {
  import "kit.typ": etiqueta, codigo
  figure(
    kind: image,
    caption: [La memoria es una fila enorme de casilleros con dirección. «Hola» ocupa cuatro, una letra en cada uno, con su número de la tabla ASCII; el 30, uno solo. El procesador va directo a la dirección que necesita.],
    canvas(length: 1cm, {
      import draw: *
      let datos = (0, 7, 72, 111, 108, 97, 30, 0, 255, 12)
      let paso = 1.2
      let lado = 1.05
      let x(i) = i * paso
      for (i, d) in datos.enumerate() {
        let hola = i >= 2 and i <= 5
        let numero = i == 6
        let borde = i == 0 or i == 9
        let fondo = if hola { azul.lighten(80%) } else if numero { rust-orange } else { luma(238) }
        let tinta = if numero { white } else if hola { azul.darken(25%) } else { rust-mid }
        let op = if borde { 65% } else { 0% }
        rect((x(i), 0), (x(i) + lado, lado), radius: 0.08, fill: fondo.transparentize(op),
          stroke: if hola { 1pt + azul } else { none })
        content((x(i) + lado / 2, lado / 2), text(12pt, weight: "bold", fill: tinta.transparentize(op), str(d)))
        content((x(i) + lado / 2, lado + 0.22), codigo(str(1000 + i), tam: 8pt, color: luma(150).transparentize(op)))
      }
      content((-0.35, lado / 2), anchor: "east", text(14pt, fill: luma(190))[⋯])
      content((x(9) + lado + 0.35, lado / 2), anchor: "west", text(14pt, fill: luma(190))[⋯])
      // «Hola»: una llave bajo sus cuatro casilleros, con las letras
      let (h0, h1) = (x(2), x(5) + lado)
      for (k, l) in ("H", "o", "l", "a").enumerate() {
        content((x(2 + k) + lado / 2, -0.25), text(10pt, weight: "bold", fill: azul.darken(20%), l))
      }
      line((h0, -0.5), (h0, -0.6), (h1, -0.6), (h1, -0.5), stroke: 1pt + azul)
      content(((h0 + h1) / 2, -0.75), anchor: "north", etiqueta(tam: 9pt, color: azul.darken(20%))[«Hola»: 4 casilleros])
      // el 30: un solo casillero
      line((x(6) + lado / 2, -0.12), (x(6) + lado / 2, -0.62), stroke: 1pt + rust-orange)
      content((x(6) + lado / 2 - 0.12, -0.75), anchor: "north-west", etiqueta(tam: 9pt, color: rust-orange)[un número: 1 casillero])
      // la CPU va directo a la 1002
      let cy = lado + 1.05
      rect((-1.95, cy - 0.32), (-0.85, cy + 0.32), radius: 0.08, fill: rust-orange, stroke: none)
      content((-1.4, cy), text(9pt, weight: "bold", fill: white)[CPU])
      line((-0.85, cy), (x(2) + lado / 2, cy), (x(2) + lado / 2, lado + 0.45),
        stroke: (paint: rust-orange, thickness: 1.3pt, join: "round"), mark: (end: "stealth", fill: rust-orange, scale: 0.8))
      content(((-0.85 + x(2) + lado / 2) / 2, cy + 0.08), anchor: "south", etiqueta(tam: 8.5pt)[va directo a la 1002])
    }),
  )
}

// 4. desbordamiento de búfer: 10 letras en 8 casilleros pisan el permiso «¿puede entrar?».
// Dos fotos (antes y después) con el límite del espacio reservado marcado entre las dos zonas.
#let desbordamiento = figure(
  kind: image,
  caption: [Antes: 8 casilleros para la contraseña y, al lado, el permiso: «NO». En C, el atacante escribe 10 letras; las 8 primeras caben, pero las 2 que sobran cruzan el límite y cambian NO por SÍ. En Rust, las 2 que sobran no entran: el programa se detiene y el permiso sigue diciendo NO.],
  {
    let rojo = rgb("#B3261E")
    let verde = rgb("#2E7D5B")
    let ancho = 0.7cm
    let c(l, fondo: luma(238), tinta: rust-dark, borde: none) = _casilla(l, ancho: ancho, fondo: fondo, tinta: tinta, borde: borde)
    // el límite: una raya discontinua entre la contraseña y el permiso
    let limite = align(center, line(angle: 90deg, length: ancho, stroke: (paint: rojo, thickness: 1pt, dash: "dashed")))
    let n = 14
    let titulo(t) = grid.cell(colspan: n, align(left, text(9pt, weight: "bold", fill: rust-mid, t)))
    let llave(k, t, color) = grid.cell(colspan: k, _corchete(color: color, t))
    let nota(bien, t) = grid.cell(colspan: n, align(left, pildora(bien, t)))
    let hueco = grid.cell(colspan: n, v(4pt))
    // las letras que no entran: fuera de la fila, en gris discontinuo
    let fuera(l) = box({
      _casilla(l, ancho: ancho, fondo: white, tinta: luma(150),
        borde: (paint: luma(150), thickness: 0.8pt, dash: "dashed"))
      // un icono ✗ dibujado en la esquina: rechazada (la letra se sigue leyendo)
      place(top + right, dx: 4pt, dy: -4pt, icono(false, tam: 9pt))
    })
    grid(
      columns: (ancho,) * 8 + (10pt,) + (ancho,) * 2 + (14pt,) + (ancho,) * 2,
      column-gutter: 2pt,
      row-gutter: 5pt,
      // ── antes
      titulo[1. Antes],
      ..range(8).map(_ => c("", fondo: rust-orange.lighten(88%), borde: 0.7pt + rust-orange.lighten(30%))), limite,
      c("N", fondo: verde, tinta: white), c("O", fondo: verde, tinta: white), [], [], [],
      llave(8, [contraseña: 8 casilleros], rust-orange), [], llave(2, [permiso], verde), [], [], [],
      // ── en C
      hueco,
      titulo[2. En C, el atacante escribe 10 letras: `AAAAAAAASÍ`],
      ..range(8).map(_ => c("A", fondo: rust-orange.lighten(65%))), limite,
      c("S", fondo: rojo, tinta: white), c("Í", fondo: rojo, tinta: white), [], [], [],
      llave(8, [8 letras: caben], rust-orange), [], llave(2, [2 de más], rojo), [], [], [],
      nota(false, [El permiso dice SÍ: el programa cree que puede entrar]),
      // ── en Rust
      hueco,
      titulo[3. En Rust, las mismas 10 letras],
      ..range(8).map(_ => c("A", fondo: rust-orange.lighten(65%))), limite,
      c("N", fondo: verde, tinta: white), c("O", fondo: verde, tinta: white), [],
      fuera("S"), fuera("Í"),
      llave(8, [8 letras: caben], rust-orange), [], llave(2, [no se toca], verde), [], llave(2, [no entran], rojo),
      nota(true, [Rust se detiene: el permiso sigue diciendo NO]),
    )
  },
)

// Logo oficial de Rust (rust-lang.org, sin modificar) sobre la bandera de Perú: rojo, blanco, rojo.
#let rust-peru(tam: 6cm) = {
  let rojo-peru = rgb("#D91023")
  box(width: tam, height: tam, clip: true, radius: 4pt, {
    grid(columns: (1fr, 1fr, 1fr), rows: tam, fill: (x, _) => if x == 1 { white } else { rojo-peru }, [], [], [])
    // el centro del engranaje en blanco, como en la imagen original
    place(center + horizon, circle(radius: tam * 0.34, fill: white))
    place(center + horizon, image("/src/assets/rust-logo.svg", width: tam * 0.98))
  })
}

// Una hoja de código vista de lejos: barras de colores con sangría, como un «si… / si no…».
// Se reconoce como código sin tener que leer nada. Se dibuja dentro de un canvas de cetz.
#let hoja-codigo(ancho, alto) = {
  import draw: *
  let d = 0.2 * ancho      // la esquina doblada
  line((0, 0), (0, alto), (ancho - d, alto), (ancho, alto - d), (ancho, 0), close: true, fill: white, stroke: 0.8pt + rust-mid)
  let clave = rust-orange          // palabras como «si» o «si no»
  let dato = azul
  let resto = luma(185)
  // (sangría, [(largo, color), …]) por línea
  let lineas = (
    (0, ((0.16, clave), (0.4, resto))),
    (1, ((0.22, dato), (0.24, resto))),
    (1, ((0.42, resto),)),
    (0, ((0.26, clave),)),
    (1, ((0.18, dato), (0.3, resto))),
  )
  let paso = (alto - 0.3) / (lineas.len() + 0.2)
  let grosor = calc.min(2.4pt, paso * 0.4cm)
  for (n, (sangria, trozos)) in lineas.enumerate() {
    let y = alto - 0.22 - (n + 0.5) * paso
    let x = 0.13 * ancho + sangria * 0.14 * ancho
    for (largo, color) in trozos {
      let l = largo * ancho
      line((x, y), (x + l, y), stroke: (paint: color, thickness: grosor, cap: "round"))
      x += l + 0.06 * ancho
    }
  }
}

// Las tres virtudes de Rust: rápido, seguro y concurrente (el trío clásico del lenguaje).
// Mismo diseño que la cocina (cajas paralelas con filas fijas); cada una con un dibujo pequeño hecho con cetz.
#let tres-virtudes = {
  import "kit.typ": codigo, icono
  let verde = rgb("#2E7D5B")
  let rojo = rgb("#B3261E")
  let fino = 0.8pt + rust-mid
  // rápido: tu programa pasa directo al procesador, sin nadie en medio
  let dibujo-rapido = canvas(length: 1cm, {
    import draw: *
    hoja-codigo(0.85, 1.1)
    line((1.05, 0.55), (1.85, 0.55), stroke: 1.2pt + rust-mid, mark: (end: ">", fill: rust-mid, size: 0.18))
    for k in (0.25, 0.55, 0.85) {
      line((2.05, k), (2.05 + 1.1, k), stroke: 1pt + rust-mid)
    }
    for k in (2.3, 2.6, 2.9) { line((k, -0.05), (k, 1.15), stroke: 1pt + rust-mid) }
    rect((2.15, 0.1), (3.05, 1.0), radius: 0.06, fill: rust-orange, stroke: none)
    content((2.6, 0.55), text(7.5pt, weight: "bold", fill: white)[CPU])
  })
  // seguro: lo que no cabe no pisa al vecino
  let dibujo-seguro = canvas(length: 1cm, {
    import draw: *
    for k in range(3) {
      rect((k * 0.5, 0.3), (k * 0.5 + 0.44, 0.74), radius: 0.05, fill: rust-orange.lighten(65%), stroke: none)
      content((k * 0.5 + 0.22, 0.52), codigo("A", tam: 8pt))
    }
    line((1.55, 0.1), (1.55, 0.95), stroke: (paint: rojo, thickness: 1pt, dash: "dashed"))
    for k in range(2) {
      rect((1.7 + k * 0.5, 0.3), (1.7 + k * 0.5 + 0.44, 0.74), radius: 0.05, fill: verde, stroke: none)
      content((1.7 + k * 0.5 + 0.22, 0.52), text(8pt, weight: "bold", fill: white, ("N", "O").at(k)))
    }
    content((1.55, 1.15), icono(false, tam: 9pt))
  })
  // concurrente: dos cocineros y un plato. El 1 lo está usando; el 2 espera su turno.
  let dibujo-concurrente = canvas(length: 1cm, {
    import draw: *
    let cocinero(x, n) = {
      circle((x, 0.55), radius: 0.24, fill: azul, stroke: none)
      content((x, 0.55), text(8pt, weight: "bold", fill: white, n))
      content((x, 0.12), text(7pt, fill: rust-mid)[cocinero])
    }
    cocinero(0, "1")
    cocinero(3.2, "2")
    // el plato
    circle((1.6, 0.55), radius: 0.28, fill: white, stroke: 1pt + luma(150))
    circle((1.6, 0.55), radius: 0.17, fill: none, stroke: 0.6pt + luma(190))
    content((1.6, 0.12), text(7pt, fill: rust-mid)[plato])
    // el 1 lo usa
    line((0.3, 0.55), (1.25, 0.55), stroke: 1.2pt + rust-mid, mark: (end: ">", fill: rust-mid, size: 0.16))
    content((0.78, 0.82), text(7pt, weight: "bold", fill: rust-dark)[lo usa])
    // el 2 espera: se queda antes del plato
    line((2.9, 0.55), (2.2, 0.55), stroke: (paint: luma(140), thickness: 0.8pt, dash: "dashed"), mark: (end: ">", fill: luma(140), size: 0.14))
    line((2.05, 0.35), (2.05, 0.75), stroke: 1.2pt + rust-mid)
    content((2.55, 0.82), text(7pt, fill: rust-mid)[espera])
  })
  let virtud(dibujo, nombre, ingles, idea, color) = box(width: 100%, height: 3.9cm, radius: 6pt,
    fill: color.lighten(90%), stroke: 0.8pt + color.lighten(30%), inset: (x: 8pt, y: 10pt),
    grid(columns: 1fr, rows: (1.35cm, auto, auto, auto), row-gutter: 5pt, align: center + horizon,
      dibujo,
      text(12pt, weight: "bold", fill: color.darken(20%), nombre),
      text(9pt, style: "italic", fill: rust-mid, ingles),
      align(center + top, { set par(justify: false, leading: 0.45em); text(9pt, fill: rust-dark, idea) }),
    ))
  figure(
    kind: image,
    caption: [Las tres virtudes de Rust.],
    grid(columns: (1fr, 1fr, 1fr), column-gutter: 10pt,
      virtud(dibujo-rapido, [Rápido], [performance], [Le habla al procesador en su propio idioma, sin pausas para limpiar la memoria.], rust-orange),
      virtud(dibujo-seguro, [Seguro], [safety], [Revisa tu programa antes de que funcione, para que no pise casilleros ajenos.], verde),
      virtud(dibujo-concurrente, [Concurrente], [concurrency], [Varios cocineros a la vez. Si uno está usando un plato, el otro espera su turno: nunca lo agarran los dos.], azul),
    ),
  )
}

// ¿Quién recoge la mesa? Tres formas en una línea de tiempo: antes de empezar | mientras funciona.
#let quien-recoge = {
  import "kit.typ": icono
  let verde = rgb("#2E7D5B")
  let rojo = rgb("#B3261E")
  let x0 = 3.6      // empieza la línea de tiempo
  let xs = 5.4      // el programa empieza a funcionar
  let x1 = 14.6     // fin
  let alto = 0.5
  figure(
    kind: image,
    caption: [¿Quién recoge la mesa? Java y Python paran a limpiar mientras el programa funciona; en C y C++ lo haces tú y un olvido rompe algo; Rust lo revisa todo antes de empezar, y después no hay pausas.],
    canvas(length: 1cm, {
      import draw: *
      // una fila: nombre, cómo recoge, y su barra de tiempo
      let fila(y, nombre, como) = {
        content((0, y), anchor: "west", box(width: 3.3cm, {
          set par(leading: 0.35em, spacing: 0.3em)
          text(10pt, weight: "bold", fill: rust-dark, nombre)
          linebreak()
          text(8pt, style: "italic", fill: rust-mid, como)
        }))
      }
      let trabajo(y, a, b, color) = rect((a, y - alto / 2), (b, y + alto / 2), fill: color.lighten(75%), stroke: 0.6pt + color.lighten(20%))
      let pausa(y, a, b) = {
        rect((a, y - alto / 2), (b, y + alto / 2), fill: white, stroke: (paint: luma(120), thickness: 0.8pt, dash: "dashed"))
        content(((a + b) / 2, y), text(7.5pt, fill: luma(80))[pausa])
      }
      // líneas guía: antes / mientras
      line((xs, 3.55), (xs, -0.45), stroke: (paint: rust-mid, thickness: 0.8pt, dash: "dotted"))
      content(((x0 + xs) / 2, 3.75), text(8pt, fill: rust-mid)[antes de empezar])
      content(((xs + x1) / 2, 3.75), text(8pt, fill: rust-mid)[mientras el programa funciona])

      // Java / Python: un ayudante limpia, y la cocina se para sin avisar
      let y = 2.8
      fila(y, [Java, Python], [un ayudante recoge])
      trabajo(y, xs, 7.6, azul)
      pausa(y, 7.6, 8.7)
      trabajo(y, 8.7, 11.9, azul)
      pausa(y, 11.9, 13.0)
      trabajo(y, 13.0, x1, azul)

      // C / C++: recoges tú; un olvido rompe algo
      let y = 1.6
      fila(y, [C, C++], [recoges tú])
      trabajo(y, xs, x1, luma(110))
      content((10.6, y), icono(false, tam: 12pt))
      content((10.6, y - 0.5), text(7.5pt, fill: rojo)[un olvido])

      // Rust: el inspector revisa antes; luego, sin pausas
      let y = 0.4
      fila(y, [Rust], [el inspector revisa antes])
      rect((x0 + 0.2, y - alto / 2), (xs - 0.15, y + alto / 2), fill: rust-orange, stroke: none)
      content(((x0 + 0.2 + xs - 0.15) / 2, y), text(7.5pt, weight: "bold", fill: white)[revisión])
      trabajo(y, xs, x1, verde)
      content((xs + 0.25, y), anchor: "west", icono(true, tam: 11pt))
      content((xs + 0.7, y), anchor: "west", text(7.5pt, fill: verde.darken(30%))[sin pausas: cada plato se recoge justo a tiempo])

      // eje del tiempo
      line((x0, -0.45), (x1 + 0.2, -0.45), stroke: 0.8pt + rust-mid, mark: (end: ">", fill: rust-mid, size: 0.16))
      content((x1 + 0.2, -0.75), anchor: "east", text(8pt, fill: rust-mid)[tiempo])
    }),
  )
}

// Color del compilador: gris pizarra, como la ventana de un editor (el rojo se reserva a los errores)
#let pizarra = rgb("#3D4350")

// El compilador por dentro: 8 pasos, cada uno con un dibujo sin código de Rust.
#let compilador-por-dentro = {
  import "kit.typ": codigo, pildora, icono, kit-error
  let ancho-paso = 2.8cm
  let ficha(x0, x1, y0, y1, t, color: azul) = {
    import draw: *
    rect((x0, y0), (x1, y1), radius: 0.06, fill: color.lighten(80%), stroke: 0.6pt + color.lighten(20%))
    content(((x0 + x1) / 2, (y0 + y1) / 2), codigo(t, tam: 7pt))
  }
  let flecha(a, b) = draw.line(a, b, stroke: 1pt + rust-mid, mark: (end: ">", fill: rust-mid, size: 0.12))
  let num(n) = box(width: 11pt, height: 11pt, circle(radius: 5.5pt, fill: pizarra, stroke: none,
    align(center + horizon, text(7pt, weight: "bold", fill: white, n))))
  // el número va en la esquina; el nombre, centrado y solo
  let paso(n, nombre, ingles, dibujo) = box(width: ancho-paso, height: 3.25cm, radius: 5pt, fill: luma(248),
    stroke: 0.6pt + luma(210), inset: (x: 4pt, top: 15pt, bottom: 6pt), {
    // número del paso: solo texto gris (los círculos ① ② son de los dos grupos, como en la ventana)
    place(top + left, dx: 1pt, dy: -11pt, text(8pt, weight: "bold", fill: luma(140), n))
    grid(columns: 1fr, rows: (1.5cm, 0.75cm, auto), row-gutter: 3pt, align: center + horizon,
      canvas(length: 1cm, dibujo),
      { set par(justify: false, leading: 0.35em); text(8.5pt, weight: "bold", fill: rust-dark, nombre) },
      text(7.5pt, style: "italic", fill: rust-mid, ingles),
    )})
  // 1. agrupa las letras en palabras
  let lexer = {
    import draw: *
    for (k, l) in ("e", "l", "", "g", "a", "t", "o").enumerate() {
      if l != "" {
        rect((0.15 + k * 0.3, 0.95), (0.42 + k * 0.3, 1.25), radius: 0.04, fill: white, stroke: 0.5pt + luma(180))
        content((0.285 + k * 0.3, 1.1), codigo(l, tam: 7pt))
      }
    }
    flecha((1.2, 0.88), (1.2, 0.55))
    ficha(0.35, 0.85, 0.08, 0.45, "el")
    ficha(1.15, 2.0, 0.08, 0.45, "gato")
  }
  // 2. entiende cómo se relacionan: un árbol
  let parser = {
    import draw: *
    line((1.2, 0.95), (0.6, 0.45), stroke: 0.8pt + rust-mid)
    line((1.2, 0.95), (1.85, 0.45), stroke: 0.8pt + rust-mid)
    ficha(0.75, 1.65, 0.92, 1.28, "frase", color: rust-orange)
    ficha(0.05, 1.15, 0.08, 0.45, "el gato")
    ficha(1.45, 2.25, 0.08, 0.45, "come")
  }
  // 3. despliega los atajos: algo corto se convierte en varias líneas
  let macros = {
    import draw: *
    ficha(0.15, 0.6, 0.45, 0.85, "!", color: rust-orange)
    flecha((0.75, 0.65), (1.3, 0.65))
    group({ translate((1.45, 0.05)); hoja-codigo(0.8, 1.15) })
  }
  // 4. no mezcla cosas distintas: un número y un texto no se suman
  let tipos = {
    import draw: *
    ficha(0.1, 0.5, 0.35, 0.75, "3")
    content((0.72, 0.55), codigo("+", tam: 8pt))
    ficha(0.95, 1.75, 0.35, 0.75, "hola", color: rust-orange)
    content((2.1, 0.55), icono(false, tam: 11pt))
  }
  // 5. cuida la memoria: un dueño y un préstamo, sin choques
  let prestamos = {
    import draw: *
    circle((1.2, 0.6), radius: 0.24, fill: white, stroke: 1pt + luma(150))
    circle((1.2, 0.6), radius: 0.14, fill: none, stroke: 0.5pt + luma(190))
    circle((0.25, 0.6), radius: 0.17, fill: azul, stroke: none)
    circle((2.15, 0.6), radius: 0.17, fill: azul.lighten(40%), stroke: none)
    flecha((0.45, 0.6), (0.92, 0.6))
    line((1.95, 0.6), (1.5, 0.6), stroke: (paint: luma(130), thickness: 0.8pt, dash: "dashed"), mark: (end: ">", fill: luma(130), size: 0.1))
    content((0.25, 0.18), text(6.5pt, fill: rust-mid)[dueño])
    content((2.15, 0.18), text(6.5pt, fill: rust-mid)[préstamo])
    content((1.2, 1.12), icono(true, tam: 10pt))
  }
  // 6. optimiza: el mismo resultado con menos pasos
  let optimiza = {
    import draw: *
    for k in range(5) { line((0.15, 0.2 + k * 0.22), (0.75, 0.2 + k * 0.22), stroke: (paint: luma(170), thickness: 2pt, cap: "round")) }
    flecha((0.95, 0.65), (1.45, 0.65))
    for k in range(2) { line((1.65, 0.53 + k * 0.22), (2.25, 0.53 + k * 0.22), stroke: (paint: rgb("#2E7D5B"), thickness: 2pt, cap: "round")) }
  }
  // 7. traduce a ceros y unos
  let traduce = {
    import draw: *
    group({ translate((0.1, 0.12)); hoja-codigo(0.75, 1.05) })
    flecha((0.98, 0.65), (1.42, 0.65))
    rect((1.52, 0.18), (2.32, 1.12), radius: 0.08, fill: azul, stroke: none)
    content((1.92, 0.65), { set par(leading: 0.25em); codigo("0100\n1101", color: white, tam: 7pt) })
  }
  // 8. une las piezas: lo tuyo y lo ya hecho por otros, en un solo archivo
  let enlaza = {
    import draw: *
    rect((0.1, 0.72), (0.7, 1.12), radius: 0.05, fill: rust-orange.lighten(60%), stroke: none)
    rect((0.1, 0.18), (0.7, 0.58), radius: 0.05, fill: luma(200), stroke: none)
    content((0.4, 0.92), text(6pt, fill: rust-dark)[tuyo])
    content((0.4, 0.38), text(6pt, fill: rust-dark)[otros])
    flecha((0.85, 0.65), (1.38, 0.65))
    rect((1.5, 0.12), (2.3, 1.18), radius: 0.06, fill: white, stroke: 0.8pt + rust-mid)
    rect((1.6, 0.68), (2.2, 1.06), radius: 0.04, fill: rust-orange.lighten(60%), stroke: none)
    rect((1.6, 0.24), (2.2, 0.62), radius: 0.04, fill: luma(200), stroke: none)
  }
  let titulo(n, t) = align(left, grid(columns: (auto, auto), column-gutter: 5pt, align: horizon, num(n), text(10pt, weight: "bold", fill: rust-dark, t)))
  box(width: 14.9cm, fill: luma(250), stroke: (paint: luma(150), thickness: 0.7pt, dash: "dashed"), radius: 6pt, inset: 8pt,
    stack(spacing: 7pt,
      titulo("1", [revisa]),
      grid(columns: 5, column-gutter: 0.15cm,
        paso("1", [agrupa en palabras], [lexer], lexer),
        paso("2", [entiende la estructura], [parser], parser),
        paso("3", [despliega los atajos], [macros], macros),
        paso("4", [no mezcla tipos], [type checker], tipos),
        paso("5", [cuida la memoria], [borrow checker], prestamos),
      ),
      titulo("2", [traduce]),
      grid(columns: (auto, auto, auto, 1fr), column-gutter: 0.15cm,
        paso("6", [lo hace más rápido], [optimizer], optimiza),
        paso("7", [lo pasa a ceros y unos], [LLVM], traduce),
        paso("8", [une las piezas], [linker], enlaza),
        // en el hueco libre, separado de los pasos: qué pasa si algo falla al revisar
        pad(left: 0.6cm, box(width: 100%, height: 3.25cm, radius: 5pt, fill: kit-error.lighten(92%),
          stroke: (paint: kit-error.lighten(30%), thickness: 0.8pt, dash: "dashed"), inset: 10pt,
          align(center + horizon, stack(spacing: 10pt,
            icono(false, tam: 16pt),
            text(10.5pt, weight: "bold", fill: kit-error.darken(10%))[¿Algo no cuadra al revisar?],
            { set par(justify: false, leading: 0.6em)
              text(9.5pt, fill: rust-dark)[No se traduce nada. \ Te dice qué falla y dónde.] },
          )))),
      ),
    ))
}

// Qué hace un compilador: tu texto → revisa y traduce → ceros y unos que entiende el procesador.
// Si algo no cuadra, se detiene y te explica qué y dónde.
#let que-es-compilar = {
  import "kit.typ": codigo, pildora, icono
  let alto = 3.3cm
  let caja(titulo, papel, cuerpo, color, oscuro: false) = box(width: 3.9cm, height: alto, radius: 6pt,
    fill: if oscuro { color } else { color.lighten(90%) }, stroke: 0.8pt + color.lighten(30%), inset: (x: 8pt, y: 10pt),
    grid(columns: 1fr, rows: (1.55cm, auto, auto), row-gutter: 5pt, align: center + horizon,
      cuerpo,
      text(12pt, weight: "bold", fill: if oscuro { white } else { color.darken(20%) }, titulo),
      text(9pt, style: "italic", fill: if oscuro { white.darken(15%) } else { rust-mid }, papel),
    ))
  let flecha(t) = box(width: 1.6cm, height: alto, align(center + horizon, stack(spacing: 4pt,
    text(8pt, fill: rust-mid, t),
    canvas(length: 1cm, draw.line((0, 0), (1.1, 0), stroke: 1.2pt + rust-mid, mark: (end: ">", fill: rust-mid, size: 0.2))),
    hide(text(8pt, t)))))
  // el programa ya traducido: ceros y unos dentro de un procesador (el chip, como en «Rápido»)
  let procesador = box(width: 3.9cm, height: alto, align(center + horizon, stack(spacing: 9pt,
    canvas(length: 1cm, {
      import draw: *
      let (a, b) = (0, 2.2)
      for k in (0.45, 0.85, 1.25, 1.65) {
        line((k + 0.05, a - 0.15), (k + 0.05, b + 0.15), stroke: 1pt + rust-mid)
        line((a - 0.15, k + 0.05), (b + 0.15, k + 0.05), stroke: 1pt + rust-mid)
      }
      rect((a, a), (b, b), radius: 0.12, fill: azul, stroke: none)
      rect((a + 0.18, a + 0.18), (b - 0.18, b - 0.18), radius: 0.06, fill: none, stroke: 0.6pt + white.transparentize(50%))
      content((1.1, 1.1), {
        set par(leading: 0.3em)
        codigo("0100\n1000\n0110\n1111", color: white, tam: 8pt)
      })
    }),
    text(12pt, weight: "bold", fill: azul.darken(20%))[Programa],
    text(9pt, style: "italic", fill: rust-mid)[lo entiende el procesador],
  )))
  // el compilador dibujado como lo que es: un programa, con su ventana
  let num(n) = box(width: 11pt, height: 11pt, circle(radius: 5.5pt, fill: pizarra, stroke: none, align(center + horizon, text(7.5pt, weight: "bold", fill: white, n))))
  let flechita = canvas(length: 1cm, draw.line((0, 0), (0.45, 0), stroke: 1pt + rust-dark, mark: (end: ">", fill: rust-dark, size: 0.12)))
  // fondo naranja (la barra) y el cuerpo blanco encima: así la barra queda pegada al borde
  let ventana = box(width: 3.9cm, height: alto, radius: 6pt, stroke: 0.8pt + pizarra, fill: pizarra, clip: true,
    stack(
      // barra de título, como la de cualquier programa: pegada al borde, el nombre centrado en todo el ancho
      box(width: 100%, height: 0.6cm, {
        place(left + horizon, dx: 7pt, stack(dir: ltr, spacing: 3pt, ..range(3).map(_ => circle(radius: 2.5pt, fill: white.transparentize(40%), stroke: none))))
        align(center + horizon, text(9pt, weight: "bold", fill: white)[compilador])
      }),
      // dentro: lo que hace, paso a paso
      box(width: 100%, height: alto - 0.6cm, fill: white, inset: (x: 10pt, top: 9pt), {
        set text(9pt, fill: rust-dark)
        grid(columns: (auto, auto, 1fr), column-gutter: 5pt, row-gutter: 8pt, align: horizon,
          num("1"), [*revisa*], align(right, text(8pt, fill: rust-mid)[las reglas]),
          num("2"), [*traduce*], align(right, stack(dir: ltr, spacing: 3pt, codigo("ab", tam: 7.5pt), flechita, codigo("01", tam: 7.5pt))),
        )
        v(6pt)
        align(center, text(9pt, style: "italic", fill: rust-mid)[el inspector])
      }),
    ))
  figure(
    kind: image,
    caption: [Compilar: el compilador revisa tu texto y, si todo cuadra, lo traduce a ceros y unos. Por dentro son ocho pasos; no hace falta recordarlos, solo saber que la revisión ocurre antes de que el programa exista.],
    stack(spacing: 10pt,
      grid(columns: 5, align: horizon,
        caja([Tu código], [texto que entiendes tú],
          // la misma hoja con líneas que en «Rápido»: tu programa, sin código que aún no conoces
          canvas(length: 1cm, hoja-codigo(1.2, 1.45)), luma(110)),
        flecha[lo lee],
        ventana,
        flecha[si todo\ cuadra],
        procesador,
      ),
      // una sola flecha: de la ventana del compilador a su interior, con un pequeño aire
      // en los dos extremos, como las flechas «lo lee» y «si todo cuadra»
      0.5pt,
      canvas(length: 1cm, {
        import draw: *
        line((7.45, 0.75), (7.45, 0), stroke: 1.2pt + rust-mid, mark: (end: ">", fill: rust-mid, size: 0.2))
        content((7.65, 0.38), anchor: "west", text(8.5pt, style: "italic", fill: rust-mid)[por dentro])
        // ancho completo, para que la flecha quede centrada bajo el compilador
        line((0, 0), (14.9, 0), stroke: none)
      }),
      5pt,
      compilador-por-dentro,
    ),
  )
}

// Un código, muchos destinos: el compilador traduce al idioma de cada procesador (cada «target»).
// Iconos dibujados (sin logos de marcas): computadora, teléfono, navegador y chip.
#let muchos-destinos = {
  import "kit.typ": codigo
  figure(
    kind: image,
    caption: [Un mismo código, muchos destinos. A cada destino se le llama _target_: el compilador traduce al idioma de su procesador. Intel y AMD hablan el mismo idioma, así que un programa sirve para los dos.],
    canvas(length: 1cm, {
      import draw: *
      let gris = rust-mid
      // iconos
      let monitor(x, y) = {
        rect((x - 0.32, y - 0.12), (x + 0.32, y + 0.3), radius: 0.04, fill: white, stroke: 0.9pt + gris)
        line((x, y - 0.12), (x, y - 0.25), stroke: 0.9pt + gris)
        line((x - 0.16, y - 0.27), (x + 0.16, y - 0.27), stroke: 0.9pt + gris)
      }
      let telefono(x, y) = {
        rect((x - 0.17, y - 0.3), (x + 0.17, y + 0.3), radius: 0.06, fill: white, stroke: 0.9pt + gris)
        line((x - 0.05, y - 0.22), (x + 0.05, y - 0.22), stroke: 0.9pt + gris)
      }
      let navegador(x, y) = {
        rect((x - 0.32, y - 0.25), (x + 0.32, y + 0.25), radius: 0.04, fill: white, stroke: 0.9pt + gris)
        line((x - 0.32, y + 0.12), (x + 0.32, y + 0.12), stroke: 0.9pt + gris)
        for k in range(3) { circle((x - 0.24 + k * 0.08, y + 0.185), radius: 0.025, fill: gris, stroke: none) }
      }
      let chip(x, y) = {
        for k in (-0.1, 0.1) {
          line((x + k, y - 0.28), (x + k, y + 0.28), stroke: 0.9pt + gris)
          line((x - 0.28, y + k), (x + 0.28, y + k), stroke: 0.9pt + gris)
        }
        rect((x - 0.2, y - 0.2), (x + 0.2, y + 0.2), radius: 0.03, fill: azul, stroke: none)
      }
      // un destino: nombre del sistema y, debajo, su procesador
      let destino(x, y, sistema, cpu) = {
        rect((x, y - 0.05), (x + 2.05, y + 0.45), radius: 0.08, fill: azul.lighten(88%), stroke: 0.6pt + azul.lighten(30%))
        content((x + 1.025, y + 0.2), text(9pt, weight: "bold", fill: rust-dark, sistema))
        content((x + 1.025, y - 0.25), text(7pt, fill: rust-mid, cpu))
      }
      // tu código y el compilador
      group({ translate((0, 2.35)); hoja-codigo(1.0, 1.25) })
      content((0.5, 2.05), text(8.5pt, weight: "bold", fill: rust-dark)[tu código])
      line((1.2, 3.0), (1.9, 3.0), stroke: 1.2pt + rust-mid, mark: (end: ">", fill: rust-mid, size: 0.16))
      rect((2.0, 2.45), (4.9, 3.55), radius: 0.12, fill: white, stroke: 0.8pt + pizarra)
      rect((2.0, 3.2), (4.9, 3.55), radius: (north: 0.12), fill: pizarra, stroke: none)
      for k in range(3) { circle((2.18 + k * 0.14, 3.375), radius: 0.04, fill: white.transparentize(40%), stroke: none) }
      content((3.55, 3.375), text(8pt, weight: "bold", fill: white)[compilador])
      content((3.45, 2.82), text(8pt, fill: rust-dark)[traduce para cada _target_])
      // abanico: una flecha a cada grupo
      let filas = (5.4, 3.75, 2.1, 0.45)
      for y in filas {
        line((5.0, 3.0), (5.95, y + 0.1), stroke: 1pt + rust-mid, mark: (end: ">", fill: rust-mid, size: 0.14))
      }
      let titulo(y, t) = content((6.45, y - 0.42), anchor: "north", box(width: 1.3cm, align(center, { set par(leading: 0.25em); text(7pt, style: "italic", fill: rust-mid, t) })))
      // computadoras
      monitor(6.45, 5.5)
      titulo(5.4, [computadoras])
      destino(7.6, 5.2, [Linux], [Intel/AMD · ARM])
      destino(9.8, 5.2, [Windows], [Intel/AMD · ARM])
      destino(12.0, 5.2, [macOS], [ARM · Intel])
      // teléfonos
      telefono(6.45, 3.85)
      titulo(3.75, [teléfonos])
      destino(7.6, 3.55, [Android], [ARM])
      destino(9.8, 3.55, [iOS], [ARM])
      // la web
      navegador(6.45, 2.2)
      titulo(2.1, [la web])
      destino(7.6, 1.9, [navegador], [WebAssembly])
      // aparatos pequeños
      chip(6.45, 0.55)
      titulo(0.45, [aparatos \ pequeños])
      destino(7.6, 0.25, [reloj, sensor…], [ARM · RISC-V])
    }),
  )
}

// Popularidad de Rust en el índice TIOBE, mes a mes desde 2015 (cuota en %).
// Datos: la serie de la página de Rust en tiobe.com (tiobe.com/tiobe-index/rust/), descargada en diciembre de 2026.
// Una sola serie: sin leyenda, etiquetas directas solo al principio y al final; todos los años en el eje.
#let serie-tiobe-rust = ((2015.013, 0.04), (2015.094, 0.05), (2015.183, 0.05), (2015.282, 0.07), (2015.366, 0.09), (2015.430, 0.14), (2015.530, 0.12), (2015.597, 0.14), (2015.677, 0.2), (2015.758, 0.2), (2015.849, 0.19), (2015.925, 0.22), (2016.003, 0.19), (2016.086, 0.2), (2016.172, 0.21), (2016.266, 0.19), (2016.347, 0.23), (2016.427, 0.26), (2016.508, 0.24), (2016.597, 0.25), (2016.685, 0.26), (2016.766, 0.3), (2016.844, 0.29), (2016.925, 0.32), (2017.016, 0.31), (2017.102, 0.36), (2017.183, 0.38), (2017.272, 0.37), (2017.347, 0.41), (2017.422, 0.48), (2017.516, 0.46), (2017.586, 0.36), (2017.680, 0.42), (2017.761, 0.41), (2017.863, 0.7), (2017.938, 0.53), (2018.005, 0.23), (2018.102, 0.2), (2018.183, 0.12), (2018.250, 0.13), (2018.347, 0.21), (2018.441, 0.26), (2018.516, 0.27), (2018.583, 0.27), (2018.672, 0.4), (2018.761, 0.28), (2018.852, 0.25), (2018.919, 0.3), (2019.008, 0.36), (2019.097, 0.23), (2019.169, 0.31), (2019.266, 0.34), (2019.341, 0.34), (2019.438, 0.26), (2019.513, 0.34), (2019.594, 0.45), (2019.688, 0.36), (2019.761, 0.36), (2019.839, 0.51), (2019.930, 0.37), (2020.011, 0.39), (2020.091, 0.35), (2020.175, 0.37), (2020.253, 0.52), (2020.336, 0.7), (2020.417, 0.64), (2020.508, 0.7), (2020.586, 0.74), (2020.680, 0.92), (2020.758, 0.68), (2020.839, 0.58), (2020.922, 0.78), (2021.003, 0.61), (2021.097, 0.49), (2021.175, 0.55), (2021.258, 0.49), (2021.336, 0.66), (2021.427, 0.47), (2021.508, 0.49), (2021.589, 0.56), (2021.694, 0.57), (2021.763, 0.53), (2021.847, 0.54), (2021.927, 0.45), (2022.000, 0.5), (2022.086, 0.54), (2022.169, 0.51), (2022.261, 0.44), (2022.339, 0.39), (2022.425, 0.52), (2022.503, 0.42), (2022.586, 0.57), (2022.667, 0.51), (2022.750, 0.7), (2022.833, 0.75), (2022.919, 0.68), (2022.992, 0.61), (2023.083, 0.7), (2023.169, 0.73), (2023.250, 0.63), (2023.336, 0.82), (2023.419, 0.91), (2023.503, 0.89), (2023.591, 0.89), (2023.669, 0.97), (2023.758, 0.91), (2023.836, 0.91), (2023.925, 0.8), (2024.003, 0.79), (2024.086, 1.05), (2024.167, 1.03), (2024.255, 1.03), (2024.333, 0.93), (2024.417, 1.17), (2024.505, 1.18), (2024.583, 1.28), (2024.667, 1.32), (2024.753, 1.45), (2024.833, 1.17), (2024.917, 1.29), (2025.000, 1.16), (2025.083, 1.47), (2025.172, 1.23), (2025.250, 0.96), (2025.336, 0.94), (2025.417, 0.97), (2025.503, 1.01), (2025.586, 1.13), (2025.669, 1.01), (2025.753, 1.19), (2025.833, 1.39), (2025.919, 1.3), (2026.000, 1.51), (2026.083, 1.32), (2026.167, 1.31), (2026.255, 1.09), (2026.336, 1.14), (2026.425, 1.26), (2026.505, 1.34), (2026.589, 1.45), (2026.672, 1.34), (2026.750, 1.44), (2026.836, 1.63), (2026.919, 1.69))

#let crecimiento-tiobe = {
  let ancho = 12.0
  let alto = 4.0
  let maximo = 2.0                  // % arriba del todo
  let x(t) = (t - 2015) / 12 * ancho
  let y(v) = v / maximo * alto
  let coma(v) = str(v).replace(".", ",")
  figure(
    kind: image,
    caption: [Cuánto se habla de Rust en internet según el índice TIOBE, que cuenta los resultados de los buscadores para cada lenguaje, mes a mes desde 2015. No cuenta personas, pero sigue de cerca lo popular que es. Las rayas marcan momentos clave: Rust 1.0 (mayo de 2015); la Rust Foundation (febrero de 2021); el primer Linux con Rust y Android 13, con un 21 % de su código nuevo de bajo nivel en Rust (diciembre de 2022); la Casa Blanca pide lenguajes seguros con la memoria y pone Rust de ejemplo (febrero de 2024); y el fin del «experimento» en Linux (diciembre de 2025).],
    canvas(length: 1cm, {
      import draw: *
      // cuadrícula discreta y eje
      for v in (0, 0.5, 1.0, 1.5, 2.0) {
        line((0, y(v)), (ancho, y(v)), stroke: if v == 0 { 0.6pt + luma(160) } else { 0.4pt + luma(220) })
        content((-0.15, y(v)), anchor: "east", text(7.5pt, fill: rust-mid, coma(v) + " %"))
      }
      // un año por tramo: la marca al empezar el año y su nombre en el centro
      for a in range(2015, 2027) {
        line((x(a), 0), (x(a), -0.08), stroke: 0.5pt + luma(160))
        content((x(a + 0.5), -0.3), text(7pt, fill: rust-mid, str(a)))
      }
      line((x(2027), 0), (x(2027), -0.08), stroke: 0.5pt + luma(160))
      // momentos clave: una raya fina y su nombre arriba, para ver qué pasaba cuando la línea subía
      // (fecha, nombre, nivel): los que caen cerca se escalonan en dos alturas para no pisarse
      let hitos = (
        (2015 + 4.5 / 12, [Rust 1.0], 0),
        (2021 + 1.2 / 12, [Rust Foundation], 0),
        (2022 + 11.4 / 12, [Rust en Linux \ y Android], 0),
        (2024 + 1.85 / 12, [la Casa Blanca \ pide memoria segura], 1),
        (2025 + 11.4 / 12, [en Linux, ya no \ es experimento], 0),
      )
      for (t, nombre, nivel) in hitos {
        let tope = alto + 0.15 + nivel * 0.75
        line((x(t), 0), (x(t), tope), stroke: (paint: luma(150), thickness: 0.6pt, dash: "dashed"))
        content((x(t), tope + 0.07), anchor: "south", box(align(center, {
          set par(leading: 0.25em)
          text(6.5pt, weight: "bold", fill: rust-mid, nombre)
        })))
      }
      // el área bajo la línea, con un degradado que se desvanece hacia abajo
      let (ta, _) = serie-tiobe-rust.first()
      let (tb, _) = serie-tiobe-rust.last()
      line((x(ta), 0), ..serie-tiobe-rust.map(((t, v)) => (x(t), y(v))), (x(tb), 0), close: true, stroke: none,
        fill: gradient.linear(rust-orange.lighten(45%), rust-orange.lighten(95%), angle: 90deg))
      // la serie, mes a mes
      line(..serie-tiobe-rust.map(((t, v)) => (x(t), y(v))),
        stroke: (paint: rust-orange, thickness: 1.6pt, join: "round"))
      // principio y final, con etiqueta
      let (t0, v0) = serie-tiobe-rust.first()
      let (t1, v1) = serie-tiobe-rust.last()
      circle((x(t0), y(v0)), radius: 0.09, fill: rust-orange, stroke: 1.2pt + white)
      circle((x(t1), y(v1)), radius: 0.11, fill: rust-orange, stroke: 1.5pt + white)
      content((x(t0) + 0.05, y(v0) + 0.95), anchor: "south-west", box(fill: white, inset: 1.5pt, text(8pt, fill: rust-dark)[enero de 2015: #coma(v0) %]))
      line((x(t0) + 0.12, y(v0) + 0.9), (x(t0) + 0.04, y(v0) + 0.16), stroke: 0.5pt + luma(150))
      content((x(t1) - 0.2, y(v1) + 0.05), anchor: "east",
        box(fill: white, inset: 1.5pt, text(8pt, fill: rust-dark)[diciembre de 2026: *#coma(v1) %*, puesto 9]))
    }),
  )
}

// Crates publicados en crates.io: total acumulado al final de cada mes (el último punto, a 9 de diciembre
// de 2026). Contado por fecha de creación en el volcado público de la base de datos de crates.io
// (static.crates.io/db-dump.tar.gz, 9 dic. 2026); solo incluye los crates que siguen existiendo.
#let serie-crates = ((2015.083, 841), (2015.167, 1009), (2015.250, 1241), (2015.333, 1476), (2015.417, 1741), (2015.500, 1962), (2015.583, 2167), (2015.667, 2401), (2015.750, 2564), (2015.833, 2768), (2015.917, 2968), (2016.000, 3177), (2016.083, 3398), (2016.167, 3667), (2016.250, 3950), (2016.333, 4203), (2016.417, 4470), (2016.500, 4728), (2016.583, 4998), (2016.667, 5305), (2016.750, 5717), (2016.833, 6065), (2016.917, 6347), (2017.000, 6752), (2017.083, 7151), (2017.167, 7526), (2017.250, 7948), (2017.333, 8357), (2017.417, 8854), (2017.500, 9357), (2017.583, 9813), (2017.667, 10256), (2017.750, 10728), (2017.833, 11215), (2017.917, 11705), (2018.000, 12195), (2018.083, 12720), (2018.167, 13338), (2018.250, 14022), (2018.333, 14578), (2018.417, 15133), (2018.500, 15622), (2018.583, 16155), (2018.667, 16813), (2018.750, 17468), (2018.833, 18308), (2018.917, 19072), (2019.000, 19831), (2019.083, 20734), (2019.167, 21615), (2019.250, 22546), (2019.333, 23382), (2019.417, 24283), (2019.500, 25153), (2019.583, 26182), (2019.667, 27107), (2019.750, 28076), (2019.833, 29134), (2019.917, 30148), (2020.000, 31151), (2020.083, 32422), (2020.167, 33819), (2020.250, 35049), (2020.333, 36421), (2020.417, 38014), (2020.500, 39322), (2020.583, 40752), (2020.667, 42355), (2020.750, 43841), (2020.833, 45258), (2020.917, 46582), (2021.000, 48137), (2021.083, 49787), (2021.167, 51284), (2021.250, 53179), (2021.333, 55156), (2021.417, 56868), (2021.500, 58312), (2021.583, 59775), (2021.667, 61437), (2021.750, 62836), (2021.833, 64622), (2021.917, 66261), (2022.000, 67865), (2022.083, 69975), (2022.167, 71750), (2022.250, 73813), (2022.333, 75633), (2022.417, 78000), (2022.500, 79942), (2022.583, 81932), (2022.667, 84041), (2022.750, 86139), (2022.833, 88533), (2022.917, 90966), (2023.000, 93144), (2023.083, 95883), (2023.167, 98530), (2023.250, 101609), (2023.333, 104386), (2023.417, 107304), (2023.500, 109776), (2023.583, 112361), (2023.667, 115034), (2023.750, 117471), (2023.833, 120083), (2023.917, 122818), (2024.000, 125351), (2024.083, 128566), (2024.167, 131302), (2024.250, 134274), (2024.333, 137190), (2024.417, 139851), (2024.500, 142378), (2024.583, 145490), (2024.667, 148845), (2024.750, 151603), (2024.833, 154775), (2024.917, 157918), (2025.000, 161025), (2025.083, 164123), (2025.167, 167458), (2025.250, 171236), (2025.333, 175160), (2025.417, 178665), (2025.500, 182185), (2025.583, 186034), (2025.667, 190016), (2025.750, 193977), (2025.833, 198786), (2025.917, 204018), (2026.000, 210676), (2026.083, 219193), (2026.167, 228833), (2026.250, 243148), (2026.333, 256905), (2026.417, 272804), (2026.500, 288464), (2026.583, 306109), (2026.667, 323839), (2026.750, 341550), (2026.833, 365611), (2026.917, 391965), (2026.941, 402357))

#let crecimiento-crates = {
  let ancho = 12.0
  let alto = 4.0
  let maximo = 400000
  let x(t) = (t - 2015) / 12 * ancho
  let y(v) = calc.min(v, maximo * 1.06) / maximo * alto
  // 402357 → "402 357", con espacio fino entre miles
  let miles(v) = {
    let d = str(v)
    let n = d.len()
    range(n).map(i => [#if i > 0 and calc.rem(n - i, 3) == 0 { h(0.15em) }#d.at(i)]).join()
  }
  figure(
    kind: image,
    caption: [Cuántos _crates_ (librerías) hay publicados en crates.io, mes a mes desde 2015. Cuenta los que siguen publicados hoy, según la fecha en que se crearon. En 2026 el ritmo se disparó: el equipo de crates.io lo confirma, pero aún no ha explicado la causa.],
    canvas(length: 1cm, {
      import draw: *
      for v in (0, 100000, 200000, 300000, 400000) {
        line((0, y(v)), (ancho, y(v)), stroke: if v == 0 { 0.6pt + luma(160) } else { 0.4pt + luma(220) })
        content((-0.15, y(v)), anchor: "east", text(7.5pt, fill: rust-mid, if v == 0 { "0" } else { miles(int(v)) }))
      }
      for a in range(2015, 2027) {
        line((x(a), 0), (x(a), -0.08), stroke: 0.5pt + luma(160))
        content((x(a + 0.5), -0.3), text(7pt, fill: rust-mid, str(a)))
      }
      line((x(2027), 0), (x(2027), -0.08), stroke: 0.5pt + luma(160))
      let (ta, _) = serie-crates.first()
      let (tb, _) = serie-crates.last()
      line((x(ta), 0), ..serie-crates.map(((t, v)) => (x(t), y(v))), (x(tb), 0), close: true, stroke: none,
        fill: gradient.linear(rust-orange.lighten(45%), rust-orange.lighten(95%), angle: 90deg))
      line(..serie-crates.map(((t, v)) => (x(t), y(v))),
        stroke: (paint: rust-orange, thickness: 1.6pt, join: "round"))
      // tres puntos con etiqueta: el principio, el final de 2025 y hoy
      let (t0, v0) = serie-crates.first()
      let (t1, v1) = serie-crates.last()
      let (t25, v25) = serie-crates.filter(((t, v)) => t < 2026.01).last()
      for (t, v, r) in ((t0, v0, 0.09), (t25, v25, 0.09), (t1, v1, 0.11)) {
        circle((x(t), y(v)), radius: r, fill: rust-orange, stroke: 1.2pt + white)
      }
      // las tres etiquetas con el mismo formato: la fecha pequeña arriba y la cifra en negrita debajo
      let etiqueta(fecha, v, lado) = box(fill: white, inset: 2pt, align(lado, {
        set par(leading: 0.3em)
        text(7pt, fill: rust-mid, fecha)
        linebreak()
        text(9pt, weight: "bold", fill: rust-dark, miles(v))
      }))
      content((x(t0) - 0.05, y(v0) + 0.22), anchor: "south-west", etiqueta([enero de 2015], v0, left))
      content((x(t25) - 0.2, y(v25) + 0.1), anchor: "south-east", etiqueta([final de 2025], v25, right))
      content((x(t1) - 0.25, y(v1) + 0.05), anchor: "east", etiqueta([9 de diciembre de 2026], v1, right))
    }),
  )
}

// Cierre de cada capítulo: el camino pasa por lo aprendido EN ESE capítulo (cuatro o cinco
// paradas, dos o tres palabras cada una) y Ferris, la mascota de Rust (de dominio público),
// llega a la meta. Decorativo: sin número de figura.
#let camino-ferris(..aprendido) = {
  let temas = aprendido.pos()
  // las paradas, repartidas a lo ancho: una abajo, otra arriba
  let paradas = temas.enumerate().map(((k, _)) => (
    1.7 + k * 9.0 / (temas.len() - 1),
    if calc.even(k) { 0.35 } else { 1.0 },
  ))
  align(center, canvas(length: 1cm, {
    import draw: *
    catmull((0, 0.9), ..paradas, (12.6, 0.5), (13.9, 0.5), (15.2, 0.5),
      stroke: (paint: rust-orange.lighten(30%), thickness: 2.2pt, cap: "round"))
    for (k, tema) in temas.enumerate() {
      let (x, y) = paradas.at(k)
      circle((x, y), radius: 0.17, fill: rust-orange, stroke: 1.5pt + white)
      content((x, y), text(7pt, weight: "bold", fill: white, sym.checkmark))
      // en las subidas, el nombre va encima: debajo chocaría con el camino
      let arriba = calc.odd(k)
      content((x, if arriba { y + 0.36 } else { y - 0.42 }), anchor: if arriba { "south" } else { "north" },
        text(8pt, fill: rust-mid, tema))
    }
    // Ferris, contento: diseño del autor y su equipo, con la bandera de Perú
    content((13.0, 0.92), image("/src/assets/ferris-peru.svg", width: 1.3cm))
    // la meta: una bandera a cuadros dibujada (sin emoji)
    let (bx, by, lado) = (14.75, 1.0, 0.14)
    line((bx, 0.45), (bx, by + 2 * lado + 0.05), stroke: (paint: rust-dark, thickness: 1.3pt, cap: "round"))
    for fila in range(3) {
      for col in range(4) {
        let negro = calc.even(fila + col)
        rect((bx + col * lado, by - fila * lado + lado), (bx + (col + 1) * lado, by - fila * lado + 2 * lado),
          fill: if negro { rust-dark } else { white }, stroke: none)
      }
    }
    rect((bx, by - lado), (bx + 4 * lado, by + 2 * lado), stroke: 0.6pt + rust-dark)
  }))
}

// ── Instalación y herramientas ──────────────────────────────

// lo que instala rustup: rustup arriba y cuatro piezas del mismo tamaño debajo; cargo, marcado,
// porque es con quien hablarás casi siempre
#let herramientas = {
  let mono = ("JetBrains Mono", "IBM Plex Mono")
  figure(
    kind: image,
    caption: [`rustup` instala y pone al día todo lo demás. Tú hablarás casi siempre con `cargo`.],
    canvas(length: 1cm, {
      import draw: *
      let (ancho, alto, hueco) = (3.3, 1.55, 0.35)
      let total = 4 * ancho + 3 * hueco
      // rustup, arriba en el centro
      rect((total / 2 - 2.2, 2.55), (total / 2 + 2.2, 3.55), radius: 0.12, fill: rust-orange, stroke: none)
      content((total / 2, 3.2), text(13pt, weight: "bold", fill: white, font: mono, "rustup"))
      content((total / 2, 2.82), text(8.5pt, fill: white, [instala, actualiza y desinstala]))
      // las ramas
      line((total / 2, 2.55), (total / 2, 2.15), stroke: 1.1pt + luma(170))
      line((ancho / 2, 2.15), (total - ancho / 2, 2.15), stroke: 1.1pt + luma(170))
      let piezas = (
        ("cargo", [crea proyectos, compila y descarga librerías], true),
        ("rustc", [el compilador; cargo lo llama por ti], false),
        ("clippy, rustfmt", [revisan y ordenan tu código], false),
        ("rust-docs", [la documentación, sin internet], false),
      )
      for (k, (nombre, idea, tuyo)) in piezas.enumerate() {
        let x0 = k * (ancho + hueco)
        let xc = x0 + ancho / 2
        line((xc, 2.15), (xc, alto + 0.02), stroke: 1.1pt + luma(170))
        rect((x0, 0), (x0 + ancho, alto), radius: 0.12, fill: if tuyo { rust-orange.lighten(92%) } else { fondo-codigo },
          stroke: if tuyo { 1.6pt + rust-orange } else { 0.8pt + luma(215) })
        content((xc, alto - 0.35), text(10pt, weight: "bold", fill: if tuyo { rust-orange.darken(10%) } else { rust-dark }, font: mono, nombre))
        content((xc, 0.55), box(width: (ancho - 0.4) * 1cm, align(center, {
          set par(justify: false, leading: 0.35em)
          text(8.5pt, fill: rust-mid, idea)
        })))
      }
      // la marca de cargo: «tú hablas con él», en una pestaña bajo su caja
      content((ancho / 2, -0.3), text(8pt, weight: "bold", fill: rust-orange, [▲ con este hablarás tú]))
    }),
  )
}

// el mapa de la instalación: cuatro paradas en fila, cada una con su número, su nombre y una pista
#let mapa-instalacion = {
  let mono = ("JetBrains Mono", "IBM Plex Mono")
  figure(
    kind: image,
    caption: [Los cuatro pasos de la instalación. Cada uno se hace una sola vez.],
    canvas(length: 1cm, {
      import draw: *
      let paradas = (
        ([Abre la terminal], [donde le escribes órdenes \ a la computadora]),
        ([Instala Rust], [con #text(font: mono, size: 7.5pt, "rustup") y, antes, \ el enlazador]),
        ([Comprueba], [#text(font: mono, size: 7.5pt, ligatures: false, "rustc --version") \ responde sin error]),
        ([Elige un editor], [VS Code con \ rust-analyzer]),
      )
      let paso-x = 3.9
      line((0, 0), (3 * paso-x, 0), stroke: (paint: rust-orange.lighten(40%), thickness: 2pt, cap: "round"))
      for (k, (nombre, pista)) in paradas.enumerate() {
        let x = k * paso-x
        circle((x, 0), radius: 0.3, fill: rust-orange, stroke: 2pt + white)
        content((x, 0), text(10pt, weight: "bold", fill: white, str(k + 1)))
        content((x, -0.5), anchor: "north", text(10pt, weight: "bold", fill: rust-dark, nombre))
        content((x, -0.98), anchor: "north", box(align(center, {
          set par(justify: false, leading: 0.35em)
          text(8.5pt, fill: rust-mid, pista)
        })))
      }
    }),
  )
}

// qué es una terminal: una ventana dibujada, con lo que escribes, lo que responde y dónde espera
#let terminal = {
  let mono = ("JetBrains Mono", "IBM Plex Mono")
  figure(
    kind: image,
    caption: [Una terminal. El símbolo `$` (en Windows, `PS C:\>`) marca dónde escribes; no lo copies.],
    canvas(length: 1cm, {
      import draw: *
      let (ancho, alto) = (7.6, 3.2)
      // ventana: barra arriba con tres botones y el cuerpo oscuro
      rect((0, 0), (ancho, alto), radius: 0.15, fill: noche.lighten(8%), stroke: none)
      rect((0, alto - 0.45), (ancho, alto), radius: (north: 0.15), fill: noche.lighten(22%), stroke: none)
      for (k, c) in (rgb("#E0605A"), rgb("#E7B65A"), rgb("#6FBF6A")).enumerate() {
        circle((0.3 + k * 0.28, alto - 0.225), radius: 0.08, fill: c, stroke: none)
      }
      content((ancho / 2, alto - 0.225), text(8pt, fill: luma(190), [Terminal]))
      let fila(y, cuerpo) = content((0.35, y), anchor: "west", text(9.5pt, font: mono, ligatures: false, cuerpo))
      let ys = (2.2, 1.45, 0.7)
      fila(ys.at(0), [#text(fill: oro)[\$] #text(fill: white)[rustc --version]])
      fila(ys.at(1), text(fill: luma(170))[rustc 1.xx.x (xxxxxxxxx aaaa-mm-dd)])
      fila(ys.at(2), [#text(fill: oro)[\$] #box(width: 0.55em, height: 0.95em, baseline: 0.15em, fill: luma(235))])
      // notas a la derecha, cada una a la altura de su línea, con una flecha hasta la ventana
      let notas = ([Escribes una orden y pulsas *Intro*], [La computadora responde], [Espera tu siguiente orden])
      for (y, nota) in ys.zip(notas) {
        line((ancho + 0.95, y), (ancho + 0.12, y), stroke: 1pt + rust-mid, mark: (end: ">", fill: rust-mid, size: 0.13))
        content((ancho + 1.1, y), anchor: "west", box({
          set par(justify: false, leading: 0.3em)
          text(8.5pt, fill: rust-dark, nota)
        }))
      }
    }),
  )
}

// el enlazador (linker): las piezas compiladas se juntan en un solo programa, como al emplatar
#let enlazador = {
  figure(
    kind: image,
    caption: [Del código al programa: el _linker_ junta las piezas, como quien emplata.],
    canvas(length: 1cm, {
      import draw: *
      let flecha(a, b) = line(a, b, stroke: 1.2pt + rust-mid, mark: (end: ">", fill: rust-mid, size: 0.15))
      let fila-tecnica = 2.55
      let fila-cocina = -0.55
      // 1. tres piezas: hojas de código pequeñas, una detrás de otra
      for k in range(3) {
        group({
          translate((k * 0.35, 0.5 - k * 0.25))
          hoja-codigo(1.05, 1.3)
        })
      }
      content((0.88, fila-tecnica), text(9pt, weight: "bold", fill: rust-dark, [piezas traducidas]))
      content((0.88, fila-cocina), text(8.5pt, style: "italic", fill: rust-mid, [los ingredientes listos]))
      flecha((2.35, 1.05), (3.35, 1.05))
      // 2. el linker
      rect((3.5, 0.35), (5.9, 1.75), radius: 0.12, fill: pizarra, stroke: none)
      content((4.7, 1.25), text(11pt, weight: "bold", fill: white, [linker]))
      content((4.7, 0.8), text(8pt, fill: luma(215), [enlazador]))
      content((4.7, fila-tecnica), text(9pt, weight: "bold", fill: rust-dark, [junta las piezas]))
      content((4.7, fila-cocina), text(8.5pt, style: "italic", fill: rust-mid, [emplatar]))
      flecha((6.05, 1.05), (7.05, 1.05))
      // 3. un solo programa: un bloque azul con un botón de «ejecutar»
      rect((7.2, 0.25), (9.4, 1.85), radius: 0.15, fill: azul, stroke: none)
      line((8.05, 0.75), (8.05, 1.35), (8.6, 1.05), close: true, fill: white, stroke: none)
      content((8.3, fila-tecnica), text(9pt, weight: "bold", fill: rust-dark, [un solo programa]))
      content((8.3, fila-cocina), text(8.5pt, style: "italic", fill: rust-mid, [el plato servido]))
    }),
  )
}


// ── La escalera de los lenguajes ──────────────────────────────
// Abajo, cerca del cocinero (la CPU); arriba, cerca de las personas. Rust en naranja, en medio,
// con dos flechas: toma el control de abajo y la comodidad de arriba.
#let escalera-lenguajes = {
  import "kit.typ": etiqueta
  figure(
    caption: [Cuanto más abajo, más cerca del procesador: más rapidez y control, pero más trabajo para ti. Cuanto más arriba, más cómodo, pero con alguien en medio. Rust está en medio y toma lo mejor de los dos lados.],
    canvas(length: 1cm, {
      import draw: *
      let ancho = 8.4
      let alto = 0.72
      let paso = 0.86
      let filas = (
        // (nombre, nota, fondo, tinta)
        ([Máquina], [ceros y unos: el idioma de la CPU], noche, white),
        ([Ensamblador], [una palabra corta por instrucción], noche.lighten(22%), white),
        ([C, C++], [rápidos; la mesa la recoges tú], luma(205), rust-dark),
        ([Rust], [rápido; el inspector cuida la memoria], rust-orange, white),
        ([Java, Go, C\#], [un ayudante recoge la mesa], luma(228), rust-dark),
        ([Python, JavaScript], [muy cómodos, pero más lentos], luma(244), rust-dark),
      )
      for (i, (nombre, nota, fondo, tinta)) in filas.enumerate() {
        let y = i * paso
        let es-rust = i == 3
        rect((0, y), (ancho, y + alto), radius: 0.1, fill: fondo,
          stroke: if es-rust { 1.6pt + rust-orange.darken(15%) } else { none })
        content((0.25, y + alto / 2), anchor: "west", text(10.5pt, weight: "bold", fill: tinta, nombre))
        content((ancho - 0.25, y + alto / 2), anchor: "east", text(9pt, fill: tinta, nota))
      }
      // la regla de la izquierda
      let top = 5 * paso + alto
      line((-0.45, 0), (-0.45, top), stroke: 1pt + rust-mid, mark: (start: "stealth", end: "stealth", fill: rust-mid))
      content((-0.7, top - 0.05), anchor: "north-east", align(right, etiqueta(tam: 8.5pt)[más cerca \ de las personas]))
      content((-0.7, 0.05), anchor: "south-east", align(right, etiqueta(tam: 8.5pt)[más cerca \ del cocinero (CPU)]))
      // Rust toma de los dos lados
      let yr = 3 * paso + alto / 2
      let c = rust-orange
      bezier((ancho + 0.1, yr + 0.1), (ancho + 0.1, 4 * paso + alto / 2), (ancho + 0.9, yr + 0.3), (ancho + 0.9, 4 * paso + alto / 2 - 0.1),
        stroke: 1.2pt + c, mark: (start: "stealth", fill: c))
      bezier((ancho + 0.1, yr - 0.1), (ancho + 0.1, 2 * paso + alto / 2), (ancho + 0.9, yr - 0.3), (ancho + 0.9, 2 * paso + alto / 2 + 0.1),
        stroke: 1.2pt + c, mark: (start: "stealth", fill: c))
      content((ancho + 1.05, 4 * paso + alto / 2 - 0.25), anchor: "west", etiqueta(tam: 8.5pt, color: c)[la comodidad y \ la seguridad])
      content((ancho + 1.05, 2 * paso + alto / 2 + 0.25), anchor: "west", etiqueta(tam: 8.5pt, color: c)[la rapidez \ y el control])
    }),
  )
}

// ── De ocho bits a la letra A, paso a paso (ancho completo) ──
// Arriba los interruptores; debajo, lo que vale cada uno; los encendidos bajan y se suman;
// el 65 se busca en la tabla de letras. Lo encendido, en naranja en todos los pasos.
#let bits-paso-a-paso = {
  import "kit.typ": etiqueta, codigo
  figure(
    kind: image,
    caption: [Cada casilla vale el doble que la de su derecha: 2 elevado a su posición, contando desde 0 por la derecha. Se suman las encendidas: 64 + 1 = 65. Y en la tabla de letras que usan todas las computadoras, el 65 es la A.],
    canvas(length: 1cm, {
      import draw: *
      let bits = (0, 1, 0, 0, 0, 0, 0, 1)
      let valores = (128, 64, 32, 16, 8, 4, 2, 1)
      let paso = 1.15
      let lado = 0.9
      let x(i) = i * paso
      // fila 1: los interruptores
      content((-0.75, 0), anchor: "east", etiqueta(tam: 9pt)[interruptores])
      for (i, b) in bits.enumerate() {
        let on = b == 1
        rect((x(i) - lado / 2, -lado / 2), (x(i) + lado / 2, lado / 2), radius: 0.08,
          fill: if on { rust-orange } else { luma(238) }, stroke: none)
        content((x(i), 0), text(13pt, weight: "bold", fill: if on { white } else { rust-mid }, str(b)))
      }
      // fila 2: lo que vale cada casilla
      content((-0.75, -1.05), anchor: "east", etiqueta(tam: 9pt)[lo que vale])
      for (i, v) in valores.enumerate() {
        let on = bits.at(i) == 1
        content((x(i), -1.05), text(11pt, weight: if on { "bold" } else { "regular" },
          fill: if on { rust-orange } else { luma(170) }, str(v)))
        line((x(i), -lado / 2 - 0.05), (x(i), -0.82), stroke: 0.6pt + luma(215))
        // la fórmula, en pequeño: 2 elevado a la posición (contando desde 0 por la derecha)
        content((x(i), -1.5), text(10pt, fill: if on { rust-orange } else { luma(170) })[2#super(size: 0.8em, baseline: -0.45em)[#(7 - i)]])
      }
      content((-0.75, -1.5), anchor: "east", etiqueta(tam: 8.5pt)[es decir])
      // los encendidos bajan a la suma, en escuadra: abajo, hacia el centro y abajo otra vez
      let ys = -2.95
      let cx = x(3.5)
      let codo = ys + 0.7
      let flecha = (stroke: (paint: rust-orange, thickness: 1.3pt, join: "round"), mark: (end: "stealth", fill: rust-orange, scale: 0.8))
      line((x(1), -1.72), (x(1), codo), (cx - 0.5, codo), (cx - 0.5, ys + 0.36), ..flecha)
      line((x(7), -1.72), (x(7), codo), (cx + 0.5, codo), (cx + 0.5, ys + 0.36), ..flecha)
      rect((cx - 1.55, ys - 0.32), (cx + 1.55, ys + 0.32), radius: 0.12, fill: rust-orange.lighten(88%), stroke: 1pt + rust-orange)
      content((cx, ys), text(12pt, weight: "bold", fill: rust-dark)[64 + 1 = 65])
      // la tabla de letras
      let tx = x(8) + 0.4
      content((tx + 1.7, 0.88), anchor: "south", etiqueta(tam: 9pt)[tabla de letras (ASCII)])
      let filas = (("64", "@"), ("65", "A"), ("66", "B"), ("67", "C"), ("97", "a"))
      for (k, (n, l)) in filas.enumerate() {
        let y = 0.45 - k * 0.74
        let es = n == "65"
        if k == 4 { content((tx + 1.7, y + 0.02), text(8pt, fill: luma(160))[⋮]) }
        let y2 = if k == 4 { y - 0.4 } else { y }
        rect((tx, y2 - 0.26), (tx + 3.4, y2 + 0.26), radius: 0.08,
          fill: if es { rust-orange } else { luma(244) }, stroke: none)
        content((tx + 0.85, y2), codigo(n, tam: 10pt, color: if es { white } else { rust-mid }))
        content((tx + 2.55, y2), text(12pt, weight: "bold", fill: if es { white } else { rust-dark }, l))
      }
      // del 65 de la suma al 65 de la tabla
      line((cx + 1.6, ys), (tx - 0.4, ys), (tx - 0.4, 0.45 - 0.74), (tx - 0.08, 0.45 - 0.74), ..flecha)
    }),
  )
}

// El hacker de las películas: capucha, máscara y portátil (dibujado, sin imagen)
#let hacker = canvas(length: 1cm, {
  import draw: *
  let tela = luma(60)
  let sombra = luma(28)
  // cuerpo con capucha: hombros redondeados que suben hasta la cabeza
  merge-path(fill: tela, stroke: none, {
    bezier((-1.45, 0), (-0.55, 1.35), (-1.45, 0.95), (-1.0, 1.3))
    bezier((-0.55, 1.35), (0.55, 1.35), (-0.95, 2.95), (0.95, 2.95))
    bezier((0.55, 1.35), (1.45, 0), (1.0, 1.3), (1.45, 0.95))
    line((1.45, 0), (-1.45, 0))
  })
  // hueco de la capucha y la máscara blanca
  circle((0, 1.78), radius: (0.5, 0.62), fill: sombra, stroke: none)
  merge-path(fill: white, stroke: 0.5pt + luma(150), {
    bezier((-0.36, 2.05), (0.36, 2.05), (-0.3, 2.42), (0.3, 2.42))
    bezier((0.36, 2.05), (0, 1.22), (0.4, 1.55), (0.22, 1.25))
    bezier((0, 1.22), (-0.36, 2.05), (-0.22, 1.25), (-0.4, 1.55))
  })
  // ojos rasgados
  for s in (-1, 1) {
    merge-path(fill: sombra, stroke: none, {
      bezier((s * 0.06, 1.86), (s * 0.27, 1.9), (s * 0.12, 1.96), (s * 0.22, 1.97))
      bezier((s * 0.27, 1.9), (s * 0.06, 1.86), (s * 0.2, 1.83), (s * 0.1, 1.82))
    })
  }
  // el portátil, visto por detrás, con una luz naranja
  rect((-1.05, 0.02), (1.05, 1.0), radius: 0.06, fill: luma(165), stroke: 0.6pt + luma(120))
  circle((0, 0.51), radius: 0.09, fill: rust-orange, stroke: none)
  rect((-1.3, -0.08), (1.3, 0.04), radius: 0.03, fill: luma(120), stroke: none)
})
