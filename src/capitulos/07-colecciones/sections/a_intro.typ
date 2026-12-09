#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_10.typ": colecciones-vistazo

= Colecciones

Un array tiene un tamaño fijo: `[i32; 4]` guarda cuatro números, ni uno más. Pero muchas veces no sabes cuántos datos vas a tener: las tareas de una lista, las palabras de un texto, los usuarios que se conectan. Para eso están las #termino("coleccion")[_colecciones_]: grupos de valores que pueden crecer y encoger mientras el programa funciona.

Como pueden crecer, sus datos viven en el heap, igual que las letras de un `String`. Este capítulo enseña las tres colecciones que más vas a usar:

#colecciones-vistazo
