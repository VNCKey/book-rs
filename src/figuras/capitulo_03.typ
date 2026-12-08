// Figuras del capítulo 3: Tu primer programa
#import "@preview/fletcher:0.5.8": diagram, node, edge
#import "/src/config/tema.typ": *

#let compilador = {
  let pieza(pos, titulo, idea, fondo: rgb("#F4F2EF"), tinta: rust-dark) = node(
    pos, width: 4.2cm, height: 1.9cm, fill: fondo, inset: 6pt, {
      set par(justify: false, leading: 0.4em, spacing: 0.6em)
      set text(fill: tinta, hyphenate: false)
      par(text(13pt, weight: "bold", titulo))
      text(9.5pt, idea)
    })
  figure(
    caption: [El compilador traduce tu código a algo que la máquina entiende, y antes lo revisa.],
    diagram(
      spacing: (22pt, 16pt),
      node-corner-radius: 7pt,
      edge-stroke: 1.2pt + rust-mid,
      pieza((0, 0), [main.rs], [tu código: texto que entiendes tú]),
      pieza((1, 0), [rustc], [el compilador: revisa y traduce], fondo: rust-orange, tinta: white),
      pieza((2, 0), [main], [el ejecutable: lo entiende la máquina], fondo: noche.lighten(7%), tinta: white),
      edge((0, 0), (1, 0), "-|>"),
      edge((1, 0), (2, 0), "-|>"),
      node((1, 1), inset: 4pt, text(9.5pt, fill: rust-orange, weight: "bold", [Si hay un error, te lo dice])),
      edge((1, 0), (1, 1), "--", stroke: 1pt + rust-orange),
    ),
  )
}

// Qué pasa al ejecutar ./main: la cocina del capítulo 1 (dibujo libre con cetz)
#import "@preview/cetz:0.3.4": canvas, draw
#let al-ejecutar = {
  let mono = ("JetBrains Mono", "IBM Plex Mono")
  // rótulo debajo de cada pieza: nombre y su papel en la cocina
  let rotulo(x, nombre, papel) = draw.content((x, -0.45), anchor: "north", box(width: 3cm, align(center, {
    set par(leading: 0.35em, spacing: 0.3em)
    text(10pt, weight: "bold", fill: rust-dark, nombre)
    linebreak()
    text(8.5pt, style: "italic", fill: rust-mid, papel)
  })))
  // flecha numerada entre dos piezas
  let paso(x1, x2, n, texto) = {
    draw.line((x1, 1.1), (x2, 1.1), stroke: 1.2pt + rust-mid, mark: (end: ">", fill: rust-mid))
    let xm = (x1 + x2) / 2
    draw.circle((xm, 1.75), radius: 0.22, fill: rust-orange, stroke: none)
    draw.content((xm, 1.75), text(8pt, weight: "bold", fill: white, str(n)))
    draw.content((xm, 0.75), anchor: "north", text(7.5pt, fill: rust-mid, texto))
  }
  figure(kind: image,
    caption: [Al ejecutar `./main`, el programa pasa de la despensa a la mesa, el cocinero sigue sus instrucciones y el saludo aparece en pantalla.],
    canvas(length: 1cm, {
      import draw: *
      // 1. disco: el archivo main guardado
      rect((0, 0), (2.6, 2.2), radius: 0.15, fill: fondo-codigo, stroke: 0.8pt + luma(200))
      line((0.85, 0.45), (0.85, 1.75), (1.5, 1.75), (1.75, 1.5), (1.75, 0.45), close: true,
        fill: white, stroke: 0.8pt + rust-dark)
      content((1.3, 0.95), text(8pt, font: mono, fill: rust-dark)[main])
      rotulo(1.3, [Disco], [la despensa])
      paso(2.75, 4.05, 1, [se copia])
      // 2. RAM: casilleros, los naranjas son el programa ya copiado
      rect((4.2, 0), (7.2, 2.2), radius: 0.15, fill: fondo-codigo, stroke: 0.8pt + luma(200))
      for fila in range(3) {
        for col in range(4) {
          let ocupado = fila * 4 + col < 5
          rect((4.45 + col * 0.65, 0.3 + fila * 0.55), (4.95 + col * 0.65, 0.7 + fila * 0.55), radius: 0.05,
            fill: if ocupado { rust-orange.lighten(35%) } else { white }, stroke: 0.5pt + luma(190))
        }
      }
      rotulo(5.7, [RAM], [la mesa])
      paso(7.35, 8.65, 2, [lee y obedece])
      // 3. CPU: el chip con sus patas
      for i in range(4) {
        let t = 0.55 + i * 0.37
        line((8.8 + t, 0.1), (8.8 + t, 2.1), stroke: 1pt + luma(150))
        line((8.8, 0.1 + t), (10.8, 0.1 + t), stroke: 1pt + luma(150))
      }
      rect((9.1, 0.4), (10.5, 1.8), radius: 0.1, fill: noche.lighten(10%), stroke: none)
      content((9.8, 1.1), text(9pt, weight: "bold", fill: white)[CPU])
      rotulo(9.8, [Procesador], [el cocinero])
      paso(10.95, 12.25, 3, [muestra])
      // 4. pantalla: la terminal con el saludo
      rect((12.4, 0.35), (15.4, 2.2), radius: 0.12, fill: noche.lighten(5%), stroke: 1.5pt + luma(120))
      content((12.6, 1.75), anchor: "west", text(7pt, weight: "bold", fill: rust-orange, font: mono)[>\_])
      content((13.9, 1.15), text(8pt, fill: luma(240), font: mono)[¡Hola, mundo!])
      line((13.9, 0.35), (13.9, 0.1), stroke: 2pt + luma(120))
      line((13.4, 0.08), (14.4, 0.08), stroke: 2pt + luma(120))
      rotulo(13.9, [Pantalla], [el plato servido])
    }),
  )
}
