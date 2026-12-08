# Capítulo 8 original (Funciones)

Copia del capítulo antes de reescribirlo (dic. 2026). Qué pasó con lo que no quedó en el capítulo:

- Funciones con `&` y `&mut` (`longitud(&String)`, `incrementar(&mut i32)`, los ejemplos 1 a 4: vector, mayúsculas, resetear, intercambiar) → capítulo 9, Propiedad.
- Devolver `Vec<String>` y `vec![]` → capítulo 12, Colecciones.
- Funciones genéricas `<T>` (`mostrar`, `devolver_mismo`, `intercambiar<T>`, `convertir_en_vec`) → capítulo 15, Genéricos. OJO: `intercambiar<T>` con `let temp = *a;` NO compila para cualquier `T` (no se puede mover fuera de `&mut`); usar `std::mem::swap(a, b)`.
- Closures (`|a, b| a + b`) → capítulo 14, Iteradores.
- Funciones anidadas → Referencia rápida (hecho).
- `valor_mayor` con `return` en las dos ramas: cambiado por `limitar` (un `return` temprano de verdad).
- `cuadrado_con_semi` (con `x * x; 0`): era confuso; ahora hay una caja con el error real de poner `;`.
