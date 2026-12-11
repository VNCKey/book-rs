#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_12.typ": cajas-option

== `Option`: cuando puede no haber nada

A veces un valor puede faltar: buscas un producto y la tienda no lo tiene. Muchos lenguajes usan `null` (nada) para eso. El problema es que puedes olvidarte de comprobarlo, y entonces el programa falla.

Rust no tiene `null`. Tiene un enum que ya viene hecho, #termino("option")[`Option`], con dos variantes:

#cajas-option

Su definición es esta:

```rust
enum Option<T> {
    Some(T),
    None,
}
```

La `T` significa «el tipo que tú quieras». Un `Option<u32>` es un `u32`, o nada. Por ejemplo, esta función busca el precio de un producto:

```rust
fn precio(producto: &str) -> Option<u32> {
    match producto {
        "pan" => Some(2),
        "leche" => Some(1),
        _ => None,
    }
}
```

`Some` y `None` se usan tanto que no hace falta escribir `Option::` delante. Para saber qué te ha devuelto, usa `match`:

```rust
match precio("pan") {
    Some(euros) => println!("Cuesta {} €", euros),
    None => println!("No lo vendemos"),
}
```

#salida("Cuesta 2 €")

No puedes olvidarte del `None`: si falta, el programa no compila.

#error-comun[
  #raw("cannot add `{integer}` to `Option<u32>`"): un `Option` no es un número. Antes de sumar, saca lo que lleva dentro.
]

=== Sacar el valor sin `match`

Para los casos más sencillos, `Option` tiene métodos:

#leyenda(
  (rgb("#3d8ed9"), "unwrap_or(0)", [*El valor, o el que tú digas si no hay*: `precio("queso").unwrap_or(0)` da `0`.]),
  (rgb("#d742f5"), "unwrap()", [*El valor, o un #termino("panico")[pánico] si no hay*: el programa se detiene. Solo si estás seguro de que hay algo.]),
)
