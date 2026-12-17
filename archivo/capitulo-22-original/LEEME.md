# Capítulo 22 original (Asynchronous)

Copia del capítulo antes de reescribirlo (dic. 2026). Qué pasó con cada cosa:

- La analogía del café (no quedarse mirando la tetera): se mantiene, con la cocina del libro (hervir agua y cortar cebolla).
- `Future`, `async fn`, `.await`, el _runtime_ (Tokio) y `#[tokio::main]`: en el capítulo, con ejemplos probados (tokio 1.54) y figura (`src/figuras/capitulo_22.typ`).
- Corregido: el original decía que async «usa hilos para ejecutar más de un proceso a la vez». No es así: async deja que un mismo hilo atienda varias tareas mientras esperan. También se quitó `async-std`, que ya no se mantiene.
- `Stream`, el ejemplo de `reqwest` con una API (JSON con `serde`): Referencia rápida (`ref-async`), solo nombrados; el código completo queda aquí, en `a.typ`, por si se hace un capítulo de proyectos.
