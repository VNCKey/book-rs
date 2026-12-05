// ▓ PORTADA EXTERIOR
#include "/src/portada/portada.typ"


// HOJA DE RESPETO
#pagebreak()
#pagebreak()
// FIN HOJA DE RESPETO

// ▓ CONFIGURACION GLOBAL
#import "/src/config/global.typ": *
#show: template

#include "/src/preliminares/frond_matter.typ"

// ÍNDICE
#outline(depth: 3)

#include "/src/preliminares/prefacio.typ"

#pagebreak(weak: true)

//Módulos:
#include "/src/capitulos/mod.typ"

#bibliography("/refs.bib")

#include "/src/final/sobre_portada.typ"
#include "/src/final/sobre_autor.typ"
