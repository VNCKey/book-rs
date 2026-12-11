# Capítulo 17 original (Modularidad)

Copia del capítulo antes de reescribirlo (dic. 2026). Ahora va antes de Lifetimes. Qué pasó con cada cosa:

- _Packages_, _crates_ (programa y librería), `mod`, `pub`, rutas, `use`, `crate::`, `super::`, módulos en archivos y carpetas, librerías externas: en el capítulo, con figuras (`src/figuras/capitulo_17.typ`). Un solo ejemplo, `tienda` con `precios` y `ofertas`, en vez de varios.
- `self::`, `pub(crate)`, `pub(super)`, `use …::*`, `use … as`, `pub use` y el estilo antiguo con `mod.rs`: Referencia rápida (`ref-modulos`).
- Corregido: en el ejemplo de `lib.rs`, `main.rs` usaba `crate::calculadora`; desde el programa hay que usar el nombre del _package_.
- Los ejemplos de abuelo, padre e hijo con emojis: quitados; `super::` se explica con `ofertas`.
