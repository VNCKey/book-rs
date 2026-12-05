// ▓ PORTADA EXTERIOR
#include "/src/utils/portada.typ"


// HOJA DE RESPETO
#pagebreak()
#pagebreak()
// FIN HOJA DE RESPETO

// ▓ CONFIGURACION GLOBAL
#import "/src/config/global.typ": *
#show: template

#include "/src/contents/frond_matter.typ"

// ÍNDICE
#outline(depth: 3)

#include "/src/contents/prefacio.typ"

#pagebreak(weak: true)

//Módulos:
#include "/src/contents/mod.typ"

#bibliography("/refs.bib")

#include "/src/contents/sobre_portada.typ"
#include "/src/contents/sobre_autor.typ"
