# Capítulo 14 original (Iteradores)

Copia del capítulo antes de reescribirlo (dic. 2026). Qué pasó con cada cosa:

- `next()`, `iter`, `iter_mut`, `into_iter`, `map`, `filter`, `collect`, `sum`, `count`, `find` y que son perezosos: en el capítulo, con figuras (`src/figuras/capitulo_14.typ`). Los _closures_ se explican ahí por primera vez.
- Rangos, `rev`, `step_by`, `break`, `continue`, etiquetas y `enumerate`: ya están en Control de flujo y `ref-control`.
- `for` con `&vec`/`&mut vec`, tuplas en `for` (`HashMap`), `chars` y `bytes`: Colecciones y su referencia.
- `zip`, `any`, `all`, `take`, `skip`, `fold`, `position`, `retain`, `sort_by_key`: Referencia rápida (`ref-iteradores`).
- Recorrer con índices (`for i in 0..v.len()`): quitado; `enumerate` hace lo mismo sin salirse.
- La nota «Detallar los iteradores con javascript»: hecha, al final del capítulo.
