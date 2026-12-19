#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_24.typ": dos-canales

== Responder: stdout, stderr y el código de salida

Un programa tiene dos canales para escribir. `println!` usa #termino("stdout")[_stdout_ (_standard output_, salida estándar)], para los resultados. `eprintln!` usa #termino("stderr")[_stderr_ (_standard error_, salida de errores)], para los avisos y los fallos. En la pantalla se ven igual. La diferencia aparece cuando mandas el resultado a un archivo, con `>`:

```bash
gastos total > informe.txt
```

#dos-canales

El informe queda limpio, y si algo falla, lo ves. Con los errores en `println!`, acabarían escondidos dentro de `informe.txt`.

=== El código de salida

Al terminar, cada programa deja además un número que no se ve: el #termino("codigo-salida")[*código de salida* (_exit code_)]. `0` quiere decir que todo fue bien; cualquier otro, que algo falló. Las personas leen el mensaje; los otros programas miran el número.

`main` puede devolverlo con `ExitCode`:

#en-archivo("src/main.rs")[```rust
fn main() -> ExitCode {
    match ejecutar() {
        Ok(()) => ExitCode::SUCCESS,
        Err(error) => {
            eprintln!("Error: {error}");
            ExitCode::FAILURE
        }
    }
}
```]

Todos los errores del programa llegan con `?` hasta aquí, y aquí se imprimen una sola vez. Si `main` devolviera el `Result`, también saldría un código `1`, pero el mensaje se imprimiría con `{:?}`, entre comillas. Para verlo, pide el código del último programa:

#por-sistema("gastos agregar abc comida\necho $?", "gastos agregar abc comida\necho $LASTEXITCODE")

#salida("Error: «abc» no es un precio como 12.50\n1")

Con esto, `src/main.rs` está entero. Arriba del todo va lo que usa, de la biblioteca estándar y de tu propia librería:

#en-archivo("src/main.rs")[```rust
use std::env;
use std::error::Error;
use std::fs::{self, OpenOptions};
use std::io::{self, Write};
use std::path::{Path, PathBuf};
use std::process::ExitCode;

use gastos::{Gasto, informe, leer_gasto, leer_precio};
```]

== Escribir en cualquier sitio: `Write`

Falta la otra mitad, en la librería. Primero, sumar:

#en-archivo("src/lib.rs")[```rust
use std::collections::BTreeMap;

/// Cuánto suma cada categoría.
pub fn totales(gastos: &[Gasto]) -> BTreeMap<&str, u32> {
    let mut suma = BTreeMap::new();
    for gasto in gastos {
        *suma.entry(gasto.categoria.as_str()).or_insert(0) += gasto.centimos;
    }
    suma
}
```]

Un `BTreeMap` es como un `HashMap`, pero se recorre en orden: las categorías salen siempre por orden alfabético.

Después, enseñar el resultado. Si `informe` usara `println!`, un test no podría leer lo que escribe. La solución es un _trait_: `Write` lo cumple todo aquello donde se puede escribir, como la pantalla, un archivo o un vector de bytes. `informe` no sabe cuál le toca, ni le importa:

#en-archivo("src/lib.rs")[```rust
use std::io::{self, Write};

pub fn informe(gastos: &[Gasto], salida: &mut impl Write) -> io::Result<()> {
    for (categoria, centimos) in totales(gastos) {
        let (enteros, resto) = (centimos / 100, centimos % 100);
        writeln!(salida, "{categoria}: {enteros}.{resto:02}")?;
    }
    Ok(())
}
```]

`2055 / 100` son `20` y `2055 % 100` son `55`; `:02` escribe siempre dos cifras, para que 5 céntimos sean `05`.

El programa le pasa `io::stdout()`, la pantalla. El test le pasa un vector vacío, y después mira qué hay dentro.

=== Los tests

El primero comprueba los precios, los buenos y los malos:

#en-archivo("src/lib.rs")[```rust
#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn lee_precios() {
        assert_eq!(leer_precio("12.50"), Ok(1250));
        assert_eq!(leer_precio("3"), Ok(300));
        assert!(leer_precio("abc").is_err());
        assert!(leer_precio("12.5").is_err());
    }
}
```]

Y el segundo, dentro del mismo módulo, el informe:

#en-archivo("src/lib.rs")[```rust
    #[test]
    fn el_informe_suma_por_categoria() {
        let gastos = [
            Gasto { centimos: 1250, categoria: String::from("comida") },
            Gasto { centimos: 300, categoria: String::from("transporte") },
            Gasto { centimos: 805, categoria: String::from("comida") },
        ];
        let mut salida = Vec::new();

        informe(&gastos, &mut salida).unwrap();

        assert_eq!(salida, b"comida: 20.55\ntransporte: 3.00\n");
    }
```]

La `b` delante del texto lo convierte en bytes, que es lo que guarda el vector. `cargo test` ejecuta los dos:

#salida("running 2 tests\ntest tests::el_informe_suma_por_categoria ... ok\ntest tests::lee_precios ... ok",
  colores: ("2": rgb("#53e055"), "3": rgb("#53e055")))

Es una forma de ordenar que sirve para cualquier proyecto: los cálculos en la librería, con sus tests, y en `main.rs`, solo lo que habla con el mundo de fuera.
