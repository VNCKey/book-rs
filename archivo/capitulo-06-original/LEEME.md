# Capítulo 6 original (antes de la revisión de dic. 2026)

Copia exacta de `src/capitulos/03-tipos/sections/` antes de reescribirlo.
Temas que salieron de la lectura principal y dónde deberían ir:

- Enteros: `as`, conversiones (narrowing) → capítulo de traits/errores. `wrapping_*`, `checked_*`, `saturating_*`, `overflowing_*` → capítulo de errores. Literales de byte `b'A'` → caracteres/consultar. Sufijos, bases, MIN/MAX, abs/pow → «Para consultar» (hecho).
- Decimales: conversiones con `as` (f64→f32, a enteros) → capítulo de traits/errores. `copysign`, `signum`, `is_sign_*`, `{:10.2}`/`{:<10.2}` → referencia si hace falta. Métodos y valores especiales → Referencia rápida (hecho).
- Booleanos: el original decía que `^` tiene la menor precedencia; es falso (en Rust va antes que las comparaciones y que `&&`). `to_string()` → capítulo de textos. XOR, `as u8` y precedencia → Referencia rápida (hecho).
- Caracteres: `is_alphanumeric`, `is_ascii_digit`, `is_control`, `\x7F` → referencia si hace falta. Métodos y escapes principales → Referencia rápida (hecho).
- Tuplas: tupla vacía `()` y devolver varios valores → capítulo de funciones. Límite de 12 elementos para `Debug` → traits. `&str` en los ejemplos cambiado por `i32`, `char`, `bool`.
- Arrays: `.get()` con `match` y `first()`/`last()` (devuelven `Option`) → capítulo de enums/errores. Copia y movimiento, `clone()` → capítulo de propiedad. Límite de tamaño, pila y `Vec` → capítulos de colecciones y punteros. Slices `&arr[1..4]` → capítulo de propiedad/textos. Anidadas, rest pattern, comparaciones, `contains`, `into` → Referencia rápida (hecho).
- La tabla de los enteros (tipo, bytes, desde, hasta) se unió con la figura de los casilleros. `i128` y `u128` → Referencia rápida (hecho).
