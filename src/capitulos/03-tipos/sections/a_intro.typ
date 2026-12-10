#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_06.typ": mapa-tipos

= Tipos de datos

En el capítulo anterior viste nombres como `i32` o `u8`. Ahora toca conocerlos de verdad.

Un #termino("tipo")[_tipo_] le dice a Rust *qué clase de dato* guardas: un número, una letra, un sí o un no… Estos son los que vas a conocer:

#mapa-tipos

Rust necesita saber el tipo de cada dato _antes_ de que el programa funcione. Así el inspector puede revisar que no mezcles cosas que no encajan, como sumar un número con una letra. Y la computadora sabe *cuánto espacio reservar* en la memoria.

Empezamos por los simples.
