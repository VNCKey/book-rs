#import "/src/config/global.typ": *

// ÍNDICE: el naranja solo en el número del capítulo; secciones en gris y discretas.
// Cada capítulo va con sus secciones en un bloque que no se parte entre páginas.
#let fila-seccion(h) = {
  let loc = h.location()
  let numero = numbering(h.numbering, ..counter(heading).at(loc))
  let pagina = numbering(loc.page-numbering(), ..counter(page).at(loc))
  link(loc, grid(
    columns: (1.1cm, auto, 1fr, auto),
    column-gutter: (0pt, 6pt, 6pt),
    align: bottom,
    text(fill: luma(150), numero),
    h.body,
    text(fill: luma(205), repeat(gap: 4pt)[.]),
    text(fill: luma(110), pagina),
  ))
}

#show outline.entry.where(level: 2): none
#show outline.entry.where(level: 1): it => {
  let loc = it.element.location()
  let siguiente = query(heading.where(level: 1).after(loc)).filter(h => h.location() != loc).first(default: none)
  let sel = heading.where(level: 2).after(loc)
  let sel = if siguiente == none { sel } else { sel.before(siguiente.location()) }
  let secciones = query(sel).filter(h => h.outlined)
  let fila = grid(
    columns: (1.4cm, 1fr, auto),
    column-gutter: (0pt, 12pt),
    align: bottom, // número y título sobre la misma línea base
    // número grande; la bibliografía no lleva
    if it.prefix() != none { text(26pt, weight: "bold", fill: rust-orange, it.prefix()) },
    text(15pt, weight: "bold", fill: rust-dark, it.body()),
    text(15pt, weight: "bold", fill: rust-dark, it.page()),
  )
  block(above: 1.8em, breakable: false, {
    link(loc, fila)
    for h in secciones {
      block(above: 0.75em, inset: (left: 1.4cm), fila-seccion(h))
    }
  })
}
// Código en los títulos (`Vec`): igual que las demás palabras, como en los propios títulos
#show raw: it => text(font: "EB Garamond", size: 1.25em, it.text)
#outline(depth: 2)
