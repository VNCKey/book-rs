// Portada: galaxia espiral, esporas de la roya, curva de Hilbert en 3D, polvo cósmico y cometas
#import "arte.typ": *
#import "/src/config/libro.typ": *
#set page(paper: "a4", margin: 0pt, fill: noche)
#set text(font: "EB Garamond", fill: white)

#let portada(arte) = page[
  #place(top + left, cielo())
  #place(top + left, polvo())
  #place(top + left, { cometa(16.6, 3.0, -28deg, 3.6); cometa(3.4, 22.6, 140deg, 1.6, semilla: 500) })
  #place(top + left, arte)
  #let margen = 1.8cm
  #let mayus(t, size: 11pt, fill: white, tracking: 4pt) = text(size, fill: fill, tracking: tracking, upper(t))

  // cabecera: marca en dos colores, arriba a la izquierda
  #place(top + left, dx: margen, dy: 1.4cm, text(26pt, weight: "bold", tracking: 1pt, marca))

  // título centrado
  #place(top + center, dy: 4cm, text(112pt, weight: "bold", fill: cols.at(0), tracking: -2pt)[#libro.nombre])
  #place(top + center, dy: 7.9cm, mayus(size: 21pt, tracking: 8pt)[#libro.subtitulo])
  #place(top + center, dy: 9.3cm, text(17pt, style: "italic", fill: cols.at(1))[#libro.lema])

  // guiño a Rust: el primer programa, coloreado a mano
  #place(top + center, dy: 25.2cm, {
    set text(font: "JetBrains Mono", size: 11pt, fill: luma(190))
    let c(color, t) = text(fill: color, t)
    c(cols.at(0), "fn "); c(cols.at(2), "main"); "() { "
    c(cols.at(2), "println!"); "("; c(cols.at(1), "\"¡Hola, universo!\""); "); }"
  })

  // pie
  #place(bottom + right, dx: -margen, dy: -1.25cm, mayus[#libro.autor])
]

#portada([#centro() #satelites()])
