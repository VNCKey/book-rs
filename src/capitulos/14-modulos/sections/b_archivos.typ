#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *

== Un módulo, un archivo

Cuando un módulo crece, se lleva a su propio archivo. En `main.rs` (o en `lib.rs`) queda solo `mod precios;`, con punto y coma en vez de bloque. Rust busca el contenido en `src/precios.rs`. Un submódulo, como `ofertas`, va en una carpeta con el nombre de su módulo:

#grid(columns: (auto, 1fr), column-gutter: 16pt, align: horizon,
  arbol((0, "tienda/"), (1, "Cargo.toml"), (1, "src/"), (2, "main.rs"), (2, "lib.rs"), (2, "precios.rs"), (2, "precios/"), (3, "ofertas.rs")),
  [
    - `lib.rs`: `pub mod precios;`
    - `precios.rs`: `pub mod ofertas;`, `con_iva` e `iva`.
    - `precios/ofertas.rs`: `rebajado`.
  ],
)

Dentro de cada archivo no se repite el `mod`: el archivo entero *es* el módulo. Por eso `precios.rs` empieza directamente con sus funciones:

#en-archivo("src/precios.rs")[
```rust
pub mod ofertas;

pub fn con_iva(precio: f64) -> f64 {
    precio * (1.0 + iva())
}

fn iva() -> f64 {
    0.21
}
```
]

#error-comun[
  #raw("file not found for module `precios`") \
  Escribiste `mod precios;`, pero no existe `src/precios.rs`. Revisa el nombre y la carpeta.
]

== Programa y librería en el mismo _package_

En este _package_ hay dos _crates_: la librería (`lib.rs`), con los módulos, y el programa (`main.rs`), que la usa. Para el programa, la librería es como cualquier otra: se nombra con el nombre del _package_, el que está en `Cargo.toml`:

#en-archivo("src/main.rs")[
```rust
use tienda::precios::{con_iva, ofertas};
fn main() {
    println!("Con IVA: {}", con_iva(100.0));
    println!("Rebajado: {}", ofertas::rebajado(100.0));
}
```
]

#salida("Con IVA: 121\nRebajado: 108.9")

Las llaves `{ }` traen varias cosas de la misma ruta en un solo `use`. Separar así la librería tiene una ventaja: los tests y otros programas pueden usar los mismos módulos.

== Librerías de otras personas

Las librerías que comparte la comunidad están en #link("https://crates.io")[crates.io]. Para usar una, se añade a `Cargo.toml` con un comando. Por ejemplo, `rand`, para números al azar:

```bash
cargo add rand
```

Cargo escribe la línea en `[dependencies]` y descarga la librería al compilar. Después se usa con `use rand::…`, igual que la tuya. Cada una explica sus funciones en #link("https://docs.rs")[docs.rs].
