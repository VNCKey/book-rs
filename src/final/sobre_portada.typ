#import "/src/config/global.typ": *
#import "/src/portada/arte.typ": centro, satelites

// SOBRE LA PORTADA (colofón)
#page[
  #heading(numbering: none, outlined: false)[Sobre la portada]

  Cada figura de la portada tiene un motivo.

  // recorte de la portada centrado en (x, y), con lado w por h en cm
  #let mini(x, y, w, h, dibujo) = {
    let e = calc.min(2.6 / w, 2.2 / h)
    box(width: 2.8cm, height: 2.4cm, fill: rgb("#030305"), radius: 2mm, clip: true,
      align(center + horizon, scale(e * 100%, reflow: true,
        box(width: w * 1cm, height: h * 1cm, clip: true,
          place(top + left, dx: (w / 2 - x) * 1cm, dy: (h / 2 - y) * 1cm,
            box(width: 21cm, height: 29.7cm, dibujo))))))
  }
  #let figuras = satelites()
  #let ficha(imagen, nombre, idea) = grid(
    columns: (auto, 1fr), column-gutter: 8pt, align: horizon,
    imagen, [*#nombre* \ #text(10.5pt)[#idea]],
  )

  #grid(columns: (1fr, 1fr), column-gutter: 14pt, row-gutter: 12pt,
    ficha(mini(10.5, 18.5, 11, 9, centro()), [Galaxia espiral], [El universo que vamos a reescribir.]),
    ficha(mini(3.5, 13.5, 2.6, 3.4, figuras), [Cono de luz], [Relatividad: qué puede influir en qué.]),
    ficha(mini(17.5, 13.5, 3.6, 3.4, figuras), [Superficie con pasos], [Descenso del gradiente: así aprende la IA.]),
    ficha(mini(7.4, 25.95, 2.2, 1.4, figuras), [Ondas trenzadas], [Concurrencia.]),
    ficha(mini(10.5, 25.95, 1.6, 1.6, figuras), [Órbitas], [Asincronía: cada tarea avanza a su ritmo.]),
    ficha(mini(13.6, 25.95, 2.2, 1.6, figuras), [Un punto y tres formas], [Un mismo código, varias plataformas.]),
  )
]
