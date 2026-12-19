// ▓ PORTADA EXTERIOR
#include "/src/portada/portada.typ"


// HOJA DE RESPETO
#pagebreak()
#pagebreak()
// FIN HOJA DE RESPETO

// ▓ CONFIGURACION GLOBAL
#import "/src/config/global.typ": *
#show: template
#register-glossary(terminos)

#include "/src/preliminares/frond_matter.typ"

// ÍNDICE
#include "/src/preliminares/indice.typ"

#include "/src/preliminares/prefacio.typ"

#pagebreak(weak: true)

//Módulos:
#include "/src/capitulos/mod.typ"

#include "/src/final/glosario.typ"
#include "/src/final/referencia.typ"
#include "/src/final/recursos.typ"

#pagebreak(weak: true)
#bibliography("/refs.bib")

#include "/src/final/sobre_autor.typ"

#include "/src/portada/contraportada.typ"
