#import "/src/config/global.typ": *

// SOBRE EL AUTOR  (pendiente: completar datos y foto)
#page[
  #cetz.canvas({
    import cetz.draw: *

    line((0, 0), (0, 2.0), stroke: (paint: rust-orange, thickness: 3pt, cap: "round"))

    content(
      (0.3, 1.2),
      anchor: "west",
      [
        #text(24pt, weight: "bold", fill: rust-dark)[Sobre el Autor]
      ],
    )

    circle((0, 2.0), radius: 0.08, fill: rust-orange, stroke: none)
  })


  #v(2em)

  #grid(
    columns: (1fr, 2fr),
    gutter: 2em,
    [
      #circle(radius: 40pt, fill: gray.lighten(50%)) // Espacio para tu foto
    ],
    [
      [Tu Nombre] es un apasionado de la tecnología con experiencia en [tu área]. Ha dedicado los últimos años a investigar [tu interés] y a compartir sus conocimientos con la comunidad de Rust.

      Puedes contactar con el autor en [Tu Web/Email/LinkedIn].
    ],
  )
]

