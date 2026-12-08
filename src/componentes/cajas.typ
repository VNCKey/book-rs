// Cajas de lectura: etiqueta pequeña + icono (el color nunca va solo)
#import "/src/config/tema.typ": *

// icono de línea en un lienzo de 14pt
#let icono(color, tipo) = box(width: 14pt, height: 14pt, {
  let s = (paint: color, thickness: 1.2pt, cap: "round", join: "round")
  let linea(a, b) = place(line(start: a, end: b, stroke: s))
  let aro(x, y, r) = place(dx: x - r, dy: y - r, circle(radius: r, stroke: s))
  if tipo == "idea" {        // bombilla
    aro(7pt, 5.5pt, 4.5pt)
    linea((5pt, 11.5pt), (9pt, 11.5pt))
    linea((5.8pt, 13.8pt), (8.2pt, 13.8pt))
  } else if tipo == "lupa" {
    aro(6pt, 6pt, 4.5pt)
    linea((9.3pt, 9.3pt), (13pt, 13pt))
  } else if tipo == "aviso" { // triángulo con !
    place(polygon(stroke: s, (7pt, 1pt), (13.5pt, 12.5pt), (0.5pt, 12.5pt)))
    linea((7pt, 5pt), (7pt, 8.3pt))
    linea((7pt, 10.4pt), (7pt, 10.5pt))
  } else if tipo == "codigo" { // </>
    linea((4pt, 3pt), (0.5pt, 7pt))
    linea((0.5pt, 7pt), (4pt, 11pt))
    linea((10pt, 3pt), (13.5pt, 7pt))
    linea((13.5pt, 7pt), (10pt, 11pt))
    linea((8.3pt, 2pt), (5.7pt, 12pt))
  } else {                    // visto bueno
    aro(7pt, 7pt, 6.3pt)
    linea((4pt, 7.2pt), (6.2pt, 9.4pt))
    linea((6.2pt, 9.4pt), (10.2pt, 4.8pt))
  }
})

// Marco redondeado con el título sobre el borde (como un «legend»):
// el título tapa la línea con un fondo blanco, igual que la hoja
#let caja-nivel(etiqueta, color, tipo, cuerpo) = block(
  breakable: false, // una caja se lee entera
  width: 100%,
  above: 1.8em, below: 1.4em,
  inset: (left: 12pt, right: 12pt, top: 11pt, bottom: 9pt),
  radius: 5pt,
  stroke: 0.9pt + color,
)[
  #place(top + left, dx: 0pt, dy: -11pt - 0.62em,
    box(fill: white, inset: (x: 4pt), outset: (y: 1pt),
      stack(dir: ltr, spacing: 4pt,
        box(baseline: 2.5pt, icono(color, tipo)),
        text(11.5pt, weight: "bold", fill: color, etiqueta))))
  #cuerpo
]
#let en-simple(cuerpo) = caja-nivel("En simple", rgb("#2E7D5B"), "idea", cuerpo)
#let a-fondo(cuerpo) = caja-nivel("A fondo", rgb("#2F5D8C"), "lupa", cuerpo)
#let error-comun(cuerpo) = caja-nivel("Error común", rust-orange, "aviso", cuerpo)
#let pruebalo(cuerpo) = caja-nivel("Pruébalo", rgb("#9A6B00"), "codigo", cuerpo)
#let ya-sabes(cuerpo) = caja-nivel("Ya sabes", rust-mid, "listo", cuerpo)
