// Contraportada: nebulosa de fondo, el libro en pocas palabras y el logo
#import "/src/config/tema.typ": *
#import "/src/config/libro.typ": *
#import "arte.typ": cielo
#import "nebulosa.typ": nebulosa
#import "/src/componentes/logo.typ": logo-vnc

#page(paper: "a4", margin: 0pt, fill: noche, header: none, footer: none, numbering: none)[
  #set text(font: "EB Garamond", fill: white)
  #place(top + left, cielo())
  #place(top + left, nebulosa(10.5, 10.2, tam: 7.5))

  #place(top + center, dy: 19.6cm, block(width: 14cm, {
    set par(justify: false, leading: 0.7em, spacing: 1.1em)
    set align(center)
    text(13pt, fill: luma(225))[
      Un libro abierto para aprender Rust desde cero: desde cómo funciona tu computadora hasta los hilos y _async_.
    ]
    parbreak()
    text(13pt, fill: luma(225))[
      Pensado para quien empieza y para quien se distrae fácil: ideas cortas, dibujos en lugar de párrafos y ejemplos que funcionan.
    ]
    v(0.4em)
    text(14pt, style: "italic", fill: oro)[
      Rust promete programas rápidos y sin errores de memoria. \ Aquí aprendes por qué puede prometerlo.
    ]
  }))

  #place(bottom + center, dy: -1.4cm, {
    set align(center)
    logo-vnc(ancho: 1.5cm, letras: false)
    v(0.15cm)
    text(13pt, weight: "bold", marca)
    v(0.05cm)
    text(9pt, font: "JetBrains Mono", fill: luma(160), libro.repo.replace("https://", ""))
  })
]
