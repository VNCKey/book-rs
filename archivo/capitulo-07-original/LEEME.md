# Capítulo 7 original (Control de flujo)

Copia del capítulo antes de reescribirlo (dic. 2026). Qué pasó con lo que no quedó en el capítulo:

- `if` con resultados `&str` ("adulto", "par"): cambiados por números (`&str` aún no se ha explicado).
- `if` dentro de `format!`: → capítulo de textos (colecciones).
- Operadores lógicos: ya están en el cap. 6 (booleanos); queda una línea.
- `match`: tuplas, guardas `if`, variables en el patrón → Referencia rápida (hecho) y capítulo de enums. `unreachable!()` → capítulo de errores.
- `for` sobre `Vec` (`vec![]`), `&v`, `&mut v`, `*x` y "consumir vs prestar" → capítulos de colecciones y propiedad.
- `for` sobre textos: `.chars()`, `.bytes()`, `.split_whitespace()`, `.lines()` → capítulo de textos (colecciones).
- `.rev()`, `.step_by()`, `continue 'etiqueta`, el "Resumen de for" → Referencia rápida (hecho). `.iter()` a fondo → capítulo de iteradores.
- Matrices 2D con `for` → quitado (las matrices están en la referencia de arrays).
- "Casos comunes": suma y máximo quedan; contar pares y buscar un nombre (`&str`) → ideas para ejercicios.
- `while` con índice frente a `for`: queda como una frase en «¿Cuál uso?».
