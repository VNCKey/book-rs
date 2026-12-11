// Código con partes resaltadas por línea y columna (sin introspección: siempre converge).
// highlights: ((line: 1, start: 1, end: 9, fill: color), ...), columnas desde 1.
#import "@preview/codly:2.0.0" as codly
#import "/src/config/tema.typ": *
#import "marco.typ": marco-codigo, en-archivo

#let resaltado(texto, highlights, lang: "rust", terminal: false, archivo: none, ..opciones) = if terminal {
  // en la terminal (fondo oscuro) no hay recuadros: se colorea el texto de cada línea
  block(width: 100%, breakable: false, fill: noche.lighten(5%), radius: 4pt, inset: (x: 12pt, y: 5pt), {
    show raw: set text(size: 10.5pt, fill: luma(225))
    let por-linea = (:)
    for h in highlights { por-linea.insert(str(h.line), h.fill.lighten(30%)) }
    show raw.line: it => text(fill: por-linea.at(str(it.number), default: luma(225)), it)
    raw(texto, block: true, lang: "txt")
  })
} else {
  // el estilo (números, colores suaves) viene de las reglas de codly en global.typ
  marco-codigo(lang, codly.new(raw(texto, block: true, lang: lang), highlights: highlights, ..opciones), archivo: archivo)
}

// Oculta en `resaltado` las n líneas que irían antes de la línea `pos`:
// #resaltado(texto, (), ..oculto(2, 3, [los mismos campos]))
#let oculto(pos, n, idea, sangria: 2em) = arguments(skips: ((pos, n),), skip-number: none,
  skip-line: text(fill: luma(130))[#h(sangria)⋯ #emph(idea)])
