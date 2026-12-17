#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_01.typ": camino-ferris

= Conclusión

Empezaste con interruptores que se encienden y se apagan, y con una cocina: el procesador cocina, la memoria es la mesa y el disco, la despensa. Hoy sabes quién recoge cada plato de esa mesa y cuándo, y por qué Rust no deja que nadie pise los casilleros de otro. Esa era la gran idea del libro, y ya es tuya.

== Lo que ya sabes hacer

#tarjetas(
  columnas: 3,
  tarjeta("Base", none, [Fundamentos])[Instalar Rust, usar Cargo, variables, tipos, control de flujo y funciones.],
  tarjeta("Núcleo", none, [Lo propio de Rust])[Propiedad y préstamos, colecciones, structs, enums, `Option`, `Result` y _lifetimes_.],
  tarjeta("Oficio", none, [Programar en serio])[Genéricos, _traits_, iteradores, módulos, tests, punteros inteligentes, hilos y _async_.],
)

== Qué sigue

Un lenguaje se aprende *construyendo*. Elige algo pequeño que te apetezca y termínalo:

- Una lista de tareas en la terminal: un `struct` para cada tarea, un `Vec` para guardarlas y un `enum` para su estado.
- Un contador de palabras de un archivo, con un `HashMap` y `Result` para cuando el archivo no existe.
- Un programa que pida varias páginas web a la vez, con _async_.

Y para seguir aprendiendo:

- #link("https://doc.rust-lang.org/book/")[_The Rust Programming Language_], el libro oficial, gratis y en línea. Ahora lo leerás mucho más rápido.
- #link("https://doc.rust-lang.org/rust-by-example/")[_Rust by Example_]: cada tema, con un programa que puedes ejecutar.
- #link("https://github.com/rust-lang/rustlings")[Rustlings] y #link("https://exercism.org/tracks/rust")[Exercism]: ejercicios cortos que el compilador corrige por ti.
- `cargo clippy`: revisa tu código y te sugiere cómo escribirlo mejor, con explicaciones.

Habrá días en que el compilador te frene una y otra vez. Es normal, también para quien lleva años con Rust. Lee el mensaje con calma: casi siempre dice qué pasa y cómo arreglarlo. Cada error que entiendes es algo que ya no te pasará cuando el programa esté en manos de otras personas.

Gracias por leer. Diviértete reescribiendo el universo.

#v(1fr)

#camino-ferris([La cocina], [Variables y tipos], [Propiedad], [Structs y enums], [Traits], [Hilos y async])
