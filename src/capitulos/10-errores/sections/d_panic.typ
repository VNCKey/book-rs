#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *

== Errores sin solución: `panic!`

Si el programa llega a algo imposible, seguir sería peor: daría resultados falsos. Entonces se detiene con un #termino("panico")[_panic_] (pánico). Aquí se pide la posición 10 de una lista de tres:

```rust
fn main() {
    let notas = vec![7, 9, 5];
    println!("{}", notas[10]);
}
```

#block(breakable: false)[
#salida("thread 'main' panicked at src/main.rs:3:25:\nindex out of bounds: the len is 3 but the index is 10", colores: ("1": azul, "2": rgb("#d742f5")))

Asusta, pero te dice todo lo que necesitas:

#leyenda(lang: none,
  (azul, "src/main.rs:3:25", [*Dónde*: en el archivo `main.rs`, línea 3, columna 25.]),
  (rgb("#d742f5"), "index out of…", [*Qué pasó*: la lista tiene 3 valores y pediste el de la posición 10.]),
)
]

También puedes provocarlo tú, con la macro `panic!` y un mensaje:

```rust
panic!("Esto nunca debería pasar");
```

=== Atajos que pueden entrar en pánico

`unwrap` y `expect` sacan el valor de un `Result` o de un `Option` sin usar `match`. Si no hay valor, el programa se detiene:

#leyenda(
  (rgb("#3d8ed9"), "unwrap()", [*El valor, o pánico.*]),
  (rgb("#d742f5"), "expect(\"mensaje\")", [*El valor, o pánico con tu mensaje.* Mejor que `unwrap`, porque explica qué esperabas.]),
)

```rust
let edad: u32 = "25".parse().expect("La edad debe ser un número");
```

Son cómodos para probar algo rápido. En un programa de verdad, no los uses con lo que escribe una persona o con archivos: ahí los fallos son normales, y tu programa se cerraría.
