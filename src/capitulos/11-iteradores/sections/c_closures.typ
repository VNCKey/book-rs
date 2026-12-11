#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *

== Funciones sin nombre: los _closures_

Un #termino("closure")[_closure_ (clausura)] es una función pequeña, *sin nombre*, que escribes justo donde la usas. Sus parámetros van entre dos barras `| |`, y detrás va lo que devuelve.

#grid(columns: (1fr, 1fr), column-gutter: 12pt)[
```rust
fn doble(x: i32) -> i32 {
    x * 2
}
```
][
```rust
let doble = |x| x * 2;
```
]

Las dos hacen lo mismo: reciben un número y devuelven el doble. En el _closure_ no hace falta escribir los tipos: Rust los deduce al ver cómo lo usas. Se llama igual que una función:

```rust
println!("{}", doble(4));
```

#salida("8")

Un _closure_ también puede usar las variables que tiene alrededor. Este usa `minimo`, que no es uno de sus parámetros:

```rust
let minimo = 5;
let aprueba = |nota| nota >= minimo;

println!("{}", aprueba(7));
```

#salida("true")

Casi nunca guardarás un _closure_ en una variable. Lo normal es escribirlo dentro de un método de un iterador, como verás ahora.
