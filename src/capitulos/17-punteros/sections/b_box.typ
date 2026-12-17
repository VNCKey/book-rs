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
