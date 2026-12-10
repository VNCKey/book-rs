// Dos fragmentos de código lado a lado: el que compila y el que no.
// La marca va en la barra de cada bloque: ✓ en verde si compila, ✗ en rojo si no.
#import "/src/config/tema.typ": *
#import "marco.typ": estado-actual

#let comparar(bien, mal) = {
  let col(estado, codigo) = block(breakable: false, {
    estado-actual.update(estado)
    raw(codigo, lang: "rust", block: true)
    estado-actual.update(none)
  })
  grid(columns: (1fr, 1fr), column-gutter: 12pt,
    col(true, bien),
    col(false, mal),
  )
}
