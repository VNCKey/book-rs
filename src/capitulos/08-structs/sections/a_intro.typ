#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_11.typ": juntar

= Structs

Un #termino("struct")[_struct_] (de _structure_, estructura) es un *tipo de dato que creas tú* para juntar varios valores relacionados en uno solo. Cada valor tiene su propio nombre y su propio tipo.

Por ejemplo, un libro tiene título, autor y año. En vez de guardarlos en tres variables sueltas, los juntas en un struct llamado `Libro`:

#juntar

Una tupla también junta datos, pero sin nombres: `libro.titulo` se entiende mucho mejor que `libro.0`.
