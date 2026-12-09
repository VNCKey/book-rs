# Capítulo 10 original (Colecciones)

Copia del capítulo antes de reescribirlo (dic. 2026): `a.typ` (intro), `b.typ` (Vec), `c.typ` (String), `d.typ` (HashMap). Era un catálogo de más de 60 subsecciones de métodos, con `Option`, closures, iteradores y `Result` usados sin explicar. Qué pasó con cada cosa:

- Lo básico de `Vec`, `String` y `HashMap` (crear, leer, cambiar, recorrer, `get`, `entry`): en el capítulo, con figuras (`src/figuras/capitulo_10.typ`).
- `Option`: presentado en el capítulo como «una caja que puede venir vacía» (`Some`/`None` con `match`); a fondo, en el capítulo de enums.
- Métodos sin closures (insert, remove, sort, dedup, split_off, trim, find, split, replacen, get_mut, remove_entry, keys, values…): Referencia rápida (`ref-vec`, `ref-textos`, `ref-hashmap`).
- Con closures o iteradores (`retain`, `position`, `sort_by`, `sort_by_key`, `and_modify`, `iter().map().collect()`, `chars().rev()`, convertir a Vec, ordenar un HashMap, `zip`): capítulo de iteradores.
- `parse`, `binary_search`, `try_into` (devuelven `Result`): capítulo de errores.
- Claves con `Eq`/`Hash`, HashMap con structs propios, comparar: capítulos de structs y traits.
- Copia y movimiento de `Vec`/`String`: ya está en el capítulo 9 (propiedad).
- `BTreeMap`, `HashSet`, `VecDeque` («cuándo usar otros tipos»): tabla en la referencia.
- Complejidad O(1), `shrink_to_fit`, `reserve_exact`, validación UTF-8 con `from_utf8`: detalle de experto; `reserve`/`shrink_to_fit` en la referencia, el resto queda aquí.
