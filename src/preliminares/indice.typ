#import "/src/config/global.typ": *

// ÍNDICE: capítulos destacados, secciones discretas
#show outline.entry: it => {
  let capitulo = it.level == 1
  let fila = grid(
    columns: (if capitulo { 1.4cm } else { 1.1cm }, auto, 1fr, auto),
    column-gutter: (0pt, 6pt, 6pt),
    align: bottom, // número y título sobre la misma línea base
    if capitulo {
      // número grande; la bibliografía no lleva
      if it.prefix() != none { text(26pt, weight: "bold", fill: rust-orange, it.prefix()) }
    } else { text(fill: rust-orange, it.prefix()) },
    if capitulo { text(15pt, weight: "bold", fill: rust-dark, it.body()) } else { it.body() },
    if capitulo { line(length: 100%, stroke: 0.5pt + rust-orange.lighten(60%)) }
    else { text(fill: luma(180), repeat(gap: 4pt)[.]) },
    if capitulo { text(15pt, weight: "bold", fill: rust-orange, it.page()) }
    else { text(fill: rust-mid, it.page()) },
  )
  block(
    above: if capitulo { 1.8em } else { 0.75em },
    inset: (left: if capitulo { 0pt } else { 1.4cm }),
    sticky: capitulo,
    link(it.element.location(), fila),
  )
}
// Código en los títulos (`Vec`): en el índice, solo la letra de código, sin el fondo de cajita
#show raw: it => text(font: ("JetBrains Mono", "IBM Plex Mono"), size: 0.92em, it.text)
#outline(depth: 2)
