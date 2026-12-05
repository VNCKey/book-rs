// Portada: galaxia espiral con figuras de física y matemática
#import "arte.typ": *
#set page(paper: "a4", margin: 0pt, fill: rgb("#030305"))
#set text(font: "EB Garamond", fill: white)

#let portada(arte, formula) = page[
  #place(top + left, cielo())
  #place(top + left, arte)
  #let margen = 1.8cm
  #let mayus(t, size: 11pt, fill: white, tracking: 4pt) = text(size, fill: fill, tracking: tracking, upper(t))

  // cabecera: marca en dos colores, arriba a la izquierda
  #place(top + left, dx: margen, dy: 1.4cm, text(26pt, weight: "bold", tracking: 1pt)[VNCK#text(fill: cols.at(0))[ey]])

  // título centrado
  #place(top + center, dy: 4cm, text(112pt, weight: "bold", fill: cols.at(0), tracking: -2pt)[Rust])
  #place(top + center, dy: 7.9cm, mayus(size: 21pt, tracking: 8pt)[Software seguro])
  #place(top + center, dy: 9.3cm, text(17pt, style: "italic", fill: cols.at(1))[Diviértete reescribiendo el universo])

  // guiño a Rust: el primer programa, coloreado a mano
  #place(top + center, dy: 23.9cm, {
    set text(font: "JetBrains Mono", size: 11pt, fill: luma(190))
    let c(color, t) = text(fill: color, t)
    c(cols.at(0), "fn "); c(cols.at(2), "main"); "() { "
    c(cols.at(2), "println!"); "("; c(cols.at(1), "\"¡Hola, universo!\""); "); }"
  })

  // pie
  #place(bottom + right, dx: -margen, dy: -1.25cm, mayus[Alex Villanueva])
]

#portada([#centro() #satelites()], $r = a e^(b theta)$)
