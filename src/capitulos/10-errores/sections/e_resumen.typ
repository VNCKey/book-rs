#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_01.typ": camino-ferris

== Cuál usar

#figure(
  table(
    columns: (1fr, auto),
    [Qué pasa], [Usa],
    [Puede no haber valor, y es normal], [`Option`],
    [Puede fallar, y quieres saber por qué], [`Result`],
    [Falla algo que no te toca resolver a ti], [`?`],
    [Es un fallo de tu código y no se puede seguir], [`panic!`],
  ),
  caption: [Qué usar según el problema.],
  supplement: [Tabla],
)

Otros lenguajes, como Java o Python, avisan de los fallos con _exceptions_ (excepciones): una función puede fallar sin que nada te lo diga al usarla. En Rust lo ves en su tipo: si devuelve un `Result`, puede fallar, y tienes que contar con ello.

Cómo leer un archivo, más métodos de `Result` y otros detalles están en la #ver-referencia(<ref-errores>).

#pruebalo[
  Escribe una función `comprobar_edad` que reciba un `u32` y devuelva un `Result<u32, String>`: un `Err` si la edad pasa de 120 y un `Ok` si no. Pruébala con 30 y con 200 usando `match`. Después cambia el `match` por `unwrap` y mira qué pasa con 200.
]

#ya-sabes[
  Una función que puede fallar devuelve un `Result`: `Ok(valor)` si salió bien o `Err(error)` si salió mal. Con `match` decides qué hacer en cada caso, y con `?` pasas el error a quien te llamó, incluso desde `main`. Si el programa no puede seguir, se detiene con un `panic!`. `unwrap` y `expect` también lo provocan cuando no hay valor.
]

#v(1fr)

#camino-ferris([Result], [Ok y Err], [?], [panic!], [unwrap])
