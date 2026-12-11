#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_12.typ": elegir

== Crear y usar un enum

Primero se *define*, con la lista de opciones. Cada opción se llama _variant_ (variante) y empieza con mayúscula, igual que el nombre del enum:

```rust
enum Pedido {
    Pendiente,
    Enviado,
    Entregado,
}
```

Para *crear* un valor, escribe el enum, dos veces dos puntos `::` y la variante:

#block(breakable: false)[
#resaltado("let pedido = Pedido::Enviado;", (
  (line: 1, start: 14, end: 19, fill: rgb("#3d8ed9")),
  (line: 1, start: 22, end: 28, fill: rgb("#d742f5")),
))

#leyenda(
  (rgb("#3d8ed9"), "Pedido", [*El enum*: el tipo del valor.]),
  (rgb("#d742f5"), "Enviado", [*La variante*: la opción que eliges.]),
)
]

Solo puedes elegir una opción de la lista. Si escribes `Pedido::Perdido`, el programa no compila.

== Elegir con `match`

Para hacer una cosa distinta con cada variante, usa `match`, con un brazo para cada una:

```rust
match pedido {
    Pedido::Pendiente => println!("Lo estamos preparando"),
    Pedido::Enviado => println!("Va de camino"),
    Pedido::Entregado => println!("Ya lo tienes"),
}
```

#elegir

#salida("Va de camino")

No hace falta el brazo `_`, porque ya están las tres variantes. Y si un día añades `Cancelado`, Rust te avisa de cada `match` donde falta.

#error-comun[
  #raw("non-exhaustive patterns: `Pedido::Entregado` not covered"): al `match` le falta un brazo, y Rust te dice cuál.
]
