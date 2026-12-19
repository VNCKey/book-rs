#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_14.typ": siguiente

= Iteradores <pat-iterator>

Ya recorres un vector con `for`, valor a valor. Pero ¿cómo sabe `for` cuál es el siguiente valor, y cuándo se acaba? Se lo dice un iterador.

Un #termino("iterador")[_iterator_ (iterador)] es un valor que te da los elementos de algo *de uno en uno*. Tiene un método, `next()` (siguiente), que devuelve un `Option`: `Some(valor)` con el siguiente elemento, o `None` cuando ya no quedan.

== Pedir los valores uno a uno

El método `iter()` de un vector crea un iterador que *presta* sus valores. Cada `next()` da el siguiente:

```rust
let notas = vec![7, 4, 9];
let mut it = notas.iter();

println!("{:?}", it.next());
println!("{:?}", it.next());
println!("{:?}", it.next());
println!("{:?}", it.next());
```

El iterador va con `mut` porque cambia: cada `next()` lo hace avanzar una casilla. Cuando pasa la última, da `None`, y desde ahí siempre `None`.

#siguiente

#salida("Some(7)\nSome(4)\nSome(9)\nNone")

Eso es lo que hace `for` por dentro: pide `next()` una y otra vez, y cada `Some(valor)` es una vuelta. Cuando llega `None`, el bucle termina. Por eso un `for` nunca se sale del vector.

Recorrer algo sin saber cómo está guardado por dentro es un patrón de diseño clásico, _Iterator_. Rust lo trae dentro del lenguaje: cada `for` lo usa.
