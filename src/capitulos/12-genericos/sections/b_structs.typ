#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *

== Structs y enums genéricos

Un struct también puede tener un hueco. Este punto sirve con enteros o con decimales:

```rust
struct Punto<T> {
    x: T,
    y: T,
}

let entero = Punto { x: 3, y: 4 };       // Punto<i32>
let decimal = Punto { x: 1.5, y: 2.0 };  // Punto<f64>
```

Para sus métodos, el `impl` también anuncia el hueco: `impl<T>` dice «para cualquier `T`», y `Punto<T>`, de qué struct son.

```rust
impl<T> Punto<T> {
    fn x(&self) -> &T {
        &self.x
    }
}
```

`x` funciona con los dos puntos. Pero un método puede tener sentido solo para un tipo. La distancia al origen usa `sqrt` (raíz cuadrada), que solo existe para decimales; así que se escribe un `impl` para `Punto<f64>`, sin hueco:

```rust
impl Punto<f64> {
    fn distancia(&self) -> f64 {
        (self.x * self.x + self.y * self.y).sqrt()
    }
}
```

`Punto { x: 3.0, y: 4.0 }.distancia()` da `5`. Con `entero`, Rust no encuentra el método, y te dice dónde está: \
#raw("no method named `distancia` found for struct `Punto<{integer}>`") \
#raw("note: the method was found for `Punto<f64>`")

=== Ya los usabas

`Option` y `Result` son enums genéricos. No tienen nada especial: en la biblioteca de Rust están escritos así.

```rust
enum Option<T> {
    None,
    Some(T),
}

enum Result<T, E> {
    Ok(T),
    Err(E),
}
```

Por eso `Option<u32>` es un `Option` con `u32` en el hueco, y `Result` tiene dos huecos: uno para el valor y otro para el error. `Vec<T>` es un struct genérico de la misma manera.
