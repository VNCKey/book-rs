#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *

= Conclusión

Llegaste hasta aquí. Empezaste sin saber qué es un compilador y ahora entiendes la propiedad, los préstamos, los traits y hasta cómo organizar un proyecto. Eso es mucho.

== Lo que ya sabes hacer

#tarjetas(
  columnas: 3,
  tarjeta("Base", none, [Fundamentos])[Instalar Rust, usar Cargo, variables, tipos y control de flujo.],
  tarjeta("Núcleo", none, [Lo propio de Rust])[Propiedad, préstamos, enums, `Option`, `Result` y tiempos de vida.],
  tarjeta("Oficio", none, [Programar en serio])[Genéricos, traits, iteradores, módulos, tests, punteros inteligentes, hilos y _async_.],
)

== Qué sigue

Aprender un lenguaje se hace *construyendo*. Algunas ideas para continuar:

- Un programa de terminal: una lista de tareas, una calculadora o un juego de adivinar.
- Leer el libro oficial, _The Rust Programming Language_ (en la bibliografía).
- Practicar con ejercicios pequeños y revisar tus soluciones con `cargo clippy`, que sugiere mejoras.
- Explorar el repositorio de este libro y proponer correcciones: es abierto.

#en-simple[
  Es normal que a veces el compilador te frene. Cada error que entiendes te enseña algo, y el mensaje casi siempre dice qué hacer. Los errores no son tu enemigo: son el mejor profesor de Rust.
]

Gracias por leer. Diviértete reescribiendo el universo.
