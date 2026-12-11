# Capítulo 17 original (Lifetimes)

Copia del capítulo antes de reescribirlo (dic. 2026). Qué pasó con cada cosa:

- El préstamo que dura más que su dueño, `'a` en funciones (`mas_largo`), por qué casi nunca se escribe, structs con `'a` y `'static`: en el capítulo, con figuras (`src/figuras/capitulo_17.typ`).
- Las tres reglas para no escribirlo (_elision_), `impl<'a>`, enums con `'a`, varios _lifetimes_ (`'a`, `'b`), `T: 'a` y _traits_ con _lifetimes_: Referencia rápida (`ref-lifetimes`).
- `primera_palabra` con `as_bytes`: cambiado por una versión con `split`, más corta.
