#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_20.typ": box-en-heap, tamano-infinito

== `Box`: un valor en el heap

`Box::new` guarda un valor en el heap, y te da su dirección:

```rust
let puntos = Box::new(25);
println!("{}", *puntos + 1);   // 26
```

`puntos` es un `Box<i32>`: una caja que guarda un `i32` en el heap. En el stack solo queda la dirección:

#box-en-heap

`puntos` es el dueño del `25`: cuando termina, lo borra, igual que un `String` borra sus letras. Para usar el valor, `*` sigue la flecha, como con un préstamo. `println!("{}", puntos)` también funciona, porque `Box` sabe imprimir lo que guarda.

¿Para qué mandar un número al heap? Para un número, no hace falta. `Box` sirve cuando Rust necesita saber cuánto ocupa algo y no puede saberlo.

=== Un tipo que se contiene a sí mismo

Una lista de números se puede escribir como un enum: o es un *nodo*, con un número y *el resto de la lista*, o está *vacía*:

```rust
enum Lista {
    Nodo(i32, Lista),
    Vacia,
}
```

#error-comun[
  #raw("recursive type `Lista` has infinite size"): un `Nodo` lleva dentro una `Lista`, que puede ser otro `Nodo`, que lleva otra `Lista`… Rust no puede calcular su tamaño. La ayuda dice qué hacer: #raw("insert some indirection (e.g., a `Box`, `Rc`, or `&`)").
]

La solución es guardar el resto de la lista en un `Box`. Un `Box` siempre ocupa lo mismo, una dirección, sea cual sea la lista que hay detrás:

```rust
enum Lista {
    Nodo(i32, Box<Lista>),
    Vacia,
}

let lista = Lista::Nodo(1, Box::new(Lista::Nodo(2, Box::new(Lista::Vacia))));
```

#tamano-infinito

Así se construyen los árboles, los menús con submenús o las carpetas dentro de carpetas: cosas que tienen dentro más cosas de su mismo tipo.

`Box` también sirve para guardar en un vector tipos distintos que cumplen un mismo _trait_, como un `Circulo` y un `Rectangulo` que cumplen `Area`. Está en la #ver-referencia(<ref-traits>).

=== Cualquier error: `Box<dyn Error>`

Una función que lee una edad de un archivo puede fallar de dos maneras: que el archivo no exista (un `io::Error`) o que no contenga un número (un `ParseIntError`). Son dos tipos distintos, y el `?` necesita devolver uno solo. Puedes crear tu propio error y usar `From`, como con los _traits_, pero hay un atajo:

```rust
use std::error::Error;
use std::fs;

fn leer_edad(archivo: &str) -> Result<u32, Box<dyn Error>> {
    let texto = fs::read_to_string(archivo)?;   // puede fallar: io::Error
    let edad = texto.trim().parse::<u32>()?;    // o así: ParseIntError
    Ok(edad)
}

fn main() -> Result<(), Box<dyn Error>> {
    let edad = leer_edad("edad.txt")?;
    println!("Tienes {} años", edad);
    Ok(())
}
```

`fs::read_to_string` lee un archivo entero y te da su texto. Todos los errores de la biblioteca cumplen el _trait_ `Error`, y #termino("dyn")[`dyn`] `Error` quiere decir «algún tipo que cumple `Error`; cuál, se sabrá al ejecutar» (_dyn_ viene de _dynamic_, dinámico). Como cada error ocupa distinto, va en un `Box`, que siempre ocupa lo mismo: una dirección. El `?` mete cualquier error en la caja solo.

Si el archivo dice «treinta», o si no existe:

#salida("Error: ParseIntError { kind: InvalidDigit }\nError: Os { code: 2, kind: NotFound, message: \"No such file or directory\" }")

=== En proyectos reales: `anyhow` y `thiserror`

Casi todos los proyectos de Rust usan una de estas dos librerías para sus errores (`cargo add anyhow`, `cargo add thiserror`).

*`anyhow`, para tus programas.* Su `Result` es como un `Box<dyn Error>` mejorado. Con `context` añades qué estabas haciendo cuando falló, y el mensaje se lee mucho mejor:

```rust
use anyhow::{Context, Result};
use std::fs;

fn leer_edad(archivo: &str) -> Result<u32> {
    let texto = fs::read_to_string(archivo)
        .context("no pude abrir el archivo")?;
    let edad = texto.trim().parse::<u32>()
        .context("la edad no es un número")?;
    Ok(edad)
}
```

#salida("Error: la edad no es un número\n\nCaused by:\n    invalid digit found in string")

*`thiserror`, para librerías que usarán otros.* Ahí conviene un error propio, con sus variantes, para que quien use tu librería sepa qué pudo fallar. `thiserror` escribe por ti el mensaje de cada variante y el `impl Error`:

```rust
use thiserror::Error;

#[derive(Debug, Error)]
enum ErrorEdad {
    #[error("«{0}» no es un número")]
    NoEsNumero(String),
    #[error("{0} años es imposible")]
    Imposible(u32),
}
```

`{0}` es el dato que lleva la variante: `ErrorEdad::Imposible(200)` se imprime «200 años es imposible». En corto: `anyhow` en tu programa y `thiserror` en una librería.

