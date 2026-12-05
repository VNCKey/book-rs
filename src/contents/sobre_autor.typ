#import "/src/config/global.typ": *

// SOBRE EL AUTOR  (pendiente: completar datos y foto)
#page[
  #heading(numbering: none, outlined: false)[Sobre el autor]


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

