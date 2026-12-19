#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *

== Las órdenes: `env::args`

Lo que escribes detrás del nombre de un programa son sus #termino("argumento")[*argumentos*]. En `git push origin main` hay tres: `push`, `origin` y `main`. En Rust los da `env::args()`, un iterador de `String`:

#en-archivo("src/main.rs")[```rust
use std::env;

fn main() {
    let argumentos: Vec<String> = env::args().collect();
    println!("{argumentos:?}");
}
```]

Con `cargo run`, los argumentos de tu programa van después de `--`. Así Cargo sabe que no son para él:

```bash
cargo run -- agregar 12.50 comida
```

#salida("[\"target/debug/gastos\", \"agregar\", \"12.50\", \"comida\"]")

El primero es siempre el propio programa; los tuyos empiezan en el segundo. Y todos son texto, también `12.50`: convertirlo en número es trabajo tuyo.

Hasta que instales el programa, al final del capítulo, escribe `cargo run -- total` donde leas `gastos total`.

=== De texto a datos

El dinero se cuenta en céntimos, con enteros, para que las sumas sean exactas. Cada gasto es un struct. Todo lo que no depende de la terminal va en la librería, `src/lib.rs`, para poder probarlo después:

#en-archivo("src/lib.rs")[```rust
#[derive(Debug, PartialEq)]
pub struct Gasto {
    pub centimos: u32,
    pub categoria: String,
}
```]

Esta función convierte el texto en céntimos, o explica por qué no puede:

#en-archivo("src/lib.rs")[```rust
/// De "12.50" a 1250 céntimos.
pub fn leer_precio(texto: &str) -> Result<u32, String> {
    let error = format!("«{texto}» no es un precio como 12.50");

    let (enteros, decimales) = texto
        .split_once('.')
        .unwrap_or((texto, "00"));
    if decimales.len() != 2 {
        return Err(error);
    }
    format!("{enteros}{decimales}").parse().map_err(|_| error)
}
```]

`split_once('.')` parte el texto en dos por el primer punto: `"12.50"` da `"12"` y `"50"`. Si no hay punto, devuelve `None`, y `unwrap_or` pone los decimales: `"3"` es `"3"` y `"00"`. Al juntar las dos partes sale `"1250"`, que ya son los céntimos. `map_err` cambia el error de `parse` por uno que entiende cualquiera.

=== Elegir qué hacer: `match` con una lista

`match` también sabe mirar dentro de un _slice_: cuántos elementos tiene y cuáles son. Es justo lo que hace falta para distinguir las órdenes. Esta función va en `src/main.rs`; `agregar`, `cargar` e `informe` aún no existen, las escribirás enseguida:

#en-archivo("src/main.rs")[```rust
fn ejecutar() -> Result<(), Box<dyn Error>> {
    let argumentos: Vec<String> = env::args().skip(1).collect();
    let argumentos: Vec<&str> =
        argumentos.iter().map(|a| a.as_str()).collect();
    let ruta = ruta_del_archivo()?;

    match argumentos.as_slice() {
        ["agregar", precio, categoria] => agregar(&ruta, precio, categoria),
        ["total"] => Ok(informe(&cargar(&ruta)?, &mut io::stdout())?),
        _ => Err("órdenes: agregar 12.50 comida, total".into()),
    }
}
```]

#leyenda(
  (rgb("#3d8ed9"), "skip(1)", [Se salta el primer argumento, el nombre del programa.]),
  (rgb("#2E7D5B"), "[\"agregar\", precio, categoria]", [*Tres elementos*, y el primero es `"agregar"`. Los otros dos se guardan en `precio` y `categoria`.]),
  (rgb("#d742f5"), "[\"total\"]", [*Un solo elemento*, y es `"total"`.]),
  (rgb("#b7791f"), "_", [Cualquier otra cosa: faltan datos o la orden no existe. `into()` convierte el texto en un `Box<dyn Error>`.]),
)

El segundo `argumentos` cambia los `String` por `&str`, porque un patrón como `"agregar"` solo se compara con un `&str`.
