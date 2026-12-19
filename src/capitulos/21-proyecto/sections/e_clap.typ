#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *

== La ayuda, gratis: `clap`

Tu programa ya funciona, pero `gastos --help` no explica nada, y con cada orden nueva el `match` crece. Casi todos los programas de terminal en Rust usan una librería para eso, `clap`:

```bash
cargo add clap --features derive
```

Describes las órdenes con un struct y un enum, y `clap` escribe el código que las lee. Los comentarios `///` se convierten en la ayuda:

#en-archivo("src/main.rs")[```rust
use clap::{Parser, Subcommand};

/// Apunta tus gastos y mira cuánto llevas
#[derive(Parser)]
struct Programa {
    #[command(subcommand)]
    orden: Orden,
}

#[derive(Subcommand)]
enum Orden {
    /// Apunta un gasto
    Agregar { precio: String, categoria: String },
    /// Muestra cuánto suma cada categoría
    Total,
}
```]

Cada variante del enum es una orden, y sus campos son los argumentos. `Programa::parse()` los lee, y el `match` ya no mira textos sueltos:

#en-archivo("src/main.rs")[```rust
fn ejecutar() -> Result<(), Box<dyn Error>> {
    let programa = Programa::parse();
    let ruta = ruta_del_archivo()?;

    match programa.orden {
        Orden::Agregar { precio, categoria } => {
            agregar(&ruta, &precio, &categoria)?
        }
        Orden::Total => informe(&cargar(&ruta)?, &mut io::stdout())?,
    }
    Ok(())
}
```]

Guardar una orden como un valor del enum y decidir después qué hacer con ella es el patrón _Command_.

Con `cargo run -- --help` aparece esto:

#salida("Apunta tus gastos y mira cuánto llevas\n\nUsage: gastos <COMMAND>\n\nCommands:\n  agregar  Apunta un gasto\n  total    Muestra cuánto suma cada categoría\n  help     Print this message or the help of the given subcommand(s)\n\nOptions:\n  -h, --help  Print help")

Y si alguien se equivoca al escribir, `clap` le propone la orden correcta. Con `cargo run -- agrega 12.50 comida`:

#salida("error: unrecognized subcommand 'agrega'\n\n  tip: a similar subcommand exists: 'agregar'\n\nUsage: gastos <COMMAND>\n\nFor more information, try '--help'.",
  colores: ("1": rgb("#f07178"), "3": rgb("#53e055")))

== Instalar tu programa

Desde la carpeta del proyecto, este comando lo compila optimizado y lo deja con los demás programas de Cargo:

```bash
cargo install --path .
```

Ahora `gastos` funciona desde cualquier carpeta, sin `cargo run`, como `git` o el propio `cargo`. Para quitarlo, `cargo uninstall gastos`.

El ejecutable es un solo archivo. Puedes dárselo a otra persona con el mismo sistema y el mismo tipo de procesador que tú, y lo usará sin instalar Rust. Para compartirlo con todo el mundo está #link("https://crates.io")[crates.io]: con `cargo publish`, cualquiera lo instala por su nombre. Antes, piensa en otro nombre: cada uno se usa una sola vez, y una versión publicada no se puede cambiar.
