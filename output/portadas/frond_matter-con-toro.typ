#import "/src/config/global.typ": *

// PORTADA INTERIOR
#page(numbering: none, header: none)[
  #set align(center)

  #align(left, text(18pt, weight: "bold")[VNCK#text(fill: rust-orange)[ey]])
  #v(1fr)

  #text(84pt, weight: "bold", fill: rust-orange)[Rust]
  #v(-1.6cm)
  #text(18pt, tracking: 7pt)[SOFTWARE SEGURO]
  #v(0.2cm)
  #text(14pt, style: "italic", fill: rust-mid)[Diviértete reescribiendo el universo]

  #v(1fr)

  // fibras de Hopf: círculos enlazados entre sí
  #box(width: 12cm, height: 11cm, {
    let colores = (rust-orange, rgb("#E0A04E"), rgb("#4B90D6"), rust-orange)
    for j in range(30) {
      let fi = j / 30 * 2 * calc.pi
      let puntos = range(121).map(i => {
        let t = i / 120 * 2 * calc.pi
        let (a, b) = (calc.cos(0.8), calc.sin(0.8))
        let d = 1.25 - b * calc.sin(t)
        let (x, y, z) = (a * calc.cos(t + fi) / d, a * calc.sin(t + fi) / d, b * calc.cos(t) / d)
        let (u, w) = (x * calc.cos(0.6) - z * calc.sin(0.6), x * calc.sin(0.6) + z * calc.cos(0.6))
        let v = y * calc.cos(0.45) - w * calc.sin(0.45)
        ((5.2 + u * 3.9) * 1cm, (4.9 + v * 3.9) * 1cm)
      })
      place(top + left, curve(
        stroke: 0.6pt + gradient.linear(..colores).sample(j / 30 * 100%),
        curve.move(puntos.first()), ..puntos.slice(1).map(q => curve.line(q))))
    }
  })

  #v(1fr)

  #text(14pt)[Luis Alexander Villanueva Alarcón]
  #v(0.1cm)
  #text(11pt, fill: rust-mid)[Primera edición · 2026]
]

// Galaxia pequeña, hermana de la portada, para fondo blanco
#let galaxia-mini(ancho: 6cm) = {
  let azar(n) = calc.fract(calc.abs(calc.sin(n * 12.9898) * 43758.5453))
  let tono = gradient.linear(rgb("#E0A04E"), rgb("#CE422B"), rgb("#4B90D6"))
  box(width: ancho, height: ancho * 0.7, {
    for i in range(3800) {
      let t = azar(i + 1)
      let r = 0.03 + 0.97 * calc.pow(t, 1.25)
      let a = calc.rem(i, 2) * calc.pi + 2.7 * calc.ln(5.4 * r + 0.35) + (azar(i + 7000) + azar(i + 9000) - 1) * 0.75
      let (x, y) = (r * calc.cos(a), r * calc.sin(a) * 0.52)
      let (c, n) = (calc.cos(-0.42), calc.sin(-0.42))
      let radio = (0.18 + 0.55 * calc.pow(azar(i + 3000), 5)) * 1mm
      place(center + horizon, dx: (x * c - y * n) * ancho * 0.48, dy: (x * n + y * c) * ancho * 0.48,
        circle(radius: radio, stroke: none, fill: tono.sample(t * 100%)))
    }
  })
}

// CRÉDITOS Y LICENCIA
#page(numbering: none, header: none)[
  #set text(size: 10.5pt)
  #set par(justify: false, leading: 0.55em, spacing: 1.1em)
  #let rotulo(t) = text(weight: "bold", fill: rust-orange)[#t]

  #text(24pt, weight: "bold")[Software seguro con Rust]

  por Luis Alexander Villanueva Alarcón (#text(weight: "bold")[VNCK#text(fill: rust-orange)[ey]])

  Copyright © 2026 Luis Alexander Villanueva Alarcón. \
  Publicado como libro abierto. Compuesto en Typst.

  #v(1em)
  #grid(columns: (1fr, 1fr), column-gutter: 1.5em, row-gutter: 0.7em,
    [#rotulo[Autor:] Alex Villanueva], [#rotulo[Diseño y portada:] VNCKey],
    [#rotulo[Idioma original:] español], [#rotulo[Composición:] Typst],
  )

  #v(1em)
  #rotulo[Historial de ediciones] \
  2026: Primera edición (en desarrollo)

  Correcciones, código fuente y traducciones: \
  #link("https://github.com/VNCKey/book-rs")

  #v(1fr)
  #align(center, galaxia-mini(ancho: 11cm))
  #v(1fr)
  #line(length: 100%, stroke: 0.6pt + rust-orange)
  #v(0.5em)

  #rotulo[Licencia] \
  El texto y las figuras se distribuyen bajo Creative Commons Atribución-CompartirIgual 4.0 Internacional (CC BY-SA 4.0): #link("https://creativecommons.org/licenses/by-sa/4.0/deed.es")[ver la licencia]. Puedes copiar, traducir y adaptar este libro citando al autor y compartiendo tu versión con la misma licencia. Los ejemplos de código se distribuyen bajo la licencia MIT.

  Los logotipos y marcas de terceros pertenecen a sus dueños y no están cubiertos por estas licencias.

  #rotulo[Aviso] \
  El autor ha procurado que la información y el código de este libro sean correctos, pero se ofrecen sin garantías. No asume responsabilidad por errores u omisiones ni por los daños derivados de su uso.
]

// DEDICATORIA
#page(numbering: none, header: none)[
  #set align(center)
  #v(1fr)

  // sistema binario: dos estrellas que orbitan un mismo centro
  #box(width: 11cm, height: 6cm, {
    let orbita(a, b, giro, color, fase) = {
      for i in range(150) {
        let t = i / 150 * 2 * calc.pi
        let (x, y) = (a * calc.cos(t), b * calc.sin(t))
        // la estela se desvanece detrás de cada estrella
        let cola = calc.rem-euclid(fase - t, 2 * calc.pi) / (2 * calc.pi)
        place(center + horizon,
          dx: (x * calc.cos(giro) - y * calc.sin(giro)) * 1cm,
          dy: (x * calc.sin(giro) + y * calc.cos(giro)) * 1cm,
          circle(radius: (0.25 + (1 - cola) * 0.55) * 1mm, stroke: none,
            fill: color.transparentize(cola * 85%)))
      }
      let (x, y) = (a * calc.cos(fase), b * calc.sin(fase))
      let (dx, dy) = ((x * calc.cos(giro) - y * calc.sin(giro)) * 1cm, (x * calc.sin(giro) + y * calc.cos(giro)) * 1cm)
      place(center + horizon, dx: dx, dy: dy, circle(radius: 6mm, stroke: none,
        fill: gradient.radial(color.transparentize(40%), color.transparentize(100%))))
      place(center + horizon, dx: dx, dy: dy, circle(radius: 2.4mm, stroke: none, fill: color))
    }
    orbita(4.6, 1.7, -0.32, rust-orange, 2.7)
    orbita(4.6, 1.7, 0.32, rgb("#4B90D6"), 0.45)
  })

  #v(1.5cm)
  #set text(style: "italic", size: 15pt)

  Para aquellos que ven en el código una forma de arte \
  y en la seguridad de memoria una virtud.

  #v(0.8cm)

  Y a mi gran amigo y padre del código, #text(fill: rust-orange)[Benjamin], \
  una gran persona que me enseñó todo lo que sé.

  #v(1.3fr)
]

// EPÍGRAFE
#page(numbering: none, header: none)[
  #set align(center)
  #v(1fr)

  // pasos sobre una espiral: crecen hasta llegar al siguiente
  #box(width: 9cm, height: 9cm, {
    let punto(k) = {
      let (r, a) = (0.35 * calc.exp(0.095 * k), 0.52 * k)
      (r * calc.cos(a), r * calc.sin(a))
    }
    for k in range(28) {
      let (x, y) = punto(k)
      let color = gradient.linear(rgb("#4B90D6"), rgb("#E0A04E"), rgb("#CE422B")).sample(k / 27 * 100%)
      place(center + horizon, dx: x * 1cm, dy: y * 1cm,
        circle(radius: (0.4 + k * 0.075) * 1mm, stroke: none, fill: color))
    }
    // el siguiente paso, todavía por compilar
    let (x, y) = punto(28)
    place(center + horizon, dx: x * 1cm, dy: y * 1cm,
      circle(radius: 2.6mm, stroke: (paint: rust-orange, thickness: 1pt, dash: "dashed")))
  })

  #v(1.5cm)

  #text(22pt, style: "italic")[
    No hace falta entenderlo todo hoy. \
    Basta con compilar el #text(fill: rust-orange)[siguiente paso].
  ]

  #v(0.8cm)
  #text(13pt, weight: "bold")[VNCK#text(fill: rust-orange)[ey]]

  #v(1.3fr)
]
