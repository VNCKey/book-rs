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

// Una suma con dos hilos: sin Mutex se pierde; con Mutex, uno detrás de otro
#let _paso(t, color: rust-dark) = text(9.5pt, fill: color, t)
#let _vacio = sym.space.nobreak
#let _tabla(filas) = table(
  columns: (auto, auto, auto), inset: (x: 6pt, y: 4pt), align: left + horizon,
  stroke: (x, y) => if y == 0 { (bottom: 0.8pt + kit-contexto) } else { none },
  fill: none,
  table.header(_paso[*Hilo A*], _paso[*Hilo B*], _paso[*Contador*]),
  ..filas.flatten(),
)
#let carrera = figure(kind: image,
  caption: [Dos hilos suman 1 al mismo contador. Sin `Mutex` (lo que Rust no deja compilar), una suma se pierde. Con `Mutex`, B espera su turno.],
  grid(columns: (1fr, 1fr), column-gutter: 14pt,
    [#pildora(false)[Sin `Mutex`] #v(4pt)
     #_tabla((
       (_paso[lee 5], _vacio, _paso[5]),
       (_vacio, _paso[lee 5], _paso[5]),
       (_paso[escribe 6], _vacio, _paso[6]),
       (_vacio, _paso[escribe 6], text(weight: "bold", _paso(color: kit-error)[6, no 7])),
     ))],
    [#pildora(true)[Con `Mutex`] #v(4pt)
     #_tabla((
       (_paso[`lock`, lee 5], _paso(color: rust-mid)[_espera_], _paso[5]),
       (_paso[escribe 6, suelta], _paso(color: rust-mid)[_espera_], _paso[6]),
       (_vacio, _paso[`lock`, lee 6], _paso[6]),
       (_vacio, _paso[escribe 7, suelta], text(weight: "bold", _paso(color: kit-bien)[7])),
     ))],
  ))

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
