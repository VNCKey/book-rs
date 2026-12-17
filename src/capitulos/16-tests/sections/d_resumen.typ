#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_01.typ": camino-ferris

== ¿Y en otros lenguajes?

En muchos lenguajes, los tests necesitan una herramienta aparte: JUnit en Java, Jest en JavaScript, pytest en Python. Cada proyecto elige la suya y la instala. En Rust vienen con Cargo: todos los proyectos los escriben igual y los ejecutan con el mismo comando, y los ejemplos de la documentación se prueban solos.

#pruebalo[
  Escribe en la librería `descuentos` una función que multiplique el precio por la cantidad: \ `fn precio_final(precio: u32, cantidad: u32) -> u32`. \ Escribe un test con `assert_eq!` para 3 unidades de 250 céntimos. Después cambia `*` por `+` y lee lo que dice `cargo test`: ¿qué es `left` y qué es `right`?
]

#ya-sabes[
  Un test es una función con `#[test]` que comprueba otra, y `cargo test` los ejecuta todos. `assert_eq!`, `assert_ne!` y `assert!` comprueban: si fallan, el test falla y te dice qué esperabas (`right`) y qué salió (`left`). Los tests van en `mod tests` con `#[cfg(test)]`, en la carpeta `tests/` (vistos desde fuera) o como ejemplos en la documentación. `#[should_panic]` prueba que una función se detiene cuando debe. Un test de propiedades (_proptest_) inventa cientos de casos para comprobar una regla, y el _fuzzing_ busca durante horas entradas que tiren tu programa.
]

#v(1fr)

#camino-ferris([\#[test]], [assert_eq!], [should_panic], [tests/], [proptest])
