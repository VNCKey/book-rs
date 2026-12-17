# Capítulo 19 original (Tests)

Copia del capítulo antes de reescribirlo (dic. 2026). Qué pasó con cada cosa:

- Qué es un test, `#[test]`, `assert!`, `assert_eq!`, `assert_ne!`, `mod tests` con `#[cfg(test)]` y `use super::*`, tests de integración en `tests/`, tests en la documentación (`///`), `#[should_panic]` y filtrar tests (`cargo test suma`): en el capítulo, con un ejemplo nuevo (`con_descuento`) y figuras (`src/figuras/capitulo_19.typ`).
- Tests que devuelven `Result`, `--test-threads=1` (tests en paralelo o de uno en uno): Referencia rápida (`ref-tests`).
- La lista de «beneficios» y la de «por qué son importantes»: resumidas en la introducción y en «¿Y en otros lenguajes?».
- Corregido: el ejemplo de test en la documentación no tenía las ``` dentro del `///`, así que Rust no lo ejecutaba. `mi_crate` cambiado por el nombre real del ejemplo.
