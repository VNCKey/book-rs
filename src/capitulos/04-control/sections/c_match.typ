#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_07.typ": tramos-edad

== Elegir entre muchos casos: `match`

Cuando tienes un valor y muchas posibilidades, una cadena de `else if` se hace larga. `match` compara el valor con cada caso, de arriba abajo, y ejecuta el primero que encaje:

```rust
let dado = 3;

match dado {
    1 => println!("Uno"),
    2 => println!("Dos"),
    3 => println!("Tres"),
    _ => println!("Otro número"),
}
```

#salida("Tres")

Cada línea `caso => qué hacer` se llama _arm_ (brazo). El `_` significa «cualquier otro valor»: es como el `else` del `if`.

=== `match` te obliga a cubrir todo

`match` no compila si falta algún caso. Si quitas el `_` del ejemplo, Rust se queja, porque `dado` es un `i32` y podría valer 7, o −2. Así te enteras antes de ejecutar el programa.

#error-comun[
  `non-exhaustive patterns`: hay valores que ningún brazo cubre. Añade los que faltan o termina con un `_ => …`.
]

=== Varios valores en un brazo

Con `|` («o») un brazo acepta varios valores, y con `..=` acepta un rango entero:

```rust
match dado {
    1 | 3 | 5 => println!("Impar"),
    2 | 4 | 6 => println!("Par"),
    _ => println!("Eso no es un dado"),
}
```

#grid(columns: (1fr, 6cm), column-gutter: 14pt, align: horizon)[
```rust
let edad: u8 = 20;  // u8: nunca es negativa
match edad {
    0..=12 => println!("Niño"),
    13..=17 => println!("Adolescente"),
    18..=64 => println!("Adulto"),
    _ => println!("Mayor"),
}
```
][
#tramos-edad
]

#block(breakable: false)[
Y como `if`, `match` también da un valor:

```rust
let precio = match edad {
    0..=12 => 5,
    13..=17 => 8,
    _ => 10,
};
```
]

`match` puede hacer mucho más: abrir tuplas, añadir condiciones a un brazo… Lo verás a fondo en el capítulo de enums. Un adelanto está en la #ver-referencia(<ref-control>).
