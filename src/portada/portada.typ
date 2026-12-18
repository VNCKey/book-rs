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
  #place(top + left, dx: margen, dy: 1.4cm, text(21pt, weight: "bold", tracking: 1pt, marca))

  // título centrado
  // un solo acento: el título naranja (el mismo de «Sobre el autor»), con un resplandor suave; lo demás en crema
  #let crema = rgb("#F2EEE8")
  #place(top + left, dx: 4.5cm, dy: 3.6cm, ellipse(width: 12cm, height: 5cm, stroke: none,
    fill: gradient.radial(rust-orange.transparentize(84%), rust-orange.transparentize(100%))))
  // estilo editorial: el nombre en mayúsculas espaciadas, una línea fina y el resto en voz baja
  #place(top + center, dy: 4.1cm, text(100pt, weight: "medium", tracking: 16pt, fill: rgb("#E2623F"))[#upper(libro.nombre)#h(-16pt)])
  #place(top + center, dy: 7.75cm, line(length: 2.6cm, stroke: 0.8pt + rgb("#E2623F")))
  #place(top + center, dy: 8.25cm, text(font: "IBM Plex Mono", 14pt, weight: "light", tracking: 7pt, fill: crema)[#upper(libro.subtitulo)#h(-7pt)])
  #place(top + center, dy: 9.45cm, text(15pt, style: "italic", fill: crema.transparentize(15%))[#libro.lema])

  // guiño a Rust: el primer programa, coloreado a mano
  #place(top + center, dy: 24.6cm, {
    set text(font: "JetBrains Mono", size: 13pt, fill: luma(190))
    let c(color, t) = text(fill: color, t)
    c(cols.at(0), "fn "); c(cols.at(2), "main"); "() { "
    c(cols.at(2), "println!"); "("; c(cols.at(1), "\"¡Hola, universo!\""); "); }"
  })

  // pie
  #place(bottom + center, dy: -1.25cm, mayus[#libro.autor])
]

#portada([#centro()])
