#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_06.typ": tamanos, mapa-tipos

= Tipos de datos

En el capítulo anterior viste nombres como `i32` o `u8`. Ahora toca conocerlos de verdad.

Recuerda los casilleros de la memoria del capítulo 1: cada uno guarda un byte. Un #termino("tipo")[_tipo_] le dice a Rust dos cosas sobre un dato: *cuántos casilleros ocupa* y *qué clase de dato es* (un número, una letra, un sí o un no…).

#tamanos

Rust necesita saber el tipo de cada dato _antes_ de que el programa funcione. Así el inspector puede revisar que no mezcles cosas que no encajan, como sumar un número con una letra, y la computadora sabe exactamente cuánto espacio reservar.

#mapa-tipos

Empezamos por los simples.
