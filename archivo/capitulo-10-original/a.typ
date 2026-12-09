#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *

= Colecciones

A diferencia de los tipos de datos escalares y compuestos, cuyos
tamaños son conocidos en tiempo de compilación y que se almacenan generalmente en el stack, las colecciones
de Rust están diseñadas para manejar datos de tamaño dinámico y utilizan memoria asignada en el heap.

Una colección es una estructura de datos capaz de almacenar múltiples valores, pero, a diferencia de los
arrays o las tuplas, su contenido puede crecer o reducirse dinámicamente durante la ejecución del programa.
Esto permite trabajar con cantidades de datos que no se conocen de antemano, como entradas de usuario,
resultados de cálculos, datos provenientes de archivos o redes.
