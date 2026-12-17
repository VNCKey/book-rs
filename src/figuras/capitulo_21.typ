// Figuras del capítulo 21: Concurrencia (hechas con el kit)
#import "/src/config/tema.typ": *
#import "kit.typ": *
#import "@preview/cetz:0.3.4": canvas, draw

// main y un hilo trabajan a la vez; join espera al hilo
#let dos-hilos = figure(kind: image,
  caption: [`main` y el hilo trabajan a la vez, y el orden de sus mensajes cambia de una vez a otra. `join` espera a que el hilo termine.],
  canvas({
    import draw: *
    let va(c) = (stroke: 1.6pt + c, mark: (end: "stealth", fill: c))
    content((-0.3, 0), anchor: "east", codigo("main", tam: 10.5pt))
    content((-0.3, -1.5), anchor: "east", codigo("hilo", tam: 10.5pt))
    line((0, 0), (11, 0), ..va(kit-dato))
    line((1.2, 0), (1.9, -1.5), (8.4, -1.5), (9.1, -0.1), stroke: 1.6pt + kit-importante, mark: (end: "stealth", fill: kit-importante))
    content((1.2, 0.4), anchor: "base", codigo("spawn", tam: 9.5pt, color: kit-importante))
    content((9.1, 0.4), anchor: "base", codigo("join", tam: 9.5pt, color: kit-importante))
    for (k, x) in (2.6, 4.6, 6.6).enumerate() {
      let n = str(k + 1)
      circle((x, 0), radius: 0.09, fill: kit-dato, stroke: none)
      content((x, -0.3), anchor: "north", codigo("main: " + n, tam: 8.5pt))
      circle((x + 0.9, -1.5), radius: 0.09, fill: kit-importante, stroke: none)
      content((x + 0.9, -1.8), anchor: "north", codigo("hilo: " + n, tam: 8.5pt))
    }
  }))

// Una suma con dos hilos: sin Mutex se pierde; con Mutex, uno detrás de otro.
// Tres carriles: hilo A arriba, el contador en medio, hilo B abajo. Leer = flecha azul del contador al hilo;
// escribir = flecha naranja del hilo al contador.
#let _cel(x, y, v, c: kit-dato, grueso: false) = {
  draw.rect((x - 0.28, y - 0.22), (x + 0.28, y + 0.22), radius: 0.05, fill: c.lighten(80%), stroke: (if grueso { 1.6pt } else { 0.9pt }) + c)
  draw.content((x, y), text(9.5pt, font: kit-mono, weight: "bold", fill: rust-dark, v))
}
#let _baja(x, y0, y1, c) = draw.line((x, y0), (x, y1), stroke: 1.1pt + c, mark: (end: "stealth", fill: c))
#let _candado(x, y, c) = {
  draw.arc((x - 0.09, y + 0.06), start: 180deg, stop: 0deg, radius: 0.09, stroke: 1.2pt + c)
  draw.rect((x - 0.14, y - 0.12), (x + 0.14, y + 0.07), radius: 0.03, fill: c, stroke: none)
}
#let _carriles(fin) = {
  for (y, n) in ((1.2, "hilo A"), (0, "contador"), (-1.2, "hilo B")) {
    draw.content((-0.5, y), anchor: "east", codigo(n, tam: 9.5pt, color: if y == 0 { rust-dark } else { kit-contexto }))
    draw.line((-0.3, y), (fin, y), stroke: 0.6pt + luma(205))
  }
}
#let carrera = figure(kind: image,
  caption: [Dos hilos suman 1 al contador. Arriba, sin `Mutex` (Rust no lo deja compilar): los dos leen 5 y una suma se pierde. Abajo, con `Mutex`: el candado hace que B espere su turno, y el contador llega a 7.],
  {
    let sin = canvas(length: 1cm, {
      _carriles(6.4)
      _cel(0, 0, "5")
      _baja(1.4, 0.05, 0.95, kit-dato); _cel(1.4, 1.2, "5")
      _baja(2.8, -0.05, -0.95, kit-dato); _cel(2.8, -1.2, "5")
      _cel(4.2, 1.2, "6", c: kit-importante); _baja(4.2, 0.95, 0.25, kit-importante); _cel(4.2, 0, "6")
      _cel(5.6, -1.2, "6", c: kit-importante); _baja(5.6, -0.95, -0.25, kit-importante); _cel(5.6, 0, "6", c: kit-error, grueso: true)
      draw.content((6.05, 0), anchor: "west", text(10pt, weight: "bold", fill: kit-error, "≠ 7"))
    })
    let con = canvas(length: 1cm, {
      _carriles(8.2)
      // turno de A: franja con candado; B espera (discontinuo)
      draw.rect((0.85, 0.9), (4.6, 1.5), radius: 0.1, fill: kit-importante.lighten(90%), stroke: 0.8pt + kit-importante)
      _candado(1.0, 1.2, kit-importante)
      draw.line((0.85, -1.2), (4.6, -1.2), stroke: (paint: kit-contexto, thickness: 1.4pt, dash: "dashed"))
      draw.content((2.7, -1.45), anchor: "north", text(8.5pt, style: "italic", fill: kit-contexto, [espera]))
      _cel(0, 0, "5")
      _baja(1.8, 0.05, 0.95, kit-dato); _cel(1.8, 1.2, "5")
      _cel(3.8, 1.2, "6", c: kit-importante); _baja(3.8, 0.95, 0.25, kit-importante); _cel(3.8, 0, "6")
      // turno de B
      draw.rect((4.85, -1.5), (8.0, -0.9), radius: 0.1, fill: kit-importante.lighten(90%), stroke: 0.8pt + kit-importante)
      _candado(5.0, -1.2, kit-importante)
      _baja(5.8, -0.05, -0.95, kit-dato); _cel(5.8, -1.2, "6")
      _cel(7.4, -1.2, "7", c: kit-importante); _baja(7.4, -0.95, -0.25, kit-importante); _cel(7.4, 0, "7", c: kit-bien, grueso: true)
    })
    grid(columns: (auto,), row-gutter: 8pt, align: left,
      pildora(false)[Sin `Mutex`], sin,
      v(4pt),
      pildora(true)[Con `Mutex`], con,
    )
  })

// Un canal: el hilo envía por un extremo y main recibe por el otro, en orden
#let canal = figure(kind: image,
  caption: [Un canal es un tubo con dos extremos. El hilo mete las notas por `enviar` y `main` las saca por `recibir`, en el mismo orden.],
  canvas(length: 1cm, {
    import draw: *
    // quien envía y quien recibe
    content((0, 0), box(inset: (x: 7pt, y: 5pt), radius: 3pt, fill: luma(246), stroke: 1pt + kit-importante, codigo("hilo", tam: 10pt)))
    content((10.2, 0), box(inset: (x: 7pt, y: 5pt), radius: 3pt, fill: luma(246), stroke: 1pt + kit-dato, codigo("main", tam: 10pt)))
    // el tubo
    rect((1.6, -0.42), (8.6, 0.42), radius: 0.42, fill: kit-gris, stroke: 1pt + kit-contexto)
    content((1.6, -0.75), anchor: "north", codigo("enviar", tam: 9pt, color: kit-importante))
    content((8.6, -0.75), anchor: "north", codigo("recibir", tam: 9pt, color: kit-dato))
    line((0.75, 0), (1.45, 0), stroke: 1.2pt + kit-importante, mark: (end: "stealth", fill: kit-importante))
    line((8.75, 0), (9.45, 0), stroke: 1.2pt + kit-dato, mark: (end: "stealth", fill: kit-dato))
    // las notas, viajando de izquierda a derecha (la primera en salir, a la derecha)
    for (k, n) in ("5", "9", "7").enumerate() {
      let x = 3.2 + k * 1.6
      rect((x - 0.3, -0.24), (x + 0.3, 0.24), radius: 0.05, fill: kit-dato.lighten(75%), stroke: 0.9pt + kit-dato)
      content((x, 0), text(9.5pt, font: kit-mono, weight: "bold", fill: rust-dark, n))
    }
  }))

// Rayon: el mismo trabajo, en un core (iter) o repartido en trozos entre varios cores (par_iter).
// Los cuatro trozos del vector llevan el mismo tono en las dos fotos; la línea discontinua marca cuándo termina cada una.
#let repartir = figure(kind: image,
  caption: [Con `iter()`, un solo _core_ recorre el vector entero. Con `par_iter()`, Rayon lo parte en trozos y cada _core_ hace uno: el trabajo es el mismo, pero termina mucho antes.],
  canvas({
    import draw: *
    let tonos = (kit-dato.lighten(55%), kit-dato.lighten(35%), kit-dato.lighten(15%), kit-dato.darken(10%))
    let trozo(x, y, k) = rect((x, y - 0.2), (x + 2.4, y + 0.2), fill: tonos.at(k), stroke: 0.6pt + white)
    // foto 1: iter()
    content((-0.4, 0), anchor: "east", codigo("iter()", tam: 10pt))
    for k in range(4) { trozo(k * 2.4, 0, k) }
    content((4.8, 0.3), anchor: "south", etiqueta(tam: 8pt)[_core_ 1, de principio a fin])
    // foto 2: par_iter()
    content((-0.4, -1.75), anchor: "east", codigo("par_iter()", tam: 10pt, color: kit-importante))
    for k in range(4) {
      let y = -1.0 - k * 0.5
      trozo(0, y, k)
      content((2.55, y), anchor: "west", etiqueta(tam: 8pt)[_core_ #(k + 1)])
    }
    // cuándo termina cada una
    line((2.4, 0.6), (2.4, -2.75), stroke: (paint: kit-importante, thickness: 1pt, dash: "dashed"))
    line((9.6, 0.6), (9.6, -2.75), stroke: (paint: kit-contexto, thickness: 1pt, dash: "dashed"))
    content((2.4, -2.95), anchor: "north", etiqueta(color: kit-importante, peso: "bold")[termina aquí])
    content((9.6, -2.95), anchor: "north", etiqueta[con `iter()`, aquí])
  }))
