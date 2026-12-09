# Capítulo 9 original (Propiedad y préstamos; antes «Seguridad de Memoria en Rust»)

Copia del capítulo antes de reescribirlo (dic. 2026). Qué pasó con lo que no quedó:

- Intro con jerga (use-after-free, double free, data races, Android, Firefox, blockchain): quitada; la idea está en el cap. 2.
- Diagramas de pila y heap en texto con guiones: sustituidos por figuras (`src/figuras/capitulo_09.typ`).
- Stack frames de funciones: quitado (detalle de experto).
- Analogía del restaurante: cambiada por la de la cocina del libro.
- Tabla «Tipos en el Stack»: repetía el cap. 6. Tabla «Tipos en el Heap» (`Vec`, `Box`, `HashMap`, `HashSet`, `Rc`, `Arc`, `Cow`): → capítulos de colecciones (Vec, HashMap, HashSet) y punteros (Box, Rc, Arc, Cow).
- Lista de tipos Copy / no Copy con Box, Rc, Arc → capítulo de traits (`Copy`, `Clone`) y punteros.
- Sección Lifetimes (referencia que sobrevive al valor, `does not live long enough`) → capítulo de lifetimes. En el cap. 9 queda una frase.
- «Préstamo inmutable vs mutable»: tenía el bloque de código duplicado y hablaba de un `r2` que no existía. Corregido en la versión nueva.
- Ejemplos de `&`/`&mut` que venían del cap. 8 (`longitud(&String)`, `incrementar(&mut i32)`): usados aquí. `agregar_elemento(&mut Vec)` y `resetear(&mut [i32])` → capítulo de colecciones. `a_mayusculas` → capítulo de textos. `intercambiar(&mut, &mut)` → `std::mem::swap`, referencia o punteros.
