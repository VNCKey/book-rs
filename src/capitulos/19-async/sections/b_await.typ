#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *

== `async fn` y `.await`

Una función con `async` delante es una función que puede pausarse:

#resaltado(```rust
async fn hervir_agua() -> &'static str {
    sleep(Duration::from_millis(300)).await;
    "agua hervida"
}
```.text, (
  (line: 1, start: 1, end: 5, fill: rust-orange),
  (line: 2, start: 38, end: 43, fill: rgb("#3d8ed9")),
))

#leyenda(
  (rust-orange, "async", [La función *puede pausarse*. Al llamarla no se ejecuta todavía: devuelve un _future_, una tarea por hacer.]),
  (rgb("#3d8ed9"), ".await", [*Espera* a que algo termine. Mientras tanto, el hilo queda libre para otras tareas.]),
)

`sleep` espera 300 milisegundos, como el agua que tarda en hervir. Es la versión `async` de `thread::sleep`: en vez de dejar parado al cocinero, lo libera mientras pasa el tiempo.

Un #termino("future")[_future_] se parece a los iteradores: es *perezoso*. Llamar a `hervir_agua()` no hierve nada; solo prepara la tarea. Empieza cuando alguien la espera con `.await`.

#error-comun[
  #raw("unused implementer of `Future` that must be used") \
  #raw("note: futures do nothing unless you `.await` or poll them") \
  Llamaste a una función `async` sin `.await`. No se ejecutó: añade `.await` detrás.
]

=== El _runtime_: Tokio

¿Quién decide qué tarea trabaja mientras las otras esperan? Un #termino("runtime")[_runtime_]: un programa que reparte el trabajo, como el jefe de cocina. Rust no trae ninguno de serie, para que cada proyecto elija el suyo. El más usado es *Tokio*. Se añade al proyecto con:

```bash
cargo add tokio --features full
```

`--features full` pide todas sus partes (el tiempo, la red, los archivos…). Después, `#[tokio::main]` encima de `main` pone en marcha el _runtime_ y deja que `main` también sea `async`:

#en-archivo("src/main.rs")[```rust
use tokio::time::{sleep, Duration};

async fn hervir_agua() -> &'static str {
    sleep(Duration::from_millis(300)).await;
    "agua hervida"
}

async fn cortar_cebolla() -> &'static str {
    sleep(Duration::from_millis(200)).await;
    "cebolla cortada"
}

#[tokio::main]
async fn main() {
    let agua = hervir_agua().await;
    let cebolla = cortar_cebolla().await;
    println!("{} y {}", agua, cebolla);
}
```]

#salida("agua hervida y cebolla cortada")

#error-comun[
  #raw("`main` function is not allowed to be `async`"): falta `#[tokio::main]` encima de `main`. Sin _runtime_, nadie puede repartir las tareas.
]
