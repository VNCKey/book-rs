#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_12.typ": con-datos, sacar

== Variantes con datos

Una variante también puede *guardar datos*, y cada una los suyos. Un pedido enviado lleva su número de seguimiento; uno entregado, el día y el mes en que llegó:

#block(breakable: false)[
#resaltado(```rust
enum Pedido {
    Pendiente,
    Enviado(u32),
    Entregado { dia: u32, mes: u32 },
}
```.text, (
  (line: 2, start: 5, end: 13, fill: rgb("#3d8ed9")),
  (line: 3, start: 5, end: 16, fill: rgb("#d742f5")),
  (line: 4, start: 5, end: 36, fill: oro-oscuro),
))

#leyenda(
  (rgb("#3d8ed9"), "Pendiente", [*Sin datos.*]),
  (rgb("#d742f5"), "Enviado(u32)", [*Un dato sin nombre*, entre paréntesis.]),
  (oro-oscuro, "Entregado { … }", [*Datos con nombre*, entre llaves. Parece un struct, pero solo existe dentro de `Pedido`.]),
)
]

Al crear el valor, pones los datos:

```rust
let pedido1 = Pedido::Enviado(1234);
let pedido2 = Pedido::Entregado { dia: 5, mes: 12 };
```

#con-datos

=== Sacar los datos

Para usar lo que hay dentro, ponle un nombre en el brazo del `match`:

```rust
match pedido1 {
    Pedido::Pendiente => println!("Lo estamos preparando"),
    Pedido::Enviado(numero) => println!("Seguimiento: {}", numero),
    Pedido::Entregado { dia, mes } => println!("Llegó el {}/{}", dia, mes),
}
```

Lo que va delante de `=>` es un #termino("patron")[_pattern_] (patrón): *la forma que debe tener el valor* para entrar en ese brazo. `pedido1` es un `Enviado` con un `1234` dentro, así que `numero` vale `1234`:

#sacar

#salida("Seguimiento: 1234")

Los nombres los eliges tú si el dato va entre paréntesis, como `numero`. Entre llaves, son los de los campos: `dia` y `mes`.

=== Añadir una condición

Un brazo puede llevar un `if` detrás del patrón. Se llama _match guard_ (guarda): entra solo si, además, la condición se cumple.

```rust
match pedido1 {
    Pedido::Enviado(numero) if numero < 2000 => println!("Es antiguo"),
    Pedido::Enviado(numero) => println!("Seguimiento: {}", numero),
    _ => println!("No está de camino"),
}
```

#salida("Es antiguo")

Los brazos se prueban de arriba abajo: el que lleva la condición va antes.
